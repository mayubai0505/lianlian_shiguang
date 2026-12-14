import '../widgets/web_catalog_image.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'dart:math';
import 'character_model.dart';
import 'character_profile_page.dart';
import 'world_discovery_page.dart';
import 'public_worlds_page.dart';
import 'search_character_page.dart';
import 'saved_works_page.dart';
import '../services/tutorial_seen_sync.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:flutter/rendering.dart' show RenderObject, RenderBox, RenderIndexedStack, RenderOffstage;
import 'package:cloud_functions/cloud_functions.dart';
import '../services/app_constants.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/foundation.dart' show kIsWeb, setEquals;

import 'dart:async';

// =========================================================
// 🖼️ 邂逅頁圖片共用快取
// 同一個 URL + 解碼寬度會重用同一個 ImageProvider。
// 從角色頁返回、切分類、Swiper rebuild 時，都盡量沿用已載入圖片。
// =========================================================
// ImageProvider 本身已有穩定的 equality；使用 Flutter 有界 ImageCache，
// 不另建永久保存所有 URL 的 Map。圖片僅由可見卡片及 viewport 預取。
Widget _buildEncounterCachedImage(
  BuildContext context, {
  required String imageUrl,
  required BoxFit fit,
  required AlignmentGeometry alignment,
  required int cacheWidth,
  Widget? placeholder,
  Widget? errorWidget,
}) {
  return _EncounterImage(
    key: ValueKey('$cacheWidth::${imageUrl.trim()}'),
    imageUrl: imageUrl.trim(), fit: fit, alignment: alignment,
    cacheWidth: cacheWidth, placeholder: placeholder, errorWidget: errorWidget,
  );
}

class _EncounterImage extends StatefulWidget {
  const _EncounterImage({super.key, required this.imageUrl, required this.fit,
    required this.alignment, required this.cacheWidth, this.placeholder,
    this.errorWidget});
  final String imageUrl;
  final BoxFit fit;
  final AlignmentGeometry alignment;
  final int cacheWidth;
  final Widget? placeholder, errorWidget;
  @override
  State<_EncounterImage> createState() => _EncounterImageState();
}

class _EncounterImageState extends State<_EncounterImage> {
  // Only mounted image states are registered; no offscreen image tree is kept alive.
  static final Set<_EncounterImageState> _mountedImages = {};
  static final Map<String, String> _resolvedStorageUrls = {};
  Future<String>? _storageUrl;
  String? _cachedStorageUrl;
  String? _storageCacheKey;
  ImageProvider? _paintedProvider;
  bool _hasFrame = false;
  ImageProvider? _retentionScheduledFor;

  // Once a real frame is painted, retain its decoded stream in the page's
  // bounded recent-image cache. Do not keep the offscreen card widgets alive.
  void _rememberPaintedFrame(ImageProvider provider) {
    if (_retentionScheduledFor == provider) return;
    _retentionScheduledFor = provider;
    final uid = kIsWeb ? FirebaseAuth.instance.currentUser?.uid : null;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_hasFrame || _paintedProvider != provider ||
          (kIsWeb && FirebaseAuth.instance.currentUser?.uid != uid)) return;
      if (kIsWeb) {
        WebCatalogImageCache.retain(provider, createLocalImageConfiguration(context));
      } else {
        final owner = context.findAncestorStateOfType<_LatestTabState>();
        owner?._rememberDecodedImage(provider, createLocalImageConfiguration(context));
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _mountedImages.add(this);
    if (widget.imageUrl.startsWith('gs://')) {
      final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
      _storageCacheKey = '$uid::${widget.imageUrl}';
      _cachedStorageUrl = _resolvedStorageUrls[_storageCacheKey];
      if (_cachedStorageUrl == null) _storageUrl = _resolveStorageUrl();
    }
  }

  @override
  void dispose() {
    _mountedImages.remove(this);
    super.dispose();
  }

  Future<String> _resolveStorageUrl() async {
    final ref = FirebaseStorage.instance.refFromURL(widget.imageUrl);
    String url;
    try {
      url = await ref.getDownloadURL();
    } catch (_) {
      await Future<void>.delayed(const Duration(milliseconds: 500));
      if (!mounted) return '';
      url = await ref.getDownloadURL();
    }
    final key = _storageCacheKey;
    if (key != null && url.isNotEmpty) {
      _resolvedStorageUrls.remove(key);
      _resolvedStorageUrls[key] = url;
      while (_resolvedStorageUrls.length > 128) {
        _resolvedStorageUrls.remove(_resolvedStorageUrls.keys.first);
      }
    }
    return url;
  }

  // Hold only already-decoded, visible images while another route is open.
  // The listener retains the live ImageStream, not an unbounded list of bitmaps.
  VoidCallback? _retainVisibleImage(Rect viewport) {
    final provider = _paintedProvider;
    if (!mounted || !_hasFrame || provider == null) return null;
    final render = context.findRenderObject();
    if (render is! RenderBox || !render.attached || !render.hasSize) return null;
    final rect = render.localToGlobal(Offset.zero) & render.size;
    if (!rect.overlaps(viewport)) return null;
    final stream = provider.resolve(createLocalImageConfiguration(context));
    final listener = ImageStreamListener((info, _) => info.dispose(),
        onError: (Object error, StackTrace? stack) {});
    stream.addListener(listener);
    return () => stream.removeListener(listener);
  }

