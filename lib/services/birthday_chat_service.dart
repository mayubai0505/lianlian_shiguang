import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class BirthdayChatService {
  static String? _uid;
  static String? _day;
  static DateTime? _checked;
  static bool _active = false;

  static String get _taipeiDay => DateTime.now().toUtc()
      .add(const Duration(hours: 8)).toIso8601String().substring(0, 10);
  static bool get cachedActive => _uid != null &&
      _uid == FirebaseAuth.instance.currentUser?.uid && _day == _taipeiDay &&
      _checked != null && DateTime.now().difference(_checked!) < const Duration(minutes: 1) && _active;

  static Future<Map<String, dynamic>> _fetch({bool claimPopup = false}) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return <String, dynamic>{};
    final day = _taipeiDay;
    if (!claimPopup && _uid == uid && _day == day && _checked != null &&
        DateTime.now().difference(_checked!) < const Duration(minutes: 1)) {
      return <String, dynamic>{'active': _active, 'dateKey': day};
    }
    final result = await FirebaseFunctions.instanceFor(region: 'asia-east1')
        .httpsCallable('getBirthdayChatStatus').call({'claimPopup': claimPopup})
        .timeout(const Duration(seconds: 8));
    if (FirebaseAuth.instance.currentUser?.uid != uid) return <String, dynamic>{};
    final data = Map<String, dynamic>.from(result.data as Map);
    _uid = uid;
    _day = data['dateKey']?.toString();
    _active = data['active'] == true && _day == _taipeiDay;
    _checked = DateTime.now();
    return data;
  }

  static Future<bool> isActive() async {
    try {
      return (await _fetch())['active'] == true && _day == _taipeiDay;
    } catch (e) {
      debugPrint('Birthday status unavailable: $e');
      return cachedActive;
    }
  }
  static Future<bool> claimPopup() async {
    final result = await _fetch(claimPopup: true);
    return result['active'] == true && result['showPopup'] == true && _day == _taipeiDay;
  }
}
