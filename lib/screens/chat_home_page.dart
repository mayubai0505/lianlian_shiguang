import '../services/tutorial_seen_sync.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart'; // ✨ 引入 Provider
import '../services/theme_notifier.dart'; // ✨ 引入主題背景
import '../services/toast_utils.dart';
import 'chat_page.dart';
import 'world_chat_page.dart';
import 'character_model.dart';
import 'dart:async';
import 'notification_list_page.dart'; // 記得根據妳的資料夾路徑調整
import 'call_memory_page.dart';
import '../services/app_constants.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:showcaseview/showcaseview.dart'; // 🌟 記得加這行
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cloud_functions/cloud_functions.dart';
//聊天室的名稱更改
class ChatHomePage extends StatefulWidget {
  const ChatHomePage({super.key});

  @override
  State<ChatHomePage> createState() => _ChatHomePageState();
}

class _ChatHomePageState extends State<ChatHomePage> {
  final User? _currentUser = FirebaseAuth.instance.currentUser;
  Stream<QuerySnapshot>? _sessionsStream;
  Stream<QuerySnapshot>? _worldSessionsStream;
  Stream<QuerySnapshot>? _mailboxStream;
  int _selectedChatCategory = 0; // 0：角色聊天，1：開放世界
  // 桌面版：兩種分類各自記住最後選取的房間。
  // 切換分頁時不清空選取，避免返回後又出現「選擇一個聊天室吧！」。
  // 只渲染目前分類的聊天室，避免未顯示的聊天室仍在背景執行。
  final Map<int, String> _desktopSelectedRoomKeys = <int, String>{};
  final Map<int, Widget> _desktopSelectedRooms = <int, Widget>{};
  bool _desktopSelectionTouched = false;
  final Set<String> _deletingRoomKeys = <String>{};

  // Detach only the room being deleted. The other category and any
  // subsequently selected room must remain untouched.
  bool _beginRoomDeletion(int category, String sessionId) {
    if (!mounted) return false;
    final key = '${category == 0 ? 'character' : 'world'}:$sessionId';
    if (!_deletingRoomKeys.add(key)) return false;
    if (kIsWeb) {
      // Prevent a pending F5 restore from reopening a deleted room.
      _desktopSelectionTouched = true;
      if (_desktopSelectedRoomKeys[category] == key) {
        setState(() {
          _desktopSelectedRoomKeys.remove(category);
          _desktopSelectedRooms.remove(category);
        });
      }
    }
    return true;
  }

  // Only clear the exact deleted room's saved restore key, after a
  // successful deletion. Never reset another room or the main tab.
  Future<void> _forgetDeletedDesktopRoom(int category, String sessionId) async {
    final uid = _currentUser?.uid;
    if (!kIsWeb || uid == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      if (FirebaseAuth.instance.currentUser?.uid != uid) return;
      final key = category == 0
          ? 'last_chat_session_$uid'
          : 'last_chat_world_session_$uid';
      if (prefs.getString(key) == sessionId) {
        await prefs.remove(key);
      }
    } catch (error) {
      debugPrint('清除已刪除聊天室的還原紀錄失敗：$error');
    }
  }

  // 只在桌面網頁使用：F5 後還原最後的右側聊天室，避免整頁覆蓋雙欄。
  Future<void> _restoreDesktopRoomAfterRefresh() async {
    if (_currentUser == null || !mounted || !_useDesktopChatLayout(context)) return;
    final uid = _currentUser.uid;
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!mounted || _desktopSelectionTouched ||
          FirebaseAuth.instance.currentUser?.uid != uid ||
          prefs.getInt('last_main_tab_$uid') != 2) return;

      final lastType = prefs.getString('last_chat_type_$uid') ?? '';
      if (lastType == 'world') {
        final worldId = (prefs.getString('last_chat_world_$uid') ?? '').trim();
        final sessionId = (prefs.getString('last_chat_world_session_$uid') ?? '').trim();
        if (worldId.isEmpty || sessionId.isEmpty) return;
        final room = await FirebaseFirestore.instance
            .collection('artifacts').doc(_appId)
            .collection('world_chat_sessions').doc(sessionId).get();
        if (!mounted || _desktopSelectionTouched || !room.exists ||
            FirebaseAuth.instance.currentUser?.uid != uid ||
            room.data()?['userId'] != uid ||
            (room.data()?['worldId'] ?? '').toString() != worldId) return;
        setState(() => _selectedChatCategory = 1);
        _selectDesktopWorldRoom(worldId, sessionId);
        return;
      }
      if (lastType != 'character') return;
      final characterId = (prefs.getString('last_chat_character_$uid') ?? '').trim();
      final sessionId = (prefs.getString('last_chat_session_$uid') ?? '').trim();
      if (characterId.isEmpty || sessionId.isEmpty) return;
      final room = await FirebaseFirestore.instance
          .collection('artifacts').doc(_appId)
          .collection('chat_sessions').doc(sessionId).get();
      if (!mounted || _desktopSelectionTouched || !room.exists ||
          FirebaseAuth.instance.currentUser?.uid != uid ||
          room.data()?['userId'] != uid ||
          (room.data()?['characterId'] ?? '').toString() != characterId) return;
      setState(() => _selectedChatCategory = 0);
      await _navigateToChat(
        sessionId, characterId,
        (room.data()?['characterAvatarPath'] ?? '').toString(),
      );
    } catch (error) {
      debugPrint('⚠️ 桌面聊天右側房間還原略過：$error');
    }
  }

  String? get _desktopSelectedRoomKey =>
      _desktopSelectedRoomKeys[_selectedChatCategory];
  Widget? get _desktopSelectedRoom =>
      _desktopSelectedRooms[_selectedChatCategory];

  bool _useDesktopChatLayout(BuildContext context) =>
      kIsWeb && MediaQuery.sizeOf(context).width >= 900;

  void _selectDesktopWorldRoom(String worldId, String sessionId) {
    if (!mounted || _deletingRoomKeys.contains('world:$sessionId')) return;
    _desktopSelectionTouched = true;
    if (_desktopSelectedRoomKey == 'world:$sessionId') return;
    setState(() {
      _desktopSelectedRoomKeys[1] = 'world:$sessionId';
      _desktopSelectedRooms[1] = WorldChatPage(worldId: worldId, sessionId: sessionId, showBackButton: false);
    });
  }
  bool _isNavigatingToChat = false;
  bool _isOpeningTopAction = false;
  final String _appId = AppConfig.appId;
  final Map<String, Character> _characterCache = {};
  final Set<String> _preloadedAvatarUrls = {};

  // 同一個頭像 URL 永遠重用同一個 ImageProvider。
  // 這樣從聊天室返回列表時，不會因為 widget rebuild 又短暫出現 loading 圈。
  final Map<String, ImageProvider> _avatarProviderCache = {};
  final Map<String, Future<String?>> _storageAvatarUrls = {};

  Future<String?> _resolveStorageAvatar(String url) {
    if (_storageAvatarUrls.length >= 128 && !_storageAvatarUrls.containsKey(url)) {
      _storageAvatarUrls.remove(_storageAvatarUrls.keys.first);
    }
    return _storageAvatarUrls.putIfAbsent(url, () async {
      try {
        return await FirebaseStorage.instance.refFromURL(url).getDownloadURL();
      } catch (_) {
        _storageAvatarUrls.remove(url);
        return null;
      }
    });
  }

  ImageProvider? _avatarProvider(String raw) {
    final path = raw.trim();
    if (path.isEmpty) return null;
    final existing = _avatarProviderCache[path];
    if (existing != null) return existing;
    final ImageProvider provider;
    if (path.startsWith('assets/')) {
      provider = AssetImage(path);
    } else if (path.startsWith('http://') || path.startsWith('https://')) {
      provider = CachedNetworkImageProvider(path, maxWidth: 168);
    } else {
      return null;
    }
    if (_avatarProviderCache.length >= 128) {
      _avatarProviderCache.remove(_avatarProviderCache.keys.first);
    }
    _avatarProviderCache[path] = provider;
    return provider;
  }
  bool _hasHandledInitialNotification =
  false;
  bool _hasCheckedNotification = false;
  // 💡 新增：紀錄這頁的氣泡是否已經彈過
  bool _hasChatHomeTipsShown = true;