  Widget _image(String url, Widget fallback) {
    if (url.isEmpty) return fallback;
    if (url.startsWith('assets/')) {
      return Image.asset(url, fit: widget.fit, alignment: widget.alignment,
        errorBuilder: (_, __, ___) => fallback);
    }
    final uri = Uri.tryParse(url);
    if (uri == null || (uri.scheme != 'https' && uri.scheme != 'http')) {
      return fallback;
    }
    final ImageProvider provider;
    if (kIsWeb) {
      provider = WebCatalogImageCache.provider(url);
    } else {
      provider = ResizeImage(
        CachedNetworkImageProvider(url),
        width: widget.cacheWidth,
      );
    }
    if (_paintedProvider != provider) {
      _paintedProvider = provider;
      _hasFrame = false;
      _retentionScheduledFor = null;
    }
    return Image(
      image: provider, fit: widget.fit, alignment: widget.alignment,
      filterQuality: FilterQuality.low, gaplessPlayback: true,
      frameBuilder: (_, child, frame, sync) {
        if (sync || frame != null) {
          _hasFrame = true;
          _rememberPaintedFrame(provider);
          return child;
        }
        return widget.placeholder ?? (kIsWeb
            ? ColoredBox(color: Theme.of(context).colorScheme.surfaceContainerHighest)
            : fallback);
      },
      errorBuilder: (_, error, __) {
        _hasFrame = false;
        _retentionScheduledFor = null;
        if (_storageCacheKey != null) _resolvedStorageUrls.remove(_storageCacheKey);
        debugPrint('⚠️ [ENCOUNTER_IMAGE] ${error.runtimeType}');
        return fallback;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final fallback = widget.errorWidget ?? Image.asset(
      'assets/images/blank_avatar.webp', fit: widget.fit, alignment: widget.alignment);
    if (_cachedStorageUrl != null) return _image(_cachedStorageUrl!, fallback);
    if (_storageUrl == null) return _image(widget.imageUrl, fallback);
    return FutureBuilder<String>(future: _storageUrl, builder: (_, snapshot) {
      if (snapshot.hasError) return fallback;
      if (!snapshot.hasData) return widget.placeholder ?? (kIsWeb
          ? ColoredBox(color: Theme.of(context).colorScheme.surfaceContainerHighest)
          : fallback);
      return _image(snapshot.data!, fallback);
    });
  }
}

/// 世界遊玩次數：僅顯示後端確實提供的數值，不自行推估。
String _worldPlayCountLabel(Object? raw) {
  if (raw is! num) return '0';
  final n = raw.toInt();
  if (n < 0) return '0';
  if (n < 1000) return '$n';
  if (n < 1000000) {
    final v = n / 1000;
    return '${v >= 100 ? v.toStringAsFixed(0) : v.toStringAsFixed(1)}K';
  }
  final v = n / 1000000;
  return '${v >= 100 ? v.toStringAsFixed(0) : v.toStringAsFixed(1)}M';
}

Widget _worldPlayBadge(Object? playCount) {
  return Positioned(
    top: 10,
    right: 10,
    child: IgnorePointer(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.65),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.chat_bubble_outline_rounded, color: Colors.white, size: 13),
            const SizedBox(width: 5),
            Text(_worldPlayCountLabel(playCount),
                style: const TextStyle(color: Colors.white, fontSize: 12,
                    fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    ),
  );
}

class _DiscoveryWorld {
  const _DiscoveryWorld(this.id, this.data);
  final String id;
  final Map<String, dynamic> data;
  String get name => (data['name'] ?? '').toString();
  String get createdBy => (data['createdBy'] ?? '').toString();
  String get cover => (data['coverImage'] ?? '').toString();
  String get shortPitch => (data['shortPitch'] ?? '').toString().trim();
  List<String> get tags => (data['tags'] is List)
      ? (data['tags'] as List).map((v) => v.toString()).toList()
      : <String>[];
}

class _DiscoveryCategory {
  const _DiscoveryCategory(this.id, this.label, {this.isEvent = false,
    this.characterIds = const [], this.worldIds = const [], this.scope = 'both',
    this.order = 100});
  final String id, label, scope;
  final bool isEvent;
  final List<String> characterIds, worldIds;
  final int order;
}

// 邂逅頁面
class SelectChatPage extends StatefulWidget {
  const SelectChatPage({super.key, this.isActive = true});
  final bool isActive;

  @override
  SelectChatPageState createState() => SelectChatPageState();
}

class SelectChatPageState extends State<SelectChatPage> {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String APP_ID = AppConfig.appId;
  String? _userId;
  List<Character>? _characters;
  Future<void>? _refreshInFlight;
  DateTime? _lastRefreshAttempt;
  bool _loadFailed = false;
  int _accountGeneration = 0;
  int _refreshRevision = 0;
  int _shuffleRevision = 0;
  static const _refreshInterval = Duration(minutes: 2);
  String? _lastFirstCharacterId;
  Set<String> _blockedCharacterIds = {};
  Set<String> _blockedCreatorIds = {};
  StreamSubscription<User?>? _authStateSub;
  static const String _savedWorksGuideId = 'seen_encounter_saved_works_v1';
  final GlobalKey _savedWorksGuideKey = GlobalKey();
  final Set<String> _savedWorksGuideSeenUsers = <String>{};
  bool _savedWorksGuideChecking = false;

  String _savedWorksGuideText(BuildContext context) {
    final locale = Localizations.localeOf(context);
    if (locale.languageCode == 'zh') {
      return locale.scriptCode == 'Hans' ||
              locale.countryCode == 'CN' || locale.countryCode == 'SG'
          ? '在这里找到你收藏与喜爱的角色及开放世界！'
          : '在這裡找到你收藏與喜愛的角色及開放世界！';
    }
    const texts = <String, String>{
      'en': 'Find your bookmarked and liked characters and open worlds here!',
      'ar': 'هنا تجد الشخصيات والعوالم المفتوحة التي حفظتها وأعجبتك!',
      'de': 'Hier findest du deine gespeicherten und gelikten Charaktere und offenen Welten!',
      'es': '¡Aquí encontrarás los personajes y mundos abiertos que guardaste y te gustaron!',
      'fr': 'Retrouve ici les personnages et mondes ouverts que tu as enregistrés et aimés !',
      'id': 'Temukan karakter dan dunia terbuka yang kamu simpan dan sukai di sini!',
      'it': 'Qui trovi i personaggi e i mondi aperti che hai salvato e apprezzato!',
      'ja': 'ブックマークやいいねをしたキャラクターとオープンワールドはここから見つけられます！',
      'ko': '저장하거나 좋아요를 누른 캐릭터와 오픈 월드를 여기에서 찾을 수 있어요!',
      'pt': 'Encontre aqui os personagens e mundos abertos que você salvou e curtiu!',
      'ru': 'Здесь вы найдёте сохранённых и понравившихся персонажей и открытые миры!',
      'th': 'ค้นหาตัวละครและโลกเปิดที่คุณบันทึกและกดถูกใจได้ที่นี่!',
      'vi': 'Tìm các nhân vật và thế giới mở bạn đã lưu và yêu thích tại đây!',
      'tr': 'Kaydettiğin ve beğendiğin karakterleri ve açık dünyaları burada bulabilirsin!',
      'ms': 'Cari watak dan dunia terbuka yang anda simpan dan sukai di sini!',
    };
    return texts[locale.languageCode] ?? texts['en']!;
  }

  bool _savedWorksGuideIsVisible() {
    if (!mounted || ModalRoute.of(context)?.isCurrent == false) return false;
    RenderObject? node = _savedWorksGuideKey.currentContext?.findRenderObject();
    if (node == null || !node.attached) return false;
    // The main navigation may keep inactive tabs in an IndexedStack.
    // Never consume the guide while its target is not being displayed.
    while (node != null) {
      if (node is RenderOffstage && node.offstage) return false;
      final parent = node.parent;
      if (parent is RenderIndexedStack) {
        RenderBox? active = parent.firstChild;
        for (var i = 0; i < (parent.index ?? 0) && active != null; i++) {
          active = parent.childAfter(active);
        }
        if (parent.index == null || !identical(active, node)) return false;
      }
      node = parent;
    }
    return true;
  }

  Future<void> _maybeShowSavedWorksGuide(BuildContext showcaseContext) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || _savedWorksGuideChecking ||
        _savedWorksGuideSeenUsers.contains(uid) || !_savedWorksGuideIsVisible()) return;
    _savedWorksGuideChecking = true;
    try {
      final seen = await TutorialSeenSync.hasSeen(_savedWorksGuideId);
      if (!mounted || !showcaseContext.mounted ||
          FirebaseAuth.instance.currentUser?.uid != uid) return;
      if (seen) {
        _savedWorksGuideSeenUsers.add(uid);
        return;
      }
      if (!_savedWorksGuideIsVisible()) return;
      ShowCaseWidget.of(showcaseContext).startShowCase([_savedWorksGuideKey]);
      // Record only after the visible target has been started successfully.
      _savedWorksGuideSeenUsers.add(uid);
      await TutorialSeenSync.markSeen(_savedWorksGuideId);
    } catch (e) {
      debugPrint('邂逅收藏導覽：$e');
    } finally {
      _savedWorksGuideChecking = false;
    }
  }


  @override
  void initState() {
    super.initState();
    _userId = FirebaseAuth.instance.currentUser?.uid;
    unawaited(_refreshCharacters(shuffle: true));
    _authStateSub = FirebaseAuth.instance.authStateChanges().listen((user) {
      if (!mounted || user?.uid == _userId) return;
      setState(() {
        _accountGeneration++;
        _userId = user?.uid;
        _characters = null;
        _blockedCharacterIds = {};
        _blockedCreatorIds = {};
        _lastFirstCharacterId = null;
        _lastRefreshAttempt = null;
        _loadFailed = false;
        _refreshInFlight = null;
        _refreshRevision = 0;
        _shuffleRevision = 0;
      });
      unawaited(_refreshCharacters(shuffle: true));
    });
  }

  // Before IndexedStack/TickerMode changes, hold the decoded visible images.
  void retainVisibleImagesForTabSwitch() {
    if (!mounted) return;
    for (final image in _EncounterImageState._mountedImages.toList()) {
      if (!image.mounted || image.context.findAncestorStateOfType<SelectChatPageState>() != this) continue;
      final owner = image.context.findAncestorStateOfType<_LatestTabState>();
      if (owner != null) { owner._retainTabViewport(); break; }
    }
  }

  // 切回邂逅只做有節流的背景更新；再次點選仍保留原本換一批功能。
  void onTabVisible() {
    if (!mounted || _refreshInFlight != null) return;
    final last = _lastRefreshAttempt;
    if (last != null && DateTime.now().difference(last) < _refreshInterval) return;
    unawaited(_refreshCharacters(shuffle: false));
  }

  void refreshEncounters() {
    if (!mounted || _refreshInFlight != null) return;
    unawaited(_refreshCharacters(shuffle: true));
  }

  Future<void> _refreshAllData() async {
    // 封鎖後即使背景讀取仍在進行，也要再讀一次最新封鎖資料。
    final generation = _accountGeneration;
    final pending = _refreshInFlight;
    if (pending != null) await pending;
    if (!mounted || generation != _accountGeneration) return;
    await _refreshCharacters(shuffle: true);
  }

  Future<void> _refreshCharacters({required bool shuffle}) async {
    final pending = _refreshInFlight;
    if (pending != null) return pending;
    final generation = _accountGeneration;
    final uid = _userId;
    _lastRefreshAttempt = DateTime.now();
    final task = _fetchCharacters(uid, generation, shuffle: shuffle);
    _refreshInFlight = task;
    try {
      await task;
    } finally {
      if (identical(_refreshInFlight, task)) _refreshInFlight = null;
    }
  }

  Future<void> _fetchCharacters(String? uid, int generation,
      {required bool shuffle}) async {
    final watch = Stopwatch()..start();
    bool isCurrent() => mounted && generation == _accountGeneration &&
        uid == FirebaseAuth.instance.currentUser?.uid;
    try {
      // 三個查詢平行執行，但封鎖資料完成以前不提交角色清單。
      Future<Set<String>> blocked(String name) async {
        if (uid == null) return <String>{};
        final result = await _db.collection('users').doc(uid).collection(name).get();
        return result.docs.map((doc) => doc.id).toSet();
      }
      final results = await Future.wait<Object>([
        _db.collection('artifacts').doc(AppConfig.appId)
            .collection('public_characters').where('isPublic', isEqualTo: true)
            .where('status', isEqualTo: 'published').get(),
        blocked('blockedCharacters'),
        blocked('blockedCreators'),
      ]);
      if (!isCurrent()) return;
      final snapshot = results[0] as QuerySnapshot<Map<String, dynamic>>;
      final blockedCharacters = results[1] as Set<String>;
      final blockedCreators = results[2] as Set<String>;
      final characters = snapshot.docs.map(Character.fromFirestoreLite)
          .where((c) => !blockedCharacters.contains(c.id) &&
              !blockedCreators.contains(c.createdBy)).toList();
      if (shuffle || _characters == null) {
        characters.shuffle();
        if (characters.length > 1 && characters.first.id == _lastFirstCharacterId) {
          final first = characters.removeAt(0);
          characters.add(first);
        }
      } else {
        final byId = {for (final c in characters) c.id: c};
        final ordered = <Character>[
          for (final old in _characters!)
            if (byId.containsKey(old.id)) byId.remove(old.id)!,
          ...byId.values,
        ];
        characters..clear()..addAll(ordered);
      }
      setState(() {
        _characters = characters;
        _blockedCharacterIds = blockedCharacters;
        _blockedCreatorIds = blockedCreators;
        _lastFirstCharacterId = characters.isEmpty ? null : characters.first.id;
        _loadFailed = false;
        _refreshRevision++;
        if (shuffle) _shuffleRevision++;
      });
      debugPrint('⚡ 邂逅資料完成：${watch.elapsedMilliseconds} ms，角色數：${characters.length}');
    } catch (e) {
      debugPrint('❌ 邂逅資料更新失敗：$e');
      if (isCurrent()) setState(() => _loadFailed = true);
      // 有舊資料時保留畫面，不因短暫網路失敗清空所有角色。
    }
  }

