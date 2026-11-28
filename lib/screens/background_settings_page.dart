import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';
import 'package:provider/provider.dart';

import '../services/theme_notifier.dart';
import '../services/toast_utils.dart';
import 'character_model.dart';
import 'dart:ui';
import 'package:lianlian_shiguang/l10n/app_l10n.dart';

class BackgroundSettingsPage extends StatefulWidget {
  final Character? character;
  final String characterId;
  final String? worldId;
  final String sessionId;

  const BackgroundSettingsPage({
    super.key,
    this.character,
    this.characterId = '',
    this.worldId,
    this.sessionId = '',
  });

  @override
  State<BackgroundSettingsPage> createState() =>
      _BackgroundSettingsPageState();
}

class _BackgroundSettingsPageState extends State<BackgroundSettingsPage>
    with SingleTickerProviderStateMixin {
  String get _backgroundKey => widget.worldId == null
      ? widget.sessionId
      : ThemeNotifier.worldBackgroundKey(widget.worldId!);

  static const String _topRightFloralAsset =
      'assets/images/theme/theme_card_starlight1.png';

  final PageController _pageController = PageController();
  late final TabController _tabController;
  int _currentPhotoIndex = 0;
  bool _didPrecacheDecorations = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_didPrecacheDecorations) return;
    _didPrecacheDecorations = true;

    precacheImage(
      const AssetImage(_topRightFloralAsset),
      context,
    ).catchError((_) {});
  }

  @override
  void dispose() {
    _pageController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.maybePop(context),
        ),
        titleSpacing: 0,
        title: Text(
          l10n.chat_menu_gallery,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.notoSerifTc(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurface,
          ),
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Colors.redAccent,
              padding: const EdgeInsets.symmetric(horizontal: 14),
            ),
            onPressed: () => _showResetDialog(context),
            child: Text(
              l10n.reset_to_default,
              style: GoogleFonts.notoSerifTc(
                color: Colors.redAccent,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned(
            right: -18,
            top: 4,
            child: IgnorePointer(
              child: Opacity(
                opacity: 0.09,
                child: Image.asset(
                  _topRightFloralAsset,
                  width: 155,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                ),
              ),
            ),
          ),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 6, 18, 2),
                child: Container(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.42),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    dividerColor: Colors.transparent,
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicator: BoxDecoration(
                      color: primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    labelColor: primary,
                    unselectedLabelColor:
                    theme.colorScheme.onSurface.withValues(alpha: 0.52),
                    labelStyle: GoogleFonts.notoSerifTc(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                    unselectedLabelStyle: GoogleFonts.notoSerifTc(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                    tabs: [
                      Tab(text: appL10n.background_exclusive_photos_tab),
                      Tab(text: appL10n.background_settings_message),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    widget.worldId != null ? _buildWorldPhotosTab(context, currentUserId: currentUserId) : _buildExclusivePhotosTab(
                      context,
                      currentUserId: currentUserId,
                      primary: primary,
                    ),
                    _buildLimitedBackgroundsTab(
                      context,
                      currentUserId: currentUserId,
                      primary: primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExclusivePhotosTab(
      BuildContext context, {
        required String? currentUserId,
        required Color primary,
      }) {
    return StreamBuilder<DocumentSnapshot>(
      stream: currentUserId == null
          ? const Stream<DocumentSnapshot>.empty()
          : FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .collection('characters')
          .doc(widget.characterId)
          .snapshots(),
      builder: (context, charSnapshot) {
        int maxGlobalAffection = 0;

        if (charSnapshot.hasData && charSnapshot.data!.exists) {
          final charData =
          charSnapshot.data!.data() as Map<String, dynamic>;
          maxGlobalAffection =
              (charData['affection'] as num?)?.toInt() ?? 0;
        }

        return StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('artifacts')
              .doc(
            const String.fromEnvironment(
              'APP_ID',
              defaultValue: 'lianlianshiguang',
            ),
          )
              .collection('public_characters')
              .doc(widget.characterId)
              .collection('photos')
              .orderBy('requiredAffection')
              .snapshots(),
          builder: (context, photoSnapshot) {
            if (photoSnapshot.connectionState ==
                ConnectionState.waiting &&
                !photoSnapshot.hasData) {
              return Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: primary,
                ),
              );
            }

            final cgList = _resolvePhotoList(context, photoSnapshot);
            if (cgList.isEmpty) {
              return _buildEmptyLimitedState(
                context,
                title: appL10n.background_title_exclusive_photo_current,
                subtitle: appL10n.background_subtitle_unlock_character_photo,
              );
            }

            final safeIndex =
            _currentPhotoIndex.clamp(0, cgList.length - 1);
            if (safeIndex != _currentPhotoIndex) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!mounted) return;
                setState(() => _currentPhotoIndex = safeIndex);
                if (_pageController.hasClients) {
                  _pageController.jumpToPage(safeIndex);
                }
              });
            }

            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              _precacheNearbyPhotos(cgList, safeIndex);
            });

            return SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(22, 18, 22, 24),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 520,
                      maxHeight: 780,
                    ),
                    child: _buildAlbumCard(
                      context: context,
                      cgList: cgList,
                      maxGlobalAffection: maxGlobalAffection,
                      currentIndex: safeIndex,
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  /// 世界模式：照片依各角色獨立好感度決定是否可以用作背景。
  /// 限定背景仍沿用原有 event_progress/ownedEventItems 清單。
  Widget _buildWorldPhotosTab(BuildContext context, {required String? currentUserId}) {
    if (currentUserId == null || widget.sessionId.isEmpty) {
      return Center(child: Text(appL10n.background_world_sign_in_chat));
    }
    final app = FirebaseFirestore.instance.collection('artifacts').doc(
        const String.fromEnvironment('APP_ID', defaultValue: 'lianlianshiguang'));
    return FutureBuilder<DocumentSnapshot<Map<String,dynamic>>>(
      future: app.collection('worlds').doc(widget.worldId!).get(),
      builder: (context, worldSnapshot) {
        if (!worldSnapshot.hasData) {
          if (worldSnapshot.hasError) return Center(child: Text(appL10n.background_world_photo_load_error));
          return const Center(child: CircularProgressIndicator());
        }
        final world = worldSnapshot.data?.data() ?? <String,dynamic>{};
        final roster = (world['npcCharacters'] as List? ?? const [])
            .whereType<Map>().map((m) => Map<String,dynamic>.from(m)).where(
                (m) => (m['id'] ?? '').toString().isNotEmpty).toList();
        final coverUrl = (world['coverImage'] ?? '').toString().trim();
        // The displayed world cover is creator-configured world artwork, not a
        // character CG; no character-affection threshold applies to it.
        if (roster.isEmpty && coverUrl.isEmpty) {
          return Center(child: Text(appL10n.background_world_no_photos));
        }
        return StreamBuilder<QuerySnapshot<Map<String,dynamic>>>(
          stream: app.collection('world_chat_sessions').doc(widget.sessionId)
              .collection('character_affinities').snapshots(),
          builder: (context, affinitySnapshot) {
            final scores = <String,int>{};
            for (final d in affinitySnapshot.data?.docs ?? <QueryDocumentSnapshot<Map<String,dynamic>>>[]) {
              scores[d.id] = (d.data()['score'] as num?)?.toInt() ?? 0;
            }
            return ListView(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
              children: [
                if (coverUrl.isNotEmpty) ...[
                  Text(appL10n.background_world_cover, style: GoogleFonts.notoSerifTc(
                      fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 10),
                  InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () async {
                      final selected = await showDialog<bool>(
                        context: context,
                        builder: (dialogContext) => AlertDialog(
                          title: Text(AppLocalizations.of(dialogContext)!.change_chat_bg),
                          content: Text(appL10n.background_world_cover_confirm),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(dialogContext, false),
                                child: Text(AppLocalizations.of(dialogContext)!.cancelButton)),
                            FilledButton(onPressed: () => Navigator.pop(dialogContext, true),
                                child: Text(AppLocalizations.of(dialogContext)!.confirm_change)),
                          ],
                        ),
                      );
                      if (selected != true || !context.mounted) return;
                      await context.read<ThemeNotifier>().setChatRoomBackground(
                          _backgroundKey, coverUrl, imageContext: context);
                      if (context.mounted) Navigator.pop(context);
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: SizedBox(height: 180, width: double.infinity,
                          child: coverUrl.startsWith('http')
                              ? CachedNetworkImage(imageUrl: coverUrl, fit: BoxFit.cover)
                              : coverUrl.startsWith('assets/')
                              ? Image.asset(coverUrl, fit: BoxFit.cover)
                              : _buildCachedImage(coverUrl)),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
                for (final character in roster)
                  _WorldCharacterPhotos(
                    key: ValueKey(character['id']),
                    character: character,
                    score: scores[(character['id'] ?? '').toString()] ?? 0,
                    sessionId: _backgroundKey,
                  ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildLimitedBackgroundsTab(
      BuildContext context, {
        required String? currentUserId,
        required Color primary,
      }) {
    if (currentUserId == null) {
      return _buildEmptyLimitedState(
        context,
        title: appL10n.background_title_login,
        subtitle: appL10n.background_subtitle_redeem_chat_event,
      );
    }

    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('artifacts')
          .doc(
        const String.fromEnvironment(
          'APP_ID',
          defaultValue: 'lianlianshiguang',
        ),
      )
          .collection('event_progress')
          .doc(currentUserId)
          .collection('events')
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: primary,
            ),
          );
        }

        final items = <_LimitedBackgroundItem>[];

        for (final eventDoc in snapshot.data?.docs ??
            <QueryDocumentSnapshot<Map<String, dynamic>>>[]) {
          final data = eventDoc.data();
          final rawOwned = data['ownedEventItems'];

          if (rawOwned is! Map) continue;

          final owned =
          Map<String, dynamic>.from(rawOwned as Map);

          for (final entry in owned.entries) {
            if (entry.value is! Map) continue;

            final item =
            Map<String, dynamic>.from(entry.value as Map);
            final itemType =
            (item['itemType'] ?? '').toString().trim();

            if (!_isLimitedBackgroundType(itemType)) continue;

            final imageUrl =
            (item['imageUrl'] ?? '').toString().trim();
            if (imageUrl.isEmpty) continue;

            items.add(
              _LimitedBackgroundItem(
                eventId:
                (item['eventId'] ?? eventDoc.id).toString(),
                itemId:
                (item['itemId'] ?? entry.key).toString(),
                name: (item['name'] ?? appL10n.background_world_default_limited).toString(),
                description:
                (item['description'] ?? '').toString(),
                imageUrl: imageUrl,
              ),
            );
          }
        }

        if (items.isEmpty) {
          return _buildEmptyLimitedState(
            context,
            title: appL10n.background_title,
            subtitle: appL10n.background_subtitle_event_shop_redeem_chat,
          );
        }

        return SafeArea(
          top: false,
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
            itemCount: items.length,
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 14,
              crossAxisSpacing: 12,
              childAspectRatio: 0.76,
            ),
            itemBuilder: (context, index) {
              return _buildLimitedBackgroundCard(
                context,
                item: items[index],
                primary: primary,
              );
            },
          ),
        );
      },
    );
  }

  bool _isLimitedBackgroundType(String itemType) {
    return itemType == 'background' ||
        itemType == 'chat_background' ||
        itemType == 'scene_background';
  }

  Widget _buildLimitedBackgroundCard(
      BuildContext context, {
        required _LimitedBackgroundItem item,
        required Color primary,
      }) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () => _showLimitedBackgroundConfirmDialog(
          context,
          item,
        ),
        child: Ink(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: primary.withValues(alpha: 0.12),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.045),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _buildCachedImage(item.imageUrl),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.notoSerifTc(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item.description.trim().isNotEmpty
                            ? item.description
                            : appL10n.background_is_limited_background_type_message_chat_event,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.notoSerifTc(
                          fontSize: 10,
                          height: 1.4,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.48),
                        ),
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
  }

  Widget _buildEmptyLimitedState(
      BuildContext context, {
        required String title,
        required String subtitle,
      }) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.notoSerifTc(
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: GoogleFonts.notoSerifTc(
                fontSize: 11,
                height: 1.6,
                color:
                theme.colorScheme.onSurface.withValues(alpha: 0.48),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLimitedBackgroundConfirmDialog(
      BuildContext pageContext,
      _LimitedBackgroundItem item,
      ) {
    final l10n = AppLocalizations.of(pageContext)!;

    showDialog(
      context: pageContext,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          l10n.change_chat_bg,
          style: GoogleFonts.notoSerifTc(
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          appL10n.background_is_limited_background_type_message_current_chat(item.name),
          style: GoogleFonts.notoSerifTc(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              l10n.cancelButton,
              style: GoogleFonts.notoSerifTc(
                color: Colors.grey,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              await Provider.of<ThemeNotifier>(
                pageContext,
                listen: false,
              ).setChatRoomBackground(
                _backgroundKey,
                item.imageUrl,
                imageContext: pageContext,
              );

              if (!dialogContext.mounted) return;
              Navigator.pop(dialogContext);

              if (pageContext.mounted) {
                Navigator.pop(pageContext);
              }
            },
            child: Text(
              l10n.confirm_change,
              style: GoogleFonts.notoSerifTc(),
            ),
          ),
        ],
      ),
    );
  }

  List<CharacterPhoto> _resolvePhotoList(
      BuildContext context,
      AsyncSnapshot<QuerySnapshot> photoSnapshot,
      ) {
    final l10n = AppLocalizations.of(context)!;

    if (photoSnapshot.hasData && photoSnapshot.data!.docs.isNotEmpty) {
      return photoSnapshot.data!.docs
          .map((doc) => CharacterPhoto.fromFirestore(doc))
          .toList();
    }

    if (widget.character!.gallery != null &&
        widget.character!.gallery!.isNotEmpty) {
      return List<CharacterPhoto>.from(widget.character!.gallery!);
    }

    if (widget.character!.avatarPath.trim().isEmpty) {
      return <CharacterPhoto>[];
    }

    return [
      CharacterPhoto(
        imageUrl: widget.character!.avatarPath,
        requiredAffection: 0,
        description: l10n.first_encounter,
      ),
    ];
  }

  Widget _buildAlbumCard({
    required BuildContext context,
    required List<CharacterPhoto> cgList,
    required int maxGlobalAffection,
    required int currentIndex,
  }) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final onSurface = theme.colorScheme.onSurface;
    final hasMultiplePhotos = cgList.length > 1;
    final l10n = AppLocalizations.of(context)!;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: primary.withValues(alpha: 0.18),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.055),
            blurRadius: 22,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    PageView.builder(
                      controller: _pageController,
                      itemCount: cgList.length,
                      onPageChanged: (index) {
                        setState(() => _currentPhotoIndex = index);
                        _precacheNearbyPhotos(cgList, index);
                      },
                      itemBuilder: (context, index) {
                        final cg = cgList[index];
                        final isUnlocked =
                            maxGlobalAffection >= cg.requiredAffection;

                        return GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            if (isUnlocked) {
                              _showConfirmDialog(context, cg);
                            } else {
                              final l10n = AppLocalizations.of(context)!;
                              ToastUtils.showCenterToast(
                                context,
                                l10n.affection_required_to_unlock(
                                  cg.requiredAffection,
                                ),
                              );
                            }
                          },
                          child: _buildPhotoPage(
                            context: context,
                            cg: cg,
                            isUnlocked: isUnlocked,
                          ),
                        );
                      },
                    ),
                    if (hasMultiplePhotos)
                      Positioned(
                        right: 14,
                        top: 14,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.34),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Text(
                            '${currentIndex + 1} / ${cgList.length}',
                            style: GoogleFonts.notoSerifTc(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    if (hasMultiplePhotos && currentIndex > 0)
                      Positioned(
                        left: 12,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: _buildArrowButton(
                            icon: Icons.chevron_left_rounded,
                            onTap: () => _goToPhoto(currentIndex - 1),
                          ),
                        ),
                      ),
                    if (hasMultiplePhotos &&
                        currentIndex < cgList.length - 1)
                      Positioned(
                        right: 12,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: _buildArrowButton(
                            icon: Icons.chevron_right_rounded,
                            onTap: () => _goToPhoto(currentIndex + 1),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 14, 12, 2),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 28,
                    height: 1,
                    color: primary.withValues(alpha: 0.22),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    l10n.default_photo_desc,
                    style: GoogleFonts.notoSerifTc(
                      color: onSurface.withValues(alpha: 0.78),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.3,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 28,
                    height: 1,
                    color: primary.withValues(alpha: 0.22),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoPage({
    required BuildContext context,
    required CharacterPhoto cg,
    required bool isUnlocked,
  }) {
    final l10n = AppLocalizations.of(context)!;

    if (isUnlocked) {
      return _buildCachedImage(cg.imageUrl);
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: 9, sigmaY: 9),
          child: _buildCachedImage(cg.imageUrl),
        ),
        Container(color: Colors.black.withValues(alpha: 0.38)),
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.lock_outline_rounded,
                color: Colors.white,
                size: 40,
              ),
              const SizedBox(height: 10),
              Text(
                l10n.unlock_affection_requirement(cg.requiredAffection),
                textAlign: TextAlign.center,
                style: GoogleFonts.notoSerifTc(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCachedImage(String rawPath) {
    final path = rawPath.trim();

    if (path.isEmpty) {
      return _imageFallback();
    }

    if (path.startsWith('http://') || path.startsWith('https://')) {
      return CachedNetworkImage(
        imageUrl: path,
        fit: BoxFit.cover,
        fadeInDuration: const Duration(milliseconds: 120),
        fadeOutDuration: const Duration(milliseconds: 80),
        placeholder: (_, __) => Container(
          color: Colors.grey.shade100,
          alignment: Alignment.center,
          child: const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 1.8),
          ),
        ),
        errorWidget: (_, __, ___) => _imageFallback(),
      );
    }

    if (path.startsWith('assets/')) {
      return Image.asset(
        path,
        fit: BoxFit.cover,
        filterQuality: FilterQuality.medium,
        errorBuilder: (_, __, ___) => _imageFallback(),
      );
    }

    if (!kIsWeb) {
      final file = File(path);
      if (file.existsSync()) {
        return Image.file(
          file,
          fit: BoxFit.cover,
          filterQuality: FilterQuality.medium,
          errorBuilder: (_, __, ___) => _imageFallback(),
        );
      }
    }

    return _imageFallback();
  }

  Widget _imageFallback() {
    return Container(
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: const SizedBox.shrink(),
    );
  }

  Widget _buildArrowButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white.withValues(alpha: 0.82),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 46,
          height: 46,
          child: Icon(
            icon,
            color: Colors.black.withValues(alpha: 0.62),
            size: 30,
          ),
        ),
      ),
    );
  }

  void _goToPhoto(int index) {
    if (!_pageController.hasClients) return;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
    );
  }

  void _precacheNearbyPhotos(
      List<CharacterPhoto> photos,
      int currentIndex,
      ) {
    final indices = <int>{
      currentIndex,
      if (currentIndex > 0) currentIndex - 1,
      if (currentIndex < photos.length - 1) currentIndex + 1,
    };

    for (final index in indices) {
      final path = photos[index].imageUrl.trim();
      if (path.isEmpty) continue;

      ImageProvider? provider;
      if (path.startsWith('http://') || path.startsWith('https://')) {
        provider = CachedNetworkImageProvider(path);
      } else if (path.startsWith('assets/')) {
        provider = AssetImage(path);
      } else if (!kIsWeb) {
        final file = File(path);
        if (file.existsSync()) provider = FileImage(file);
      }

      if (provider != null && mounted) {
        precacheImage(provider, context).catchError((_) {});
      }
    }
  }

  void _showResetDialog(BuildContext pageContext) {
    final l10n = AppLocalizations.of(pageContext)!;

    showDialog(
      context: pageContext,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          l10n.reset_bg_title,
          style: GoogleFonts.notoSerifTc(fontWeight: FontWeight.w600),
        ),
        content: Text(
          l10n.reset_bg_content,
          style: GoogleFonts.notoSerifTc(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              l10n.cancelButton,
              style: GoogleFonts.notoSerifTc(color: Colors.grey),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              await Provider.of<ThemeNotifier>(
                pageContext,
                listen: false,
              ).resetChatRoomBackground(_backgroundKey);

              if (!dialogContext.mounted) return;
              Navigator.pop(dialogContext);

              ToastUtils.showCenterToast(
                pageContext,
                l10n.reset_bg_success,
              );
            },
            child: Text(
              l10n.confirm_reset,
              style: GoogleFonts.notoSerifTc(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  void _showConfirmDialog(
      BuildContext pageContext,
      CharacterPhoto cg,
      ) {
    final l10n = AppLocalizations.of(pageContext)!;

    showDialog(
      context: pageContext,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          l10n.change_chat_bg,
          style: GoogleFonts.notoSerifTc(fontWeight: FontWeight.w600),
        ),
        content: Text(
          l10n.confirm_change_chat_bg(
            cg.description,
            widget.character!.name,
          ),
          style: GoogleFonts.notoSerifTc(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              l10n.cancelButton,
              style: GoogleFonts.notoSerifTc(color: Colors.grey),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              await Provider.of<ThemeNotifier>(
                pageContext,
                listen: false,
              ).setChatRoomBackground(
                _backgroundKey,
                cg.imageUrl,
                imageContext: pageContext,
              );

              if (!dialogContext.mounted) return;
              Navigator.pop(dialogContext);

              if (pageContext.mounted) {
                Navigator.pop(pageContext);
              }
            },
            child: Text(
              l10n.confirm_change,
              style: GoogleFonts.notoSerifTc(),
            ),
          ),
        ],
      ),
    );
  }
}

