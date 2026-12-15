import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_constants.dart';

/// Suppress a guide only for confirmed experience or completion. On a failed
/// history lookup, defer automatic UI without permanently marking it seen.
class GuideProgress {
  static final Set<String> _syncedThisSession = {};
  static String key(String topic) => 'guide_${topic}_v1';
  static String _local(String uid, String topic) => 'tutorial_seen_v1_${uid}_${key(topic)}';
  static bool _same(String uid) => FirebaseAuth.instance.currentUser?.uid == uid;
  // Announcement cohort only; NOT used to decide feature experience.
  static final rolloutAt = DateTime.utc(2026, 12, 14, 16);
  static bool isExistingAccount(DateTime? createdAt) => createdAt != null && createdAt.isBefore(rolloutAt);

  static Future<bool> seen(String uid, String topic) async {
    if (!_same(uid)) return true;
    final prefs = await SharedPreferences.getInstance();
    if (!_same(uid)) return true;
    final local = prefs.getBool(_local(uid, topic)) ?? false;
    try {
      final doc = await FirebaseFirestore.instance.collection('users').doc(uid)
          .get().timeout(const Duration(seconds: 4));
      if (!_same(uid)) return true;
      final map = doc.data()?['tutorialSeen'];
      if (map is Map && map[key(topic)] == true) {
        await prefs.setBool(_local(uid, topic), true);
        return true;
      }
      if (local) await mark(uid, topic);
    } catch (e) { debugPrint('GuideProgress.read: $e'); }
    return local;
  }

  static Future<void> mark(String uid, String topic) async {
    if (!_same(uid)) return;
    final prefs = await SharedPreferences.getInstance();
    if (!_same(uid)) return;
    await prefs.setBool(_local(uid, topic), true);
    if (!_same(uid)) return;
    try {
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'tutorialSeen': {key(topic): true},
      }, SetOptions(merge: true)).timeout(const Duration(seconds: 4));
      _syncedThisSession.add(_local(uid, topic));
    } catch (e) { debugPrint('GuideProgress.write: $e'); }
  }

  static bool allowAutomatic({required bool seen, required bool? experienced}) => !seen && experienced == false;

  // Keep the existing completion keys. A separate experienced key records a
  // verified history, not a tutorial completion. Manual replay stays available.
  static Future<bool> shouldAuto(String uid, String topic, {String? roomId}) async {
    if (!_same(uid)) return false;
    final prefs = await SharedPreferences.getInstance();
    if (!_same(uid)) return false;
    final experienceTopic = '${topic}_experienced';
    // One user document read for both keys, rather than two serial reads.
    final completed = prefs.getBool(_local(uid, topic)) == true;
    final knownExperience = prefs.getBool(_local(uid, experienceTopic)) == true;
    if (completed || knownExperience) {
      final candidate = completed ? topic : experienceTopic;
      if (!_syncedThisSession.contains(_local(uid, candidate))) await mark(uid, candidate);
      return false;
    }
    try {
      final doc = await FirebaseFirestore.instance.collection('users').doc(uid)
          .get(const GetOptions(source: Source.server)).timeout(const Duration(seconds: 4));
      if (!_same(uid)) return false;
      final map = doc.data()?['tutorialSeen'];
      if (map is Map) {
        for (final candidate in [topic, experienceTopic]) {
          if (map[key(candidate)] == true) {
            await prefs.setBool(_local(uid, candidate), true);
            _syncedThisSession.add(_local(uid, candidate));
            return false;
          }
        }
      }
    } catch (e) {
      debugPrint('GuideProgress.eligibility: $e');
      return false;
    }
    final experienced = await _experience(uid, topic, roomId: roomId);
    if (!_same(uid)) return false;
    if (experienced == true) await mark(uid, '${topic}_experienced');
    return _same(uid) && allowAutomatic(seen: false, experienced: experienced);
  }

  static Future<bool> _any(Query<Map<String, dynamic>> query) async =>
      (await query.limit(1).get(const GetOptions(source: Source.server)).timeout(const Duration(seconds: 4))).docs.isNotEmpty;

  static bool eventExperience(Map<String, dynamic> data, {required bool shop}) {
    bool positive(dynamic x) => x is num ? x > 0 : (num.tryParse('$x') ?? 0) > 0;
    bool anyPositive(dynamic x) => x is Map && x.values.any(positive);
    final redeemed = anyPositive(data['redeemedShopItems']);
    if (shop) return redeemed;
    return redeemed || positive(data['checkInDays']) || anyPositive(data['taskProgress']) ||
        (data['claimedTasks'] is Map && (data['claimedTasks'] as Map).values.any((v) => v == true));
  }

  static Future<bool?> _experience(String uid, String topic, {String? roomId}) async {
    if (!_same(uid)) return null;
    final db = FirebaseFirestore.instance;
    final root = db.collection('artifacts').doc(AppConfig.appId);
    try {
      switch (topic) {
        case 'chat':
        case 'world':
          final rooms = root.collection(topic == 'chat' ? 'chat_sessions' : 'world_chat_sessions');
          // The current empty room can have been created automatically on entry.
          // Two rooms or a different room are evidence of previous feature use.
          final result = await rooms.where('userId', isEqualTo: uid).limit(2)
              .get(const GetOptions(source: Source.server)).timeout(const Duration(seconds: 4));
          if (!_same(uid)) return null;
          if (result.docs.any((doc) => doc.id != roomId)) return true;
          if (result.docs.isEmpty) return false;
          return await _any(result.docs.first.reference.collection('messages').where('sender', isEqualTo: 'user'));
        case 'character':
          final results = await Future.wait([
            _any(root.collection('users').doc(uid).collection('private_characters')),
            _any(root.collection('public_characters').where('createdBy', isEqualTo: uid)),
            _any(db.collection('draft_characters').where('userId', isEqualTo: uid)),
          ]);
          return results.any((v) => v);
        case 'worldCreate':
          final results = await Future.wait([
            _any(root.collection('worlds').where('createdBy', isEqualTo: uid)),
            _any(db.collection('draft_worlds').where('createdBy', isEqualTo: uid)),
          ]);
          return results.any((v) => v);
        case 'event':
        case 'shop':
          final events = await root.collection('event_progress').doc(uid).collection('events').limit(25)
              .get(const GetOptions(source: Source.server)).timeout(const Duration(seconds: 4));
          if (events.docs.any((doc) => eventExperience(doc.data(), shop: topic == 'shop'))) return true;
          // A bounded query cannot establish absence beyond its limit.
          return events.docs.length == 25 ? null : false;
        default:
          // Future topics must define their own history policy before auto-show.
          return null;
      }
    } catch (e) { debugPrint('GuideProgress.history($topic): $e'); return null; }
  }
}