  void _navigateToSearch() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SearchCharacterPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return ShowCaseWidget(
      builder: (showcaseContext) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && showcaseContext.mounted) {
            unawaited(_maybeShowSavedWorksGuide(showcaseContext));
          }
        });
        return Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            automaticallyImplyLeading: false,
            title: Text(
              l10n.title_meet_him,
              style: GoogleFonts.notoSerifTc(
                color: theme.colorScheme.onSurface,
                fontSize: 19,
                fontWeight: FontWeight.w600,
              ),
            ),
            actions: [
              Showcase(
                key: _savedWorksGuideKey,
                description: _savedWorksGuideText(context),
                child: IconButton(
                  tooltip: SavedWorksPage.title(context),
                  // 保留原書籤圖案，補足深色主題對比及可見尺寸。
                  iconSize: 40,
                  padding: const EdgeInsets.all(4),
                  icon: Image.asset(
                    'assets/images/chat/chat_pin_bookmark.webp',
                    width: 40,
                    height: 40,
                    fit: BoxFit.contain,
                    color: theme.brightness == Brightness.dark
                        ? Colors.white
                        : theme.colorScheme.onSurface,
                    colorBlendMode: BlendMode.srcIn,
                  ),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SavedWorksPage()),
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.search_rounded),
                onPressed: _navigateToSearch,
              ),
            ],
          ),
          body: _characters == null
              ? Center(child: _loadFailed
                  ? TextButton(onPressed: refreshEncounters,
                      child: Text(l10n.encounter_load_failed))
                  : const CircularProgressIndicator())
              : _DiscoveryHallView(
                  key: ValueKey(_accountGeneration),
                  allCharacters: _characters!,
                  blockedCharacterIds: _blockedCharacterIds,
                  blockedCreatorIds: _blockedCreatorIds,
                  revision: _refreshRevision,
                  shuffleRevision: _shuffleRevision,
                  isActive: widget.isActive,
                  onRefresh: _refreshAllData,
                ),
        );
      },
    );
  }


  @override
  void dispose() {
    _authStateSub?.cancel();
    super.dispose();
  }

}

Widget buildCachedCharacterAvatar(
    BuildContext context,
    Character character, {
      double radius = 30,
    }) {
  final String avatarUrl =
  (character.avatarPath ?? '').trim();

  final String imageUrl =
  avatarUrl.isNotEmpty
      ? avatarUrl
      : character.galleryPaths.isNotEmpty
      ? character.galleryPaths.first.trim()
      : '';

  if (imageUrl.isEmpty) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: Theme.of(context)
          .colorScheme
          .secondaryContainer,
      child: const Icon(Icons.person),
    );
  }

  return SizedBox.square(
    dimension: radius * 2,
    child: ClipOval(child: _buildEncounterCachedImage(context,
      imageUrl: imageUrl, fit: BoxFit.cover, alignment: Alignment.center,
      cacheWidth: (radius * 2 * MediaQuery.devicePixelRatioOf(context)).ceil().clamp(96, 320).toInt(),
    )),
  );
}

// ==========================================
// 🏛️ 探索大廳：單頁式探索首頁
// ==========================================
class _DiscoveryHallView extends StatelessWidget {
  final int revision;
  final int shuffleRevision;
  final bool isActive;
  final List<Character> allCharacters;
  final Future<void> Function() onRefresh;
  // ⭐ 新增
  final Set<String> blockedCharacterIds;
  final Set<String> blockedCreatorIds;

  const _DiscoveryHallView({
    super.key,
    required this.revision,
    required this.shuffleRevision,
    required this.isActive,
    required this.allCharacters,
    required this.onRefresh,
    // ⭐ 新增
    required this.blockedCharacterIds,
    required this.blockedCreatorIds,
  });

  @override
  Widget build(BuildContext context) {
    return _LatestTab(
      revision: revision,
      shuffleRevision: shuffleRevision,
      isActive: isActive,
      allCharacters: allCharacters,
      blockedCharacterIds: blockedCharacterIds,
      blockedCreatorIds: blockedCreatorIds,
      onRefresh: onRefresh,
    );
  }
}

// 🌟 分頁一：最新推薦 (保持完美比例 + 呈現時尚的高低交錯感)
class _LatestTab extends StatefulWidget {
  final int revision;
  final int shuffleRevision;
  final bool isActive;
  final List<Character> allCharacters;
  final Future<void> Function() onRefresh;
  // ⭐ 新增
  final Set<String> blockedCharacterIds;
  final Set<String> blockedCreatorIds;


  const _LatestTab({
    required this.revision,
    required this.shuffleRevision,
    required this.isActive,
    required this.allCharacters,
    required this.onRefresh,
    // ⭐ 新增
    required this.blockedCharacterIds,
    required this.blockedCreatorIds,

  });

  @override
  State<_LatestTab> createState() =>
      _LatestTabState();
}

// A retained listener keeps the decoded image available via Flutter's live
// ImageCache even if its ordinary LRU entry is evicted during fast scrolling.
class _EncounterDecodedPin {
  _EncounterDecodedPin(this.stream);
  final ImageStream stream;
  late final ImageStreamListener listener;
  int bytes = 0;
  void release() => stream.removeListener(listener);
}

class _LatestTabState extends State<_LatestTab> with WidgetsBindingObserver {
  final ScrollController _verticalController = ScrollController(keepScrollOffset: false);
  final ScrollController _categoryController = ScrollController(keepScrollOffset: false);
  bool _bannerNearTop = true;
  bool _routeCovered = false;
  final List<VoidCallback> _imagePins = [];
  final List<VoidCallback> _tabImagePins = [];

  void _releaseTabViewport() {
    for (final release in _tabImagePins) { release(); }
    _tabImagePins.clear();
  }

  void _retainTabViewport() {
    _releaseTabViewport();
    final viewport = Offset.zero & MediaQuery.sizeOf(context);
    for (final image in _EncounterImageState._mountedImages.toList()) {
      if (_tabImagePins.length >= 10) break;
      if (!image.mounted || image.context.findAncestorStateOfType<_LatestTabState>() != this) continue;
      final release = image._retainVisibleImage(viewport);
      if (release != null) _tabImagePins.add(release);
    }
  }

  // Page-scoped LRU, so switching accounts / destroying this page releases
  // all retained images. Bound by actual decoded RGBA bytes and entry count.
  static const int _decodedBudget = 48 * 1024 * 1024;
  static const int _decodedEntryLimit = 48;
  final Map<ImageProvider, _EncounterDecodedPin> _decodedPins = {};
  int _decodedBytes = 0;

  void _dropDecodedPin(ImageProvider provider) {
    final pin = _decodedPins.remove(provider);
    if (pin == null) return;
    _decodedBytes -= pin.bytes;
    pin.release();
  }

  void _trimDecodedPins() {
    while (_decodedPins.isNotEmpty &&
        (_decodedBytes > _decodedBudget ||
            _decodedPins.length > _decodedEntryLimit)) {
      _dropDecodedPin(_decodedPins.keys.first);
    }
  }

  void _clearDecodedPins() {
    for (final provider in _decodedPins.keys.toList()) {
      _dropDecodedPin(provider);
    }
  }

  void _rememberDecodedImage(ImageProvider provider, ImageConfiguration config) {
    if (!mounted) return;
    final old = _decodedPins.remove(provider);
    if (old != null) {
      _decodedPins[provider] = old; // LRU: recently viewed goes last.
      return;
    }
    final pin = _EncounterDecodedPin(provider.resolve(config));
    pin.listener = ImageStreamListener((info, _) {
      try {
        if (!identical(_decodedPins[provider], pin)) return;
        final bytes = info.image.width * info.image.height * 4;
        _decodedBytes += bytes - pin.bytes;
        pin.bytes = bytes;
        _trimDecodedPins();
      } finally {
        info.dispose();
      }
    }, onError: (Object error, StackTrace? stack) {
      if (identical(_decodedPins[provider], pin)) _dropDecodedPin(provider);
    });
    _decodedPins[provider] = pin;
    pin.stream.addListener(pin.listener);
    _trimDecodedPins();
  }

  @override
  void didHaveMemoryPressure() {
    // Let the OS / Flutter recover memory immediately on low-memory devices.
    _releaseImagePins();
    _releaseTabViewport();
    _clearDecodedPins();
  }

  void _onVerticalScroll() {
    if (!_verticalController.hasClients || !mounted) return;
    final nearTop = _verticalController.offset < 340;
    if (nearTop != _bannerNearTop) setState(() => _bannerNearTop = nearTop);
  }

  void _releaseImagePins() {
    for (final release in _imagePins) { release(); }
    _imagePins.clear();
  }

  Future<T?> _pushKeepingEncounterImages<T>(MaterialPageRoute<T> route) async {
    if (!mounted || _routeCovered) return null;
    _releaseImagePins();
    final viewport = Offset.zero & MediaQuery.sizeOf(context);
    for (final image in _EncounterImageState._mountedImages.toList()) {
      if (_imagePins.length >= 10) break;
      if (!image.mounted || image.context.findAncestorStateOfType<_LatestTabState>() != this) continue;
      final release = image._retainVisibleImage(viewport);
      if (release != null) _imagePins.add(release);
    }
    setState(() => _routeCovered = true);
    try {
      final result = await Navigator.of(context).push<T>(route);
      // A popped route completes its reverse animation after the push future.
      await route.completed;
      return result;
    } finally {
      _releaseImagePins();
      if (mounted) setState(() => _routeCovered = false);
    }
  }

  int _mobileCardDecodeWidth(BuildContext context) {
    final logicalWidth = (MediaQuery.sizeOf(context).width - 44) / 2;
    final pixels = logicalWidth * MediaQuery.devicePixelRatioOf(context);
    // Stable size buckets prevent tiny layout changes from creating new cache keys.
    if (pixels <= 360) return 360;
    if (pixels <= 480) return 480;
    return 600;
  }

