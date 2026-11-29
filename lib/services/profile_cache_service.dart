import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

/// Bounded, process-local display cache. Never use for balances or authorization.
class ProfileCacheService {
  ProfileCacheService._() {
    // Singleton for this process: purge even when no profile route is open.
    FirebaseAuth.instance.authStateChanges().listen((user) => _resetViewer(user?.uid));
  }
  static final instance = ProfileCacheService._();
  static const connectionsTtl = Duration(minutes: 5);
  static const profileTtl = Duration(minutes: 30);
  static const worldsTtl = Duration(minutes: 10);
  static const _maxEntries = 300;
  final _entries = <String, _ProfileCacheEntry>{};
  final _pending = <String, Future<Object?>>{};
  final _versions = <String, int>{};
  final changes = ValueNotifier<Set<String>>(<String>{});
  String? _viewer;
  int _epoch = 0;
  int _serial = 0;

  String? _sync() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    _resetViewer(uid);
    return uid;
  }

  void _resetViewer(String? uid) {
    if (_viewer != uid) {
      _viewer = uid;
      _epoch++;
      _entries.clear();
      _pending.clear();
      _versions.clear();
    }
  }

  T? read<T>(String key) {
    if (_sync() == null) return null;
    final entry = _entries.remove(key);
    if (entry == null || !DateTime.now().isBefore(entry.expires)) return null;
    _entries[key] = entry;
    return entry.value is T ? entry.value as T : null;
  }

  Future<T> load<T>(String key, Duration ttl, Future<T> Function() fetch,
      {bool force = false}) async {
    final viewer = _sync();
    if (viewer == null) return fetch();
    if (!force) {
      final cached = read<T>(key);
      if (cached != null) return cached;
      final pending = _pending[key];
      if (pending != null) return (await pending) as T;
    }
    final epoch = _epoch;
    final version = ++_serial;
    _versions[key] = version;
    final future = Future<T>.sync(fetch);
    _pending[key] = future;
    try {
      final value = await future;
      if (_sync() == viewer && _epoch == epoch && _versions[key] == version) {
        _entries.remove(key);
        _entries[key] = _ProfileCacheEntry(value, DateTime.now().add(ttl));
        while (_entries.length > _maxEntries) {
          _entries.remove(_entries.keys.first);
        }
      }
      return value;
    } finally {
      if (identical(_pending[key], future)) _pending.remove(key);
      if (_epoch == epoch && _versions[key] == version) _versions.remove(key);
    }
  }

  void invalidate(String key) {
    _sync();
    _entries.remove(key);
    _pending.remove(key);
    // A running request cannot repopulate an invalidated entry.
    _versions.remove(key);
  }

  void _invalidateAndNotify(Set<String> keys) {
    for (final key in keys) { invalidate(key); }
    changes.value = keys;
  }

  void refreshCount(String ownerId, String kind) =>
      _invalidateAndNotify({'count:$ownerId:$kind'});

  void refreshAfterFollow(String viewerId, String targetId) =>
      _invalidateAndNotify({
        'count:$viewerId:following', 'page:$viewerId:following',
        'count:$targetId:followers', 'page:$targetId:followers',
      });

  void refreshConnections(String ownerId) => _invalidateAndNotify({
    'count:$ownerId:following', 'page:$ownerId:following',
    'count:$ownerId:followers', 'page:$ownerId:followers',
  });
}

class _ProfileCacheEntry {
  const _ProfileCacheEntry(this.value, this.expires);
  final Object? value;
  final DateTime expires;
}
