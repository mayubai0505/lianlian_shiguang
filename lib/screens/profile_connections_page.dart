import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';
import '../utils/image_utils.dart';
import '../services/profile_cache_service.dart';

enum ProfileConnectionKind { following, followers }

typedef OpenConnectionProfile = void Function(
  BuildContext context, String userId, String nickname,
);

String _connectionLabel(BuildContext context, ProfileConnectionKind kind) {
  final l10n = AppLocalizations.of(context)!;
  final locale = Localizations.localeOf(context);
  if (locale.languageCode == 'zh' && locale.scriptCode != 'Hans' &&
      locale.countryCode != 'CN' && locale.countryCode != 'SG') {
    return kind == ProfileConnectionKind.following ? '追蹤中' : '粉絲';
  }
  return kind == ProfileConnectionKind.following
      ? l10n.creatorProfileFollowing : l10n.profilePageFollowers;
}

CollectionReference<Map<String, dynamic>> _connections(
  String ownerId, ProfileConnectionKind kind,
) => FirebaseFirestore.instance.collection('users').doc(ownerId)
    .collection(kind == ProfileConnectionKind.following ? 'following' : 'followers');

bool _canReadConnections(String ownerId, ProfileConnectionKind kind) {
  final uid = FirebaseAuth.instance.currentUser?.uid;
  // Both social connection lists are readable by signed-in players.
  // Firestore rules still enforce ownership for relationship writes.
  return uid != null && ownerId.trim().isNotEmpty;
}

// Count aggregation + bounded five-minute display cache.
class ProfileConnectionStat extends StatefulWidget {
  const ProfileConnectionStat({super.key, required this.ownerId,
    required this.kind, required this.onOpenProfile});
  final String ownerId;
  final ProfileConnectionKind kind;
  final OpenConnectionProfile onOpenProfile;

  @override
  State<ProfileConnectionStat> createState() => _ProfileConnectionStatState();
}

class _ProfileConnectionStatState extends State<ProfileConnectionStat> {
  final _cache = ProfileCacheService.instance;
  StreamSubscription<User?>? _authSub;
  Timer? _timer;
  String? _viewer;
  int? _count;
  int _generation = 0;
  String get _key => 'count:${widget.ownerId}:${widget.kind.name}';

  Future<void> _refresh({bool force = false}) async {
    final generation = ++_generation;
    final viewer = FirebaseAuth.instance.currentUser?.uid;
    final key = _key;
    if (!_canReadConnections(widget.ownerId, widget.kind)) return;
    final owner = widget.ownerId;
    final kind = widget.kind;
    try {
      final count = await _cache.load<int>(key, ProfileCacheService.connectionsTtl,
        () async => (await _connections(owner, kind).count().get()).count ?? 0,
        force: force);
      if (mounted && generation == _generation && viewer == FirebaseAuth.instance.currentUser?.uid) {
        setState(() => _count = count);
      }
    } catch (e) {
      debugPrint('[PROFILE_CONNECTION_COUNT] $e');
      if (mounted && generation == _generation && viewer == FirebaseAuth.instance.currentUser?.uid &&
          e is FirebaseException && (e.code == 'permission-denied' || e.code == 'unauthenticated')) {
        _cache.invalidate(key);
        setState(() => _count = null);
      }
    }
  }

  void _bind() {
    _count = _canReadConnections(widget.ownerId, widget.kind) ? _cache.read<int>(_key) : null;
    unawaited(_refresh());
  }

  void _onCacheChanged() {
    if (_cache.changes.value.contains(_key)) unawaited(_refresh());
  }