  String _selectedCategory = '全部';
  List<_DiscoveryWorld> _worlds = [];
  List<_DiscoveryCategory> _dynamicCategories = [];
  bool _worldsLoading = true;
  int _catalogGeneration = 0;

  // 世界與分類是兩個獨立的讀取來源：其中一個沒有權限，不應清掉另一個的結果。
  // 此處不變更 Firestore Rules，也不嘗試繞過權限。
  Future<void> _loadWorldsAndCategories() async {
    final generation = ++_catalogGeneration;
    final root = FirebaseFirestore.instance.collection('artifacts')
        .doc(AppConfig.appId);

    // 獨立查詢，分類被拒絕時公開世界仍能正常顯示。
    Future<List<_DiscoveryWorld>?> loadWorlds() async {
      // 公開目錄由可信任後端投影，只提供展示必要欄位；
      // 不直接列舉含內部 NPC / 完整劇情設定的 worlds 集合。
      try {
        final callable = FirebaseFunctions.instanceFor(region: 'asia-east1')
            .httpsCallable('worldPublicCatalog',
            options: HttpsCallableOptions(timeout: const Duration(seconds: 30)));
        final response = await callable.call(<String, dynamic>{});
        final payload = response.data;
        final rawWorlds = payload is Map ? payload['worlds'] : null;
        if (rawWorlds is! List) return null;

        final worlds = <_DiscoveryWorld>[];
        for (final item in rawWorlds) {
          if (item is! Map) continue;
          final data = Map<String, dynamic>.from(item);
          final worldId = (data['id'] ?? '').toString();
          if (worldId.isEmpty) continue;
          final creatorId = (data['creatorId'] ?? '').toString();
          worlds.add(_DiscoveryWorld(worldId, {
            ...data,
            'createdBy': creatorId,
          }));
        }
        worlds.shuffle();
        return worlds;
      } on FirebaseFunctionsException catch (e) {
        debugPrint('⚠️ 公開世界目錄 API 讀取失敗：${e.code} / ${e.message}');
        return null;
      } catch (e) {
        debugPrint('⚠️ 公開世界目錄 API 讀取失敗：$e');
        return null;
      }
    }

    Future<List<_DiscoveryCategory>?> loadCategories() async {
      try {
        final snapshot = await root.collection('discovery_categories').get();
        final now = DateTime.now();
        final cats = <_DiscoveryCategory>[];
        for (final doc in snapshot.docs) {
          final d = doc.data();
          if (d['enabled'] != true) continue;
          final begin = d['startAt'];
          final end = d['endAt'];
          if (begin is Timestamp && now.isBefore(begin.toDate())) continue;
          if (end is Timestamp && !now.isBefore(end.toDate())) continue;
          final label = (d['label'] ?? '').toString().trim();
          if (label.isEmpty || doc.id == '全部' ||
              doc.id == '開放世界' || label == '開放世界') continue;
          cats.add(_DiscoveryCategory(doc.id, label,
            isEvent: d['type'] == 'event',
            scope: (d['scope'] ?? 'both').toString(),
            order: (d['order'] as num?)?.toInt() ?? 100,
            characterIds: (d['characterIds'] is List)
                ? (d['characterIds'] as List)
                .map((x) => x.toString()).toList() : [],
            worldIds: (d['worldIds'] is List)
                ? (d['worldIds'] as List)
                .map((x) => x.toString()).toList() : [],
          ));
        }
        return cats;
      } on FirebaseException catch (e) {
        // 舊分類已在本地提供；權限不足時繼續正常使用，不影響公開世界。
        if (e.code != 'permission-denied') {
          debugPrint('⚠️ 遠端分類讀取失敗：${e.code}，改用原有分類');
        }
        return null;
      } catch (e) {
        debugPrint('⚠️ 遠端分類讀取失敗：$e，改用原有分類');
        return null;
      }
    }

    final worldsFuture = loadWorlds();
    final categoriesFuture = loadCategories();
    final worlds = await worldsFuture;
    final categories = await categoriesFuture;
    if (!mounted || generation != _catalogGeneration) return;
    setState(() {
      if (worlds != null) {
        final byId = {for (final w in worlds) w.id: w};
        _worlds = [for (final old in _worlds)
          if (byId.containsKey(old.id)) byId.remove(old.id)!, ...byId.values];
      }
      if (categories != null) _dynamicCategories = categories;
      _worldsLoading = false;
    });
  }

  List<_DiscoveryCategory> get _availableCategories {
    final events = _dynamicCategories.where((x) => x.isEvent && x.id != '開放世界').toList()
      ..sort((a,b) => a.order.compareTo(b.order));
    final ordinary = _dynamicCategories.where((x) => !x.isEvent).toList()
      ..sort((a,b) => a.order.compareTo(b.order));
    final base = ordinary.isNotEmpty ? ordinary : _discoveryCategories
        .where((x) => x != '全部' && x != '開放世界')
        .map((x) => _DiscoveryCategory(x, x)).toList();
    return [const _DiscoveryCategory('全部','全部'), ...events,
      ...base.where((x) => x.id != '開放世界' && x.id != '全部')];
  }


  // 邂逅首頁固定使用的大分類。
  // 「其他」一定放最後；首頁為單排橫向滑動。
  static const List<String> _discoveryCategories = <String>[
    '全部',
    '霸總',
    '年上',
    '年下',
    '校園',
    '職場',
    '古風',
    '仙俠',
    '病嬌',
    '忠犬',
    '高冷',
    '青梅竹馬',
    '師徒',
    '甜寵',
    '非人',
    '其他',
  ];

  String _categoryLabel(
      String category,
      AppLocalizations l10n,
      ) {
    switch (category) {
      case '全部':
        return l10n.encounter_category_all;
      case '霸總':
        return l10n.preference_tag_ceo;
      case '年上':
        return l10n.preference_tag_older;
      case '年下':
        return l10n.preference_tag_younger;
      case '校園':
        return l10n.preference_tag_school;
      case '職場':
        return l10n.preference_tag_workplace;
      case '古風':
        return l10n.preference_tag_ancient;
      case '仙俠':
        return l10n.encounter_category_xianxia;
      case '病嬌':
        return l10n.preference_tag_yandere;
      case '忠犬':
        return l10n.preference_tag_loyal;
      case '高冷':
        return l10n.preference_tag_cold;
      case '青梅竹馬':
        return l10n.encounter_category_childhood_friend;
      case '師徒':
        return l10n.encounter_category_master_disciple;
      case '甜寵':
        return l10n.encounter_category_sweet_romance;
      case '非人':
        return l10n.preference_tag_nonhuman;
      case '其他':
        return l10n.encounter_category_other;
      default:
        return category;
    }
  }

  // 舊角色仍可能使用較細的 personalityTags，
  // 先用常見同義詞做相容；之後若角色建立頁新增 discoveryTags，
  // 可以再直接改成讀取 discoveryTags。
  static const Map<String, List<String>> _categoryKeywords =
  <String, List<String>>{
    '霸總': <String>['霸總', '霸道總裁', '總裁', '財閥', 'CEO', 'ceo'],
    '年上': <String>['年上', '成熟', '叔系'],
    '年下': <String>['年下', '弟弟', '弟系'],
    '校園': <String>['校園', '學生', '學長', '學弟', '同學', '老師'],
    '職場': <String>['職場', '上司', '老闆', '秘書', '總監', '經理', '辦公室'],
    '古風': <String>['古風', '古代', '王爺', '皇帝', '太子', '將軍', '江湖', '武俠'],
    '仙俠': <String>['仙俠', '修仙', '仙門', '宗主', '師尊', '仙尊', '魔尊'],
    '病嬌': <String>['病嬌', '偏執', '瘋批', '黑化'],
    '忠犬': <String>['忠犬', '黏人', '專一', '守護', '忠誠'],
    '高冷': <String>['高冷', '冷淡', '寡言', '禁慾', '疏離'],
    '青梅竹馬': <String>['青梅竹馬', '竹馬', '幼馴染'],
    '師徒': <String>['師徒', '師父', '師尊', '徒弟'],
    '甜寵': <String>['甜寵', '寵溺', '溫柔', '治癒', '甜'],
    '非人': <String>['非人', '吸血鬼', '狼人', '妖', '魔', '神明', '精靈', '獸人', '人魚'],
  };

  List<Character> get _visibleAllCharacters {
    return widget.allCharacters
        .where(
          (character) =>
      !widget.blockedCharacterIds.contains(character.id) &&
      !widget.blockedCreatorIds.contains(character.createdBy),
    )
        .toList();
  }
  late List<Character> _shuffledBannerCharacters;
  late List<Character> _shuffledGridCharacters;

  void _rebuildGridCharacters() {
    _shuffledGridCharacters =
    List<Character>.from(_visibleAllCharacters)..shuffle();
  }

  void _rebuildBannerCharacters() {
    final random = Random();

    final visibleCharacters =
        _visibleAllCharacters;

    final sortedCharacters =
    List<Character>.from(
      visibleCharacters,
    )
      ..sort(
            (a, b) =>
            b.createdAt.compareTo(
              a.createdAt,
            ),
      );

    final recentCharacters =
    sortedCharacters
        .take(10)
        .toList()
      ..shuffle(random);

    _shuffledBannerCharacters =
        recentCharacters;
  }