// 🔑 新增：專屬這頁的兩個追蹤鑰匙
  final GlobalKey _memoryKey = GlobalKey();
  final GlobalKey _mailboxKey = GlobalKey();
  @override
  void initState() {
    super.initState();

    _checkChatHomeTutorial();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_restoreDesktopRoomAfterRefresh());
    });

    if (_currentUser != null) {
      _mailboxStream = FirebaseFirestore.instance.collection('users')
          .doc(_currentUser.uid).collection('mailbox')
          .where('isRead', isEqualTo: false).snapshots();
      _sessionsStream = FirebaseFirestore.instance
          .collection('artifacts')
          .doc(_appId)
          .collection('chat_sessions')
          .where(
        'userId',
        isEqualTo: _currentUser.uid,
      )
          .orderBy(
        'lastActivity',
        descending: true,
      )
          .snapshots();

      // 世界觀聊天室使用獨立資料集合，不混入既有角色聊天紀錄。
      // 待 world_chat_page.dart / 後端正式建立房間後，這裡即會顯示紀錄。
      _worldSessionsStream = FirebaseFirestore.instance
          .collection('artifacts')
          .doc(_appId)
          .collection('world_chat_sessions')
          .where('userId', isEqualTo: _currentUser.uid)
          .snapshots();
    }

    WidgetsBinding.instance
        .addPostFrameCallback((_) {
      _checkPendingNotification();
    });
  }

  Future<void> _checkPendingNotification() async {
    if (_hasCheckedNotification ||
        !mounted ||
        _currentUser == null) {
      return;
    }

    _hasCheckedNotification = true;

    final prefs =
    await SharedPreferences.getInstance();

    final String? payload = prefs.getString(
      'pending_notification_payload',
    );

    if (payload == null ||
        payload.trim().isEmpty) {
      return;
    }

    // 先移除，避免每次進聊天首頁都重複跳轉。
    await prefs.remove(
      'pending_notification_payload',
    );

    debugPrint('🔔 處理待跳轉通知：$payload');

    try {
      final params =
      Uri.splitQueryString(payload);

      if (params['type'] != 'memo') {
        return;
      }

      final String characterId =
          params['characterId']?.trim() ?? '';

      if (characterId.isEmpty) {
        return;
      }

      await _openChatFromNotification(
        characterId,
      );
    } catch (error, stackTrace) {
      debugPrint(
        '解析備忘錄通知失敗：$error',
      );
      debugPrintStack(
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> _openChatFromNotification(
      String characterId,
      ) async {
    final user = _currentUser;
    final l10n = AppLocalizations.of(context)!;

    if (user == null || !mounted) {
      return;
    }

    try {
      final snapshot =
      await FirebaseFirestore.instance
          .collection('artifacts')
          .doc(_appId)
          .collection('chat_sessions')
          .where(
        'userId',
        isEqualTo: user.uid,
      )
          .get();

      final matchingDocs =
      snapshot.docs.where((doc) {
        final data =
        doc.data() as Map<String, dynamic>;

        return data['characterId']
            ?.toString()
            .trim() ==
            characterId;
      }).toList();

      if (matchingDocs.isEmpty) {
        debugPrint(
          '找不到通知角色的聊天室：$characterId',
        );

        if (mounted) {
          ToastUtils.showCenterToast(
            context,
            l10n.chatRoomNotFound,
            isError: true,
          );
        }

        return;
      }

      // 有多個聊天室時，找最後活動時間最新的。
      matchingDocs.sort((a, b) {
        final aData =
        a.data() as Map<String, dynamic>;

        final bData =
        b.data() as Map<String, dynamic>;

        final Timestamp? aTime =
        aData['lastActivity'] as Timestamp?;

        final Timestamp? bTime =
        bData['lastActivity'] as Timestamp?;

        if (aTime == null && bTime == null) {
          return 0;
        }

        if (aTime == null) return 1;
        if (bTime == null) return -1;

        return bTime.compareTo(aTime);
      });

      final sessionDoc =
          matchingDocs.first;

      final sessionData =
      sessionDoc.data()
      as Map<String, dynamic>;

      final String avatarUrl =
          sessionData['characterAvatarPath']
              ?.toString() ??
              '';

      if (!mounted) return;

      await _navigateToChat(
        sessionDoc.id,
        characterId,
        avatarUrl,
      );
    } catch (error, stackTrace) {
      debugPrint(
        '從通知尋找聊天室失敗：$error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );
    }
  }

  // 🌟 3. 新增聊天室專屬的「翻記事本」功能
  Future<void> _checkChatHomeTutorial() async {
    final prefs = await SharedPreferences.getInstance();
    // 注意這裡的鑰匙名字不一樣喔！叫做 'seen_chat_home_tips'
    bool hasSeen = await TutorialSeenSync.hasSeen('seen_chat_home_tips');

    if (!hasSeen) {
      if (mounted) {
        setState(() {
          _hasChatHomeTipsShown = false; // 允許發射氣泡
        });
      }
      // ✍️ 寫下紀錄，下次不再打擾
      await TutorialSeenSync.markSeen('seen_chat_home_tips');
    }
  }

  String _formatTimestamp(Timestamp? timestamp) {
    if (timestamp == null) return '';
    final now = DateTime.now();
    final messageDate = timestamp.toDate();
    if (now.day == messageDate.day && now.month == messageDate.month && now.year == messageDate.year) {
      return DateFormat('HH:mm').format(messageDate);
    } else {
      return DateFormat('M/d').format(messageDate);
    }
  }

  String _formatFullTimestamp(Timestamp? timestamp) {
    if (timestamp == null) return '';
    return DateFormat('yyyy/M/d HH:mm').format(timestamp.toDate());
  }

  // ✨ 將英文的 chatMode 轉換為多國語言標籤
  String _getModeLabel(String? mode, AppLocalizations l10n) {
    switch (mode) {
      case 'daily':
        return l10n.chat_mode_daily;
      case 'story':
        return l10n.chat_mode_story;
      case 'immersive':
        return l10n.chat_mode_immersive;
      case 'resonance':
        return l10n.chat_mode_resonance;
      case 'gemini':
        return l10n.chat_mode_gemini;
      default:
        return l10n.chat_mode_daily;
    }
  }

  // ✨ 長按修改房間名稱的函式
  Future<void> _renameChatRoom(String sessionId, String currentName) async {
    final l10n = AppLocalizations.of(context)!;
    final nameController = TextEditingController(text: currentName);

    final newName = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(l10n.rename_chat_title),
          content: TextField(
            controller: nameController,
            autofocus: true,
            maxLength: 20,
            decoration: InputDecoration(
              hintText: l10n.rename_chat_hint,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.cancelButton, style: const TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
              ),
              onPressed: () => Navigator.of(context).pop(nameController.text.trim()),
              child: Text(l10n.save_tag_btn),
            ),
          ],
        );
      },
    );

    if (newName != null && newName.isNotEmpty && newName != currentName) {
      try {
        await FirebaseFirestore.instance
            .collection('artifacts')
            .doc(_appId)
            .collection('chat_sessions')
            .doc(sessionId)
            .update({
          'customRoomName': newName,
        });
        // 成功時的優雅回饋
        if (mounted) {
          ToastUtils.showCenterToast(
            context,
            l10n.room_name_updated,
          );
        }
      } catch (e) {
        // 失敗時的優雅迫降
        if (mounted) {
          ToastUtils.showCenterToast(
            context,
            l10n.chat_home_world_error_generic,
            isError: true, // 💡 使用統一的紅驚嘆號，清楚標示錯誤
          );
        }
      }
    }
  }

  Future<void> _deleteChatRoom(String sessionId, String characterName) async {
    final l10n = AppLocalizations.of(context)!;

    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(l10n.confirm_delete_title),
          content: Text(l10n.confirm_delete_chat(characterName)),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.cancelButton),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(
                l10n.delete_btn,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !_beginRoomDeletion(0, sessionId)) return;

    try {
      await FirebaseFirestore.instance
          .collection('artifacts')
          .doc(_appId)
          .collection('chat_sessions')
          .doc(sessionId)
          .delete();

      unawaited(_forgetDeletedDesktopRoom(0, sessionId));
      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        l10n.delete_success,
      );
    } catch (e) {
      debugPrint('角色聊天室刪除失敗：$e');
      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        l10n.chat_home_world_error_generic,
        isError: true,
      );
    } finally {
      _deletingRoomKeys.remove('character:$sessionId');
    }
  }

  void _precacheVisibleAvatars(
      BuildContext context,
      List<QueryDocumentSnapshot> sessionDocs,
      ) {
    for (final doc in sessionDocs.take(6)) {
      final data = doc.data() as Map<String, dynamic>;
      final imageUrl = data['characterAvatarPath'] as String? ?? '';

      if (imageUrl.isEmpty || _preloadedAvatarUrls.contains(imageUrl)) {
        continue;
      }

      final provider = _avatarProvider(imageUrl);
      if (provider == null) continue;
      if (_preloadedAvatarUrls.length >= 128) {
        _preloadedAvatarUrls.remove(_preloadedAvatarUrls.first);
      }
      _preloadedAvatarUrls.add(imageUrl);
      unawaited(precacheImage(provider, context, onError: (error, stackTrace) {
        _preloadedAvatarUrls.remove(imageUrl);
        debugPrint('預載聊天室頭像失敗：$error');
      }));
    }
  }

  Future<void> _togglePinChatRoom({
    required String sessionId,
    required bool isPinned,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final user = _currentUser;
    if (user == null) return;

    final sessionsRef = FirebaseFirestore.instance
        .collection('artifacts')
        .doc(_appId)
        .collection('chat_sessions');

    try {
      if (!isPinned) {
        // 置頂名額最多 3 個；活動聊天室的 qixiPinnedUntil 不計入玩家名額。
        final snapshot = await sessionsRef
            .where('userId', isEqualTo: user.uid)
            .get();

        final pinnedCount = snapshot.docs.where((doc) {
          final data = doc.data();
          return data['isPinned'] == true;
        }).length;

        if (pinnedCount >= 3) {
          if (!mounted) return;
          ToastUtils.showCenterToast(
            context,
            l10n.chat_home_pin_limit_reached,
          );
          return;
        }

        await sessionsRef.doc(sessionId).update({
          'isPinned': true,
          'pinnedAt': FieldValue.serverTimestamp(),
        });

        if (!mounted) return;
        ToastUtils.showCenterToast(context, l10n.chat_home_pinned_success);
      } else {
        await sessionsRef.doc(sessionId).update({
          'isPinned': false,
          'pinnedAt': FieldValue.delete(),
        });

        if (!mounted) return;
        ToastUtils.showCenterToast(context, l10n.chat_home_unpinned_success);
      }
    } catch (e) {
      if (!mounted) return;
      ToastUtils.showCenterToast(
        context,
        l10n.chat_home_world_error_generic,
        isError: true,
      );
    }
  }

  Future<void> _showChatRoomOptions({
    required String sessionId,
    required String displayRoomName,
    required String characterName,
    required bool isPinned,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    await showModalBottomSheet(
      context: context,
      backgroundColor: theme.scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (sheetContext) {
        Widget optionIcon(
            String assetPath, {
              required Color color,
              double size = 32,
            }) {
          return Image.asset(
            assetPath,
            width: size,
            height: size,
            fit: BoxFit.contain,
            color: color,
            colorBlendMode: BlendMode.srcIn,
          );
        }

        TextStyle optionTextStyle({
          Color? color,
        }) {
          return GoogleFonts.notoSerifTc(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: color ?? theme.colorScheme.onSurface,
          );
        }

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 12, 10, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 42,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
                ListTile(
                  minLeadingWidth: 34,
                  leading: optionIcon(
                    'assets/images/chat/chat_pin_bookmark.webp',
                    color: primary,
                  ),
                  title: Text(
                    isPinned ? l10n.chat_home_unpin : l10n.chat_home_pin,
                    style: optionTextStyle(color: primary),
                  ),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    _togglePinChatRoom(
                      sessionId: sessionId,
                      isPinned: isPinned,
                    );
                  },
                ),
                ListTile(
                  minLeadingWidth: 34,
                  leading: optionIcon(
                    'assets/images/profile/profile_quill.webp',
                    color: primary,
                  ),
                  title: Text(
                    l10n.rename_chat_title,
                    style: optionTextStyle(),
                  ),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    _renameChatRoom(sessionId, displayRoomName);
                  },
                ),
                ListTile(
                  minLeadingWidth: 34,
                  leading: optionIcon(
                    'assets/images/chat/chat_msg_delete_mask.webp',
                    color: Colors.redAccent,
                  ),
                  title: Text(
                    l10n.delete_btn,
                    style: optionTextStyle(color: Colors.redAccent),
                  ),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    _deleteChatRoom(sessionId, characterName);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<Character?> _getCharacterById(String characterId) async {
    try {
      var doc = await FirebaseFirestore.instance.collection('artifacts').doc(_appId).collection('public_characters').doc(characterId).get();
      if (doc.exists) return Character.fromFirestoreAsync(doc);

      if (_currentUser != null) {
        doc = await FirebaseFirestore.instance.collection('artifacts').doc(_appId).collection('users').doc(_currentUser!.uid).collection('private_characters').doc(characterId).get();
        if (doc.exists) return Character.fromFirestoreAsync(doc);
      }
      return null;
    } catch (e) {
      print("從聊天首頁獲取角色失敗: $e");
      return null;
    }
  }

  Future<void> _openTopActionPage(Widget page) async {
    if (_isOpeningTopAction || !mounted) return;

    setState(() {
      _isOpeningTopAction = true;
    });

    await Future.delayed(const Duration(milliseconds: 80));

    if (!mounted) return;

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => page,
      ),
    );

    if (!mounted) return;

    setState(() {
      _isOpeningTopAction = false;
    });
  }

  Future<void> _navigateToChat(
      String sessionId,
      String characterId,
      String avatarUrl,
      ) async {
    if (!mounted || _deletingRoomKeys.contains('character:$sessionId')) return;
    if (_useDesktopChatLayout(context)) {
      _desktopSelectionTouched = true;
      // 右側的 Navigator 承載原有 ChatPage，讓其內部的路由與返回不影響左欄。
      if (_desktopSelectedRoomKey == 'character:$sessionId') return;
      final cached = _characterCache[characterId];
      final l10n = AppLocalizations.of(context)!;
      final Widget room = cached != null
          ? ChatPage(
              character: cached,
              sessionId: sessionId,
              chatMode: 'daily',
              selectedLanguage: l10n.ai_chat_language,
              characterId: cached.id,
              embeddedInDesktopPane: true,
            )
          : _ChatEntryLoader(
              characterFuture: _getCharacterById(characterId),
              sessionId: sessionId,
              characterId: characterId,
              selectedLanguage: l10n.ai_chat_language,
              embeddedInDesktopPane: true,
              onCharacterLoaded: (character) {
                _characterCache[character.id] = character;
              },
            );
      if (avatarUrl.trim().isNotEmpty) {
        unawaited(_precacheCharacterImage(avatarUrl));
      }
      setState(() {
        _desktopSelectedRoomKeys[0] = 'character:$sessionId';
        _desktopSelectedRooms[0] = room;
      });
      return;
    }

    if (_isNavigatingToChat || !mounted) return;

    _isNavigatingToChat = true;
    try {
    final l10n = AppLocalizations.of(context)!;

    // 頭像預載改成背景執行，不阻擋進入聊天室。
    if (avatarUrl.trim().isNotEmpty) {
      unawaited(_precacheCharacterImage(avatarUrl));
    }

    // 已經有快取時，直接進 ChatPage。
    final cachedCharacter = _characterCache[characterId];
    if (cachedCharacter != null) {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ChatPage(
            character: cachedCharacter,
            sessionId: sessionId,
            chatMode: 'daily',
            selectedLanguage: l10n.ai_chat_language,
            characterId: cachedCharacter.id,
          ),
        ),
      );

      return;
    }

    // 沒有快取也不要停在聊天室列表等。
    // 立刻切換頁面，角色資料在新頁面內抓取；
    // 抓取期間只顯示聊天室內的 loading。
    final characterFuture = _getCharacterById(characterId);

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => _ChatEntryLoader(
          characterFuture: characterFuture,
          sessionId: sessionId,
          characterId: characterId,
          selectedLanguage: l10n.ai_chat_language,
          onCharacterLoaded: (character) {
            _characterCache[character.id] = character;
          },
        ),
      ),
    );

    } finally {
      _isNavigatingToChat = false;
    }
  }

  Widget _buildCharacterAvatar({
    required String imageUrl,
    required ThemeData theme,
  }) {
    final normalizedUrl = imageUrl.trim();

    Widget fallbackAvatar() {
      return Container(
        width: 56,
        height: 56,
        color: theme.colorScheme.secondaryContainer,
        alignment: Alignment.center,
        child: Icon(
          Icons.person_rounded,
          color: theme.colorScheme.onSecondaryContainer,
        ),
      );
    }

    if (normalizedUrl.isEmpty) {
      return SizedBox(
        width: 56,
        height: 56,
        child: ClipOval(
          child: fallbackAvatar(),
        ),
      );
    }

    if (normalizedUrl.startsWith('gs://')) {
      return FutureBuilder<String?>(
        key: ValueKey<String>(normalizedUrl),
        future: _resolveStorageAvatar(normalizedUrl),
        builder: (context, snapshot) {
          final url = snapshot.data;
          return url == null || url == normalizedUrl
              ? ClipOval(child: fallbackAvatar())
              : _buildCharacterAvatar(imageUrl: url, theme: theme);
        },
      );
    }
    final provider = _avatarProvider(normalizedUrl);
    if (provider == null) return ClipOval(child: fallbackAvatar());

    return SizedBox(
      width: 56,
      height: 56,
      child: ClipOval(
        child: Image(
          key: ValueKey<String>('chat_avatar_$normalizedUrl'),
          image: provider,
          width: 56,
          height: 56,
          fit: BoxFit.cover,
          alignment: Alignment.center,
          filterQuality: FilterQuality.medium,

          // URL 沒變時保留上一幀，不要因為父層 rebuild 閃回空白／loading。
          gaplessPlayback: true,

          // 第一次真的還沒載到時顯示靜態預設頭像，不顯示轉圈圈。
          frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
            if (wasSynchronouslyLoaded || frame != null) {
              return child;
            }
            return fallbackAvatar();
          },

          errorBuilder: (context, error, stackTrace) {
            return fallbackAvatar();
          },
        ),
      ),
    );
  }


  Future<void> _precacheCharacterImage(String imageUrl) async {
    if (imageUrl.trim().isEmpty || !mounted) return;

    try {
      var normalizedUrl = imageUrl.trim();
      if (normalizedUrl.startsWith('gs://')) {
        normalizedUrl = await _resolveStorageAvatar(normalizedUrl) ?? '';
      }
      if (!mounted) return;
      final provider = _avatarProvider(normalizedUrl);
      if (provider == null) return;
      await precacheImage(provider, context, onError: (error, stackTrace) {
        debugPrint('預載角色圖片失敗：$error');
      });
    } catch (e) {
      debugPrint('預載角色圖片失敗：$imageUrl，$e');
    }
  }


  // ── 世界觀聊天室卡片長按操作（由後端驗證房間所屬玩家） ──
  Future<void> _manageWorldRoom(String worldId, String sessionId, String action, {
    String? name,
    bool? pinned,
  }) async {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final deleting = action == 'deleteRoom';
    if (deleting && !_beginRoomDeletion(1, sessionId)) return;
    try {
      if (worldId.trim().isEmpty) throw StateError('世界觀 ID 不正確');
      await FirebaseFunctions.instanceFor(region: 'asia-east1')
          .httpsCallable('worldPrivateTest',
          options: HttpsCallableOptions(timeout: const Duration(seconds: 90)))
          .call(<String, dynamic>{
        'worldId': worldId,
        'sessionId': sessionId,
        'action': action,
        if (name != null) 'roomName': name,
        if (pinned != null) 'pinned': pinned,
      });
      if (deleting) unawaited(_forgetDeletedDesktopRoom(1, sessionId));
      if (!mounted) return;
      final message = switch (action) {
        'renameRoom' => l10n.room_name_updated,
        'pinRoom' => pinned == true ? l10n.chat_home_world_pinned : l10n.chat_home_unpinned_success,
        'deleteRoom' => l10n.chat_home_world_deleted,
        _ => l10n.chat_home_world_action_done,
      };
      ToastUtils.showCenterToast(context, message);
    } on FirebaseFunctionsException catch (e) {
      debugPrint('世界聊天室操作失敗：${e.code} ${e.message}');
      if (mounted) ToastUtils.showCenterToast(context,
          l10n.chat_home_world_error_generic, isError: true);
    } catch (e) {
      debugPrint('世界聊天室操作失敗：$e');
      if (mounted) ToastUtils.showCenterToast(context,
          l10n.chat_home_world_error_generic, isError: true);
    } finally {
      if (deleting) _deletingRoomKeys.remove('world:$sessionId');
    }
  }

  Future<void> _renameWorldRoom(String worldId, String sessionId, String currentName) async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: currentName);
    try {
      final name = await showDialog<String>(context: context, builder: (ctx) =>
          AlertDialog(
            title: Text(l10n.chat_home_world_rename_title),
            content: TextField(controller: controller, autofocus: true,
                maxLength: 20,
                decoration: InputDecoration(hintText: l10n.rename_chat_hint)),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx),
                  child: Text(l10n.cancelButton)),
              FilledButton(onPressed: () => Navigator.pop(ctx, controller.text.trim()),
                  child: Text(l10n.save_tag_btn)),
            ],
          ));
      if (name == null || name.isEmpty || name == currentName) return;
      await _manageWorldRoom(worldId, sessionId, 'renameRoom', name: name);
    } finally {
      controller.dispose();
    }
  }

  Future<void> _deleteWorldRoom(String worldId, String sessionId, String displayName) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.confirm_delete_title),
          content: Text(l10n.chat_home_world_delete_confirm(displayName)),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.cancelButton)),
            TextButton(onPressed: () => Navigator.pop(ctx, true),
                child: Text(l10n.delete_btn, style: const TextStyle(color: Colors.red))),
          ],
        ));
    if (confirmed == true) await _manageWorldRoom(worldId, sessionId, 'deleteRoom');
  }

  Future<void> _showWorldRoomOptions({
    required String worldId,
    required String sessionId,
    required String displayRoomName,
    required bool isPinned,
  }) async {
    if (worldId.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: theme.scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
      builder: (sheetContext) => SafeArea(child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 12, 10, 18),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 42, height: 4,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                  color: theme.colorScheme.onSurface.withValues(alpha: .14),
                  borderRadius: BorderRadius.circular(99))),
          ListTile(
            minLeadingWidth: 34,
            leading: Image.asset('assets/images/chat/chat_pin_bookmark.webp',
                width: 32, height: 32, color: primary),
            title: Text(isPinned ? l10n.chat_home_unpin : l10n.chat_home_pin,
                style: GoogleFonts.notoSerifTc(fontSize: 16, color: primary)),
            onTap: () { Navigator.pop(sheetContext);
            _manageWorldRoom(worldId, sessionId, 'pinRoom', pinned: !isPinned); },
          ),
          ListTile(
            minLeadingWidth: 34,
            leading: Image.asset('assets/images/profile/profile_quill.webp',
                width: 32, height: 32, color: primary),
            title: Text(l10n.chat_home_world_rename_title,
                style: GoogleFonts.notoSerifTc(fontSize: 16)),
            onTap: () { Navigator.pop(sheetContext);
            _renameWorldRoom(worldId, sessionId, displayRoomName); },
          ),
          ListTile(
            minLeadingWidth: 34,
            leading: Image.asset('assets/images/chat/chat_msg_delete_mask.webp',
                width: 32, height: 32, color: Colors.redAccent),
            title: Text(l10n.delete_btn, style: GoogleFonts.notoSerifTc(
                fontSize: 16, color: Colors.redAccent)),
            onTap: () { Navigator.pop(sheetContext);
            _deleteWorldRoom(worldId, sessionId, displayRoomName); },
          ),
        ]),
      )),
    );
  }

  // ── 開放世界聊天：獨立列表 ──
  // 不直接呼叫 ChatPage：ChatPage 必須接收 Character，無法正確承載多 NPC 世界。
  Widget _buildWorldSessionsSliver(ThemeData theme) {
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<QuerySnapshot>(
      stream: _worldSessionsStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
          return const SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError) {
          return SliverFillRemaining(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(l10n.chat_home_world_error_generic,
                    textAlign: TextAlign.center),
              ),
            ),
          );
        }

        final docs = List<QueryDocumentSnapshot>.from(
          snapshot.data?.docs ?? <QueryDocumentSnapshot>[],
        );
        docs.sort((a, b) {
          final aData = a.data() as Map<String, dynamic>;
          final bData = b.data() as Map<String, dynamic>;
          final ap = aData['isPinned'] == true;
          final bp = bData['isPinned'] == true;
          if (ap != bp) return ap ? -1 : 1;
          final aTime = aData['lastActivity'] as Timestamp?;
          final bTime = bData['lastActivity'] as Timestamp?;
          if (aTime == null && bTime == null) return 0;
          if (aTime == null) return 1;
          if (bTime == null) return -1;
          return bTime.compareTo(aTime);
        });

        if (docs.isEmpty) {
          return SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.public_rounded, size: 58,
                        color: theme.colorScheme.primary.withValues(alpha: 0.38)),
                    const SizedBox(height: 14),
                    Text(l10n.chat_home_world_empty_title,
                        style: GoogleFonts.notoSerifTc(fontSize: 17,
                            color: theme.colorScheme.onSurface)),
                    const SizedBox(height: 8),
                    Text(l10n.chat_home_world_empty_desc,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12,
                            color: theme.colorScheme.onSurfaceVariant)),
                  ],
                ),
              ),
            ),
          );
        }

        return SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final data = docs[index].data() as Map<String, dynamic>;
              final name = (data['customRoomName'] ?? data['worldName'] ?? l10n.chat_home_world_unnamed)
                  .toString();
              final cover = (data['coverImage'] ?? data['worldCoverImage'] ?? '')
                  .toString().trim();
              final preview = (data['lastMessage'] ?? '').toString();
              final isTest = data['entrySource'] == 'public'
                  ? false
                  : (data['entrySource'] == 'private' ||
                  data['isTestMode'] == true || data['isPrivateTest'] == true);
              final worldId = (data['worldId'] ?? '').toString();
              final worldPinned = data['isPinned'] == true;
              return Card(
                margin: EdgeInsets.only(bottom: _useDesktopChatLayout(context) ? 6 : 12),
                color: _useDesktopChatLayout(context) &&
                        _desktopSelectedRoomKey == 'world:${docs[index].id}'
                    ? theme.colorScheme.primaryContainer.withValues(alpha: 0.55)
                    : theme.cardColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(color: theme.colorScheme.primary.withValues(alpha: 0.13)),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onLongPress: () => _showWorldRoomOptions(
                      worldId: worldId, sessionId: docs[index].id,
                      displayRoomName: name, isPinned: worldPinned),
                  onTap: () {
                    final worldId = (data['worldId'] ?? '').toString();
                    if (worldId.isEmpty ||
                        _deletingRoomKeys.contains('world:${docs[index].id}')) return;
                    if (_useDesktopChatLayout(context)) {
                      _selectDesktopWorldRoom(worldId, docs[index].id);
                    } else {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => WorldChatPage(worldId: worldId, sessionId: docs[index].id),
                      ));
                    }
                  },
                  child: Stack(
                      children: [
                        if (worldPinned)
                          Positioned(
                            left: 10,
                            top: 0,
                            child: Image.asset(
                              'assets/images/chat/chat_pin_bookmark.webp',
                              width: 28,
                              height: 36,
                              fit: BoxFit.contain,
                              color: theme.colorScheme.primary.withValues(alpha: 0.82),
                              colorBlendMode: BlendMode.srcIn,
                            ),
                          ),
                        Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(14),
                                child: SizedBox(
                                  width: 60,
                                  height: 60,
                                  child: cover.startsWith('https://') || cover.startsWith('http://')
                                      ? CachedNetworkImage(
                                    imageUrl: cover,
                                    fit: BoxFit.cover,
                                    errorWidget: (_, __, ___) => Icon(Icons.public_rounded,
                                        color: theme.colorScheme.primary),
                                  )
                                      : ColoredBox(
                                    color: theme.colorScheme.primary.withValues(alpha: 0.09),
                                    child: Icon(Icons.public_rounded,
                                        color: theme.colorScheme.primary),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(name, maxLines: 1, overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.notoSerifTc(fontSize: 16,
                                            fontWeight: FontWeight.w600)),
                                    const SizedBox(height: 4),
                                    Text(isTest ? l10n.chat_home_world_private_test : l10n.chat_home_world_tab,
                                        style: TextStyle(fontSize: 11,
                                            color: theme.colorScheme.primary)),
                                    const SizedBox(height: 5),
                                    Text(preview.isEmpty ? l10n.chat_home_world_no_messages : preview,
                                        maxLines: 1, overflow: TextOverflow.ellipsis,
                                        style: TextStyle(fontSize: 12,
                                            color: theme.colorScheme.onSurfaceVariant)),
                                  ],
                                ),
                              ),
                              Icon(Icons.chevron_right_rounded,
                                  color: theme.colorScheme.onSurfaceVariant),
                            ],
                          ),
                        ),
                      ]),
                ),
              );
            }, childCount: docs.length),
          ),
        );
      },
    );
  }

  Widget _buildDesktopConversationPane(ThemeData theme) {
    final room = _desktopSelectedRoom;
    final roomKey = _desktopSelectedRoomKey;
    if (room == null || roomKey == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(AppLocalizations.of(context)!.desktop_chat_select_room,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurface,
                )),
          ],
        ),
      );
    }

    // 單獨的 Navigator 隔離聊天室內部 Navigator.pop/push，
    // 左側列表不會因為聊天室的返回/二級頁面而消失。
    return Navigator(
      key: ValueKey<String>('desktop-chat-$roomKey'),
      onGenerateRoute: (settings) => MaterialPageRoute<dynamic>(
        settings: settings,
        builder: (_) => room,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    final bool isDefaultTheme =
        themeNotifier.currentThemeEnum == AppTheme.light;
    final bool isDesktop = _useDesktopChatLayout(context);
    // 🌟 1. 最外層包上總指揮中心
    return ShowCaseWidget(
        builder: (context) {

          // 🚀 2. 畫面一載入自動發射氣泡 (依照陣列順序：先耳機，再信箱)
          if (!_hasChatHomeTipsShown) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              ShowCaseWidget.of(context).startShowCase([_memoryKey, _mailboxKey]);
            });
            _hasChatHomeTipsShown = true;
          }

          final listContent = Stack(
              children: [
                // 🌟 1. 妳原本的漸層背景層
                Container(
                  decoration: themeNotifier.currentBackground,
                ),

                // 🌟 2. 主內容層：換成 CustomScrollView 掌管滑動
                CustomScrollView(
                  slivers: [
                    // ✨ 3. 會跟著滑動隱藏的 SliverAppBar
                    SliverAppBar(
                      // 聊天主頁不顯示左上角「訊息」標題，只保留右側功能按鈕。
                      // 💡 關鍵：給 AppBar 一個微透明或實體底色，卡片往上滑才不會透字重疊！
                      backgroundColor: theme.scaffoldBackgroundColor.withOpacity(0.95),
                      elevation: 0.0,
                      foregroundColor: theme.colorScheme.onBackground,
                      floating: !isDesktop,
                      pinned: isDesktop,
                      actions: [
                        // (原封不動) 耳機按鈕
                        Showcase(
                          key: _memoryKey,
                          description: l10n.tip_call_memory,
                          child: IconButton(
                            tooltip: l10n.call_memory_tooltip,
                            icon: Image.asset(
                              'assets/images/chat/chat_header_headphones.png',
                              width: 36,
                              height: 36,
                              fit: BoxFit.contain,
                              color: theme.colorScheme.primary,
                              colorBlendMode: BlendMode.srcIn,
                            ),
                            onPressed: () {
                              _openTopActionPage(const CallMemoryPage());
                            },
                          ),
                        ),
                        // (原封不動) 信箱按鈕
                        StreamBuilder<QuerySnapshot>(
                          stream: _mailboxStream,
                          builder: (context, snapshot) {
                            int unreadCount = 0;
                            if (snapshot.hasData) {
                              unreadCount = snapshot.data!.docs.length;
                            }
                            return IconButton(
                              tooltip: l10n.private_mailbox,
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                              onPressed: () {
                                _openTopActionPage(const NotificationListPage());
                              },
                              icon: Badge(
                                label: null,
                                alignment: const AlignmentDirectional(1.8, -0.8),
                                isLabelVisible: unreadCount > 0,
                                backgroundColor: Colors.pinkAccent,
                                smallSize: 10,
                                child: Showcase(
                                  key: _mailboxKey,
                                  description: l10n.tip_chat_notifications,
                                  child: Transform.scale(
                                    scale: 1.0,
                                    child: Image.asset(
                                      'assets/images/chat/chat_header_paper_plane.webp',
                                      width: 36,
                                      height: 36,
                                      color: theme.colorScheme.primary,
                                      colorBlendMode: BlendMode.srcIn,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(width: 16),
                      ],
                    ),

                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                        child: Row(
                          children: [
                            Expanded(
                              child: SegmentedButton<int>(
                                showSelectedIcon: false,
                                segments: [
                                  ButtonSegment(value: 0, label: Text(l10n.chat_home_character_tab)),
                                  ButtonSegment(value: 1, label: Text(l10n.chat_home_world_tab)),
                                ],
                                selected: <int>{_selectedChatCategory},
                                onSelectionChanged: (selection) {
                                  if (selection.isNotEmpty) {
                                    setState(() {
                                      if (_selectedChatCategory != selection.first) {
                                        _desktopSelectionTouched = true;
                                        _selectedChatCategory = selection.first;
                                      }
                                    });
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // ✨ 4. 處理聊天列表與各種狀態
                    _currentUser == null
                    // 在 Sliver 裡面，要置中畫面必須用 SliverFillRemaining 包起來
                        ? SliverFillRemaining(
                      child: Center(child: Text(l10n.login_to_view_chat)),
                    )
                        : _selectedChatCategory == 1
                        ? _buildWorldSessionsSliver(theme)
                        : StreamBuilder<QuerySnapshot>(
                      stream: _sessionsStream,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
                          return const SliverFillRemaining(
                            child: Center(child: CircularProgressIndicator()),
                          );
                        }
                        if (snapshot.hasError) {
                          return SliverFillRemaining(
                            child: Center(child: Text(l10n.chat_home_world_error_generic)),
                          );
                        }
                        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                          return SliverFillRemaining(
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(l10n.chat_list_empty, style: TextStyle(color: Colors.grey.shade500, fontSize: 18)),
                                  const SizedBox(height: 8),
                                  Text(l10n.go_to_encounter, style: const TextStyle(color: Colors.grey, fontSize: 14)),
                                ],
                              ),
                            ),
                          );
                        }

                        final sessionDocs =
                        List<QueryDocumentSnapshot>.from(snapshot.data!.docs);

// 玩家手動置頂優先（最多 3 個），接著才是活動置頂；
                        // 同一區域內仍依最後活動時間排序。
                        sessionDocs.sort((a, b) {
                          final aData = a.data() as Map<String, dynamic>;
                          final bData = b.data() as Map<String, dynamic>;

                          final bool aIsPinned = aData['isPinned'] == true;
                          final bool bIsPinned = bData['isPinned'] == true;

                          if (aIsPinned != bIsPinned) {
                            return aIsPinned ? -1 : 1;
                          }

                          final now = DateTime.now();

                          final aPinnedUntil =
                          aData['qixiPinnedUntil'] as Timestamp?;
                          final bPinnedUntil =
                          bData['qixiPinnedUntil'] as Timestamp?;

                          final bool aIsQixiPinned =
                              aData['isQixiRoom'] == true &&
                                  aPinnedUntil != null &&
                                  now.isBefore(aPinnedUntil.toDate());

                          final bool bIsQixiPinned =
                              bData['isQixiRoom'] == true &&
                                  bPinnedUntil != null &&
                                  now.isBefore(bPinnedUntil.toDate());

                          if (aIsQixiPinned != bIsQixiPinned) {
                            return aIsQixiPinned ? -1 : 1;
                          }

                          final aLastActivity =
                          aData['lastActivity'] as Timestamp?;
                          final bLastActivity =
                          bData['lastActivity'] as Timestamp?;

                          if (aLastActivity == null && bLastActivity == null) {
                            return 0;
                          }
                          if (aLastActivity == null) return 1;
                          if (bLastActivity == null) return -1;

                          return bLastActivity.compareTo(aLastActivity);
                        });

                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          if (!mounted) return;
                          _precacheVisibleAvatars(context, sessionDocs);
                        });

                        // ✨ 5. 原本的 ListView.builder 完美變身 SliverList
                        return SliverPadding(
                          // 💡 關鍵：SliverAppBar 會自動計算頂部高度，所以不用再加 kToolbarHeight 了！
                          padding: const EdgeInsets.only(top: 10, bottom: 20),
                          sliver: SliverList(
                            delegate: SliverChildBuilderDelegate(
                                  (context, index) {
                                // 👇 以下完全是妳原本的卡片邏輯，一字不漏！
                                final sessionData = sessionDocs[index].data() as Map<String, dynamic>;
                                final sessionId = sessionDocs[index].id;
                                final characterName = sessionData['characterName'] ?? l10n.unknownCharacter;
                                final displayRoomName = sessionData['customRoomName'] ?? characterName;
                                final chatMode = sessionData['chatMode'] ?? 'daily';
                                final unreadCount = sessionData['unreadCount'] ?? 0;
                                final avatarUrl = sessionData['characterAvatarPath'] as String? ?? '';
                                final bool isQixiRoom =
                                    sessionData['isQixiRoom'] == true;
                                final bool isPinned =
                                    sessionData['isPinned'] == true;

                                return Container(
                                  key: ValueKey<String>('chat_room_$sessionId'),
                                  margin: EdgeInsets.symmetric(
                                    horizontal: isDesktop ? 9 : 16,
                                    vertical: isDesktop ? 4 : 6,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.035),
                                        blurRadius: 12,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Material(
                                    color: isDesktop &&
                                            _desktopSelectedRoomKey == 'character:$sessionId'
                                        ? theme.colorScheme.primaryContainer.withValues(alpha: 0.58)
                                        : isDefaultTheme
                                            ? Colors.white.withValues(alpha: 0.98)
                                            : theme.cardColor.withValues(alpha: 0.88),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                      side: BorderSide(
                                        color: theme.colorScheme.primary
                                            .withValues(alpha: 0.13),
                                        width: 0.9,
                                      ),
                                    ),
                                    clipBehavior: Clip.antiAlias,
                                    child: InkWell(
                                      onTap: () => _navigateToChat(
                                        sessionId,
                                        sessionData['characterId'] as String? ?? '',
                                        sessionData['characterAvatarPath'] as String? ?? '',
                                      ),
                                      onLongPress: () => _showChatRoomOptions(
                                        sessionId: sessionId,
                                        displayRoomName: displayRoomName,
                                        characterName: characterName,
                                        isPinned: isPinned,
                                      ),
                                      child: Stack(
                                        children: [
                                          if (isPinned)
                                            Positioned(
                                              left: 10,
                                              top: 0,
                                              child: Image.asset(
                                                'assets/images/chat/chat_pin_bookmark.webp',
                                                width: 28,
                                                height: 36,
                                                fit: BoxFit.contain,
                                                color: theme.colorScheme.primary
                                                    .withValues(alpha: 0.82),
                                                colorBlendMode: BlendMode.srcIn,
                                              ),
                                            ),
                                          Padding(
                                            padding: EdgeInsets.fromLTRB(
                                              isDesktop ? 11 : 20,
                                              isDesktop ? 12 : 18,
                                              isDesktop ? 10 : 18,
                                              isDesktop ? 12 : 18,
                                            ),
                                            child: Row(
                                              crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                              children: [
                                                Stack(
                                                  children: [
                                                    _buildCharacterAvatar(
                                                      imageUrl: avatarUrl,
                                                      theme: theme,
                                                    ),
                                                    if (unreadCount > 0)
                                                      Positioned(
                                                        right: 0,
                                                        top: 0,
                                                        child: Container(
                                                          constraints:
                                                          const BoxConstraints(
                                                            minWidth: 18,
                                                            minHeight: 18,
                                                          ),
                                                          padding:
                                                          const EdgeInsets.all(3),
                                                          decoration:
                                                          BoxDecoration(
                                                            color: theme
                                                                .colorScheme.primary,
                                                            shape: BoxShape.circle,
                                                          ),
                                                          alignment:
                                                          Alignment.center,
                                                          child: Text(
                                                            '$unreadCount',
                                                            style: GoogleFonts
                                                                .notoSerifTc(
                                                              color: theme
                                                                  .colorScheme
                                                                  .onPrimary,
                                                              fontSize: 9,
                                                              fontWeight:
                                                              FontWeight.w600,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                  ],
                                                ),
                                                SizedBox(width: isDesktop ? 10 : 16),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              displayRoomName,
                                                              maxLines: 1,
                                                              overflow:
                                                              TextOverflow.ellipsis,
                                                              style: GoogleFonts
                                                                  .notoSerifTc(
                                                                fontSize: 18,
                                                                fontWeight:
                                                                FontWeight.w600,
                                                                color: theme
                                                                    .colorScheme
                                                                    .onSurface,
                                                              ),
                                                            ),
                                                          ),
                                                          if (isQixiRoom) ...[
                                                            const SizedBox(width: 6),
                                                            Image.asset(
                                                              'assets/images/qixi_chat_badge.png',
                                                              width: 20,
                                                              height: 20,
                                                              fit: BoxFit.contain,
                                                              errorBuilder: (
                                                                  context,
                                                                  error,
                                                                  stackTrace,
                                                                  ) {
                                                                return const SizedBox
                                                                    .shrink();
                                                              },
                                                            ),
                                                          ],
                                                          const SizedBox(width: 8),
                                                          Container(
                                                            padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                              horizontal: 9,
                                                              vertical: 4,
                                                            ),
                                                            decoration:
                                                            BoxDecoration(
                                                              color: theme
                                                                  .colorScheme.primary
                                                                  .withValues(
                                                                  alpha: 0.08),
                                                              borderRadius:
                                                              BorderRadius
                                                                  .circular(9),
                                                            ),
                                                            child: Text(
                                                              _getModeLabel(
                                                                chatMode,
                                                                l10n,
                                                              ),
                                                              style: GoogleFonts
                                                                  .notoSerifTc(
                                                                fontSize: 11,
                                                                color: theme
                                                                    .colorScheme
                                                                    .primary,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      const SizedBox(height: 8),
                                                      Text(
                                                        l10n.chat_home_time_label(_formatFullTimestamp(sessionData['lastActivity'] as Timestamp?)),
                                                        maxLines: 1,
                                                        overflow:
                                                        TextOverflow.ellipsis,
                                                        style: GoogleFonts
                                                            .notoSerifTc(
                                                          fontSize: 13,
                                                          color: theme
                                                              .colorScheme.onSurface
                                                              .withValues(alpha: 0.48),
                                                        ),
                                                      ),
                                                      const SizedBox(height: 4),
                                                      Text(
                                                        sessionData['lastMessage']
                                                            ?.toString() ??
                                                            '',
                                                        maxLines: 1,
                                                        overflow:
                                                        TextOverflow.ellipsis,
                                                        style: GoogleFonts
                                                            .notoSerifTc(
                                                          fontSize: 13.5,
                                                          color: unreadCount > 0
                                                              ? theme.colorScheme
                                                              .onSurface
                                                              .withValues(
                                                              alpha: 0.72)
                                                              : theme.colorScheme
                                                              .onSurface
                                                              .withValues(
                                                              alpha: 0.48),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                const SizedBox(width: 12),
                                                Column(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                                  children: [
                                                    Text(
                                                      _formatTimestamp(
                                                        sessionData['lastActivity']
                                                        as Timestamp?,
                                                      ),
                                                      style:
                                                      GoogleFonts.notoSerifTc(
                                                        fontSize: 13,
                                                        color: theme
                                                            .colorScheme.onSurface
                                                            .withValues(alpha: 0.48),
                                                      ),
                                                    ),
                                                    const SizedBox(height: 12),
                                                    if (!isDesktop && sessionData[
                                                    'friendshipScore'] !=
                                                        null)
                                                      Text(
                                                        l10n
                                                            .affection_score_short(
                                                          sessionData[
                                                          'friendshipScore']
                                                              .toString(),
                                                        ),
                                                        style: GoogleFonts
                                                            .notoSerifTc(
                                                          fontSize: 12,
                                                          fontWeight:
                                                          FontWeight.w600,
                                                          color: theme
                                                              .colorScheme.primary,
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
                                );
                                // 👆 卡片邏輯結束
                              },
                              childCount: sessionDocs.length,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),


              ],
            );

          // 網頁寬版左右雙欄；手機/窄螢幕維持原本完整畫面。
          return Scaffold(
            backgroundColor: Colors.transparent,
            body: isDesktop
                ? Row(
                    children: [
                      SizedBox(
                        width: MediaQuery.sizeOf(context).width >= 1200 ? 365 : 315,
                        child: ClipRect(child: listContent),
                      ),
                      VerticalDivider(
                        width: 1,
                        thickness: 1,
                        color: theme.colorScheme.outline.withValues(alpha: 0.25),
                      ),
                      Expanded(
                        child: ColoredBox(
                          color: theme.colorScheme.surface.withValues(alpha: 0.55),
                          child: _buildDesktopConversationPane(theme),
                        ),
                      ),
                    ],
                  )
                : listContent,
          );
        }
    );
  }
}

class _ChatEntryLoader extends StatelessWidget {
  final Future<Character?> characterFuture;
  final String sessionId;
  final String characterId;
  final String selectedLanguage;
  final ValueChanged<Character> onCharacterLoaded;
  final bool embeddedInDesktopPane;

  const _ChatEntryLoader({
    required this.characterFuture,
    required this.sessionId,
    required this.characterId,
    required this.selectedLanguage,
    required this.onCharacterLoaded,
    this.embeddedInDesktopPane = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final themeNotifier = Provider.of<ThemeNotifier>(context);

    return FutureBuilder<Character?>(
      future: characterFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Container(
            decoration: themeNotifier.currentBackground,
            child: Scaffold(
              backgroundColor: Colors.transparent,
              appBar: AppBar(
                automaticallyImplyLeading: !embeddedInDesktopPane,
                backgroundColor: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                elevation: 0,
                foregroundColor: theme.colorScheme.onSurface,
              ),
              body: Center(
                child: SizedBox(
                  width: 28,
                  height: 28,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.4,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ),
          );
        }

        final character = snapshot.data;

        if (snapshot.hasError || character == null) {
          return Container(
            decoration: themeNotifier.currentBackground,
            child: Scaffold(
              backgroundColor: Colors.transparent,
              appBar: AppBar(
                automaticallyImplyLeading: !embeddedInDesktopPane,
                backgroundColor: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                elevation: 0,
                foregroundColor: theme.colorScheme.onSurface,
              ),
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Text(
                    l10n.character_not_found,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.notoSerifTc(
                      fontSize: 14,
                      color: theme.colorScheme.onSurface.withValues(
                        alpha: 0.58,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }

        WidgetsBinding.instance.addPostFrameCallback((_) {
          onCharacterLoaded(character);
        });

        return ChatPage(
          character: character,
          sessionId: sessionId,
          chatMode: 'daily',
          selectedLanguage: selectedLanguage,
          characterId: character.id,
          embeddedInDesktopPane: embeddedInDesktopPane,
        );
      },
    );
  }
}