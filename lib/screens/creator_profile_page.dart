import 'dart:async';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart'; // 🌟 記得加這個來判斷身分
import 'package:cached_network_image/cached_network_image.dart'; // 🌟 讀取雲端圖片用
import '../services/daily_task_service.dart';
import '../utils/character_navigator.dart';
import 'character_profile_page.dart';
import 'character_model.dart';
import 'creator_studio_page.dart'; // ✨ 總裁的秘密工作室檔案！
import '../services/app_constants.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';
import '../models/moment_model.dart';
import 'moment_card.dart';
import 'moment_detail_page.dart';
import 'profile_connections_page.dart';
import 'edit_moment_page.dart';
import '../services/toast_utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:intl/intl.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'world_discovery_page.dart';
import '../widgets/user_avatar_with_frame.dart';
import '../utils/image_utils.dart';
import '../services/profile_cache_service.dart';

//創作者公開頁面
class CreatorProfilePage extends StatefulWidget {
  final String creatorId;
  final String creatorName;
  final String APP_ID = AppConfig.appId;

  const CreatorProfilePage({
    super.key,
    required this.creatorId,
    this.creatorName = '',
  });

  @override
  State<CreatorProfilePage> createState() => _CreatorProfilePageState();
}

class _CreatorProfilePageState extends State<CreatorProfilePage> {
  String get creatorId => widget.creatorId;
  String get creatorName => widget.creatorName;
  String get APP_ID => widget.APP_ID;
  String? _viewer;
  StreamSubscription<User?>? _authSubscription;
  late Stream<DocumentSnapshot<Map<String, dynamic>>> _profileStream;
  Stream<QuerySnapshot<Map<String, dynamic>>>? _blockedStream;
  Stream<DocumentSnapshot<Map<String, dynamic>>>? _followStream;
  late Stream<List<Character>> _charactersStream;
  late Stream<QuerySnapshot<Map<String, dynamic>>> _momentsStream;
  String _selectedMomentFilter = 'all';

  void _bindStreams() {
    final db = FirebaseFirestore.instance;
    final artifact = db.collection('artifacts').doc(AppConfig.appId);
    final target = creatorId;
    final viewer = _viewer;
    _profileStream = db.collection('users').doc(target).snapshots();
    _blockedStream = viewer == null ? null : db.collection('users')
        .doc(viewer).collection('blockedCharacters').snapshots();
    _followStream = viewer == null ? null : db.collection('users')
        .doc(viewer).collection('following').doc(target).snapshots();
    _charactersStream = artifact.collection('public_characters')
        .where('createdBy', isEqualTo: target).snapshots().asyncMap((snapshot) =>
        Future.wait(snapshot.docs.map((doc) => Character.fromFirestoreAsync(doc))));
    _momentsStream = artifact.collection('moments').where('createdBy', isEqualTo: target)
        .orderBy('createdAt', descending: true).snapshots();
    _selectedMomentFilter = 'all';
  }

  @override
  void initState() {
    super.initState();
    _viewer = FirebaseAuth.instance.currentUser?.uid;
    _bindStreams();
    _authSubscription = FirebaseAuth.instance.authStateChanges().listen((user) {
      if (!mounted || user?.uid == _viewer) return;
      setState(() { _viewer = user?.uid; _bindStreams(); });
    });
  }

