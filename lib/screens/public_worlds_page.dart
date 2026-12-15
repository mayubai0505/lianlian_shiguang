import '../widgets/shiguang_guide.dart';
import '../widgets/web_catalog_image.dart';
import 'dart:async';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'world_search_page.dart';
import 'world_discovery_page.dart';
import 'package:cached_network_image/cached_network_image.dart';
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

/// 可直接嵌入「邂逅 > 公開世界」Tab 的頁面；所有資料只由後端白名單提供。
class PublicWorldsPage extends StatefulWidget {
  const PublicWorldsPage({super.key});
  @override State<PublicWorldsPage> createState() => _PublicWorldsPageState();
}
class _PublicWorldsPageState extends State<PublicWorldsPage> with WidgetsBindingObserver {
  Timer? _countRefreshTimer;
  bool _refreshInProgress = false;
  int _loadRevision = 0;
  bool _initialSettled = false;
  // Keep the visible catalog mounted while silent refreshes replace the Future.
  List<Map<String, dynamic>>? _lastLoadedWorlds;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // 定期同步已由伺服器確認的次數，不在前端猜測 +1。
    _countRefreshTimer = Timer.periodic(const Duration(seconds: 20), (_) => _refreshSilently());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refreshSilently();
  }

  @override
  void dispose() {
    _countRefreshTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _refreshSilently() async {
    if (!mounted || _refreshInProgress || !_initialSettled) return;
    if (kIsWeb && ModalRoute.of(context)?.isCurrent == false) return;
    _refreshInProgress = true;
    final revision = ++_loadRevision;
    try {
      final worlds = await _load();
      if (mounted && revision == _loadRevision) setState(() {
        final previous = _lastLoadedWorlds;
        // Update actual server metadata without reshuffling the current view.
        final byId = {for (final world in worlds) world['id'].toString(): world};
        final next = kIsWeb && previous != null ? [
          for (final world in previous)
            if (byId.containsKey(world['id'].toString()))
              byId.remove(world['id'].toString())!,
          ...byId.values,
        ] : worlds;
        _lastLoadedWorlds = next;
        _future = Future.value(next);
      });
    } catch (error) {
      debugPrint('世界聊天次數背景同步略過：$error');
    } finally {
      _refreshInProgress = false;
    }
  }
  // 每次建立列表頁都讀取最新的公開世界，避免沿用舊的公開/私人狀態。
  late Future<List<Map<String,dynamic>>> _future = _loadInitial();

  Future<List<Map<String,dynamic>>> _loadInitial() async {
    try {
      return await _load();
    } finally {
      _initialSettled = true;
    }
  }

  void _openSearchPage() async {
    final worlds = await _future;
    if (!mounted) return;
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => WorldSearchPage(worlds: worlds),
    ));
    if (mounted) unawaited(_refreshSilently());
  }


  Future<List<Map<String,dynamic>>> _load() async {
    final res = await FirebaseFunctions.instanceFor(region:'asia-east1')
        .httpsCallable('worldPublicCatalog').call();
    final data = Map<String,dynamic>.from(res.data as Map);
    final worlds = (data['worlds'] as List? ?? []).whereType<Map>()
        .map((e) => Map<String,dynamic>.from(e)).toList();
    return worlds;
  }
  Future<void> _refresh() async {
    if (_refreshInProgress) return;
    _refreshInProgress = true;
    final revision = ++_loadRevision;
    final next = _load();
    setState(() => _future = next);
    try {
      final loaded = await next;
      if (mounted && revision == _loadRevision) _lastLoadedWorlds = loaded;
    } catch (error) {
      debugPrint('世界目錄更新失敗：$error');
    } finally {
      _refreshInProgress = false;
    }
  }
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: GuideAnchor(topic: GuideTopic.world, automatic: false, allowManual: false,
          hint: GuideHint.world, hintTopics: const {GuideTopic.world}, child: Text(l10n.public_worlds_explore_title1)),
        actions: [IconButton(
          tooltip: l10n.public_worlds_search_tooltip1,
          icon: const Icon(Icons.search_rounded),
          onPressed: _openSearchPage,
        )],
        backgroundColor: theme.scaffoldBackgroundColor,
        foregroundColor: theme.colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: FutureBuilder<List<Map<String,dynamic>>>(
          future:_future, builder:(context,snapshot) {
        // Keep the previous list alive during re-fetch. Otherwise the loading
        // spinner unmounts ListView/GridView and resets the user's scroll.
        if (snapshot.connectionState == ConnectionState.done &&
            !snapshot.hasError && snapshot.hasData) {
          _lastLoadedWorlds = snapshot.data;
        }
        final worlds = _lastLoadedWorlds ?? snapshot.data;
        if (worlds == null && snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (worlds == null && snapshot.hasError) return Center(child:SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child:Column(mainAxisSize:MainAxisSize.min,children:[
              Text(l10n.public_worlds_load_failed1),TextButton(onPressed:() { _refresh(); },child:Text(l10n.public_worlds_refresh1))])));
        final visibleWorlds = worlds ?? <Map<String, dynamic>>[];
        if(visibleWorlds.isEmpty) return Center(child:Text(l10n.public_worlds_empty1));
        // 橫向/平板限制卡片寬度與封面高度，避免封面隨螢幕寬度無限制放大。
        final isLandscape = MediaQuery.orientationOf(context) == Orientation.landscape;
        // Desktop only: use a bounded responsive grid; keep the original mobile list.
        if (kIsWeb && MediaQuery.sizeOf(context).width >= 900) {
          return _buildDesktopWorlds(context, visibleWorlds, l10n);
        }
        return RefreshIndicator(onRefresh:_refresh,child:ListView.builder(
            key: const PageStorageKey<String>('public_worlds_mobile_scroll'),
            cacheExtent: kIsWeb ? 850 : null,
            findChildIndexCallback: !kIsWeb ? null : (key) {
              if (key is! ValueKey<String>) return null;
              final i = visibleWorlds.indexWhere((w) => (w['id'] ?? '').toString() == key.value);
              return i < 0 ? null : i;
            },
            padding:const EdgeInsets.all(12),itemCount:visibleWorlds.length,itemBuilder:(context,index){
          final w=visibleWorlds[index], id=(w['id']??'').toString();
          final cover=(w['coverImage']??'').toString();
          final tags=(w['tags'] as List? ?? []).map((v)=>v.toString()).join(' · ');
          return Center(key: kIsWeb && id.isNotEmpty ? ValueKey(id) : null, child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Card(clipBehavior:Clip.antiAlias,margin:const EdgeInsets.only(bottom:12),child:InkWell(
                  onTap:id.isEmpty?null:() async {
                    await Navigator.push(context,MaterialPageRoute(builder:(_)=>WorldDiscoveryPage(worldId:id)));
                    if (mounted) unawaited(_refreshSilently());
                  },
                  child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                    if(cover.isNotEmpty) SizedBox(height: isLandscape ? 200 : 260, child:Stack(
                        fit: StackFit.expand, children: [
                      if (kIsWeb) WebCatalogImage(url: cover, fit: BoxFit.cover)
                      else CachedNetworkImage(imageUrl:cover,fit:BoxFit.cover,
                          memCacheWidth:1000,placeholder:(_,__) => const Center(child:CircularProgressIndicator(strokeWidth:2)),
                          errorWidget:(_,__,___)=>const Center(child:Icon(Icons.public))),
                      _worldPlayBadge(w['playCount']),
                    ])),
                    Padding(padding:const EdgeInsets.all(12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                      Text((w['name'] ?? l10n.public_worlds_unnamed1).toString(),
                          maxLines: 2, overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height:6),
                      if ((w['shortPitch']??'').toString().trim().isNotEmpty)
                        Text((w['shortPitch']??'').toString(), maxLines:2,overflow:TextOverflow.ellipsis,
                            style:Theme.of(context).textTheme.bodyMedium),
                      const SizedBox(height:4),
                      Text((w['summary']??'').toString(),maxLines:2,overflow:TextOverflow.ellipsis),
                      if(tags.isNotEmpty)...[const SizedBox(height:8),Text(tags,style:Theme.of(context).textTheme.bodySmall)],
                    ])),
                  ])))));
        }));
      }),
    );
  }

  // WEB DESKTOP V2: public catalog cards only; keep data, badges and navigation.
  Widget _buildDesktopWorlds(
    BuildContext context,
    List<Map<String, dynamic>> worlds,
    AppLocalizations l10n,
  ) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final columns = screenWidth >= 1240 ? 3 : 2;
    return RefreshIndicator(
      onRefresh: _refresh,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: GridView.builder(
            key: const PageStorageKey<String>('public_worlds_desktop_scroll'),
            cacheExtent: 850,
            findChildIndexCallback: (key) {
              if (key is! ValueKey<String>) return null;
              final i = worlds.indexWhere((w) => (w['id'] ?? '').toString() == key.value);
              return i < 0 ? null : i;
            },
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 36),
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: worlds.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisSpacing: 18,
              crossAxisSpacing: 18,
              mainAxisExtent: 390, // Desktop V2.1: extra space for localized text and tags; fixes 8px overflow.
            ),
            itemBuilder: (context, index) {
              final world = worlds[index];
              final id = (world['id'] ?? '').toString();
              final cover = (world['coverImage'] ?? '').toString();
              final tags = (world['tags'] as List? ?? [])
                  .map((v) => v.toString()).join(' · ');
              return Card(
                key: id.isNotEmpty ? ValueKey(id) : null,
                margin: EdgeInsets.zero,
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: InkWell(
                  onTap: id.isEmpty ? null : () async {
                    await Navigator.push(context, MaterialPageRoute(
                      builder: (_) => WorldDiscoveryPage(worldId: id),
                    ));
                    if (mounted) unawaited(_refreshSilently());
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 190,
                        width: double.infinity,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            if (cover.isNotEmpty)
                              WebCatalogImage(url: cover, fit: BoxFit.cover)
                            else
                              ColoredBox(
                                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                                child: const Center(child: Icon(Icons.public, size: 36)),
                              ),
                            _worldPlayBadge(world['playCount']),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                (world['name'] ?? l10n.public_worlds_unnamed1).toString(),
                                maxLines: 1, overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 7),
                              if ((world['shortPitch'] ?? '').toString().trim().isNotEmpty)
                                Text((world['shortPitch'] ?? '').toString(),
                                  maxLines: 2, overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodyMedium),
                              const SizedBox(height: 5),
                              Text((world['summary'] ?? '').toString(),
                                maxLines: 2, overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodySmall),
                              if (tags.isNotEmpty) ...[
                                const Spacer(),
                                Text(tags, maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