class _WorldCharacterPhotos extends StatelessWidget {
  const _WorldCharacterPhotos({super.key, required this.character, required this.score, required this.sessionId});
  final Map<String,dynamic> character;
  final int score;
  final String sessionId;

  @override
  Widget build(BuildContext context) {
    final id = (character['id'] ?? '').toString();
    final name = (character['name'] ?? appL10n.background_world_default_character).toString();
    final fallback = (character['avatarUrl'] ?? '').toString().trim();
    final app = FirebaseFirestore.instance.collection('artifacts').doc(
        const String.fromEnvironment('APP_ID', defaultValue: 'lianlianshiguang'));
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(name, style: GoogleFonts.notoSerifTc(fontWeight: FontWeight.w600,fontSize:16))),
        FutureBuilder<QuerySnapshot<Map<String,dynamic>>>(
          future: app.collection('public_characters').doc(id)
              .collection('photos').orderBy('requiredAffection').get(),
          builder: (context, photoSnapshot) {
            final photos = <Map<String,dynamic>>[];
            if (photoSnapshot.hasData) {
              for (final d in photoSnapshot.data!.docs) {
                final data=d.data();
                final url=(data['imageUrl'] ?? '').toString();
                if (url.isNotEmpty) photos.add(data);
              }
            }
            // 未配置公共角色照片時，只展示世界正式角色的預設圖。
            if (photos.isEmpty && fallback.isNotEmpty) {
              photos.add({'imageUrl': fallback, 'requiredAffection': 0});
            }
            if (photos.isEmpty) {
              return Text(appL10n.background_world_no_character_photos);
            }
            return SizedBox(height: 185, child: ListView.separated(
              scrollDirection: Axis.horizontal, itemCount: photos.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final photo=photos[index];
                final requiredScore=(photo['requiredAffection'] as num?)?.toInt() ?? 0;
                final unlocked=score>=requiredScore;
                final url=(photo['imageUrl'] ?? '').toString();
                return InkWell(
                  onTap: () async {
                    if (!unlocked) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(appL10n.background_world_unlock_required(requiredScore))));
                      return;
                    }
                    final ok=await showDialog<bool>(context:context,builder:(c)=>AlertDialog(
                        title: Text(AppLocalizations.of(c)!.change_chat_bg),
                        content:Text(appL10n.background_world_character_confirm(name)),
                        actions:[TextButton(onPressed:()=>Navigator.pop(c,false),child:Text(appL10n.cancel)),
                          FilledButton(onPressed:()=>Navigator.pop(c,true),child:Text(appL10n.confirm))]));
                    if (ok != true || !context.mounted) return;
                    await context.read<ThemeNotifier>().setChatRoomBackground(sessionId,url,imageContext: context);
                    if (context.mounted) Navigator.pop(context);
                  },
                  child: ClipRRect(borderRadius:BorderRadius.circular(14),child:SizedBox(
                      width:130,child:Stack(fit:StackFit.expand,children:[
                    if (url.startsWith('http')) CachedNetworkImage(imageUrl:url,fit:BoxFit.cover)
                    else if (url.startsWith('assets/')) Image.asset(url,fit:BoxFit.cover)
                    else const ColoredBox(color:Colors.black12),
                    if (!unlocked) Container(color:Colors.black54,alignment:Alignment.center,
                        child:Column(mainAxisSize:MainAxisSize.min,children:[
                          const Icon(Icons.lock_outline,color:Colors.white),
                          Text(appL10n.background_world_affection_count(requiredScore),style:const TextStyle(color:Colors.white))])),
                  ]))),
                );
              },
            ));
          },
        ),
      ]),
    );
  }
}

class _LimitedBackgroundItem {
  final String eventId;
  final String itemId;
  final String name;
  final String description;
  final String imageUrl;

  const _LimitedBackgroundItem({
    required this.eventId,
    required this.itemId,
    required this.name,
    required this.description,
    required this.imageUrl,
  });
}