  @override
  void initState() {
    super.initState();
    _viewer = FirebaseAuth.instance.currentUser?.uid;
    _bind();
    _cache.changes.addListener(_onCacheChanged);
    _timer = Timer.periodic(ProfileCacheService.connectionsTtl, (_) {
      if (mounted && ModalRoute.of(context)?.isCurrent != false) unawaited(_refresh());
    });
    _authSub = FirebaseAuth.instance.authStateChanges().listen((user) {
      if (!mounted || _viewer == user?.uid) return;
      setState(() { _viewer = user?.uid; _generation++; _bind(); });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _cache.changes.removeListener(_onCacheChanged);
    _authSub?.cancel();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant ProfileConnectionStat oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.ownerId != widget.ownerId || oldWidget.kind != widget.kind) _bind();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final label = _connectionLabel(context, widget.kind);
    final allowed = _canReadConnections(widget.ownerId, widget.kind);
    final n = allowed && _viewer == FirebaseAuth.instance.currentUser?.uid ? _count : null;
        final value = n == null ? '—' : n >= 1000000
            ? '${(n / 1000000).toStringAsFixed(1)}M'
            : n >= 1000 ? '${(n / 1000).toStringAsFixed(1)}K' : '$n';
        return InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: !allowed ? null : () {
            if (!_canReadConnections(widget.ownerId, widget.kind)) return;
            Navigator.of(context).push(MaterialPageRoute<void>(
              builder: (_) => ProfileConnectionsPage(
                ownerId: widget.ownerId, kind: widget.kind,
                onOpenProfile: widget.onOpenProfile,
              ),
            )).then((_) { if (mounted) unawaited(_refresh()); });
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(value, style: GoogleFonts.notoSerifTc(
                color: theme.colorScheme.onSurface, fontSize: 18,
                fontWeight: FontWeight.w700)),
              const SizedBox(height: 3),
              Text(label, maxLines: 1, overflow: TextOverflow.ellipsis,
                style: GoogleFonts.notoSerifTc(fontSize: 12,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.75))),
            ]),
          ),
        );
  }
}

class ProfileConnectionsPage extends StatefulWidget {
  const ProfileConnectionsPage({super.key, required this.ownerId,
    required this.kind, required this.onOpenProfile});
  final String ownerId;
  final ProfileConnectionKind kind;
  final OpenConnectionProfile onOpenProfile;

  @override
  State<ProfileConnectionsPage> createState() => _ProfileConnectionsPageState();
}

class _ConnectionEntry {
  const _ConnectionEntry(this.id, this.nickname, this.avatar);
  final String id, nickname, avatar;
}

class _ConnectionPage {
  const _ConnectionPage(this.entries, this.cursor, this.hasMore);
  final List<_ConnectionEntry> entries;
  final String? cursor;
  final bool hasMore;
}

class _ProfileConnectionsPageState extends State<ProfileConnectionsPage> {
  static const int _pageSize = 30;
  final _entries = <_ConnectionEntry>[];
  final _seen = <String>{};
  String? _cursor;
  final _cache = ProfileCacheService.instance;
  String get _pageKey => 'page:${widget.ownerId}:${widget.kind.name}';
  bool _loading = false, _hasMore = true, _error = false;
  bool _retryReset = false;
  int _generation = 0;
  final String? _viewer = FirebaseAuth.instance.currentUser?.uid;
  bool _sessionEnded = false;
  StreamSubscription<User?>? _authSub;

  bool get _allowed => !_sessionEnded && _viewer == FirebaseAuth.instance.currentUser?.uid &&
      _canReadConnections(widget.ownerId, widget.kind);

  @override
  void initState() {
    super.initState();
    _authSub = FirebaseAuth.instance.authStateChanges().listen((user) {
      if (!mounted || user?.uid == _viewer) return;
      setState(() { _sessionEnded = true; _generation++; _entries.clear(); _seen.clear(); _cursor = null;
        _loading = false; _hasMore = false; });
    });
    _cache.changes.addListener(_onCacheChanged);
    final cached = _allowed ? _cache.read<_ConnectionPage>(_pageKey) : null;
    if (cached != null) {
      _entries.addAll(cached.entries);
      _seen.addAll(cached.entries.map((e) => e.id));
      _cursor = cached.cursor;
      _hasMore = cached.hasMore;
    } else {
      unawaited(_load());
    }
  }

  @override
  void dispose() {
    _cache.changes.removeListener(_onCacheChanged);
    _authSub?.cancel(); super.dispose();
  }

  void _onCacheChanged() {
    if (_allowed && _cache.changes.value.contains(_pageKey)) {
      unawaited(_load(reset: true));
    }
  }

  Future<_ConnectionEntry?> _readProfile(String id, {bool force = false}) =>
      _cache.load<_ConnectionEntry?>('person:$id', ProfileCacheService.profileTtl, () async {
    // Read only the existing user document; expose only public name and avatar.
    final doc = await FirebaseFirestore.instance.collection('users').doc(id).get(const GetOptions(source: Source.server));
    if (!doc.exists) return null;
    final data = doc.data() ?? <String, dynamic>{};
    final nickname = (data['nickname'] ?? '').toString().trim();
    final displayName = (data['displayName'] ?? '').toString().trim();
    final avatar = (data['avatarPath'] ?? '').toString().trim();
    return _ConnectionEntry(id, nickname.isNotEmpty ? nickname : displayName,
      avatar.isNotEmpty ? avatar : (data['photoURL'] ?? '').toString().trim());
  }, force: force);

