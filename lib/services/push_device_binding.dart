import 'dart:async';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// One FCM registration per installation/account. Serialize refresh and logout,
/// and retain a retry marker if network cleanup cannot complete.
class PushDeviceBinding {
  static const preferencePrefix = 'push_device_v1_';
  static const _uidKey = '${preferencePrefix}uid';
  static const _tokenKey = '${preferencePrefix}token';
  static const _rotateKey = '${preferencePrefix}rotate';
  static String? _readyUid;
  static String? _confirmedUid;
  static String? _confirmedToken;
  static Future<void> _tail = Future<void>.value();
  static bool get supported => !kIsWeb && const {
    TargetPlatform.android,TargetPlatform.iOS,TargetPlatform.macOS,
  }.contains(defaultTargetPlatform);

  static Future<void> _enqueue(Future<void> Function() fn) {
    final next = _tail.then((_) async {
      try { await fn(); } catch (_) { debugPrint('[Push] binding deferred'); }
    });
    _tail = next;
    return next;
  }
  static bool _current(String uid) => _readyUid == uid &&
      FirebaseAuth.instance.currentUser?.uid == uid;
  static Future<void> _call(String action, String token) async {
    await FirebaseFunctions.instanceFor(region: 'asia-east1')
        .httpsCallable('syncPushDeviceBinding', options: HttpsCallableOptions(
          timeout: const Duration(seconds: 8),
        )).call({'action':action,'token':token,'platform':defaultTargetPlatform.name});
  }
  static Future<String?> _getToken() => FirebaseMessaging.instance.getToken()
      .timeout(const Duration(seconds: 6));
  static Future<void> _release(String? token) async {
    if (token == null || token.isEmpty) return;
    try { await _call('release',token); }
    catch (_) { debugPrint('[Push] server release deferred; rotating local token'); }
  }
  static void clearReadyAccount() {
    _readyUid = null;
    _confirmedUid = null;
    _confirmedToken = null;
  }
  static Future<void> readyForAccount(String uid) {
    if (!supported) return Future<void>.value();
    _readyUid = uid;
    return refresh();
  }
  static Future<void> refresh() {
    if (!supported) return Future<void>.value();
    final uid = _readyUid;
    if (uid == null) return Future<void>.value();
    return _enqueue(() async {
      if (!_current(uid)) return;
      final prefs = await SharedPreferences.getInstance();
      final messaging = FirebaseMessaging.instance;
      final savedUid = prefs.getString(_uidKey);
      final savedToken = prefs.getString(_tokenKey);
      final mustRotate = savedUid != uid || prefs.getBool(_rotateKey) == true;
      if (mustRotate) {
        await prefs.setBool(_rotateKey,true);
        await messaging.setAutoInitEnabled(false).timeout(const Duration(seconds: 5));
        if (!_current(uid)) return;
        // First upgrade or account change: revoke the current installation's
        // old registration at FCM, including unknown historical account links.
        String? old;
        try { old = await _getToken(); } catch (_) {}
        if (!_current(uid)) return;
        if (old != null) await _release(old);
        if (!_current(uid)) return;
        await messaging.deleteToken().timeout(const Duration(seconds: 8));
        if (!_current(uid)) return;
        _confirmedUid = null; _confirmedToken = null;
        await prefs.setString(_uidKey,uid);
        await prefs.remove(_tokenKey);
        await prefs.setBool(_rotateKey,false);
      }
      if (!_current(uid)) return;
      await messaging.setAutoInitEnabled(true).timeout(const Duration(seconds: 5));
      final token = await _getToken();
      if (token == null || !_current(uid)) return;
      if (_confirmedUid == uid && _confirmedToken == token) return;
      if (!mustRotate && savedToken != null && savedToken != token) {
        await _release(savedToken);
        if (!_current(uid)) return;
      }
      // Persist the candidate before the RPC; logout can retire it even if
      // the server committed but the response was lost.
      await prefs.setString(_uidKey,uid);
      await prefs.setString(_tokenKey,token);
      if (!_current(uid)) return;
      try { await _call('bind',token); }
      on FirebaseFunctionsException catch (e) {
        if (e.code == 'failed-precondition') {
          await prefs.setBool(_rotateKey,true);
        }
        rethrow;
      }
      if (!_current(uid)) return;
      _confirmedUid=uid; _confirmedToken=token;
      debugPrint('[Push] device registered for active account');
    });
  }
  static Future<void> detachBeforeSignOut() {
    if (!supported) return Future<void>.value();
    final uid = FirebaseAuth.instance.currentUser?.uid;
    clearReadyAccount();
    if (uid == null) return Future<void>.value();
    return _enqueue(() async {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_rotateKey,true);
      final messaging = FirebaseMessaging.instance;
      try { await messaging.setAutoInitEnabled(false).timeout(const Duration(seconds: 5)); } catch (_) {}
      final savedToken = prefs.getString(_uidKey) == uid ? prefs.getString(_tokenKey) : null;
      String? token;
      try { token=await _getToken(); } catch (_) {}
      final tokens = <String>{if (savedToken != null) savedToken, if (token != null) token};
      final tasks = <Future<void>>[];
      if (FirebaseAuth.instance.currentUser?.uid == uid) {
        tasks.addAll(tokens.map(_release));
      }
      tasks.add(() async {
        try {
          await messaging.deleteToken().timeout(const Duration(seconds: 8));
          await prefs.remove(_tokenKey);
          // Keep rotation marker: next login receives a fresh token.
        } catch (_) { debugPrint('[Push] token rotation will retry after sign-in'); }
      }());
      await Future.wait(tasks);
      // This clears plugin-posted notifications; OS-posted FCM notices may
      // remain in the tray, so all taps still require an ownership check.
      try { await FlutterLocalNotificationsPlugin().cancelAll().timeout(const Duration(seconds: 3)); } catch (_) {}
    });
  }
}