  @override
  void didUpdateWidget(covariant CreatorProfilePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.creatorId != creatorId) _bindStreams();
  }

  @override
  void dispose() { _authSubscription?.cancel(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final String? currentUserId =
        FirebaseAuth.instance.currentUser?.uid;

    if (currentUserId != _viewer) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final bool isOwner = currentUserId == creatorId;

    // 1. 先讀取創作者本人的公開資料
    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      key: ValueKey('profile:$creatorId:$_viewer'),
      stream: _profileStream,
      builder: (
          context,
          userSnapshot,
          ) {
        // -----------------------------
        // 創作者顯示資料
        // -----------------------------
        String displayNickname =
        creatorName.trim().isNotEmpty
            ? creatorName.trim()
            : l10n.profilePageCreator;

        String displayPlayerID =
        creatorId.length >= 8
            ? creatorId
            .substring(0, 8)
            .toUpperCase()
            : creatorId.toUpperCase();

        String? photoUrl;
        String? avatarPath;
        String creatorBio = '';
        bool isVerifiedCreator = false;
        List<Map<String, String>> profileLinks = <Map<String, String>>[];

        if (userSnapshot.hasData &&
            userSnapshot.data!.exists) {
          final userData =
          userSnapshot.data!.data()
          as Map<String, dynamic>;

          // 正式認證以三個後端管理欄位共同判斷，避免待審或停權顯示徽章。
          isVerifiedCreator =
              userData['creatorStatus'] == 'approved' &&
                  userData['creatorVerified'] == true &&
                  userData['creatorDashboardEnabled'] == true;

          final String fetchedNickname =
          (userData['nickname'] ?? '')
              .toString()
              .trim();

          final String fetchedDisplayName =
          (userData['displayName'] ?? '')
              .toString()
              .trim();

          if (fetchedNickname.isNotEmpty) {
            displayNickname =
                fetchedNickname;
          } else if (fetchedDisplayName
              .isNotEmpty) {
            displayNickname =
                fetchedDisplayName;
          }

          final String fetchedPlayerID =
          (userData['playerID'] ?? '')
              .toString()
              .trim();

          if (fetchedPlayerID.isNotEmpty) {
            displayPlayerID =
                fetchedPlayerID;
          }

          photoUrl =
          userData['photoURL'] as String?;

          avatarPath =
          userData['avatarPath'] as String?;

          creatorBio =
              (userData['bio'] ?? '')
                  .toString()
                  .trim();

          final rawProfileLinks = userData['profileLinks'];
          profileLinks = rawProfileLinks is List
              ? rawProfileLinks
              .whereType<Map>()
              .map(
                (item) => <String, String>{
              'name': (item['name'] ?? '').toString().trim(),
              'url': (item['url'] ?? '').toString().trim(),
            },
          )
              .where((item) => (item['url'] ?? '').isNotEmpty)
              .toList()
              : <Map<String, String>>[];

          debugPrint(
            '📝 creatorBio：$creatorBio',
          );
        }

        ImageProvider? imageProvider;

        final String finalPath =
        (avatarPath ?? photoUrl ?? '').trim();

        // 舊玩家資料仍可能保存 avatar1.png 等路徑，
        // 統一透過共用工具轉成現行 WebP 資產。
        imageProvider = getAvatarImageProvider(finalPath);

        // =================================================
        // 2. 監聽目前玩家封鎖的角色
        // =================================================
        return StreamBuilder<QuerySnapshot>(
          stream: _blockedStream,
          builder: (
              context,
              blockedSnapshot,
              ) {
            final Set<String>
            blockedCharacterIds =
                blockedSnapshot.data?.docs
                    .map(
                      (doc) => doc.id,
                )
                    .toSet() ??
                    <String>{};

            // =================================================
            // 3. 讀取這位創作者建立的公開角色
            // =================================================
            return StreamBuilder<
                List<Character>>(
              stream: _charactersStream,
              builder: (
                  context,
                  characterSnapshot,
                  ) {
                // 原始角色清單
                final List<Character>
                allCharacters =
                    characterSnapshot.data ??
                        <Character>[];

                // 玩家實際可見角色
                final List<Character>
                characters = currentUserId != null && (!blockedSnapshot.hasData || blockedSnapshot.hasError)
                    ? <Character>[] : allCharacters
                    .where(
                      (character) =>
                  !blockedCharacterIds
                      .contains(
                    character.id,
                  ),
                )
                    .toList();

                return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                  stream: _momentsStream,
                  builder: (context, momentSnapshot) {
                    return Scaffold(
                      backgroundColor: theme.scaffoldBackgroundColor,
                      appBar: AppBar(
                        backgroundColor: theme.scaffoldBackgroundColor,
                        surfaceTintColor: Colors.transparent,
                        elevation: 0,
                        title: Text(
                          l10n.portfolio_title(displayNickname),
                          style: GoogleFonts.notoSerifTc(
                            color: theme.colorScheme.onSurface,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        actions: [
                          if (!isOwner)
                            PopupMenuButton<String>(
                              tooltip: l10n.moreOptions,
                              icon: Icon(
                                Icons.more_vert_rounded,
                                color: theme.colorScheme.onSurface,
                              ),
                              onSelected: (value) async {
                                switch (value) {
                                  case 'report':
                                    await _reportCreator(
                                      context: context,
                                      creatorId: creatorId,
                                      creatorName: displayNickname,
                                    );
                                    break;
                                  case 'block':
                                    final blocked = await _blockCreator(
                                      context: context,
                                      creatorId: creatorId,
                                      creatorName: displayNickname,
                                      characters: characters,
                                    );
                                    if (blocked && context.mounted) {
                                      Navigator.of(context).pop(true);
                                    }
                                    break;
                                }
                              },
                              itemBuilder: (context) => [
                                PopupMenuItem<String>(
                                  value: 'report',
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.flag_outlined,
                                        color: Colors.orange,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        l10n.creator_profile_report_creator,
                                        style: GoogleFonts.notoSerifTc(
                                          fontSize: 13.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                PopupMenuItem<String>(
                                  value: 'block',
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.block_rounded,
                                        color: Colors.redAccent,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        l10n.creator_profile_block_creator,
                                        style: GoogleFonts.notoSerifTc(
                                          fontSize: 13.5,
                                          color: Colors.redAccent,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                      body: Stack(
                        children: [
                          Positioned(
                            left: -18,
                            top: -18,
                            child: IgnorePointer(
                              child: Opacity(
                                opacity: 0.30,
                                child: Image.asset(
                                  'assets/images/creator_public/creator_public_top_left_wash.webp',
                                  width: 180,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            right: -24,
                            top: 24,
                            child: IgnorePointer(
                              child: Opacity(
                                opacity: 0.18,
                                child: Image.asset(
                                  'assets/images/creator_public/creator_public_top_right_botanical.webp',
                                  width: 170,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            left: -26,
                            bottom: 12,
                            child: IgnorePointer(
                              child: Opacity(
                                opacity: 0.12,
                                child: Image.asset(
                                  'assets/images/creator_public/creator_public_bottom_left_botanical.webp',
                                  width: 170,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                          DefaultTabController(
                            length: 4,
                            child: NestedScrollView(
                              // 讓創作者資訊隨頁面捲動，而非在小畫面擠壓 TabBarView。
                              headerSliverBuilder: (context, innerBoxIsScrolled) => [
                                SliverToBoxAdapter(
                                  child: _buildCreatorHeader(
                                    context,
                                    theme,
                                    creatorId: creatorId,
                                    displayNickname: displayNickname,
                                    isVerifiedCreator: isVerifiedCreator,
                                    displayPlayerID: displayPlayerID,
                                    creatorBio: creatorBio,
                                    imageProvider: imageProvider,
                                    isOwner: isOwner,
                                    visibleCharacterIds: characters.map((c) => c.id).toSet(),
                                    charactersLoaded: characterSnapshot.hasData && !characterSnapshot.hasError &&
                                        (currentUserId == null || (blockedSnapshot.hasData && !blockedSnapshot.hasError)),
                                    momentSnapshot: momentSnapshot,
                                  ),
                                ),
                                SliverPersistentHeader(
                                  pinned: true,
                                  delegate: _CreatorPinnedTabsDelegate(
                                    backgroundColor: theme.scaffoldBackgroundColor,
                                    child: _buildCreatorMainTabBar(context, theme, l10n),
                                  ),
                                ),
                              ],
                              body: TabBarView(
                                children: [
                                  _buildCreatorAboutTab(context, theme, creatorBio, profileLinks),
                                  _buildCreatorWorks(
                                    context, theme, l10n, characters, isOwner,
                                    characterSnapshot,
                                  ),
                                  _buildCreatorMomentsTab(
                                    context, theme, creatorId, characters, momentSnapshot,
                                  ),
                                  _CreatorOpenWorldsTab(creatorId: creatorId),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
  Future<void> _reportCreator({
    required BuildContext context,
    required String creatorId,
    required String creatorName,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    final l10n = AppLocalizations.of(context)!;

    if (user == null) {
      ToastUtils.showCenterToast(
        context,
        l10n.creator_profile_report_login_required,
        isError: true,
      );
      return;
    }

    if (user.uid == creatorId) {
      ToastUtils.showCenterToast(
        context,
        l10n.creator_profile_report_self_not_allowed,
        isError: true,
      );
      return;
    }

    final String? reason = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        final theme = Theme.of(dialogContext);

        Widget reasonTile(String value, String label) {
          return ListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            title: Text(
              label,
              style: GoogleFonts.notoSerifTc(
                fontSize: 13.5,
                color: theme.colorScheme.onSurface,
              ),
            ),
            onTap: () => Navigator.pop(dialogContext, value),
          );
        }

        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          title: Text(
            l10n.creator_profile_report_creator,
            style: GoogleFonts.notoSerifTc(
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.creator_profile_report_reason_prompt1(creatorName),
                style: GoogleFonts.notoSerifTc(
                  fontSize: 13,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.68),
                ),
              ),
              const SizedBox(height: 10),
              reasonTile('inappropriate_content', l10n.creator_profile_report_reason_inappropriate),
              reasonTile('harassment', l10n.creator_profile_report_reason_harassment),
              reasonTile('impersonation', l10n.creator_profile_report_reason_impersonation),
              reasonTile('spam',l10n.creator_profile_report_reason_spam),
              reasonTile('other', l10n.genderOther),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                l10n.cancelButton,
                style: GoogleFonts.notoSerifTc(),
              ),
            ),
          ],
        );
      },
    );

    if (reason == null) return;

    try {
      await FirebaseFirestore.instance
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('reports')
          .add({
        'type': 'creator',
        'targetType': 'creator',
        'targetId': creatorId,
        'creatorId': creatorId,
        'creatorName': creatorName,
        'reporterId': user.uid,
        'reason': reason,
        'source': 'creator_profile',
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (!context.mounted) return;

      ToastUtils.showCenterToast(
        context,
        l10n.creator_profile_report_success,
        customIcon: Icons.flag_outlined,
      );
    } catch (e) {
      debugPrint('❌ 檢舉創作者失敗：$e');

      if (!context.mounted) return;

      ToastUtils.showCenterToast(
        context,
        l10n.creator_profile_report_failed,
        isError: true,
      );
    }
  }

  Future<bool> _blockCreator({
    required BuildContext context,
    required String creatorId,
    required String creatorName,
    required List<Character> characters,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    final l10n = AppLocalizations.of(context)!;

    if (user == null) {
      ToastUtils.showCenterToast(
        context,
        l10n.creator_profile_block_login_required,
        isError: true,
      );
      return false;
    }

    if (user.uid == creatorId) {
      ToastUtils.showCenterToast(
        context,
        l10n.creator_profile_block_self_not_allowed,
        isError: true,
      );
      return false;
    }

    final bool confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          title: Row(
            children: [
              const Icon(
                Icons.block_rounded,
                color: Colors.redAccent,
                size: 22,
              ),
              const SizedBox(width: 8),
              Text(
                l10n.creator_profile_block_creator,
                style: GoogleFonts.notoSerifTc(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          content: Text(
            l10n.creator_profile_block_confirm(creatorName),
            style: GoogleFonts.notoSerifTc(
              fontSize: 13.5,
              height: 1.65,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(
                l10n.cancelButton,
                style: GoogleFonts.notoSerifTc(),
              ),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(
                l10n.dialog_title_block,
                style: GoogleFonts.notoSerifTc(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    ) ??
        false;

    if (!confirmed) return false;

    try {
      final db = FirebaseFirestore.instance;
      final batch = db.batch();

      final blockedCreatorRef = db
          .collection('users')
          .doc(user.uid)
          .collection('blockedCreators')
          .doc(creatorId);

      batch.set(
        blockedCreatorRef,
        {
          'creatorId': creatorId,
          'creatorName': creatorName,
          'blockedAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );

      // 先讀取目前已經手動封鎖的角色。
      // 若玩家之前單獨封鎖過某角色，不覆蓋其 source，
      // 這樣日後「解除封鎖創作者」時不會誤解封該角色。
      final existingBlockedSnapshot = await db
          .collection('users')
          .doc(user.uid)
          .collection('blockedCharacters')
          .get();

      final existingBlockedIds =
      existingBlockedSnapshot.docs.map((doc) => doc.id).toSet();

      // 封鎖創作者時，將「尚未被單獨封鎖」的現有公開角色
      // 加入 creator_block；之後新建立的角色則由 blockedCreators
      // 在邂逅 / 搜尋頁直接依 createdBy 過濾。
      for (final character in characters) {
        if (existingBlockedIds.contains(character.id)) {
          continue;
        }

        final blockedCharacterRef = db
            .collection('users')
            .doc(user.uid)
            .collection('blockedCharacters')
            .doc(character.id);

        batch.set(
          blockedCharacterRef,
          {
            'characterId': character.id,
            'characterName': character.name,
            'name': character.name,
            'avatarPath': character.avatarPath,
            'creatorId': creatorId,
            'blockedAt': FieldValue.serverTimestamp(),
            'source': 'creator_block',
          },
        );
      }

      await batch.commit();

      if (!context.mounted) return true;

      ToastUtils.showCenterToast(
        context,
        l10n.creator_profile_block_success(creatorName),
        customIcon: Icons.block_rounded,
      );

      return true;
    } catch (e) {
      debugPrint('❌ 封鎖創作者失敗：$e');

      if (!context.mounted) return false;

      ToastUtils.showCenterToast(
        context,
        l10n.creator_profile_block_failed,
        isError: true,
      );

      return false;
    }
  }

  Widget _buildCreatorMainTabBar(
      BuildContext context,
      ThemeData theme,
      AppLocalizations l10n,
      ) {
    final desktop = kIsWeb && MediaQuery.sizeOf(context).width >= 850;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1072),
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            TabBar(
              labelColor: theme.colorScheme.primary,
              unselectedLabelColor:
              theme.colorScheme.onSurface.withValues(alpha: 0.48),
              indicatorColor: desktop ? theme.colorScheme.primary : Colors.transparent,
              indicatorWeight: desktop ? 3 : 2,
              indicatorSize: TabBarIndicatorSize.label,
              dividerColor: Colors.transparent,
              overlayColor: const WidgetStatePropertyAll(Colors.transparent),
              labelStyle: GoogleFonts.notoSerifTc(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: GoogleFonts.notoSerifTc(
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
              ),
              tabs: [
                Tab(text: l10n.profilePageTabBio),
                Tab(text: l10n.profilePageTabCharacters),
                Tab(text: l10n.profilePageTabMoments),
                Tab(text: l10n.creator_profile_open_worlds),
              ],
            ),
            if (!desktop) Positioned(
              bottom: 0,
              child: IgnorePointer(
                child: Opacity(
                  opacity: 0.72,
                  child: Image.asset(
                    'assets/images/creator_public/creator_public_tab_ornament.webp',
                    width: 92,
                    height: 12,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCreatorAboutTab(
      BuildContext context,
      ThemeData theme,
      String creatorBio,
      List<Map<String, String>> profileLinks,
      ) {
    final l10n = AppLocalizations.of(context)!;
    final primary = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onSurface;

    final screenWidth = MediaQuery.sizeOf(context).width;
    final desktopInset = kIsWeb && screenWidth >= 850
        ? ((screenWidth - 1000) / 2).clamp(24.0, 500.0).toDouble() : 18.0;

    final visibleLinks = profileLinks
        .where((item) => (item['url'] ?? '').trim().isNotEmpty)
        .toList();

    if (creatorBio.trim().isEmpty && visibleLinks.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
            kIsWeb && screenWidth >= 850 ? desktopInset : 24,
            34, kIsWeb && screenWidth >= 850 ? desktopInset : 24, 40),
        children: [
          const SizedBox(height: 34),
          Center(
            child: Image.asset(
              'assets/images/creator_public/creator_public_avatar_branch.webp',
              width: 72,
              fit: BoxFit.contain,
              opacity: const AlwaysStoppedAnimation(0.42),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            l10n.creatorProfileNoBio,
            textAlign: TextAlign.center,
            style: GoogleFonts.notoSerifTc(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.creatorProfileNoBioHint,
            textAlign: TextAlign.center,
            style: GoogleFonts.notoSerifTc(
              fontSize: 13,
              height: 1.6,
              color: textColor.withValues(alpha: 0.50),
            ),
          ),
        ],
      );
    }

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(desktopInset, 22, desktopInset, 42),
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(22, 22, 22, 26),
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: primary.withValues(alpha: 0.14),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: primary.withValues(alpha: 0.045),
                blurRadius: 18,
                offset: const Offset(0, 7),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                right: -2,
                bottom: -8,
                child: IgnorePointer(
                  child: Opacity(
                    opacity: 0.20,
                    child: Image.asset(
                      'assets/images/creator_public/creator_public_bottom_right_ink.webp',
                      width: 105,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 34),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.profilePageAboutMe,
                      style: GoogleFonts.notoSerifTc(
                        color: primary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (creatorBio.trim().isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Text(
                        creatorBio,
                        style: GoogleFonts.notoSerifTc(
                          color: textColor.withValues(alpha: 0.78),
                          fontSize: 13.5,
                          height: 1.85,
                        ),
                      ),
                    ],
                    if (visibleLinks.isNotEmpty) ...[
                      if (creatorBio.trim().isNotEmpty)
                        const SizedBox(height: 20)
                      else
                        const SizedBox(height: 14),
                      ...visibleLinks.map((item) {
                        final name = (item['name'] ?? '').trim();
                        final url = (item['url'] ?? '').trim();

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Flexible(
                                flex: 0,
                                child: Text(
                                  name.isEmpty
                                      ? l10n.profile_link_default_name
                                      : name,
                                  style: GoogleFonts.notoSerifTc(
                                    fontSize: 13,
                                    height: 1.55,
                                    fontWeight: FontWeight.w600,
                                    color: textColor.withValues(alpha: 0.78),
                                  ),
                                ),
                              ),
                              Text(
                                ': ',
                                style: GoogleFonts.notoSerifTc(
                                  fontSize: 13,
                                  height: 1.55,
                                  color: textColor.withValues(alpha: 0.62),
                                ),
                              ),
                              Expanded(
                                child: InkWell(
                                  onTap: () => _openCreatorProfileLink(
                                    context,
                                    url,
                                  ),
                                  borderRadius: BorderRadius.circular(6),
                                  child: Padding(
                                    padding:
                                    const EdgeInsets.symmetric(vertical: 2),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            url,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.notoSerifTc(
                                              fontSize: 13,
                                              height: 1.55,
                                              color: primary,
                                              decoration:
                                              TextDecoration.underline,
                                              decorationColor: primary
                                                  .withValues(alpha: 0.45),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        Icon(
                                          Icons.open_in_new_rounded,
                                          size: 14,
                                          color:
                                          primary.withValues(alpha: 0.68),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _openCreatorProfileLink(
      BuildContext context,
      String rawUrl,
      ) async {
    final l10n = AppLocalizations.of(context)!;

    String normalized = rawUrl.trim();
    if (normalized.isEmpty) return;

    if (!normalized.startsWith('http://') &&
        !normalized.startsWith('https://')) {
      normalized = 'https://$normalized';
    }

    final uri = Uri.tryParse(normalized);

    if (uri == null ||
        !(uri.scheme == 'http' || uri.scheme == 'https') ||
        uri.host.isEmpty) {
      if (!context.mounted) return;

      ToastUtils.showCenterToast(
        context,
        l10n.profile_link_invalid,
        isError: true,
      );
      return;
    }

    try {
      final opened = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!opened && context.mounted) {
        ToastUtils.showCenterToast(
          context,
          l10n.profile_link_open_failed,
          isError: true,
        );
      }
    } catch (e) {
      debugPrint('❌ 開啟創作者個人連結失敗：$e');

      if (!context.mounted) return;

      ToastUtils.showCenterToast(
        context,
        l10n.profile_link_open_failed,
        isError: true,
      );
    }
  }

  Widget _buildCreatorMomentsTab(
      BuildContext context,
      ThemeData theme,
      String creatorId,
      List<Character> characters,
      AsyncSnapshot<QuerySnapshot<Map<String, dynamic>>> snapshot,
      ) {
    final String currentUserId =
        FirebaseAuth.instance.currentUser?.uid ?? '';
    final l10n = AppLocalizations.of(context)!;
    final selectedFilter = _selectedMomentFilter;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            16,
            14,
            16,
            8,
          ),
          child: Row(
            children: [
              Expanded(
                child: _buildCreatorMomentFilter(
                  context: context,
                  label: l10n.profilePageFilterAll,
                  value: 'all',
                  selectedValue: selectedFilter,
                  onSelected: (value) {
                    setState(() {
                      _selectedMomentFilter = value;
                    });
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildCreatorMomentFilter(
                  context: context,
                  label: l10n.profilePageFilterCreator,
                  value: 'creator',
                  selectedValue: selectedFilter,
                  onSelected: (value) {
                    setState(() {
                      _selectedMomentFilter = value;
                    });
                  },
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _buildCreatorMomentFilter(
                  context: context,
                  label: l10n.profilePageTabCharacters,
                  value: 'character',
                  selectedValue: selectedFilter,
                  onSelected: (value) {
                    setState(() {
                      _selectedMomentFilter = value;
                    });
                  },
                ),
              ),
            ],
          ),
        ),

        Expanded(
          child: Builder(builder: (context) {
            if (!snapshot.hasData && !snapshot.hasError) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (snapshot.hasError) {
              debugPrint(
                '❌ 公開工作坊動態讀取失敗：'
                    '${snapshot.error}',
              );

              return _buildCreatorMomentEmptyState(
                theme: theme,
                icon: Icons.error_outline_rounded,
                title: l10n.profilePageMomentsLoadFailed,
                description: l10n.profilePageTryAgainLater,
                isError: true,
              );
            }

            final docs =
                snapshot.data?.docs ?? [];

            final Set<String> visibleCharacterIds =
            characters
                .map(
                  (character) => character.id,
            )
                .toSet();

            final allMoments = docs
                .map(
                  (doc) =>
                  Moment.fromFirestore(doc),
            )
                .where(
                  (moment) {
                if (moment.isPublic != true) {
                  return false;
                }

                // 創作者本人發文保留
                if (moment.isCreatorPost) {
                  return true;
                }

                // 角色發文只顯示未被封鎖的角色
                return visibleCharacterIds.contains(
                  moment.authorId,
                );
              },
            )
                .toList();

            final filteredMoments =
            allMoments.where((moment) {
              switch (selectedFilter) {
                case 'creator':
                  return moment.isCreatorPost;

                case 'character':
                  return !moment.isCreatorPost;

                case 'all':
                default:
                  return true;
              }
            }).toList();

            if (filteredMoments.isEmpty) {
              String title;
              String description;

              switch (selectedFilter) {
                case 'creator':
                  title = l10n.creatorProfileNoCreatorMoments;
                  description =
                      l10n.creatorProfileNoCreatorMomentsHint;
                  break;

                case 'character':
                  title = l10n.creatorProfileNoCharacterMoments;
                  description =
                      l10n.creatorProfileNoCharacterMomentsHint;
                  break;

                case 'all':
                default:
                  title = l10n.creatorProfileNoPublicMoments;
                  description =
                      l10n.creatorProfileNoPublicMomentsHint;
              }

              return _buildCreatorMomentEmptyState(
                theme: theme,
                icon:
                Icons.dynamic_feed_outlined,
                title: title,
                description: description,
              );
            }

            return ListView.builder(
              physics:
              const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(
                top: 4,
                bottom: 24,
              ),
              itemCount:
              filteredMoments.length,
              itemBuilder: (
                  context,
                  index,
                  ) {
                final moment =
                filteredMoments[index];

                return Center(child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth:
                  kIsWeb && MediaQuery.sizeOf(context).width >= 850
                      ? 760 : double.infinity),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => MomentDetailPage(postId: moment.id)),
                    ),
                    child: MomentCard(
                      key: ValueKey(moment.id),
                      moment: moment,
                      currentUserId:
                      currentUserId,
                      showFeatureTips: false,

                      // MomentCard 自己會處理按讚資料；
                      // 工作坊不另外累加每日任務。
                      onLikeTapped: () async {
                        final result =
                        await DailyTaskService.recordMomentLike(
                          momentId: moment.id,
                        );

                        if (!context.mounted) return;

                        if (result.completedNow) {
                          ToastUtils.showCenterToast(
                            context,
                            AppLocalizations.of(context)!
                                .task_social_tour_complete,
                            customIcon: Icons.tour_rounded,
                          );
                        }
                      },
                      onEditTapped: () {
                        _editCreatorMoment(
                          context,
                          moment,
                        );
                      },

                      onDeleteTapped: () {
                        _deleteCreatorMoment(
                          context,
                          creatorId,
                          moment.id,
                        );
                      },

                      onAvatarTapped: () {
                        _openCreatorMomentAuthor(
                          context: context,
                          moment: moment,
                          characters: characters,
                        );
                      },
                    ),
                  ),
                ));
              },
            );
          }),
        ),
      ],
    );
  }
  Widget _buildCreatorMomentFilter({
    required BuildContext context,
    required String label,
    required String value,
    required String selectedValue,
    required ValueChanged<String> onSelected,
  }) {
    final theme = Theme.of(context);
    final bool isSelected =
        selectedValue == value;

    return InkWell(
      onTap: () {
        if (!isSelected) {
          onSelected(value);
        }
      },
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration:
        const Duration(milliseconds: 180),
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? theme.colorScheme.primary.withValues(alpha: 0.10)
              : theme.scaffoldBackgroundColor.withValues(alpha: 0.84),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: theme.colorScheme.primary.withValues(
              alpha: isSelected ? 0.32 : 0.12,
            ),
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.notoSerifTc(
            fontSize: 12.5,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected
                ? theme.colorScheme.primary
                : theme.colorScheme.onSurface.withValues(alpha: 0.62),
          ),
        ),
      ),
    );
  }
  Widget _buildCreatorMomentEmptyState({
    required ThemeData theme,
    required IconData icon,
    required String title,
    required String description,
    bool isError = false,
  }) {
    return ListView(
      physics:
      const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(24),
      children: [
        const SizedBox(height: 50),
        Icon(
          icon,
          size: 58,
          color: isError
              ? theme.colorScheme.error
              .withValues(alpha: 0.55)
              : theme.colorScheme.primary
              .withValues(alpha: 0.40),
        ),
        const SizedBox(height: 16),
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          description,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            height: 1.5,
            color: theme.colorScheme.onSurface
                .withValues(alpha: 0.55),
          ),
        ),
      ],
    );
  }
  Future<void> _openCreatorMomentAuthor({
    required BuildContext context,
    required Moment moment,
    required List<Character> characters,
  }) async {
    // 創作者本人發文，目前停留在工作坊即可
    if (moment.isCreatorPost) {
      return;
    }

    await CharacterNavigator.open(
      context,
      characterId: moment.authorId,
      fallbackName: moment.authorName,
    );
  }
  Future<void> _editCreatorMoment(
      BuildContext context,
      Moment moment,
      ) async {
    final currentUser =
        FirebaseAuth.instance.currentUser;

    if (currentUser == null ||
        moment.createdBy != currentUser.uid) {
      return;
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditMomentPage(
          momentToEdit: moment,
        ),
      ),
    );
  }
  Future<void> _deleteCreatorMoment(
      BuildContext context,
      String creatorId,
      String momentId,
      ) async {
    final l10n = AppLocalizations.of(context)!;
    final currentUser =
        FirebaseAuth.instance.currentUser;

    if (currentUser == null ||
        currentUser.uid != creatorId) {
      return;
    }

    final bool confirm =
        await showDialog<bool>(
          context: context,
          builder: (dialogContext) {
            return AlertDialog(
              title:  Text(l10n.profilePageDeleteMomentTitle),
              content:  Text(
                l10n.profilePageDeleteMomentConfirm,
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(
                      dialogContext,
                      false,
                    );
                  },
                  child:  Text(l10n.cancelButton),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(
                      dialogContext,
                      true,
                    );
                  },
                  child:  Text(
                    l10n.profilePageDelete,
                    style: TextStyle(
                      color: Colors.redAccent,
                    ),
                  ),
                ),
              ],
            );
          },
        ) ??
            false;

    if (!confirm) return;

    try {
      await FirebaseFirestore.instance
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('moments')
          .doc(momentId)
          .delete();

      if (!context.mounted) return;

      ToastUtils.showCenterToast(
        context,
        l10n.profilePageMomentDeleted,
        customIcon:
        Icons.delete_outline_rounded,
      );
    } catch (e) {
      debugPrint('❌ 刪除工作坊動態失敗：$e');

      if (!context.mounted) return;

      ToastUtils.showCenterToast(
        context,
        l10n.profilePageDeleteFailed,
        isError: true,
      );
    }
  }
  Widget _buildCreatorHeader(
      BuildContext context,
      ThemeData theme, {
        required String creatorId,
        required String displayNickname,
        required bool isVerifiedCreator,
        required String displayPlayerID,
        required String creatorBio,
        required ImageProvider? imageProvider,
        required bool isOwner,
        required Set<String> visibleCharacterIds,
        required bool charactersLoaded,
        required AsyncSnapshot<QuerySnapshot<Map<String, dynamic>>> momentSnapshot,
      }) {
    final l10n = AppLocalizations.of(context)!;
    final primaryColor = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onSurface;
    final subTextColor = textColor.withValues(alpha: 0.52);

    final desktop = kIsWeb && MediaQuery.sizeOf(context).width >= 850;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1120),
        child: Padding(
          padding: EdgeInsets.fromLTRB(desktop ? 24 : 18, desktop ? 28 : 18,
              desktop ? 24 : 18, desktop ? 18 : 16),
          child: Container(
            padding: desktop ? const EdgeInsets.fromLTRB(28, 26, 28, 24) : EdgeInsets.zero,
            decoration: desktop ? BoxDecoration(
              color: theme.colorScheme.surface.withValues(alpha: 0.88),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: primaryColor.withValues(alpha: 0.16)),
              boxShadow: [BoxShadow(
                color: primaryColor.withValues(alpha: 0.07),
                blurRadius: 24, offset: const Offset(0, 8),
              )],
            ) : null,
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: desktop ? 124 : 104,
                      height: desktop ? 124 : 104,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: primaryColor.withValues(alpha: 0.22),
                                  width: 1.2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: primaryColor.withValues(alpha: 0.08),
                                    blurRadius: 14,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: UserAvatarWithFrame(
                                key: ValueKey('creator_header_$creatorId'),
                                userId: creatorId,
                                avatarImage: imageProvider,
                                size: desktop ? 124 : 104,
                                avatarRadius: desktop ? 55 : 46,
                                frameScale: 1.15,
                                backgroundColor:
                                primaryColor.withValues(alpha: 0.08),
                                fallbackChild: Icon(
                                  Icons.person_rounded,
                                  size: 44,
                                  color: primaryColor.withValues(alpha: 0.32),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            left: -14,
                            bottom: -4,
                            child: IgnorePointer(
                              child: Opacity(
                                opacity: 0.66,
                                child: Image.asset(
                                  'assets/images/creator_public/creator_public_avatar_branch.webp',
                                  width: 58,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: desktop ? 28 : 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: Text(
                                  displayNickname,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.notoSerifTc(
                                    fontSize: desktop ? 26 : 23,
                                    fontWeight: FontWeight.w700,
                                    color: textColor,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                              ),
                              if (isVerifiedCreator) ...[
                                const SizedBox(width: 5),
                                Image.asset(
                                  'assets/images/creator/creator_verified_badge.png',
                                  width: 20,
                                  height: 20,
                                  fit: BoxFit.contain,
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'ID: $displayPlayerID',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.notoSerifTc(
                              fontSize: 12.5,
                              color: subTextColor,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            creatorBio.isNotEmpty
                                ? creatorBio
                                : l10n.creatorProfileNoBioHint,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.notoSerifTc(
                              fontSize: 12.2,
                              height: 1.55,
                              color: textColor.withValues(
                                alpha: creatorBio.isNotEmpty ? 0.60 : 0.36,
                              ),
                            ),
                          ),
                          const SizedBox(height: 11),
                          if (isOwner)
                            OutlinedButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const CreatorStudioPage(),
                                  ),
                                );
                              },
                              icon: const Icon(
                                Icons.brush_outlined,
                                size: 15,
                              ),
                              label: Text(
                                l10n.enter_secret_studio,
                                style: GoogleFonts.notoSerifTc(fontSize: 12.5),
                              ),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: primaryColor,
                                visualDensity: VisualDensity.compact,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 13,
                                  vertical: 8,
                                ),
                                side: BorderSide(
                                  color: primaryColor.withValues(alpha: 0.30),
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(22),
                                ),
                              ),
                            )
                          else
                            _buildCreatorFollowButton(
                              context: context,
                              creatorId: creatorId,
                              creatorName: displayNickname,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: desktop ? 26 : 22),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: desktop ? primaryColor.withValues(alpha: 0.045)
                        : theme.scaffoldBackgroundColor.withValues(alpha: 0.86),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: primaryColor.withValues(alpha: 0.10),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _PublicProfileMomentStat(
                          key: ValueKey('public_moments_$creatorId'),
                          snapshot: momentSnapshot,
                          visibleCharacterIds: visibleCharacterIds,
                          charactersLoaded: charactersLoaded,
                        ),
                      ),
                      _buildCreatorStatDivider(theme),
                      Expanded(child: ProfileConnectionStat(
                        key: ValueKey('public_following_$creatorId'),
                        ownerId: creatorId,
                        kind: ProfileConnectionKind.following,
                        onOpenProfile: _openConnectionProfile,
                      )),
                      _buildCreatorStatDivider(theme),
                      Expanded(child: ProfileConnectionStat(
                        key: ValueKey('public_followers_$creatorId'),
                        ownerId: creatorId,
                        kind: ProfileConnectionKind.followers,
                        onOpenProfile: _openConnectionProfile,
                      )),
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

  void _openConnectionProfile(BuildContext context, String uid, String name) {
    if (uid == creatorId) {
      Navigator.of(context).pop(); // Return to the profile already open underneath.
      return;
    }
    Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => CreatorProfilePage(creatorId: uid, creatorName: name),
    ));
  }

  Widget _buildCreatorStatDivider(
      ThemeData theme,
      ) {
    return Container(
      width: 1,
      height: 32,
      color: theme.colorScheme.onSurface
          .withValues(alpha: 0.10),
    );
  }

  Widget _buildCreatorFollowButton({
    required BuildContext context,
    required String creatorId,
    required String creatorName,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final currentUser =
        FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      return OutlinedButton.icon(
        onPressed: null,
        icon: const Icon(
          Icons.person_add_alt_1_rounded,
          size: 16,
        ),
        label:  Text(l10n.creatorProfileFollow),
      );
    }

    return StreamBuilder<DocumentSnapshot>(
      stream: _followStream,
      builder: (context, snapshot) {
        final bool isFollowing =
            snapshot.data?.exists == true;

        return OutlinedButton.icon(
          onPressed: !snapshot.hasData || snapshot.hasError
              ? null
              : () {
            _toggleCreatorFollow(
              context: context,
              creatorId: creatorId,
              creatorName: creatorName,
              currentlyFollowing:
              isFollowing,
            );
          },
          icon: Icon(
            isFollowing
                ? Icons.check_rounded
                : Icons.person_add_alt_1_rounded,
            size: 16,
          ),
          label: Text(
            isFollowing ? l10n.creatorProfileFollowing : l10n.creatorProfileFollow,
            style: GoogleFonts.notoSerifTc(fontSize: 12.5),
          ),
          style: OutlinedButton.styleFrom(
            visualDensity:
            VisualDensity.compact,
            padding:
            const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 8,
            ),
            backgroundColor: isFollowing
                ? Theme.of(context)
                .colorScheme
                .primary
                .withValues(alpha: 0.08)
                : null,
            side: BorderSide(
              color: Theme.of(context)
                  .colorScheme
                  .primary
                  .withValues(
                alpha:
                isFollowing ? 0.28 : 0.65,
              ),
            ),
            shape: RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(20),
            ),
          ),
        );
      },
    );
  }
  Future<void> _toggleCreatorFollow({
    required BuildContext context,
    required String creatorId,
    required String creatorName,
    required bool currentlyFollowing,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final currentUser =
        FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      ToastUtils.showCenterToast(
        context,
        l10n.profilePagePleaseSignIn,
        isError: true,
      );
      return;
    }

    if (currentUser.uid == creatorId) {
      return;
    }

    final db =
        FirebaseFirestore.instance;

    final followingRef = db
        .collection('users')
        .doc(currentUser.uid)
        .collection('following')
        .doc(creatorId);

    final followerRef = db
        .collection('users')
        .doc(creatorId)
        .collection('followers')
        .doc(currentUser.uid);

    try {
      final batch = db.batch();

      if (currentlyFollowing) {
        batch.delete(followingRef);
        batch.delete(followerRef);
      } else {
        batch.set(followingRef, {
          'creatorId': creatorId,
          'creatorName': creatorName,
          'followedAt':
          FieldValue.serverTimestamp(),
        });

        batch.set(followerRef, {
          'followerId': currentUser.uid,
          'followedAt':
          FieldValue.serverTimestamp(),
        });
      }

      await batch.commit();
      if (FirebaseAuth.instance.currentUser?.uid == currentUser.uid) {
        ProfileCacheService.instance.refreshAfterFollow(currentUser.uid, creatorId);
      }

      if (!context.mounted) return;

      ToastUtils.showCenterToast(
        context,
        currentlyFollowing
            ? l10n.creatorProfileUnfollowed
            : l10n.creatorProfileFollowedCreator(creatorName),
        customIcon: currentlyFollowing
            ? Icons.person_remove_outlined
            : Icons.person_add_alt_1_rounded,
      );
    } catch (e) {
      debugPrint(
        '❌ 切換創作者追蹤狀態失敗：$e',
      );

      if (!context.mounted) return;

      ToastUtils.showCenterToast(
        context,
        l10n.creatorProfileOperationFailed,
        isError: true,
      );
    }
  }
  // 創作者公開頁沒有聊天室 ID；點角色卡片時先帶入玩家已累積的好感度。
  // 只讀取資料，不改動總帳或聊天房間分數。
  Future<void> _openCreatorCharacterProfile(
      BuildContext context,
      Character character,
      ) async {
    int? initialAffection;
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      try {
        final doc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .collection('characters')
            .doc(character.id)
            .get();
        final score = doc.data()?['affection'];
        if (score is num) initialAffection = score.toInt();
      } catch (error) {
        debugPrint('[CALL_BG_AFFECTION] global read failed: $error');
      }

      // 舊角色可能只在聊天室保存 friendshipScore，總帳尚未同步。
      // 0 和負分都是有效分數；不可用最高分預設 0 排除負數。
      if (initialAffection == null || initialAffection == 0) {
        try {
          final rooms = await FirebaseFirestore.instance
              .collection('artifacts')
              .doc(AppConfig.appId)
              .collection('chat_sessions')
              .where('userId', isEqualTo: user.uid)
              .where('characterId', isEqualTo: character.id)
              .get();
          int? highest;
          for (final room in rooms.docs) {
            final score = room.data()['friendshipScore'];
            if (score is num) {
              final value = score.toInt();
              if (highest == null || value > highest) highest = value;
            }
          }
          // 總帳還是 0 時，保留聊天室實際紀錄（包括負分）。
          if (highest != null &&
              (initialAffection == null || initialAffection == 0)) {
            initialAffection = highest;
          }
          debugPrint('[CALL_BG_AFFECTION] rooms=${rooms.docs.length} '
              'highest=$highest selected=$initialAffection');
        } catch (error) {
          debugPrint('[CALL_BG_AFFECTION] rooms read failed: $error');
        }
      }
    }

    if (!context.mounted) return;
    debugPrint('[CALL_BG_AFFECTION] creator navigation: '
        'characterId=${character.id} initialAffection=$initialAffection');
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CharacterProfilePage(
          character: character,
          characterId: character.id,
          initialAffection: initialAffection,
        ),
      ),
    );
  }

  Widget _buildCreatorWorks(
      BuildContext context,
      ThemeData theme,
      AppLocalizations l10n,
      List<Character> characters,
      bool isOwner,
      AsyncSnapshot<List<Character>>
      characterSnapshot,
      ) {
    if (characterSnapshot.connectionState ==
        ConnectionState.waiting) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (characterSnapshot.hasError) {
      return Center(
        child: Text(
          l10n.creator_profile_generic_error,
        ),
      );
    }

    if (characters.isEmpty) {
      return Center(
        child: Text(
          isOwner
              ? l10n.no_public_character_mine
              : l10n.no_public_character_other,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.grey,
          ),
        ),
      );
    }

    final screenWidth = MediaQuery.sizeOf(context).width;
    final desktop = kIsWeb && screenWidth >= 850;
    final sideInset = desktop
        ? ((screenWidth - 1100) / 2).clamp(24.0, 500.0).toDouble() : 16.0;
    return MasonryGridView.count(
      padding: EdgeInsets.fromLTRB(sideInset, 22, sideInset, 32),
      crossAxisCount: desktop ? (screenWidth >= 1180 ? 3 : 2) : 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      itemCount: characters.length,
      itemBuilder: (context, index) {
        final characterObj =
        characters[index];

        final double cardHeight =
        desktop ? (screenWidth >= 1180 ? 300 : 280) : (index.isEven ? 240 : 300);

        final String safeAvatar =
        characterObj.avatarPath.trim();

        final ImageProvider cardImage;

        // 舊版角色頭像若仍指向預設 PNG，透過共用工具相容 WebP。
        cardImage = getAvatarImageProvider(safeAvatar);

        return GestureDetector(
          onTap: () => _openCreatorCharacterProfile(context, characterObj),
          child: Container(
            height: cardHeight,
            decoration: BoxDecoration(
              borderRadius:
              BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.primary
                      .withValues(alpha: 0.10),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
              image: DecorationImage(
                image: cardImage,
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius:
                    BorderRadius.circular(24),
                    gradient:
                    LinearGradient(
                      begin:
                      Alignment.topCenter,
                      end:
                      Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black
                            .withValues(
                          alpha: 0.1,
                        ),
                        Colors.black
                            .withValues(
                          alpha: 0.8,
                        ),
                      ],
                      stops: const [
                        0,
                        0.6,
                        1,
                      ],
                    ),
                  ),
                  padding:
                  const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment.end,
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        characterObj.name,
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        style: GoogleFonts.notoSerifTc(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.ageAndOccupation(
                          characterObj.age.toString(),
                          characterObj.occupation,
                        ),
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        style: GoogleFonts.notoSerifTc(
                          color: Colors.white70,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),

                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          '💬',
                          style: TextStyle(
                            fontSize: 13,
                            height: 1,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          NumberFormat('#,##0').format(
                            characterObj.playCount < 0
                                ? 0
                                : characterObj.playCount,
                          ),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black
                          .withValues(
                        alpha: 0.4,
                      ),
                      borderRadius:
                      BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize:
                      MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.favorite,
                          color: Colors.white,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${characterObj.likesCount}',
                          style:
                          const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// 創作者已公開的開放世界：重用公開白名單目錄，不讀取世界內部設定與秘密。
class _CreatorOpenWorldsTab extends StatefulWidget {
  const _CreatorOpenWorldsTab({required this.creatorId});
  final String creatorId;

  @override
  State<_CreatorOpenWorldsTab> createState() => _CreatorOpenWorldsTabState();
}

class _CreatorOpenWorldsTabState extends State<_CreatorOpenWorldsTab> {
  final _cache = ProfileCacheService.instance;
  late Future<List<Map<String, dynamic>>> _worldsFuture = _fetch();
  static const _cacheKey = 'public-world-catalog';
  List<Map<String, dynamic>> _forCreator(List<Map<String, dynamic>> worlds) =>
      worlds.where((world) => (world['creatorId'] ?? '').toString() == widget.creatorId).toList();

  @override
  void didUpdateWidget(covariant _CreatorOpenWorldsTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.creatorId != widget.creatorId) _worldsFuture = _fetch();
  }

  Future<List<Map<String, dynamic>>> _fetch({bool force = false}) {
    return _cache.load<List<Map<String, dynamic>>>(_cacheKey, ProfileCacheService.worldsTtl, () async {
      final result = await FirebaseFunctions.instanceFor(region: 'asia-east1')
          .httpsCallable('worldPublicCatalog').call();
      final raw = result.data;
      if (raw is! Map || raw['worlds'] is! List) throw StateError('Invalid public catalog');
      final entries = raw['worlds'] as List;
      return entries.whereType<Map>().map((e) => Map<String, dynamic>.from(e))
          .map((world) => <String, dynamic>{
        for (final key in ['id', 'name', 'coverImage', 'shortPitch', 'tags', 'creatorId', 'chatMessageCount']) key: world[key],
      }).toList();
    }, force: force);
  }

  Future<void> _refresh() async {
    final updated = _fetch(force: true);
    setState(() => _worldsFuture = updated);
    try { await updated; } catch (_) { /* 顯示於 FutureBuilder */ }
  }

  Widget _worldCover(String cover, ThemeData theme) {
    Widget fallback({bool failed = false}) => ColoredBox(
      color: theme.colorScheme.surfaceContainerHighest,
      child: Center(child: Icon(
        failed ? Icons.broken_image_outlined : Icons.image_outlined,
        color: theme.colorScheme.onSurfaceVariant,
      )),
    );
    if (cover.isEmpty) return fallback();
    if (kIsWeb) {
      return Image.network(
        cover,
        fit: BoxFit.cover,
        frameBuilder: (_, child, frame, synchronous) =>
        synchronous || frame != null ? child : fallback(),
        errorBuilder: (_, __, ___) => fallback(failed: true),
      );
    }
    // Keep the original decoded width for the large 16:9 cover.
    // Resizing the disk cache does not reduce the first network download.
    return CachedNetworkImage(
      imageUrl: cover,
      fit: BoxFit.cover,
      memCacheWidth: 960,
      maxWidthDiskCache: 960,
      fadeInDuration: Duration.zero,
      fadeOutDuration: Duration.zero,
      placeholder: (_, __) => fallback(),
      errorWidget: (_, __, ___) => fallback(failed: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _worldsFuture,
      initialData: _cache.read<List<Map<String, dynamic>>>(_cacheKey),
      builder: (context, snapshot) {
        if (!snapshot.hasData && !snapshot.hasError) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          final error = snapshot.error;
          if (error is FirebaseFunctionsException && (error.code == 'permission-denied' || error.code == 'unauthenticated')) {
            _cache.invalidate(_cacheKey);
          }
          return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(l10n.creator_profile_generic_error, style: TextStyle(color: theme.colorScheme.onSurface)),
            TextButton(onPressed: _refresh, child: Text(l10n.creator_profile_refresh)),
          ]));
        }
        final worlds = _forCreator(snapshot.data ?? <Map<String, dynamic>>[]);
        if (worlds.isEmpty) {
          return RefreshIndicator(onRefresh: _refresh, child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [const SizedBox(height: 40), Center(child: Text(l10n.creator_profile_no_open_worlds,
                style: TextStyle(color: theme.colorScheme.onSurfaceVariant)))],
          ));
        }
        return RefreshIndicator(
          onRefresh: _refresh,
          child: LayoutBuilder(builder: (context, constraints) {
            final desktop = kIsWeb && MediaQuery.sizeOf(context).width >= 850;
            final width = constraints.maxWidth;
            final sideInset = desktop
                ? ((width - 1100) / 2).clamp(24.0, 500.0).toDouble() : 16.0;
            Widget worldCard(BuildContext context, int i) {
              final world = worlds[i];
              final worldId = (world['id'] ?? '').toString();
              final name = (world['name'] ?? l10n.creator_profile_unnamed_world).toString();
              final cover = (world['coverImage'] ?? '').toString().trim();
              final pitch = (world['shortPitch'] ?? '').toString().trim();
              final tags = (world['tags'] is List)
                  ? (world['tags'] as List).map((tag) => tag.toString()).join(' · ') : '';
              return Card(
                key: ValueKey('creator_world:$worldId'),
                margin: const EdgeInsets.only(bottom: 14),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: worldId.isEmpty ? null : () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => WorldDiscoveryPage(worldId: worldId))),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    AspectRatio(
                      aspectRatio: 16 / 9,
                      child: _worldCover(cover, theme),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(name, maxLines: 2, overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.notoSerifTc(fontSize: 17, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 7),
                        if (worldId.isNotEmpty)
                          _CreatorWorldStats(
                            key: ValueKey('creator_world_stats:$worldId'),
                            worldId: worldId,
                            catalogChatCount: world['chatMessageCount'],
                          ),
                        if (pitch.isNotEmpty) ...[
                          const SizedBox(height: 7),
                          Text(pitch, maxLines: 2, overflow: TextOverflow.ellipsis,
                              style: TextStyle(color: theme.colorScheme.onSurfaceVariant, height: 1.5)),
                        ],
                        if (tags.isNotEmpty) ...[
                          const SizedBox(height: 9),
                          Text(tags, maxLines: 1, overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 12, color: theme.colorScheme.primary)),
                        ],
                      ]),
                    ),
                  ]),
                ),
              );
            }
            if (!desktop) {
              // 手機端保留原有的直式世界清單。
              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                itemCount: worlds.length,
                itemBuilder: worldCard,
              );
            }
            final columns = width >= 1050 ? 3 : 2;
            // The cover uses 16:9. A fixed grid height can clip the title,
            // pitch and tags when cards grow wider or web text is enlarged.
            final cardWidth = (width - sideInset * 2 - (columns - 1) * 16) / columns;
            final cardHeight = cardWidth * 9 / 16 + 222;
            return GridView.builder(
              padding: EdgeInsets.fromLTRB(sideInset, 18, sideInset, 32),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 16,
                mainAxisSpacing: 12,
                mainAxisExtent: cardHeight > (columns == 3 ? 340 : 420)
                    ? cardHeight : (columns == 3 ? 340.0 : 420.0),
              ),
              itemCount: worlds.length,
              itemBuilder: worldCard,
            );
          }),
        );
      },
    );
  }
}

// Read only public counters. Each mounted card owns stable streams so that
// changing theme or rebuilding the profile does not restart its subscriptions.
class _CreatorWorldStats extends StatefulWidget {
  const _CreatorWorldStats({super.key, required this.worldId,
    required this.catalogChatCount});

  final String worldId;
  final dynamic catalogChatCount;

  @override
  State<_CreatorWorldStats> createState() => _CreatorWorldStatsState();
}

class _CreatorWorldStatsState extends State<_CreatorWorldStats> {
  late Stream<DocumentSnapshot<Map<String, dynamic>>> _worldStream;
  late Stream<DocumentSnapshot<Map<String, dynamic>>> _likesStream;

  void _bindStreams() {
    final artifact = FirebaseFirestore.instance
        .collection('artifacts').doc(AppConfig.appId);
    _worldStream = artifact.collection('public_worlds').doc(widget.worldId)
        .snapshots(includeMetadataChanges: true);
    _likesStream = artifact.collection('world_engagement').doc(widget.worldId)
        .snapshots(includeMetadataChanges: true);
  }

  @override
  void initState() {
    super.initState();
    _bindStreams();
  }

  @override
  void didUpdateWidget(covariant _CreatorWorldStats oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.worldId != widget.worldId) _bindStreams();
  }

  int? _validCount(dynamic value) =>
      value is num && value.isFinite && value >= 0 ? value.toInt() : null;

  Widget _counter(IconData icon, Color iconColor, int? count, ThemeData theme) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 14, color: iconColor),
      const SizedBox(width: 4),
      Text(count == null ? '—' : NumberFormat.decimalPattern().format(count),
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurfaceVariant)),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: _worldStream,
      builder: (context, worldSnapshot) {
        final doc = worldSnapshot.data;
        final data = doc?.data();
        final unavailable = worldSnapshot.hasError ||
            (doc != null && !doc.metadata.isFromCache &&
                (!doc.exists || data?['isPublic'] != true || data?['status'] != 'public'));
        // The catalog may omit the count (or be an older shared cache).
        // Never read the private worlds collection or substitute an unknown zero.
        final chatCount = unavailable ? null :
        _validCount(data?['chatMessageCount']) ?? _validCount(widget.catalogChatCount);
        return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
          stream: _likesStream,
          builder: (context, likeSnapshot) {
            final likeDoc = likeSnapshot.data;
            final raw = likeDoc?.data()?['likesCount'];
            final int? likes = unavailable || likeSnapshot.hasError || likeDoc == null ||
                (!likeDoc.exists && likeDoc.metadata.isFromCache)
                ? null : _validCount(raw) ?? (raw == null ? 0 : null);
            return Wrap(spacing: 12, runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center, children: [
                  _counter(Icons.chat_bubble_outline_rounded,
                      theme.colorScheme.onSurfaceVariant, chatCount, theme),
                  _counter(Icons.favorite_rounded,
                      const Color(0xFFF29CB5), likes, theme),
                ]);
          },
        );
      },
    );
  }
}

// 創作者頁籤固定於頂端；內容可隨 NestedScrollView 捲動，
// 避免橫向畫面或小螢幕出現 RenderFlex 底部溢出。
class _CreatorPinnedTabsDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  final Color backgroundColor;

  const _CreatorPinnedTabsDelegate({
    required this.child,
    required this.backgroundColor,
  });

  @override
  double get minExtent => 48.0;

  @override
  double get maxExtent => 48.0;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Material(color: backgroundColor, child: child);
  }

  @override
  bool shouldRebuild(covariant _CreatorPinnedTabsDelegate oldDelegate) =>
      oldDelegate.child != child || oldDelegate.backgroundColor != backgroundColor;
}
// Count only the same public moments displayed by the public profile tab.
// Keep a stable subscription across theme/header rebuilds.
class _PublicProfileMomentStat extends StatelessWidget {
  const _PublicProfileMomentStat({super.key, required this.snapshot,
    required this.visibleCharacterIds, required this.charactersLoaded});
  final AsyncSnapshot<QuerySnapshot<Map<String, dynamic>>> snapshot;
  final Set<String> visibleCharacterIds;
  final bool charactersLoaded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    int? count;
    if (snapshot.hasData && !snapshot.hasError && charactersLoaded) {
      count = snapshot.data!.docs.map((doc) => Moment.fromFirestore(doc))
          .where((moment) => moment.isPublic == true &&
          (moment.isCreatorPost || visibleCharacterIds.contains(moment.authorId)))
          .length;
    }
    final value = count == null ? '—' : count >= 1000000
        ? '${(count / 1000000).toStringAsFixed(1)}M'
        : count >= 1000 ? '${(count / 1000).toStringAsFixed(1)}K' : '$count';
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => DefaultTabController.of(context).animateTo(2),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(value, style: GoogleFonts.notoSerifTc(
              color: theme.colorScheme.onSurface, fontSize: 18,
              fontWeight: FontWeight.w700)),
          const SizedBox(height: 3),
          Text(l10n.profilePageTabMoments, maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.notoSerifTc(fontSize: 12,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.75))),
        ]),
      ),
    );
  }
}