  Future<void> _recordRecommendationClick({
    required Character character,
    required String source,
  }) async {
    try {
      final functions =
      FirebaseFunctions.instanceFor(
        region: 'asia-east1',
      );

      final callable =
      functions.httpsCallable(
        'recordRecommendationEvent',
        options: HttpsCallableOptions(
          timeout:
          const Duration(seconds: 20),
        ),
      );

      await callable.call({
        'type': 'click',
        'source': source,
        'characterId': character.id,
      });

      debugPrint(
        '📈 推薦點擊已記錄：'
            '$source / ${character.id}',
      );
    } catch (error) {
      debugPrint(
        '⚠️ 推薦點擊埋點失敗：$error',
      );
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _verticalController.addListener(_onVerticalScroll);
    _rebuildGridCharacters();
    _rebuildBannerCharacters();
    _loadWorldsAndCategories();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _releaseImagePins();
    _releaseTabViewport();
    _clearDecodedPins();
    _verticalController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(
      covariant _LatestTab oldWidget,
      ) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.isActive && widget.isActive) {
      // Wait until Image widgets have reattached after the tab becomes visible.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.isActive) _releaseTabViewport();
      });
    }

    // 背景資料更新使用新物件，但保留既有角色排列與 Banner 順序。
    if (oldWidget.revision != widget.revision ||
        !setEquals(oldWidget.blockedCharacterIds, widget.blockedCharacterIds) ||
        !setEquals(oldWidget.blockedCreatorIds, widget.blockedCreatorIds)) {
      if (oldWidget.shuffleRevision != widget.shuffleRevision) {
        _rebuildGridCharacters();
        _rebuildBannerCharacters();
        unawaited(_loadWorldsAndCategories());
        return;
      }
      final visible = _visibleAllCharacters;
      final byId = {for (final c in visible) c.id: c};
      final ordered = Map<String, Character>.from(byId);
      _shuffledGridCharacters = [for (final old in _shuffledGridCharacters)
        if (ordered.containsKey(old.id)) ordered.remove(old.id)!, ...ordered.values];
      final recent = List<Character>.from(visible)
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      final banner = {for (final c in recent.take(10)) c.id: c};
      _shuffledBannerCharacters = [for (final old in _shuffledBannerCharacters)
        if (banner.containsKey(old.id)) banner.remove(old.id)!, ...banner.values];
      unawaited(_loadWorldsAndCategories());
    }
  }

  String _normalizeCategoryText(String value) {
    return value
        .trim()
        .replaceAll(RegExp(r'^#+'), '')
        .replaceAll(' ', '')
        .toLowerCase();
  }

  bool _matchesCategory(Character character, String category) {
    // 分類邏輯永遠使用固定內部 key，不使用翻譯後文字判斷。
    // UI 顯示才交給 _categoryLabel() 翻譯，避免切換語言後「全部」失效，
    // 導致所有角色都被篩掉。
    if (category == '全部') return true;
    if (category == '開放世界') return false;
    for (final custom in _dynamicCategories) {
      if (custom.id != category) continue;
      if (custom.scope == 'world') return false;
      if (custom.isEvent) return custom.characterIds.contains(character.id);
      if (custom.characterIds.isNotEmpty) return custom.characterIds.contains(character.id);
      return _matchesKeywords(character, custom.label);
    }

    if (category == '其他') {
      return !_discoveryCategories
          .where((item) => item != '全部' && item != '其他')
          .any((item) => _matchesCategory(character, item));
    }

    return _matchesKeywords(character, category);
  }

  bool _matchesKeywords(Character character, String category) {
    final keywords = _categoryKeywords[category] ?? <String>[category];

    final searchableValues = <String>[
      ...character.personalityTags,
      character.occupation,
    ].map(_normalizeCategoryText).where((value) => value.isNotEmpty).toList();

    for (final keyword in keywords) {
      final normalizedKeyword = _normalizeCategoryText(keyword);
      if (searchableValues.any(
            (value) => value == normalizedKeyword || value.contains(normalizedKeyword),
      )) {
        return true;
      }
    }

    return false;
  }

  List<Character> get _filteredCharacters {
    // 下方角色改成隨機順序。
    // 切換分類時只從同一份隨機清單裡篩選，
    // 不會因 setState 每次重新洗牌，避免畫面一直跳。
    return _shuffledGridCharacters
        .where(
          (character) =>
      !widget.blockedCharacterIds.contains(character.id) &&
          _matchesCategory(character, _selectedCategory),
    )
        .toList();
  }

  List<Object> get _filteredEntries {
    final characterItems = _filteredCharacters;
    final worlds = _worlds.where((world) {
      if (widget.blockedCreatorIds.contains(world.createdBy)) return false;
      if (_selectedCategory == '全部' || _selectedCategory == '開放世界') return true;
      for (final cat in _dynamicCategories) {
        if (cat.id != _selectedCategory) continue;
        if (cat.scope == 'character') return false;
        if (cat.isEvent) return cat.worldIds.contains(world.id);
        if (cat.worldIds.isNotEmpty) return cat.worldIds.contains(world.id);
        return world.tags.contains(cat.label);
      }
      return world.tags.contains(_selectedCategory);
    }).toList();
    if (_selectedCategory == '開放世界') return worlds;
    if (_selectedCategory != '全部') return [...characterItems, ...worlds];
    final result = <Object>[...characterItems, ...worlds];
    // 隨機混排，避免開放世界永遠擠在列表最後。
    result.shuffle(Random(42));
    return result;
  }

  Widget _buildEntryCard(BuildContext context, Object entry, {required bool isDesktop}) {
    if (entry is Character) return _buildCharacterCard(context, entry, isDesktop:isDesktop);
    final world = entry as _DiscoveryWorld;
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () => _pushKeepingEncounterImages<void>(MaterialPageRoute<void>(
          builder: (_) => WorldDiscoveryPage(worldId:world.id))),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(isDesktop ? 18 : 16),
        child: AspectRatio(aspectRatio: isDesktop ? 0.78 : 0.85, child: Stack(
          fit: StackFit.expand, children: [
          _buildEncounterCachedImage(context, imageUrl:world.cover,
              fit:BoxFit.cover, alignment:Alignment.topCenter,
              cacheWidth:isDesktop ? 900 : _mobileCardDecodeWidth(context),
              placeholder: kIsWeb ? ColoredBox(color: theme.colorScheme.surfaceContainerHighest) : null),
          const DecoratedBox(decoration:BoxDecoration(gradient:LinearGradient(
              begin:Alignment.topCenter,end:Alignment.bottomCenter,
              colors:[Colors.transparent,Colors.black87], stops:[0.4,1]))),
          _worldPlayBadge(world.data['playCount']),
          Positioned(left:12,right:12,bottom:12,child:Column(
              crossAxisAlignment:CrossAxisAlignment.start,mainAxisSize:MainAxisSize.min,
              children:[Text(world.name,maxLines:2,overflow:TextOverflow.ellipsis,
                  style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold,
                      fontSize:isDesktop?18:15)),
                if (world.shortPitch.isNotEmpty) ...[
                  const SizedBox(height:4),
                  Text(world.shortPitch, maxLines:2,overflow:TextOverflow.ellipsis,
                      style:const TextStyle(color:Colors.white, fontSize:12, height:1.25)),
                ],
                if (world.tags.isNotEmpty) Text(world.tags.take(3).join(' · '),
                    maxLines:1,overflow:TextOverflow.ellipsis,
                    style:const TextStyle(color:Colors.white70,fontSize:11))])),
        ],
        )),
      ),
    );
  }

  Widget _buildCategoryStrip(
      BuildContext context,
      bool useDesktopLayout,
      ) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final categories = _availableCategories;
    return SizedBox(
      height: useDesktopLayout ? 46 : 40,
      child: ListView.separated(
        key: const ValueKey('encounter_horizontal_categories'),
        controller: _categoryController,
        primary: false,
        scrollDirection: Axis.horizontal,
        physics: const ClampingScrollPhysics(),
        itemCount: categories.length,
        separatorBuilder: (_, __) => SizedBox(
          width: useDesktopLayout ? 10 : 8,
        ),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category.id == _selectedCategory;

          return Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(22),
              onTap: () {
                if (category.id == _selectedCategory) return;
                setState(() {
                  _selectedCategory = category.id;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: EdgeInsets.symmetric(
                  horizontal: useDesktopLayout ? 18 : 15,
                  vertical: useDesktopLayout ? 9 : 7,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? theme.colorScheme.primary
                      : theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: isSelected
                        ? theme.colorScheme.primary
                        : theme.colorScheme.primary.withValues(alpha: 0.20),
                    width: 1,
                  ),
                  boxShadow: isSelected
                      ? [
                    BoxShadow(
                      color: theme.colorScheme.primary.withValues(alpha: 0.12),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                      : null,
                ),
                child: Center(
                  child: Text(
                    category.isEvent ? category.label : _categoryLabel(category.id, l10n),
                    style: GoogleFonts.notoSerifTc(
                      color: isSelected
                          ? theme.colorScheme.onPrimary
                          : theme.colorScheme.onSurface.withValues(alpha: 0.78),
                      fontSize: useDesktopLayout ? 14 : 13,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyCategory(
      BuildContext context,
      ) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 52),
      child: Center(
        child: Text(
          l10n.encounter_category_empty,
          style: GoogleFonts.notoSerifTc(
            fontSize: 14,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.48),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final l10n = AppLocalizations.of(context)!;
    final bool useDesktopLayout = kIsWeb && screenWidth >= 800;

    final double pageHorizontalPadding = useDesktopLayout ? 24 : 16;
    final double maxContentWidth = useDesktopLayout ? 1180 : double.infinity;

    final List<Character> bannerList = _shuffledBannerCharacters;
    final List<Object> filteredEntries = _filteredEntries;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxContentWidth),
        child: RefreshIndicator(
          onRefresh: widget.onRefresh,
          child: CustomScrollView(
            key: const ValueKey<String>('encounter_discovery_scroll'),
            controller: _verticalController,
            primary: false,
            physics: const AlwaysScrollableScrollPhysics(),
            // Keep a small area above and below the viewport prepared, without
            // eagerly building/downloading the whole character catalog.
            cacheExtent: kIsWeb ? 850 : 480,
            slivers: [
              SliverPadding(
                padding: EdgeInsets.fromLTRB(pageHorizontalPadding,
                    useDesktopLayout ? 20 : 10, pageHorizontalPadding, 0),
                sliver: SliverToBoxAdapter(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
            // 活動橫幅之後改由後端活動系統控制。
            // 七夕活動已結束，因此本次邂逅改版不再固定顯示 Qixi banner。

            if (bannerList.isNotEmpty) ...[
              Text(
                l10n.encounterJoinedToday,
                style: GoogleFonts.notoSerifTc(
                  fontSize: useDesktopLayout ? 22 : 18,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 12),
              _buildRecommendationBanner(
                context,
                bannerList,
                useDesktopLayout: useDesktopLayout,
              ),
              SizedBox(height: useDesktopLayout ? 18 : 14),
            ],

            // 「探索公開世界」是獨立的大型入口，不屬於下方主題分類。
            Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => _pushKeepingEncounterImages<void>(
                  MaterialPageRoute<void>(builder: (_) => const PublicWorldsPage()),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: AspectRatio(
                    aspectRatio: useDesktopLayout ? 4.5 : 2.6,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          'assets/images/banners/open_world_banner.webp',
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                        ),
                        // 僅加淡淡左側遮罩，讓不同尺寸下的文字保持可讀。
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Color(0x9CFFF5E9),
                                Color(0x5CFFF5E9),
                                Color(0x00FFF5E9),
                              ],
                              stops: [0.0, 0.53, 1.0],
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: useDesktopLayout ? 28 : 16,
                            vertical: 12,
                          ),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.public_worlds_explore_title1,
                                  style: GoogleFonts.notoSerifTc(
                                    fontSize: useDesktopLayout ? 27 : 19,
                                    fontWeight: FontWeight.w700,
                                    color: const Color(0xFF6B4539),
                                    shadows: const [
                                      Shadow(color: Color(0x99FFF7EC), blurRadius: 6),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xDDFBF1E7),
                                    borderRadius: BorderRadius.circular(7),
                                  ),
                                  child: Text(
                                    AppLocalizations.of(context)!.world_explore_subtitle1,
                                    style: GoogleFonts.notoSerifTc(
                                      fontSize: useDesktopLayout ? 16 : 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF533629),
                                      height: 1.3,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: useDesktopLayout ? 24 : 20),

            // 邂逅主題列只保留角色／題材標籤，不包含「開放世界」。
            _buildCategoryStrip(
              context,
              useDesktopLayout,
            ),
            SizedBox(height: useDesktopLayout ? 26 : 20),

                ])),
              ),
              if (filteredEntries.isEmpty)
                SliverToBoxAdapter(child: _buildEmptyCategory(context))
              else
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: pageHorizontalPadding),
                  sliver: _buildLazyEntryRows(filteredEntries,
                    isDesktop: useDesktopLayout,
                    contentWidth: min(screenWidth, maxContentWidth) - 2 * pageHorizontalPadding),
                ),
              SliverToBoxAdapter(child: SizedBox(height: useDesktopLayout ? 40 : 58)),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildSectionTitle(
      String title,
      bool useDesktopLayout,
      ) {
    return Text(
      title,
      style: TextStyle(
        fontSize: useDesktopLayout ? 22 : 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildLatestSectionHeader(
      BuildContext context,
      bool useDesktopLayout, {
        required bool showMore,
      }) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Row(
      children: [
        Expanded(
          child: Text(
            l10n.encounterRecentlyArrived,
            style: TextStyle(
              fontSize: useDesktopLayout ? 22 : 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        if (showMore)
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => _AllLatestCharactersPage(
                    allCharacters:
                    _visibleAllCharacters,
                    onRefresh:
                    widget.onRefresh,
                  ),
                ),
              );
            },
            style: TextButton.styleFrom(
              foregroundColor: theme.colorScheme.primary,
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 6,
              ),
              visualDensity: VisualDensity.compact,
            ),
            child:  Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.encounterViewMore,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 2),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildTagsSectionHeader(
      BuildContext context,
      bool useDesktopLayout,
      ) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Row(
      children: [
        Expanded(
          child: Text(
            l10n.encounterLovePrompt,
            style: TextStyle(
              fontSize: useDesktopLayout ? 22 : 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        if (_collectAllTags().length > 18)
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => _AllTagsPage(
                    allCharacters:
                    _visibleAllCharacters,
                  ),
                ),
              );
            },
            style: TextButton.styleFrom(
              foregroundColor: theme.colorScheme.primary,
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 6,
              ),
              visualDensity: VisualDensity.compact,
            ),
            child:  Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.encounterViewMore,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 2),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildPopularCharactersSection(
      BuildContext context,
      bool useDesktopLayout,
      ) {
    final popularCharacters =
    List<Character>.from(
      _visibleAllCharacters,
    )
      ..sort(
            (a, b) =>
            b.playCount.compareTo(
              a.playCount,
            ),
      );

    final visibleCharacters =
    popularCharacters
        .take(10)
        .toList()
      ..sort(
            (a, b) =>
            b.playCount.compareTo(
              a.playCount,
            ),
      );

    if (visibleCharacters.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: useDesktopLayout ? 245 : 205,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        cacheExtent: kIsWeb ? 420 : null,
        itemCount: visibleCharacters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final character = visibleCharacters[index];
          final imageUrl = character.galleryPaths.isNotEmpty
              ? character.galleryPaths.first.trim()
              : character.avatarPath.trim();

          return SizedBox(
            width: useDesktopLayout ? 170 : 140,
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () async {
                  _recordRecommendationClick(
                    character: character,
                    source:
                    'popular_recommendation',
                  );

                  final result =
                  await Navigator.push<bool>(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          CharacterProfilePage(
                            character: character,
                            characterId:
                            character.id,
                            analyticsSource:
                            'popular_recommendation',
                          ),
                    ),
                  );

                  if (!mounted) return;

                  if (result == true) {
                    await widget.onRefresh();
                  }
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (imageUrl.isNotEmpty)
                        _buildEncounterCachedImage(
                          context,
                          imageUrl: imageUrl,
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter,
                          cacheWidth: 720,
                          placeholder: Container(
                            color: Theme.of(context)
                                .colorScheme
                                .surfaceContainerHighest,
                          ),
                        )
                      else
                        Image.asset(
                          'assets/images/blank_avatar.webp',
                          fit: BoxFit.cover,
                        ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.78),
                            ],
                            stops: const [0.45, 1],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 12,
                        right: 12,
                        bottom: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              character.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: useDesktopLayout ? 16 : 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(
                                  Icons.favorite_rounded,
                                  color: Colors.white70,
                                  size: 13,
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    '${character.playCount}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  List<String> _collectAllTags() {
    final uniqueTags = <String>{};

    for (final character
    in _visibleAllCharacters) {
      for (final rawTag in character.personalityTags) {
        final tag = rawTag.trim().replaceAll(RegExp(r'^#+'), '').trim();
        if (tag.isNotEmpty) {
          uniqueTags.add(tag);
        }
      }
    }

    return uniqueTags.toList()
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
  }

  Widget _buildTagsSection(BuildContext context) {
    final theme = Theme.of(context);
    final tags = _collectAllTags().take(18).toList();

    if (tags.isEmpty) {
      return Text(
        AppLocalizations.of(context)!.no_tag_data,
        style: TextStyle(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );
    }

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: tags.map((tag) {
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => _TagFilteredCharactersPage(
                  tag: tag,
                  allCharacters:
                  _visibleAllCharacters,
                ),
              ),
            );
          },
          borderRadius: BorderRadius.circular(22),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: theme.colorScheme.primary.withValues(alpha: 0.22),
              ),
            ),
            child: Text(
              '#$tag',
              style: TextStyle(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  // =========================================================
  // 強檔推薦 Banner
  // =========================================================
  Widget _buildRecommendationBanner(
      BuildContext context,
      List<Character> bannerList, {
        required bool useDesktopLayout,
      }) {
    return SizedBox(
      height: useDesktopLayout ? 270 : 250,
      child: Swiper(
        // Web 避免 card_swiper 無限循環的超大虛擬索引造成浮點精度斷言。
        // 原生 Android/iOS 維持既有循環行為。
        loop: !kIsWeb,
        itemCount: bannerList.length,
        autoplay: widget.isActive && !_routeCovered && _bannerNearTop && bannerList.length > 1,
        autoplayDelay: 4500,
        pagination: SwiperPagination(
          margin: const EdgeInsets.only(bottom: 8),
          builder: DotSwiperPaginationBuilder(
            activeColor: Theme.of(context).colorScheme.primary,
            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.18),
            size: 6,
            activeSize: 7,
          ),
        ),
        viewportFraction: useDesktopLayout ? 0.88 : 1.0,
        scale: useDesktopLayout ? 0.96 : 1.0,
        itemBuilder: (context, index) {
          final char = bannerList[index];

          final String bannerImg =
          char.bannerImagePath.trim().isNotEmpty
              ? char.bannerImagePath.trim()
              : char.galleryPaths.isNotEmpty
              ? char.galleryPaths.first.trim()
              : char.avatarPath.trim();

          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: useDesktopLayout ? 8 : 0,
            ),
            child: GestureDetector(
              onTap: () async {
                _recordRecommendationClick(
                  character: char,
                  source: 'recommendation_banner',
                );

                final result =
                await _pushKeepingEncounterImages<bool>(
                  MaterialPageRoute<bool>(
                    builder: (_) => CharacterProfilePage(
                      character: char,
                      characterId: char.id,
                      analyticsSource: 'recommendation_banner',
                    ),
                  ),
                );

                if (!mounted) return;

                if (result == true) {
                  await widget.onRefresh();
                }
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(
                  useDesktopLayout ? 22 : 16,
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (useDesktopLayout)
                      ..._buildDesktopBannerImage(
                        bannerImg,
                      )
                    else
                      _buildMobileFullBannerImage(
                        bannerImg,
                      ),

                    // 底部漸層只負責讓名字清楚，
                    // 不會像之前一樣把整張圖壓暗。
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.transparent,
                            Colors.black.withValues(
                              alpha: 0.72,
                            ),
                          ],
                          stops: const [
                            0,
                            0.58,
                            1,
                          ],
                        ),
                      ),
                    ),

                    // 只保留名字與身分
                    Positioned(
                      left: useDesktopLayout ? 28 : 18,
                      right: useDesktopLayout ? 28 : 18,
                      bottom: useDesktopLayout ? 26 : 18,
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            char.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize:
                              useDesktopLayout ? 28 : 22,
                              fontWeight: FontWeight.bold,
                              shadows: const [
                                Shadow(
                                  color: Colors.black54,
                                  blurRadius: 5,
                                ),
                              ],
                            ),
                          ),
                          if (char.occupation
                              .trim()
                              .isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              char.occupation,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white.withValues(
                                  alpha: 0.88,
                                ),
                                fontSize:
                                useDesktopLayout ? 15 : 13,
                                fontWeight: FontWeight.w500,
                                shadows: const [
                                  Shadow(
                                    color: Colors.black54,
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
  Widget _buildMobileFullBannerImage(
      String bannerImg,
      ) {
    if (bannerImg.isEmpty) {
      return Image.asset(
        'assets/images/blank_avatar.webp',
        fit: BoxFit.cover,
      );
    }

    return _buildEncounterCachedImage(
      context,
      imageUrl: bannerImg,
      fit: BoxFit.cover,
      alignment: const Alignment(0, -0.18),
      cacheWidth: 720,
      placeholder: Container(
        color: kIsWeb ? Theme.of(context).colorScheme.surfaceContainerHighest : Colors.black12,
      ),
    );
  }
  // Web desktop: a single full-width cover. No blurred duplicate, no thin portrait stripe.
  List<Widget> _buildDesktopBannerImage(String bannerImg) {
    if (bannerImg.isEmpty) {
      return [Image.asset('assets/images/blank_avatar.webp', fit: BoxFit.cover)];
    }
    return [
      _buildEncounterCachedImage(
        context,
        imageUrl: bannerImg,
        fit: BoxFit.cover,
        alignment: const Alignment(0, -0.18),
        cacheWidth: 1400,
        placeholder: Container(color: Theme.of(context).colorScheme.surfaceContainerHighest),
      ),
    ];
  }
  // =========================================================
  // 手機版：兩欄高低交錯
  // =========================================================
  // 每次只建立 viewport 及附近的卡片，不再建立整個角色池。
  Widget _buildLazyEntryRows(List<Object> entries, {
    required bool isDesktop, required double contentWidth,
  }) {
    final columns = !isDesktop ? 2 : contentWidth >= 1000 ? 4 : contentWidth >= 760 ? 3 : 2;
    final spacing = isDesktop ? 16.0 : 12.0;
    if (!isDesktop) {
      return SliverMasonryGrid.count(
        crossAxisCount: 2, mainAxisSpacing: spacing, crossAxisSpacing: spacing,
        childCount: entries.length,
        itemBuilder: (context, index) => Padding(
          key: ValueKey(entries[index] is Character
              ? 'character:${(entries[index] as Character).id}'
              : 'world:${(entries[index] as _DiscoveryWorld).id}'),
          padding: EdgeInsets.only(top: index == 1 ? 30 : 0),
          child: _buildEntryCard(context, entries[index], isDesktop: false),
        ),
      );
    }
    return SliverList(delegate: SliverChildBuilderDelegate((context, row) {
      return Padding(
        padding: EdgeInsets.only(bottom: spacing),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          for (var column = 0; column < columns; column++) ...[
            if (column > 0) SizedBox(width: spacing),
            Expanded(child: row * columns + column >= entries.length
                ? const SizedBox.shrink()
                : _buildEntryCard(context, entries[row * columns + column], isDesktop: true)),
          ],
        ]),
      );
    }, childCount: (entries.length + columns - 1) ~/ columns));
  }

  // 邂逅角色卡右上角遊玩次數：沿用角色既有 playCount，不新增查詢。
  String _formatCharacterPlayCount(int value) {
    if (value >= 1000000) {
      final scaled = value / 1000000;
      return '${scaled.toStringAsFixed(scaled >= 100 ? 0 : 1)}M';
    }
    if (value >= 1000) {
      final scaled = value / 1000;
      return '${scaled.toStringAsFixed(scaled >= 100 ? 0 : 1)}K';
    }
    return value.toString();
  }

  Widget _characterPlayBadge(int count, {required bool isDesktop}) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 11 : 9,
        vertical: isDesktop ? 7 : 6,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.60),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.chat_bubble_outline_rounded,
              color: Colors.white, size: isDesktop ? 15 : 13),
          const SizedBox(width: 5),
          Text(
            _formatCharacterPlayCount(count),
            style: TextStyle(
              color: Colors.white,
              fontSize: isDesktop ? 12 : 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // 共用角色卡片
  // =========================================================
  Future<void> _openCharacterCard(BuildContext context, Character char) async {
    final result = await _pushKeepingEncounterImages<bool>(
      MaterialPageRoute<bool>(builder: (_) => CharacterProfilePage(
        character: char, characterId: char.id)));
    if (!mounted || result != true) return;
    setState(() {
      _shuffledGridCharacters.removeWhere((c) => c.id == char.id);
      _shuffledBannerCharacters.removeWhere((c) => c.id == char.id);
    });
    await widget.onRefresh();
  }

  Widget _buildCharacterCard(
      BuildContext context,
      Character char, {
        required bool isDesktop,
      }) {
    final String imageUrl =
        char.galleryPaths.isNotEmpty && char.galleryPaths.first.trim().isNotEmpty
            ? char.galleryPaths.first.trim()
            : char.avatarPath.trim();

    if (isDesktop) {
      final theme = Theme.of(context);
      return MouseRegion(
        cursor: SystemMouseCursors.click,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _openCharacterCard(context, char),
          child: Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.38)),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AspectRatio(
                  aspectRatio: 1.13,
                  child: Stack(fit: StackFit.expand, children: [
                    if (imageUrl.isNotEmpty)
                      _buildEncounterCachedImage(
                        context, imageUrl: imageUrl, fit: BoxFit.cover,
                        alignment: Alignment.topCenter, cacheWidth: 720,
                        placeholder: Container(color: theme.colorScheme.surfaceContainerHighest),
                      )
                    else
                      Image.asset('assets/images/blank_avatar.webp', fit: BoxFit.cover),
                    Positioned(
                      top: 9, right: 9,
                      child: IgnorePointer(child: _characterPlayBadge(char.playCount, isDesktop: true)),
                    ),
                  ]),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(13, 10, 13, 12),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(char.name, maxLines: 1, overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700,
                            color: theme.colorScheme.onSurface)),
                    const SizedBox(height: 3),
                    Text(char.occupation.trim().isEmpty ? ' ' : char.occupation,
                        maxLines: 1, overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant)),
                  ]),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _openCharacterCard(context, char),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(
            isDesktop ? 18 : 16,
          ),
          child: AspectRatio(
            aspectRatio:
            isDesktop ? 0.78 : 0.85,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (imageUrl.isNotEmpty)
                  _buildEncounterCachedImage(
                    context,
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                    cacheWidth: isDesktop ? 900 : _mobileCardDecodeWidth(context),
                    placeholder: Container(
                      color: Colors.grey.shade200,
                    ),
                  )
                else
                  Image.asset(
                    'assets/images/blank_avatar.webp',
                    fit: BoxFit.cover,
                  ),

                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(
                          alpha: 0.78,
                        ),
                      ],
                      stops: const [
                        0.48,
                        1,
                      ],
                    ),
                  ),
                ),

                // 封面右上角遊玩數，保持原卡片點擊範圍不變。
                Positioned(
                  top: isDesktop ? 14 : 10,
                  right: isDesktop ? 14 : 10,
                  child: IgnorePointer(
                    child: _characterPlayBadge(
                      char.playCount,
                      isDesktop: isDesktop,
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.all(
                    isDesktop ? 16 : 12,
                  ),
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment.end,
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        char.name,
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight:
                          FontWeight.bold,
                          fontSize:
                          isDesktop ? 18 : 15,
                          shadows: const [
                            Shadow(
                              color: Colors.black54,
                              blurRadius: 3,
                            ),
                          ],
                        ),
                      ),
                      if (char.occupation
                          .trim()
                          .isNotEmpty) ...[
                        const SizedBox(height: 3),
                        Text(
                          char.occupation,
                          maxLines: 1,
                          overflow:
                          TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize:
                            isDesktop ? 13 : 11,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ✨ 全部最新角色頁
class _AllLatestCharactersPage
    extends StatefulWidget {
  final List<Character> allCharacters;
  final Future<void> Function() onRefresh;

  const _AllLatestCharactersPage({
    required this.allCharacters,
    required this.onRefresh,
  });

  @override
  State<_AllLatestCharactersPage>
  createState() =>
      _AllLatestCharactersPageState();
}

class _AllLatestCharactersPageState
    extends State<_AllLatestCharactersPage> {
  late List<Character> _visibleCharacters;
  StreamSubscription<QuerySnapshot>?
  _blockedCharactersSub;
  @override
  void initState() {
    super.initState();

    // 先放原始資料，避免畫面一開始空白
    // 沿用探索大廳載入時已經洗牌的角色順序。
    _visibleCharacters = List<Character>.from(
      widget.allCharacters,
    );

    _listenBlockedCharacters();
  }

  void _listenBlockedCharacters() {
    final currentUser =
        FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      return;
    }

    _blockedCharactersSub =
        FirebaseFirestore.instance
            .collection('users')
            .doc(currentUser.uid)
            .collection('blockedCharacters')
            .snapshots()
            .listen(
              (snapshot) {
            if (!mounted) return;

            final blockedIds =
            snapshot.docs
                .map((doc) => doc.id)
                .toSet();

            // 排除封鎖角色，但不重新依建立時間排序。
            final visible = widget.allCharacters
                .where(
                  (character) =>
              !blockedIds.contains(
                character.id,
              ),
            )
                .toList();

            setState(() {
              _visibleCharacters = visible;
            });
          },
          onError: (e) {
            debugPrint(
              '❌ 查看更多讀取封鎖角色失敗：$e',
            );
          },
        );
  }

  @override
  void dispose() {
    _blockedCharactersSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title:
        Text(l10n.encounterRecentlyArrivedPlain),
      ),
      body: _visibleCharacters.isEmpty
          ? Center(
        child: Text(
          l10n.encounterNoCharacters,
        ),
      )
          : LayoutBuilder(
        builder: (
            context,
            constraints,
            ) {
          final bool
          useDesktopLayout =
              constraints.maxWidth >=
                  800;

          final int columnCount;

          if (constraints.maxWidth >=
              1200) {
            columnCount = 4;
          } else if (constraints
              .maxWidth >=
              800) {
            columnCount = 3;
          } else {
            columnCount = 2;
          }

          return GridView.builder(
            padding:
            EdgeInsets.fromLTRB(
              useDesktopLayout
                  ? 32
                  : 16,
              20,
              useDesktopLayout
                  ? 32
                  : 16,
              32,
            ),
            gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount:
              columnCount,
              crossAxisSpacing:
              useDesktopLayout
                  ? 18
                  : 12,
              mainAxisSpacing:
              useDesktopLayout
                  ? 18
                  : 12,
              childAspectRatio:
              useDesktopLayout
                  ? 0.78
                  : 0.72,
            ),
            itemCount:
            _visibleCharacters
                .length,
            itemBuilder: (
                context,
                index,
                ) {
              final character =
              _visibleCharacters[
              index];

              final String imageUrl =
              character
                  .galleryPaths
                  .isNotEmpty
                  ? character
                  .galleryPaths
                  .first
                  .trim()
                  : character
                  .avatarPath
                  .trim();

              return MouseRegion(
                cursor:
                SystemMouseCursors
                    .click,
                child:
                GestureDetector(
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            CharacterProfilePage(
                              character: character,
                              characterId: character.id,
                            ),
                      ),
                    );

                    if (!mounted) return;

                    final currentUser =
                        FirebaseAuth.instance.currentUser;

                    if (currentUser == null) return;

                    // ⭐ 回到這個頁面後，直接確認角色是否已被封鎖
                    final blockedDoc =
                    await FirebaseFirestore.instance
                        .collection('users')
                        .doc(currentUser.uid)
                        .collection('blockedCharacters')
                        .doc(character.id)
                        .get();

                    if (!mounted) return;

                    if (blockedDoc.exists) {
                      // ⭐ 立即從目前畫面移除
                      setState(() {
                        _visibleCharacters.removeWhere(
                              (item) =>
                          item.id == character.id,
                        );
                      });

                      // ⭐ 同時通知外層探索大廳重新整理
                      await widget.onRefresh();
                    }
                  },
                  child: ClipRRect(
                    borderRadius:
                    BorderRadius
                        .circular(
                      16,
                    ),
                    child: Stack(
                      fit:
                      StackFit.expand,
                      children: [
                        if (imageUrl
                            .isNotEmpty)
                          _buildEncounterCachedImage(
                            context,
                            imageUrl: imageUrl,
                            fit: BoxFit.cover,
                            alignment: Alignment.topCenter,
                            cacheWidth:
                            useDesktopLayout ? 900 : 720,
                            placeholder: Container(
                              color: Theme.of(context)
                                  .colorScheme
                                  .surfaceContainerHighest,
                            ),
                          )
                        else
                          Image.asset(
                            'assets/images/blank_avatar.webp',
                            fit: BoxFit
                                .cover,
                          ),
                        Container(
                          decoration:
                          BoxDecoration(
                            gradient:
                            LinearGradient(
                              begin:
                              Alignment
                                  .topCenter,
                              end:
                              Alignment
                                  .bottomCenter,
                              colors: [
                                Colors
                                    .transparent,
                                Colors.black
                                    .withValues(
                                  alpha:
                                  0.8,
                                ),
                              ],
                              stops:
                              const [
                                0.48,
                                1,
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 12,
                          right: 12,
                          bottom: 12,
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                            mainAxisSize:
                            MainAxisSize
                                .min,
                            children: [
                              Text(
                                character
                                    .name,
                                maxLines:
                                1,
                                overflow:
                                TextOverflow
                                    .ellipsis,
                                style:
                                TextStyle(
                                  color: Colors
                                      .white,
                                  fontWeight:
                                  FontWeight
                                      .bold,
                                  fontSize:
                                  useDesktopLayout
                                      ? 17
                                      : 15,
                                ),
                              ),
                              if (character
                                  .occupation
                                  .trim()
                                  .isNotEmpty) ...[
                                const SizedBox(
                                  height:
                                  3,
                                ),
                                Text(
                                  character
                                      .occupation,
                                  maxLines:
                                  1,
                                  overflow:
                                  TextOverflow
                                      .ellipsis,
                                  style:
                                  const TextStyle(
                                    color: Colors
                                        .white70,
                                    fontSize:
                                    12,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
// 🏷️ 全部標籤頁
class _AllTagsPage extends StatelessWidget {
  final List<Character> allCharacters;

  const _AllTagsPage({
    required this.allCharacters,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final uniqueTags = <String>{};
    final l10n = AppLocalizations.of(context)!;

    for (final character in allCharacters) {
      for (final rawTag in character.personalityTags) {
        final tag = rawTag
            .trim()
            .replaceAll(RegExp(r'^#+'), '')
            .trim();

        if (tag.isNotEmpty) {
          uniqueTags.add(tag);
        }
      }
    }

    final tags = uniqueTags.toList()
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));

    return Scaffold(
      appBar: AppBar(
        title:  Text(l10n.encounterAllLoveTags),
      ),
      body: tags.isEmpty
          ? Center(
        child: Text(
          AppLocalizations.of(context)!.no_tag_data,
        ),
      )
          : LayoutBuilder(
        builder: (context, constraints) {
          final horizontalPadding =
          constraints.maxWidth >= 800 ? 32.0 : 16.0;
          final maxWidth =
          constraints.maxWidth >= 800 ? 1100.0 : double.infinity;

          return Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: maxWidth,
              ),
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  20,
                  horizontalPadding,
                  32,
                ),
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: tags.map((tag) {
                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                _TagFilteredCharactersPage(
                                  tag: tag,
                                  allCharacters: allCharacters,
                                ),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(22),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary
                              .withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: theme.colorScheme.primary
                                .withValues(alpha: 0.22),
                          ),
                        ),
                        child: Text(
                          '#$tag',
                          style: TextStyle(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// 🏷️ 點擊特定標籤後跳轉過去的「過濾角色列表頁」
class _TagFilteredCharactersPage
    extends StatefulWidget {
  final String tag;
  final List<Character> allCharacters;

  const _TagFilteredCharactersPage({
    required this.tag,
    required this.allCharacters,
  });

  @override
  State<_TagFilteredCharactersPage>
  createState() =>
      _TagFilteredCharactersPageState();
}

class _TagFilteredCharactersPageState
    extends State<_TagFilteredCharactersPage> {
  late List<Character> _visibleCharacters;

  @override
  void initState() {
    super.initState();

    _visibleCharacters =
        widget.allCharacters
            .where(
              (character) =>
              character.personalityTags
                  .contains(widget.tag),
        )
            .toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n =
    AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.tag_page_title(widget.tag),
        ),
      ),
      body: _visibleCharacters.isEmpty
          ? Center(
        child: Text(
          l10n.no_character_with_tag,
        ),
      )
          : ListView.builder(
        padding:
        const EdgeInsets.all(16),
        itemCount:
        _visibleCharacters.length,
        itemBuilder: (
            context,
            index,
            ) {
          final char =
          _visibleCharacters[index];

          return Card(
            margin:
            const EdgeInsets.only(
              bottom: 12,
            ),
            shape:
            RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(
                16,
              ),
            ),
            child: ListTile(
              contentPadding:
              const EdgeInsets.all(
                8,
              ),
              leading:
              buildCachedCharacterAvatar(
                context,
                char,
                radius: 30,
              ),
              title: Text(
                char.name,
                style:
                const TextStyle(
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
              subtitle: Text(
                char.occupation,
                style:
                const TextStyle(
                  fontSize: 12,
                ),
              ),
              trailing:
              const Icon(
                Icons
                    .arrow_forward_ios,
                size: 16,
              ),
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        CharacterProfilePage(
                          character: char,
                          characterId:
                          char.id,
                        ),
                  ),
                );

                if (!mounted) {
                  return;
                }

                final currentUser =
                    FirebaseAuth
                        .instance
                        .currentUser;

                if (currentUser ==
                    null) {
                  return;
                }

                final blockedDoc =
                await FirebaseFirestore
                    .instance
                    .collection(
                  'users',
                )
                    .doc(
                  currentUser
                      .uid,
                )
                    .collection(
                  'blockedCharacters',
                )
                    .doc(
                  char.id,
                )
                    .get();

                if (!mounted) {
                  return;
                }

                if (blockedDoc
                    .exists) {
                  setState(() {
                    _visibleCharacters
                        .removeWhere(
                          (item) =>
                      item.id ==
                          char.id,
                    );
                  });
                }
              },
            ),
          );
        },
      ),
    );
  }
}