  Future<void> _load({bool reset = false, bool force = false}) async {
    if (!mounted || !_allowed || (!reset && (_loading || !_hasMore))) return;
    final generation = ++_generation;
    final cursor = reset ? null : _cursor;
    final owner = widget.ownerId;
    final kind = widget.kind;
    setState(() { _loading = true; _error = false; _retryReset = cursor == null; });
    try {
      Future<_ConnectionPage> fetch() async {
        Query<Map<String, dynamic>> query = _connections(owner, kind)
            .orderBy(FieldPath.documentId).limit(_pageSize);
        if (cursor != null) query = query.startAfter([cursor]);
        final page = await query.get(const GetOptions(source: Source.server));
        if (_viewer != FirebaseAuth.instance.currentUser?.uid) throw StateError('stale viewer');
        final resolved = <_ConnectionEntry>[];
        for (var i = 0; i < page.docs.length; i += 6) {
          if (_viewer != FirebaseAuth.instance.currentUser?.uid) throw StateError('stale viewer');
          final batch = await Future.wait(page.docs.skip(i).take(6)
              .map((doc) => _readProfile(doc.id, force: force)));
          resolved.addAll(batch.whereType<_ConnectionEntry>());
        }
        return _ConnectionPage(resolved, page.docs.isEmpty ? null : page.docs.last.id,
            page.docs.length == _pageSize);
      }
      final page = cursor == null
          ? await _cache.load<_ConnectionPage>(_pageKey, ProfileCacheService.connectionsTtl, fetch, force: force)
          : await fetch();
      if (!mounted || generation != _generation || !_allowed) return;
      setState(() {
        if (cursor == null) { _entries.clear(); _seen.clear(); }
        for (final entry in page.entries) {
          if (_seen.add(entry.id)) _entries.add(entry);
        }
        _cursor = page.cursor ?? cursor;
        _hasMore = page.hasMore;
      });
    } catch (e) {
      debugPrint('[PROFILE_CONNECTIONS] load failed: $e');
      if (mounted && generation == _generation && _allowed) {
        setState(() {
          _error = true;
          if (e is FirebaseException && (e.code == 'permission-denied' || e.code == 'unauthenticated')) {
            _cache.invalidate(_pageKey);
            _entries.clear(); _seen.clear(); _cursor = null; _hasMore = true;
          }
        });
      }
    } finally {
      if (mounted && generation == _generation) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final label = _connectionLabel(context, widget.kind);
    return Scaffold(
      appBar: AppBar(title: Text(label, style: GoogleFonts.notoSerifTc(
        fontWeight: FontWeight.w600, color: theme.colorScheme.onSurface))),
      body: !_allowed ? Center(child: Text(l10n.profilePageTryAgainLater)) :
        RefreshIndicator(
          onRefresh: () async {
            await _load(reset: true, force: true);
            if (!mounted || !_allowed) return;
            _cache.refreshCount(widget.ownerId, widget.kind.name);
          },
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
            children: [
              for (final entry in _entries)
                ListTile(
                  key: ValueKey(entry.id),
                  leading: CircleAvatar(
                    backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.10),
                    foregroundImage: entry.avatar.isEmpty ? null : getAvatarImageProvider(entry.avatar),
                    child: Icon(Icons.person_outline_rounded, color: theme.colorScheme.onSurfaceVariant),
                  ),
                  title: Text(entry.nickname.isEmpty ? l10n.chat_mysterious_player : entry.nickname,
                    maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.notoSerifTc(color: theme.colorScheme.onSurface)),
                  trailing: Icon(Icons.chevron_right_rounded, color: theme.colorScheme.onSurfaceVariant),
                  onTap: () {
                    if (!_allowed) return;
                    widget.onOpenProfile(context, entry.id, entry.nickname);
                  },
                ),
              if (_loading) const Padding(padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()))
              else if (_error) Padding(padding: const EdgeInsets.all(24),
                child: Column(children: [
                  Text(l10n.profilePageTryAgainLater, textAlign: TextAlign.center),
                  IconButton(icon: const Icon(Icons.refresh_rounded),
                    onPressed: () => _load(reset: _retryReset, force: true)),
                ]))
              else if (_hasMore) Center(child: OutlinedButton.icon(
                onPressed: () => _load(), icon: const Icon(Icons.expand_more_rounded),
                label: Text(MaterialLocalizations.of(context).moreButtonTooltip))),
              if (!_loading && !_error && !_hasMore && _entries.isEmpty)
                Padding(padding: const EdgeInsets.all(36), child: Center(child: Text('0 · $label',
                  style: TextStyle(color: theme.colorScheme.onSurfaceVariant)))),
            ],
          ),
        ),
    );
  }
}
