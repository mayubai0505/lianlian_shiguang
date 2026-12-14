import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'monthly_preview_service.dart';

// Short-lived, bounded, viewer-scoped cache. Concurrent reads share one Future.
class SocialIdentityCache {
  static final _entries = <String, _SocialEntry>{};
  static const _ttl = Duration(seconds: 60);
  static String? _viewer;

  // Synchronous read of the same short-lived viewer cache: a remounted card
  // need not flash the old authorAvatar saved with the post.
  static Map<String, dynamic>? peek(DocumentReference<Map<String, dynamic>> ref) {
    final viewer = FirebaseAuth.instance.currentUser?.uid;
    if (viewer == null || viewer != _viewer) return null;
    final entry = _entries[ref.path];
    if (entry == null || DateTime.now().difference(entry.at) >= _ttl) return null;
    return entry.data;
  }

  static Future<Map<String, dynamic>?> document(DocumentReference<Map<String, dynamic>> ref) {
    final viewer = FirebaseAuth.instance.currentUser?.uid;
    if (_viewer != viewer) {
      _entries.clear();
      _viewer = viewer;
    }
    if (viewer == null) return Future.value(null);
    final key = ref.path;
    final now = DateTime.now();
    final entry = _entries.remove(key);
    if (entry != null && now.difference(entry.at) < _ttl) {
      _entries[key] = entry;
      return entry.future;
    }
    final fresh = _SocialEntry(now);
    final future = ref.get().then<Map<String, dynamic>?>((doc) {
      if (FirebaseAuth.instance.currentUser?.uid != viewer) return null;
      final data = doc.data();
      if (identical(_entries[key], fresh)) fresh.data = data;
      return data;
    }).catchError((Object error) {
      if (identical(_entries[key], fresh)) _entries.remove(key);
      throw error;
    });
    fresh.future = future;
    _entries[key] = fresh;
    while (_entries.length > 160) { _entries.remove(_entries.keys.first); }
    return future;
  }

  static Future<Map<String, dynamic>?> user(String uid) => uid.trim().isEmpty
      ? Future.value(null)
      : document(FirebaseFirestore.instance.collection('users').doc(uid));

  static String? _previewUid;
  static DateTime? _previewAt;
  static Future<MonthlyPreviewFlags>? _preview;
  static Future<MonthlyPreviewFlags> preview(String uid) {
    if (FirebaseAuth.instance.currentUser?.uid != uid ||
        !DateTime.now().toUtc().isBefore(DateTime.utc(2026, 11, 30, 16))) {
      return Future.value(const MonthlyPreviewFlags());
    }
    final now = DateTime.now();
    if (_previewUid != uid || _previewAt == null ||
        now.difference(_previewAt!) >= _ttl || _preview == null) {
      _previewUid = uid;
      _previewAt = now;
      _preview = MonthlyPreviewFlags.load(uid);
    }
    return _preview!;
  }
}

class _SocialEntry {
  final DateTime at;
  late final Future<Map<String, dynamic>?> future;
  Map<String, dynamic>? data;
  _SocialEntry(this.at);
}
