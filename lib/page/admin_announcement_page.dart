import '../screens/event_page.dart';
import '../services/event_access.dart';
import 'admin_limited_memory_preview_page.dart';
import 'admin_environment_sound_page.dart';
import 'admin_social_promotion_page.dart';
import 'admin_voice_bank_page.dart';
import 'admin_world_chat_count_page.dart';
import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'admin_memory_json_download_stub.dart'
    if (dart.library.js_interop) 'admin_memory_json_download_web.dart';
import 'dart:typed_data';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';
import '../repositories/character_repository.dart';
import '../services/app_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/toast_utils.dart';
import '../screens/creator_support_center_page.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import '../services/help_translation_admin_service.dart';
import '../screens/character_model.dart';
import '../utils/image_utils.dart';

//後台
class AnnouncementNotificationButton extends StatefulWidget {
  const AnnouncementNotificationButton({super.key});

  @override
  State<AnnouncementNotificationButton> createState() =>
      _AnnouncementNotificationButtonState();
}

class _AnnouncementNotificationButtonState
    extends State<AnnouncementNotificationButton> {
  bool _hasNewAnnouncement = false;
  @override
  void initState() {
    super.initState();
    _checkForNewAnnouncements();
  }

  // 🔍 偷偷檢查有沒有新公告
  Future<void> _checkForNewAnnouncements() async {
    try {
      // 1. 從玩家手機抓取「上次看公告的時間」(如果沒看過，預設為 0)
      final prefs = await SharedPreferences.getInstance();
      final int lastReadTime = prefs.getInt('lastReadAnnouncementTime') ?? 0;

      // 2. 去資料庫抓「最新的一篇公告」
      final query = await FirebaseFirestore.instance
          .collection('announcements') // 這裡對應妳發布公告的集合
          .orderBy('createdAt', descending: true)
          .limit(1)
          .get();

      if (query.docs.isNotEmpty) {
        // 取得最新公告的時間戳記 (轉成毫秒)
        Timestamp latestPostTime = query.docs.first['createdAt'];
        int latestTimeMs = latestPostTime.millisecondsSinceEpoch;

        // 3. ✨ 終極對決：如果最新公告時間 > 玩家上次看的時間，就亮紅點！
        if (latestTimeMs > lastReadTime) {
          if (mounted) setState(() => _hasNewAnnouncement = true);
        }
      }
    } catch (e) {
      print("檢查新公告失敗: $e");
    }
  }

  // 👆 玩家點擊按鈕時觸發
  Future<void> _openAnnouncementPage() async {
    // 1. 瞬間熄滅紅點，讓玩家覺得反應很快
    setState(() => _hasNewAnnouncement = false);

    // 2. 更新手機裡的「最後閱讀時間」為現在！
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
        'lastReadAnnouncementTime', DateTime.now().millisecondsSinceEpoch);

    // 3. 🚀 跳轉到妳寫給玩家看的「公告列表頁面」
    // Navigator.push(context, MaterialPageRoute(builder: (context) => PlayerAnnouncementPage()));
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      // ✨ 關鍵：使用 Flutter 內建的 Badge 來畫小紅點
      icon: Badge(
        isLabelVisible: _hasNewAnnouncement, // 控制紅點要不要出現！
        backgroundColor: Colors.redAccent, // 紅點顏色
        smallSize: 10, // 紅點的大小
        child: const Icon(Icons.campaign_outlined, size: 28), // 喇叭圖示
      ),
      onPressed: _openAnnouncementPage,
    );
  }
}

class AdminAnnouncementPage extends StatefulWidget {
  const AdminAnnouncementPage({super.key});

  @override
  State<AdminAnnouncementPage> createState() => _AdminAnnouncementPageState();
}

class _AdminAnnouncementPageState extends State<AdminAnnouncementPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // ==========================================
  // 🎁 活動禮物管理
  // ==========================================
  final TextEditingController _rewardTitleController = TextEditingController();
  final TextEditingController _rewardDescriptionController =
  TextEditingController();
  final TextEditingController _rewardAmountController = TextEditingController();
  final TextEditingController _rewardItemNameController = TextEditingController();
  final TextEditingController _rewardItemImageController = TextEditingController();
  final TextEditingController _rewardStickerNameController = TextEditingController();
  final TextEditingController _rewardStickerTagsController = TextEditingController();
  final TextEditingController _rewardStickerEmotionController = TextEditingController();
  final TextEditingController _rewardStickerDescriptionController = TextEditingController();
  String _rewardType = 'flowerPoints';
  bool _isAnalyzingRewardSticker = false;
  bool _rewardStickerAiAnalyzed = false;

  DateTime _rewardStartAt = DateTime.now();
  DateTime _rewardEndAt = DateTime.now().add(
    const Duration(days: 7),
  );

  bool _isCreatingRewardCampaign = false;
  bool _isLoadingRewardCampaigns = false;
  List<Map<String, dynamic>> _rewardCampaigns = [];
  // 通知已快取的活動禮物分頁重新繪製，不重建整個營運 Tab。
  final ValueNotifier<int> _rewardCampaignViewRevision = ValueNotifier<int>(0);
  String _rewardAudience = 'admin_only';

  // ==========================================
  // 🎃 通用活動系統 1.0 管理
  // ==========================================
  final TextEditingController _eventIdController = TextEditingController();
  final TextEditingController _eventNameController = TextEditingController();
  final TextEditingController _eventSubtitleController = TextEditingController();
  final TextEditingController _eventDescriptionController = TextEditingController();
  final TextEditingController _eventCurrencyNameController =
  TextEditingController(text: '南瓜糖');
  final TextEditingController _eventCurrencyIconController =
  TextEditingController(text: '🎃');
  final TextEditingController _eventBannerUrlController = TextEditingController();
  final TextEditingController _eventHeroUrlController = TextEditingController();
  final TextEditingController _eventShopHeroUrlController = TextEditingController();
  final TextEditingController _eventAccentColorController = TextEditingController(text: '#8D6CC4');
  final TextEditingController _eventAccentColorLightController = TextEditingController(text: '#E9DFF7');
  final TextEditingController _eventBackgroundColorController = TextEditingController(text: '#FBF8FF');
  final TextEditingController _eventCardColorController = TextEditingController(text: '#FFFFFF');
  final TextEditingController _eventTextPrimaryColorController = TextEditingController(text: '#3B3340');
  final TextEditingController _eventTextSecondaryColorController = TextEditingController(text: '#6F6673');
  final TextEditingController _eventTextMutedColorController = TextEditingController(text: '#948A98');

  final TextEditingController _eventTasksHeaderIconUrlController = TextEditingController();
  final TextEditingController _eventMilestonesHeaderIconUrlController = TextEditingController();
  final TextEditingController _eventMemoryCardImageUrlController = TextEditingController();
  final TextEditingController _eventShopCardImageUrlController = TextEditingController();
  final TextEditingController _eventInfoHeaderIconUrlController = TextEditingController();
  final TextEditingController _eventPageTopLeftUrlController = TextEditingController();
  final TextEditingController _eventPageTopRightUrlController = TextEditingController();
  final TextEditingController _eventProgressDecorationUrlController = TextEditingController();
  final TextEditingController _eventInfoDecorationUrlController = TextEditingController();
  final TextEditingController _eventPageBottomLeftUrlController = TextEditingController();
  final TextEditingController _eventPageBottomRightUrlController = TextEditingController();

  DateTime _eventStartAt = DateTime.now();
  DateTime _eventEndAt = DateTime.now().add(const Duration(days: 14));

  bool _eventIsActive = true;
  bool _eventAdminOnly = true;
  bool _eventHasTasks = true;
  bool _eventHasCheckIn = false;
  String _eventCheckInRewardType = 'eventCurrency';
  final TextEditingController _eventCheckInRewardAmountController =
      TextEditingController(text: '10');
  bool _eventHasMilestones = true;
  bool _eventHasShop = true;
  bool _eventHasMemory = true;
  bool _isSavingEvent = false;
  String? _uploadingEventImageSlot;
  String? _editingReusableEventId;

  final List<Map<String, dynamic>> _eventTaskDrafts = [];
  final List<Map<String, dynamic>> _eventMilestoneDrafts = [];
  final List<Map<String, dynamic>> _eventShopDrafts = [];
  final List<Map<String, dynamic>> _eventMemoryDrafts = [];

  // 公告用的 Controller
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  bool _sendNotification = true;
  bool _isPublishing = false;
  bool _isSyncingCreatorNames = false;
  bool _isBackfillingMomentSearch = false;
  final FirebaseFunctions _functions = FirebaseFunctions.instanceFor(
    region: 'asia-east1',
  );
  // 僅後台總覽與系統健康切至美國，其他管理功能仍使用台灣。
  final FirebaseFunctions _usAdminFunctions = FirebaseFunctions.instanceFor(
    region: 'us-central1',
  );
  bool _isSyncingHelpTranslation = false;
  String _helpTranslationStatus = '';
  String _selectedHelpLanguage = 'en';

  // 📈 營運分析趨勢切換：day / week / month
  String _analyticsTrendPeriod = 'day';
  bool _analyticsIncludeTesters = false;

  // 📊 Dashboard Future 快取
  // 避免只切換「日 / 週 / 月」時，整頁重新呼叫 API 並顯示 loading。
  late Future<Map<String, dynamic>> _dashboardFuture;
  late Future<Map<String, dynamic>> _operationsAnalyticsFuture;
  // 進階統計獨立狀態，避免重新指派 Future 造成 FutureBuilder 等待狀態。
  Map<String, dynamic> _dashboardExtras = <String, dynamic>{};

  // 後台 2.0 狀態
  String _supportStatus = 'pending';
  String _supportSearch = '';
  String _playerSearch = '';
  Timer? _playerSearchDebounce;
  late Future<List<DocumentSnapshot<Map<String, dynamic>>>> _playersFuture;
  int _dashboardRequestSerial = 0;
  bool _playersInitiallyLoaded = false;
  bool _creatorsInitiallyLoaded = false;

  // 🩺 AI 記憶健檢
  final TextEditingController _memoryUserIdController = TextEditingController();
  final TextEditingController _memoryCharacterIdController = TextEditingController();
  final TextEditingController _memorySessionIdController = TextEditingController();
  final TextEditingController _memoryProfileIdController = TextEditingController();
  bool _memoryHealthLoading = false;
  bool _memoryDebugUpdating = false;
  Map<String, dynamic>? _memoryHealthData;
  String? _memoryHealthError;
  String? _memoryDebugError;
  bool? _memoryDebugEnabled;
  bool _memoryExporting = false;

  bool get _memoryBusy => _memoryHealthLoading || _memoryDebugUpdating || _memoryExporting;

  // ==========================================
  // ✨ 創作者計畫管理
  // ==========================================
  bool _isLoadingCreatorApplications = false;
  String? _creatorApplicationLoadError;
  List<Map<String, dynamic>> _creatorApplications = <Map<String, dynamic>>[];
  String _creatorAdminFilter = 'pending';
  final TextEditingController _manualCreatorSearchController = TextEditingController();
  Map<String, dynamic>? _manualCreatorCandidate;
  bool _manualCreatorSearching = false;
  bool _manualCreatorActivating = false;


  final Map<String, String> _adminNicknameCache = <String, String>{};
  final Map<String, String> _helpLanguages = const {
    'en': 'English',
    'ja': '日本語',
    'ko': '한국어',
  };
  @override
  void initState() {
    super.initState();
    debugAdminAuth();
    _dashboardFuture = _loadDashboardData();
    _operationsAnalyticsFuture = _loadOperationsAnalyticsDirect();
    // 玩家頁初次開啟時才查詢，避免總覽同時啟動額外讀取。
    _playersFuture = Future.value(<DocumentSnapshot<Map<String, dynamic>>>[]);

    _tabController = TabController(
      length: 9,
      vsync: this,
    );

    // 玩家與創作者分頁採首次進入才讀取，含左右滑動切換。
    _tabController.addListener(_onAdminTabChanged);

  }

  void _onAdminTabChanged() {
    if (!mounted) return;
    final index = _tabController.index;
    if (index == 1 && !_playersInitiallyLoaded) {
      _playersInitiallyLoaded = true;
      setState(() {
        _playersFuture = _queryAdminPlayers(_playerSearch.trim());
      });
    } else if (index == 3 && !_creatorsInitiallyLoaded) {
      _creatorsInitiallyLoaded = true;
      unawaited(_loadCreatorApplications());
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_onAdminTabChanged);
    _playerSearchDebounce?.cancel();
    _manualCreatorSearchController.dispose();
    _tabController.dispose();
    _memoryUserIdController.dispose();
    _memoryCharacterIdController.dispose();
    _memorySessionIdController.dispose();
    _memoryProfileIdController.dispose();
    _titleController.dispose();
    _contentController.dispose();
    _rewardTitleController.dispose();
    _rewardDescriptionController.dispose();
    _rewardAmountController.dispose();
    _rewardItemNameController.dispose();
    _rewardItemImageController.dispose();
    _rewardStickerNameController.dispose();
    _rewardStickerTagsController.dispose();
    _rewardStickerEmotionController.dispose();
    _rewardStickerDescriptionController.dispose();
    _rewardCampaignViewRevision.dispose();
    _eventCheckInRewardAmountController.dispose();
    _eventIdController.dispose();
    _eventNameController.dispose();
    _eventSubtitleController.dispose();
    _eventDescriptionController.dispose();
    _eventCurrencyNameController.dispose();
    _eventCurrencyIconController.dispose();
    _eventBannerUrlController.dispose();
    _eventHeroUrlController.dispose();
    _eventShopHeroUrlController.dispose();
    _eventAccentColorController.dispose();
    _eventAccentColorLightController.dispose();
    _eventBackgroundColorController.dispose();
    _eventCardColorController.dispose();
    _eventTextPrimaryColorController.dispose();
    _eventTextSecondaryColorController.dispose();
    _eventTextMutedColorController.dispose();
    _eventTasksHeaderIconUrlController.dispose();
    _eventMilestonesHeaderIconUrlController.dispose();
    _eventMemoryCardImageUrlController.dispose();
    _eventShopCardImageUrlController.dispose();
    _eventInfoHeaderIconUrlController.dispose();
    _eventPageTopLeftUrlController.dispose();
    _eventPageTopRightUrlController.dispose();
    _eventProgressDecorationUrlController.dispose();
    _eventInfoDecorationUrlController.dispose();
    _eventPageBottomLeftUrlController.dispose();
    _eventPageBottomRightUrlController.dispose();
    super.dispose();
  }

  Future<void> debugAdminAuth() async {
    final user = FirebaseAuth.instance.currentUser;

    debugPrint('ADMIN AUTH user exists: ${user != null}');

    if (user == null) return;

    debugPrint('ADMIN AUTH UID: ${user.uid}');
    debugPrint('ADMIN AUTH project: ${FirebaseAuth.instance.app.options.projectId}');

    try {
      final token = await user.getIdTokenResult(true);
      debugPrint('ADMIN AUTH token exists: ${token.token?.isNotEmpty == true}');
      debugPrint('ADMIN AUTH token expiry: ${token.expirationTime}');
    } catch (e) {
      debugPrint('ADMIN AUTH token refresh failed: $e');
    }
  }

  Future<void> _backfillMomentSearchKeywords() async {
    if (_isBackfillingMomentSearch) return;

    final bool confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('補建拾光牆搜尋索引'),
        content: const Text(
          '系統會掃描所有舊公開貼文，並補上搜尋關鍵字。'
              '處理期間請不要關閉後台頁面，也不要重複點擊。\n\n'
              '確定要開始嗎？',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('取消'),
          ),
          ElevatedButton.icon(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            icon: const Icon(Icons.manage_search_rounded),
            label: const Text('開始補建'),
          ),
        ],
      ),
    ) ??
        false;

    if (!confirmed || !mounted) return;

    setState(() {
      _isBackfillingMomentSearch = true;
    });

    try {
      final callable = _usAdminFunctions.httpsCallable(
        'backfillMomentSearchKeywordsUs',
        options: HttpsCallableOptions(
          timeout: const Duration(minutes: 9),
        ),
      );

      final result = await callable.call();
      final data = result.data is Map
          ? Map<String, dynamic>.from(result.data as Map)
          : <String, dynamic>{};

      final int scannedCount = (data['scannedCount'] as num?)?.toInt() ?? 0;
      final int updatedCount = (data['updatedCount'] as num?)?.toInt() ?? 0;
      final int batchCount = (data['batchCount'] as num?)?.toInt() ?? 0;

      debugPrint(
        '✅ 拾光牆搜尋索引補建完成：'
            'scanned=$scannedCount, '
            'updated=$updatedCount, '
            'batches=$batchCount',
      );

      if (!mounted) return;

      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.check_circle_rounded, color: Colors.green),
              SizedBox(width: 10),
              Text('補建完成'),
            ],
          ),
          content: Text(
            '掃描公開貼文：$scannedCount 篇\n'
                '更新搜尋索引：$updatedCount 篇\n'
                '完成批次：$batchCount 批',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('知道了'),
            ),
          ],
        ),
      );
    } on FirebaseFunctionsException catch (error, stackTrace) {
      debugPrint('❌ 拾光牆搜尋索引補建失敗：${error.code}');
      debugPrint('message: ${error.message}');
      debugPrint('details: ${error.details}');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        error.message ?? '搜尋索引補建失敗',
        isError: true,
      );
    } catch (error, stackTrace) {
      debugPrint('❌ 拾光牆搜尋索引補建發生未知錯誤：$error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '搜尋索引補建失敗：$error',
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isBackfillingMomentSearch = false;
        });
      }
    }
  }

  Future<void> _syncCreatorNames() async {
    if (_isSyncingCreatorNames) return;

    setState(() {
      _isSyncingCreatorNames = true;
    });

    try {
      final db = FirebaseFirestore.instance;

      final charactersSnapshot = await db
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('public_characters')
          .get();

      int updatedCount = 0;
      int skippedCount = 0;
      int failedCount = 0;

      // 快取已讀過的創作者資料，避免同一位創作者被重複讀取。
      final Map<String, String> creatorNameCache = {};

      // Firestore batch 一次最多 500 筆操作，
      // 保守一點每 400 筆提交一次。
      WriteBatch batch = db.batch();
      int batchOperationCount = 0;

      Future<void> commitBatchIfNeeded({
        bool force = false,
      }) async {
        if (batchOperationCount == 0) return;

        if (force || batchOperationCount >= 400) {
          await batch.commit();
          batch = db.batch();
          batchOperationCount = 0;
        }
      }

      for (final characterDoc in charactersSnapshot.docs) {
        try {
          final data = characterDoc.data();

          final String creatorUid = data['createdBy']?.toString().trim() ?? '';

          if (creatorUid.isEmpty) {
            skippedCount++;
            debugPrint(
              '⚠️ 角色 ${characterDoc.id} 沒有 createdBy，略過',
            );
            continue;
          }

          String creatorName = creatorNameCache[creatorUid] ?? '';

          if (!creatorNameCache.containsKey(creatorUid)) {
            final creatorDoc =
            await db.collection('users').doc(creatorUid).get();

            creatorName =
                creatorDoc.data()?['nickname']?.toString().trim() ?? '';

            creatorNameCache[creatorUid] = creatorName;
          }

          if (creatorName.isEmpty) {
            skippedCount++;
            debugPrint(
              '⚠️ 找不到創作者名稱：$creatorUid',
            );
            continue;
          }

          batch.update(characterDoc.reference, {
            'creatorName': creatorName,
            'creatorNameLower': creatorName.toLowerCase(),
            'creatorMetadataUpdatedAt': FieldValue.serverTimestamp(),
          });

          batchOperationCount++;
          updatedCount++;

          await commitBatchIfNeeded();
        } catch (e) {
          failedCount++;
          debugPrint(
            '❌ 更新角色 ${characterDoc.id} 失敗：$e',
          );
        }
      }

      await commitBatchIfNeeded(force: true);

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '同步完成：更新 $updatedCount 個，略過 $skippedCount 個，失敗 $failedCount 個',
        customIcon: Icons.sync_rounded,
      );

      debugPrint(
        '✅ 創作者名稱同步完成：'
            'updated=$updatedCount, '
            'skipped=$skippedCount, '
            'failed=$failedCount',
      );
    } catch (e, stackTrace) {
      debugPrint('❌ 同步創作者名稱失敗：$e');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '同步失敗：$e',
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSyncingCreatorNames = false;
        });
      }
    }
  }

  Future<void> _publish() async {
    final title = _titleController.text.trim();
    final content = _contentController.text.trim();

    if (title.isEmpty || content.isEmpty) return;
    if (_isPublishing) return;

    setState(() => _isPublishing = true);

    try {
      final callable = _usAdminFunctions.httpsCallable(
        'publishAnnouncementUs',
        options: HttpsCallableOptions(
          timeout: const Duration(minutes: 3),
        ),
      );

      final result = await callable.call({
        'title': title,
        'content': content,
        'sendNotification': _sendNotification,
      });

      final data = result.data is Map
          ? Map<String, dynamic>.from(result.data as Map)
          : <String, dynamic>{};

      final rawFailures = data['translationFailures'];
      final failures = rawFailures is List
          ? rawFailures.map((e) => e.toString()).toList()
          : <String>[];

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        failures.isEmpty
            ? '公告已發布，其他語系也已自動翻譯完成！'
            : '公告已發布；${failures.length} 個語系翻譯失敗，玩家會先看到繁中原文。',
        customIcon: Icons.campaign_rounded,
      );

      _titleController.clear();
      _contentController.clear();
    } on FirebaseFunctionsException catch (e, stackTrace) {
      debugPrint('❌ 發布公告 Function 失敗：${e.code} ${e.message}');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;
      ToastUtils.showCenterToast(
        context,
        e.message ?? '發布失敗，請稍後再試',
        isError: true,
      );
    } catch (e, stackTrace) {
      debugPrint('❌ 發布公告失敗：$e');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;
      ToastUtils.showCenterToast(
        context,
        '發布失敗：$e',
        isError: true,
      );
    } finally {
      if (mounted) setState(() => _isPublishing = false);
    }
  }

  // ==========================================
  // ✉️ 客服回覆邏輯 (彈出對話框)
  // ==========================================
  Future<void> _showReplyDialog(
      String reportId,
      String reporterId,
      String originalContent,
      ) async {
    final l10n = AppLocalizations.of(context)!;

    final replyController = TextEditingController();

    final flowerController = TextEditingController();

    // ==========================================
    // 第一階段：
    // Dialog 只負責收資料
    // 不在 Dialog 裡寫 Firestore
    // ==========================================
    final Map<String, dynamic>? result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('回覆玩家檢舉/建議'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '玩家內容：$originalContent',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: replyController,
                  minLines: 3,
                  maxLines: 5,
                  textInputAction: TextInputAction.newline,
                  onTapOutside: (_) =>
                      FocusManager.instance.primaryFocus?.unfocus(),
                  decoration: const InputDecoration(
                    labelText: '回覆內容',
                    hintText: '輸入回覆內容...',
                    alignLabelWithHint: true,
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.chat_bubble_outline_rounded),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: flowerController,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  onTapOutside: (_) =>
                      FocusManager.instance.primaryFocus?.unfocus(),
                  onSubmitted: (_) =>
                      FocusManager.instance.primaryFocus?.unfocus(),
                  decoration: const InputDecoration(
                    labelText: '補償花花點數（選填）',
                    hintText: '不補償可留空，例如：5',
                    prefixIcon: Icon(
                      Icons.local_florist_outlined,
                    ),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  '若此案件需要補償玩家，再填寫點數即可；留空則只寄送客服回覆。',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                FocusManager.instance.primaryFocus?.unfocus();
                Navigator.of(
                  dialogContext,
                ).pop();
              },
              child: Text(
                l10n.cancelButton,
              ),
            ),
            FilledButton.icon(
              onPressed: () {
                FocusManager.instance.primaryFocus?.unfocus();

                final replyText = replyController.text.trim();

                if (replyText.isEmpty) {
                  // Dialog 裡不要再叫 Overlay Toast，
                  // 直接用 SnackBar 或乾脆不關閉。
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(
                    const SnackBar(
                      content: Text('請先輸入回覆內容'),
                    ),
                  );
                  return;
                }

                final flowerText = flowerController.text.trim();

                final int flowerAmount = flowerText.isEmpty
                    ? 0
                    : int.tryParse(
                  flowerText,
                ) ??
                    -1;

                if (flowerAmount < 0) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(
                    const SnackBar(
                      content: Text(
                        '花花點數請輸入正整數',
                      ),
                    ),
                  );
                  return;
                }

                if (flowerAmount > 100) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(
                    const SnackBar(
                      content: Text(
                        '單次客服補償最多 100 點花花',
                      ),
                    ),
                  );
                  return;
                }

                Navigator.of(
                  dialogContext,
                ).pop({
                  'replyText': replyText,
                  'flowerAmount': flowerAmount,
                });
              },
              icon: const Icon(Icons.send_rounded, size: 18),
              label: const Text('送出回覆'),
            ),
          ],
        );
      },
    );

    // 使用者取消
    if (result == null) {
      return;
    }

    if (!mounted) return;

    final String replyText = result['replyText']?.toString().trim() ?? '';

    final int flowerAmount = result['flowerAmount'] as int? ?? 0;

    if (reporterId.trim().isEmpty) {
      ToastUtils.showCenterToast(
        context,
        '找不到玩家 UID，無法處理案件',
        isError: true,
      );
      return;
    }

    // ==========================================
    // 第二階段：
    // Dialog 已經完全關閉後
    // 才開始寫 Firestore
    // ==========================================
    try {
      final db = FirebaseFirestore.instance;

      final batch = db.batch();

      final adminUid = FirebaseAuth.instance.currentUser?.uid ?? '';

      // ==========================================
// 取得案件編號
// ==========================================
      final reportSnapshot = await db.collection('reports').doc(reportId).get();

      final reportData = reportSnapshot.data() ?? {};

      final String caseNumber = reportData['caseNumber']?.toString() ?? '';

      // --------------------------
      // 1. 處理 report
      // --------------------------
      final reportRef = db.collection('reports').doc(reportId);

      batch.update(
        reportRef,
        {
          'status': 'resolved',
          'adminReply': replyText,
          'compensationFlowerPoints': flowerAmount,
          'compensatedBy': adminUid,
          'resolvedAt': FieldValue.serverTimestamp(),
          'adminUpdatedAt': FieldValue.serverTimestamp(),
          'adminUpdatedBy': adminUid,
        },
      );

      // --------------------------
      // 2. 寄客服信
      // --------------------------
      final mailboxRef =
      db.collection('users').doc(reporterId).collection('mailbox').doc();

      final String mailboxBody = flowerAmount > 0
          ? '$replyText\n\n'
          '已補償 $flowerAmount 點花花至您的帳號。'
          : replyText;

      batch.set(
        mailboxRef,
        {
          'type': 'cs_reply',

          'title': '客服回覆 💌',

          'body': mailboxBody,

          // ⭐ 新增
          'caseNumber': caseNumber,

          'reportId': reportId,

          'isRead': false,

          'createdAt': FieldValue.serverTimestamp(),
        },
      );

      // --------------------------
      // 3. 有補花花才執行
      // --------------------------
      if (flowerAmount > 0) {
        final userRef = db.collection('users').doc(reporterId);

        batch.update(
          userRef,
          {
            'flowerPoints': FieldValue.increment(
              flowerAmount,
            ),
          },
        );

        // --------------------------
        // 4. 花花明細
        // --------------------------
        final flowerLogRef = userRef
            .collection(
          'flower_logs',
        )
            .doc();

        batch.set(
          flowerLogRef,
          {
            'title': '客服補償',
            'amount': flowerAmount,
            'reason': '客服案件補償',
            'reportId': reportId,
            'adminReply': replyText,
            'adminUid': adminUid,
            'type': 'cs_compensation',
            'createdAt': FieldValue.serverTimestamp(),
          },
        );
      }

      await batch.commit();

      // 已寄信且結案：更新總覽計數，保留中央 Toast 顯示方式。
      if (mounted) {
        setState(() {
          _dashboardFuture = _loadDashboardData();
        });
      }

      // 資料庫批次提交成功後，使用既有「畫面中間」通知，不使用底部 SnackBar。
      debugPrint('✅ 客服回覆已提交：reportId=$reportId, uid=$reporterId, flowers=$flowerAmount');
      if (!mounted) return;
      ToastUtils.showCenterToast(
        context,
        flowerAmount > 0
            ? '已成功寄送客服回覆，並補償 $flowerAmount 朵花花'
            : '已成功寄送客服回覆給玩家',
        customIcon: Icons.mark_email_read_rounded,
      );
    } catch (e, stackTrace) {
      debugPrint(
        '❌ 處理客服案件失敗：$e',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '處理失敗，請稍後再試',
        isError: true,
      );
    }
  }

  Widget _buildHelpTranslationAdminCard(
      BuildContext context,
      ) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.all(16),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: theme.colorScheme.primary.withValues(alpha: 0.14),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.translate_rounded,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    '遊玩指南翻譯',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '按一次即可將完整中文遊玩指南翻譯，'
                  '並儲存到 Firestore，所有玩家共用。',
              style: TextStyle(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
                height: 1.45,
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedHelpLanguage,
              decoration: const InputDecoration(
                labelText: '目標語言',
                border: OutlineInputBorder(),
              ),
              items: _helpLanguages.entries
                  .map(
                    (entry) => DropdownMenuItem(
                  value: entry.key,
                  child: Text(
                    entry.value,
                  ),
                ),
              )
                  .toList(),
              onChanged: _isSyncingHelpTranslation
                  ? null
                  : (value) {
                if (value == null) {
                  return;
                }

                setState(() {
                  _selectedHelpLanguage = value;
                });
              },
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _isSyncingHelpTranslation
                    ? null
                    : () => _syncHelpTranslation(
                  context,
                ),
                icon: _isSyncingHelpTranslation
                    ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                  ),
                )
                    : const Icon(
                  Icons.cloud_upload_outlined,
                ),
                label: Text(
                  _isSyncingHelpTranslation ? '翻譯同步中...' : '同步遊玩指南翻譯',
                ),
              ),
            ),
            if (_helpTranslationStatus.isNotEmpty) ...[
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest
                      .withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _helpTranslationStatus,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _syncHelpTranslation(
      BuildContext context,
      ) async {
    if (_isSyncingHelpTranslation) {
      return;
    }

    setState(() {
      _isSyncingHelpTranslation = true;
      _helpTranslationStatus = '準備開始翻譯...';
    });

    try {
      await HelpTranslationAdminService.syncLanguage(
        targetLanguage: _selectedHelpLanguage,
        onProgress: (message) {
          if (!mounted) return;

          setState(() {
            _helpTranslationStatus = message;
          });
        },
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${_helpLanguages[_selectedHelpLanguage]} '
                '遊玩指南同步完成！',
          ),
        ),
      );
    } catch (error, stackTrace) {
      debugPrint(
        '同步遊玩指南翻譯失敗：$error',
      );
      debugPrintStack(
        stackTrace: stackTrace,
      );

      if (!mounted) return;

      setState(() {
        _helpTranslationStatus = '同步失敗：$error';
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '翻譯同步失敗：$error',
          ),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSyncingHelpTranslation = false;
        });
      }
    }
  }

  String _formatRewardDateTime(
      DateTime value,
      ) {
    return DateFormat(
      'yyyy/MM/dd HH:mm',
    ).format(value);
  }

  // 後端活動清單可能回傳 ISO 字串、epoch 毫秒／秒，或序列化的 Timestamp。
  // 統一轉為裝置當地時間；不影響發送到後端的 UTC 時間。
  DateTime? _parseRewardCampaignTime(Object? raw) {
    if (raw == null) return null;
    if (raw is Timestamp) return raw.toDate().toLocal();
    if (raw is DateTime) return raw.toLocal();
    if (raw is num) {
      final value = raw.toDouble();
      if (!value.isFinite) return null;
      final milliseconds = value.abs() < 100000000000
          ? (value * 1000).round() : value.round();
      return DateTime.fromMillisecondsSinceEpoch(milliseconds, isUtc: true)
          .toLocal();
    }
    if (raw is Map) {
      final seconds = raw['_seconds'] ?? raw['seconds'];
      final nanoseconds = raw['_nanoseconds'] ?? raw['nanoseconds'] ?? 0;
      if (seconds is num) {
        final nanos = nanoseconds is num ? nanoseconds.toInt() : 0;
        return DateTime.fromMillisecondsSinceEpoch(
          seconds.toInt() * 1000 + nanos ~/ 1000000,
          isUtc: true,
        ).toLocal();
      }
      final nested = raw['milliseconds'] ?? raw['millisecondsSinceEpoch'] ??
          raw['timestamp'] ?? raw['_value'];
      if (nested != null && !identical(nested, raw)) {
        return _parseRewardCampaignTime(nested);
      }
      return null;
    }
    final value = raw.toString().trim();
    if (value.isEmpty) return null;
    final numeric = num.tryParse(value);
    if (numeric != null) return _parseRewardCampaignTime(numeric);
    final parsed = DateTime.tryParse(value);
    if (parsed == null) return null;
    // 帶 Z／時區偏移的 ISO 值會由 DateTime 自動正確換算。
    return parsed.toLocal();
  }

  Future<void> _pickRewardDateTime({
    required bool isStart,
  }) async {
    final DateTime initialValue = isStart ? _rewardStartAt : _rewardEndAt;

    final DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: initialValue,
      firstDate: DateTime.now().subtract(
        const Duration(days: 1),
      ),
      lastDate: DateTime.now().add(
        const Duration(days: 730),
      ),
    );

    if (selectedDate == null || !mounted) {
      return;
    }

    final TimeOfDay? selectedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(
        initialValue,
      ),
    );

    if (selectedTime == null || !mounted) {
      return;
    }

    final DateTime result = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      selectedTime.hour,
      selectedTime.minute,
    );

    setState(() {
      if (isStart) {
        _rewardStartAt = result;

        if (!_rewardEndAt.isAfter(result)) {
          _rewardEndAt = result.add(
            const Duration(days: 7),
          );
        }
      } else {
        _rewardEndAt = result;
      }
    });
  }

  Future<void> _loadRewardCampaigns() async {
    if (_isLoadingRewardCampaigns) return;

    setState(() {
      _isLoadingRewardCampaigns = true;
    });
    _rewardCampaignViewRevision.value++; // 已快取子頁顯示載入狀態

    try {
      final callable = _usAdminFunctions.httpsCallable(
        'listRewardCampaignsUs',
      );

      final result = await callable.call();

      final Map<String, dynamic> data = result.data is Map
          ? Map<String, dynamic>.from(
        result.data as Map,
      )
          : <String, dynamic>{};

      final rawCampaigns = data['campaigns'];

      final List<Map<String, dynamic>> campaigns = rawCampaigns is List
          ? rawCampaigns
          .whereType<Map>()
          .map(
            (item) => Map<String, dynamic>.from(
          item,
        ),
      )
          .toList()
          : [];

      if (!mounted) return;

      setState(() {
        _rewardCampaigns = campaigns;
      });
    } on FirebaseFunctionsException catch (error) {
      debugPrint(
        '❌ 讀取活動禮物失敗：'
            '${error.code} ${error.message}',
      );

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        error.message ?? '讀取活動禮物失敗',
        isError: true,
      );
    } catch (error, stackTrace) {
      debugPrint(
        '❌ 讀取活動禮物發生錯誤：$error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '讀取活動禮物失敗',
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingRewardCampaigns = false;
        });
        _rewardCampaignViewRevision.value++; // 重新顯示最新活動資料或空清單
      }
    }
  }

  Future<void> _createRewardCampaign() async {
    if (_isCreatingRewardCampaign) return;

    final String title = _rewardTitleController.text.trim();

    final String description = _rewardDescriptionController.text.trim();

    final int? rewardAmount = int.tryParse(
      _rewardAmountController.text.trim(),
    );

    if (title.isEmpty) {
      ToastUtils.showCenterToast(
        context,
        '請輸入活動標題',
        isError: true,
      );
      return;
    }

    if (description.isEmpty) {
      ToastUtils.showCenterToast(
        context,
        '請輸入寫給玩家的活動說明',
        isError: true,
      );
      return;
    }

    if (_rewardType == 'flowerPoints' &&
        (rewardAmount == null || rewardAmount <= 0 || rewardAmount > 10000)) {
      ToastUtils.showCenterToast(context, '花花數量請輸入 1～10000 的整數', isError: true);
      return;
    }
    if (_rewardType != 'flowerPoints' &&
        (_rewardItemNameController.text.trim().isEmpty ||
         !_rewardItemImageController.text.trim().startsWith('https://'))) {
      ToastUtils.showCenterToast(context, '請輸入禮物名稱並上傳圖片', isError: true);
      return;
    }
    if (_rewardType == 'sticker' &&
        (_rewardStickerNameController.text.trim().isEmpty ||
         _rewardStickerDescriptionController.text.trim().isEmpty)) {
      ToastUtils.showCenterToast(context, '貼紙請先完成 AI 分析或手動填入名稱與圖像描述', isError: true);
      return;
    }

    if (!_rewardEndAt.isAfter(
      _rewardStartAt,
    )) {
      ToastUtils.showCenterToast(
        context,
        '結束時間必須晚於開始時間',
        isError: true,
      );
      return;
    }

    final bool confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('發布活動禮物'),
          content: Text(
            '活動：$title\n'
                '獎勵：${_rewardType == 'flowerPoints' ? '$rewardAmount 朵花花' : '${_rewardType == 'sticker' ? '貼紙' : '頭像框'}・${_rewardItemNameController.text.trim()}'}\n'
                '開始：${_formatRewardDateTime(_rewardStartAt)}\n'
                '結束：${_formatRewardDateTime(_rewardEndAt)}\n\n'
                '發布後，符合資格的玩家開啟戀戀信箱即可看到這份禮物。',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(
                  dialogContext,
                ).pop(false);
              },
              child: const Text('取消'),
            ),
            FilledButton.icon(
              onPressed: () {
                Navigator.of(
                  dialogContext,
                ).pop(true);
              },
              icon: const Icon(
                Icons.redeem_rounded,
              ),
              label: const Text('確認發布'),
            ),
          ],
        );
      },
    ) ??
        false;

    if (!confirmed || !mounted) return;

    setState(() {
      _isCreatingRewardCampaign = true;
    });

    try {
      final callable = _usAdminFunctions.httpsCallable(
        'createRewardCampaignUs',
      );

      await callable.call({
        'title': title,
        'description': description,
        'rewardType': _rewardType,
        'rewardAmount': _rewardType == 'flowerPoints' ? rewardAmount : 0,
        if (_rewardType != 'flowerPoints') 'rewardItem': <String, dynamic>{
          'itemType': _rewardType,
          'name': _rewardItemNameController.text.trim(),
          'imageUrl': _rewardItemImageController.text.trim(),
          if (_rewardType == 'sticker') ...{
            'stickerName': _rewardStickerNameController.text.trim(),
            'visualTags': _rewardStickerTagsController.text.split(RegExp(r'[,，、\n]+'))
                .map((e) => e.trim()).where((e) => e.isNotEmpty).take(12).toList(),
            'baseEmotion': _rewardStickerEmotionController.text.trim(),
            'visualDescription': _rewardStickerDescriptionController.text.trim(),
            'analysisSource': _rewardStickerAiAnalyzed ? 'ai' : 'manual',
          },
        },
        'audience': _rewardAudience,
        'startAt': _rewardStartAt.toUtc().toIso8601String(),
        'endAt': _rewardEndAt.toUtc().toIso8601String(),
      });

      if (!mounted) return;

      _rewardTitleController.clear();
      _rewardDescriptionController.clear();
      _rewardAmountController.clear();
      _rewardItemNameController.clear();
      _rewardItemImageController.clear();
      _rewardStickerNameController.clear();
      _rewardStickerTagsController.clear();
      _rewardStickerEmotionController.clear();
      _rewardStickerDescriptionController.clear();
      _rewardStickerAiAnalyzed = false;

      setState(() {
        _rewardStartAt = DateTime.now();
        _rewardEndAt = DateTime.now().add(
          const Duration(days: 7),
        );
        _rewardAudience = 'admin_only';
        _rewardType = 'flowerPoints';
      });

      ToastUtils.showCenterToast(
        context,
        '活動禮物已發布',
        customIcon: Icons.redeem_rounded,
      );

      await _loadRewardCampaigns();
    } on FirebaseFunctionsException catch (error) {
      debugPrint(
        '❌ 發布活動禮物失敗：'
            '${error.code} ${error.message}',
      );

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        error.message ?? '發布活動禮物失敗',
        isError: true,
      );
    } catch (error, stackTrace) {
      debugPrint(
        '❌ 發布活動禮物發生錯誤：$error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '發布活動禮物失敗',
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isCreatingRewardCampaign = false;
        });
      }
    }
  }

  Future<void> _disableRewardCampaign(
      Map<String, dynamic> campaign,
      ) async {
    final String campaignId = campaign['id']?.toString() ?? '';

    final String title = campaign['title']?.toString() ?? '活動禮物';

    if (campaignId.isEmpty) return;

    final bool confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('停止活動'),
          content: Text(
            '確定要停止「$title」嗎？\n\n'
                '停止後，尚未領取的玩家將無法再領取。',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(
                  dialogContext,
                ).pop(false);
              },
              child: const Text('取消'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
              onPressed: () {
                Navigator.of(
                  dialogContext,
                ).pop(true);
              },
              child: const Text('停止活動'),
            ),
          ],
        );
      },
    ) ??
        false;

    if (!confirmed || !mounted) return;

    try {
      final callable = _usAdminFunctions.httpsCallable(
        'disableRewardCampaignUs',
      );

      await callable.call({
        'campaignId': campaignId,
      });

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '活動已停止',
        customIcon: Icons.stop_circle_outlined,
      );

      await _loadRewardCampaigns();
    } on FirebaseFunctionsException catch (error) {
      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        error.message ?? '停止活動失敗',
        isError: true,
      );
    } catch (error) {
      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '停止活動失敗：$error',
        isError: true,
      );
    }
  }

  Widget _buildRewardCampaignTab() {
    final theme = Theme.of(context);

    return RefreshIndicator(
      onRefresh: _loadRewardCampaigns,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          16,
          20,
          16,
          80,
        ),
        children: [
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: BorderSide(
                color: theme.colorScheme.outlineVariant,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.redeem_rounded,
                        color: Colors.pinkAccent,
                      ),
                      SizedBox(width: 9),
                      Text(
                        '發布活動禮物',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '玩家開啟戀戀信箱後，即可看到並領取活動禮物。',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _rewardTitleController,
                    decoration: const InputDecoration(
                      labelText: '活動標題',
                      hintText: '例如：夏日相遇禮物',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(
                        Icons.celebration_outlined,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _rewardDescriptionController,
                    minLines: 3,
                    maxLines: 5,
                    decoration: const InputDecoration(
                      labelText: '寫給玩家的內容',
                      hintText: '例如：謝謝你陪伴戀戀拾光，送你一份小禮物。',
                      alignLabelWithHint: true,
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(
                        Icons.mail_outline_rounded,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    value: _rewardType,
                    decoration: const InputDecoration(labelText: '禮物類型', border: OutlineInputBorder()),
                    items: const [
                      DropdownMenuItem(value: 'flowerPoints', child: Text('🌸 花花點數')),
                      DropdownMenuItem(value: 'avatar_frame', child: Text('🖼️ 頭像框')),
                      DropdownMenuItem(value: 'sticker', child: Text('🎨 貼紙')),
                    ],
                    onChanged: (value) {
                      if (value != null) setState(() => _rewardType = value);
                    },
                  ),
                  const SizedBox(height: 14),
                  if (_rewardType == 'flowerPoints')
                    TextField(
                      controller: _rewardAmountController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: '花花數量', border: OutlineInputBorder()),
                    )
                  else ...[
                    TextField(
                      controller: _rewardItemNameController,
                      decoration: const InputDecoration(labelText: '禮物名稱', border: OutlineInputBorder()),
                    ),
                    const SizedBox(height: 12),
                    Row(children: [
                      Expanded(child: TextField(
                        controller: _rewardItemImageController,
                        onChanged: (_) { if (_rewardType == 'sticker') _rewardStickerAiAnalyzed = false; },
                        decoration: const InputDecoration(labelText: '圖片網址（HTTPS）', border: OutlineInputBorder()),
                      )),
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        onPressed: _uploadingEventImageSlot != null ? null : () async {
                          final url = await _pickAndUploadReusableEventImage(
                            slot: _rewardType == 'avatar_frame' ? 'shop_frame' : 'shop',
                          );
                          if (url != null && mounted) {
                            setState(() {
                              _rewardItemImageController.text = url;
                              _rewardStickerAiAnalyzed = false;
                            });
                          }
                        },
                        icon: const Icon(Icons.image_outlined),
                        label: const Text('上傳'),
                      ),
                    ]),
                    if (_rewardItemImageController.text.trim().isNotEmpty) ...[
                      const SizedBox(height: 8),
                      SizedBox(height: 100, child: Image.network(
                        _rewardItemImageController.text.trim(),
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const Text('圖片預覽失敗'),
                      )),
                    ],
                    if (_rewardType == 'sticker') ...[
                      const SizedBox(height: 14),
                      FilledButton.tonalIcon(
                        onPressed: _isAnalyzingRewardSticker ? null : () async {
                          setState(() => _isAnalyzingRewardSticker = true);
                          try {
                            final analysis = await _analyzeEventStickerImage(_rewardItemImageController.text);
                            if (analysis != null && mounted) {
                              setState(() {
                                _rewardStickerNameController.text = (analysis['stickerName'] ?? '').toString();
                                final rawTags = analysis['visualTags'];
                                _rewardStickerTagsController.text = rawTags is List ? rawTags.join('、') : '';
                                _rewardStickerEmotionController.text = (analysis['baseEmotion'] ?? '').toString();
                                _rewardStickerDescriptionController.text = (analysis['visualDescription'] ?? '').toString();
                                _rewardStickerAiAnalyzed = true;
                              });
                            }
                          } finally {
                            if (mounted) setState(() => _isAnalyzingRewardSticker = false);
                          }
                        },
                        icon: const Icon(Icons.auto_awesome_rounded),
                        label: Text(_isAnalyzingRewardSticker ? '分析中…' : 'AI 分析貼紙'),
                      ),
                      const SizedBox(height: 8),
                      TextField(controller: _rewardStickerNameController,
                        decoration: const InputDecoration(labelText: '貼紙名稱', border: OutlineInputBorder())),
                      const SizedBox(height: 8),
                      TextField(controller: _rewardStickerTagsController,
                        decoration: const InputDecoration(labelText: '視覺標籤（頓號分隔）', border: OutlineInputBorder())),
                      const SizedBox(height: 8),
                      TextField(controller: _rewardStickerEmotionController,
                        decoration: const InputDecoration(labelText: '基礎情緒', border: OutlineInputBorder())),
                      const SizedBox(height: 8),
                      TextField(controller: _rewardStickerDescriptionController, maxLines: 3,
                        decoration: const InputDecoration(labelText: '貼紙視覺描述', border: OutlineInputBorder())),
                      const SizedBox(height: 8),
                      const Text('AI 只分析圖片的視覺與基礎情緒；玩家實際語意由聊天上下文判斷。',
                        style: TextStyle(fontSize: 12)),
                    ],
                  ],
                  const SizedBox(height: 16),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    initialValue: _rewardAudience,
                    decoration: const InputDecoration(
                      labelText: '發送對象',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(
                        Icons.groups_2_outlined,
                      ),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'admin_only',
                        child: Text('僅管理員測試'),
                      ),
                      DropdownMenuItem(
                        value: 'all_users',
                        child: Text('所有玩家'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value == null) return;

                      setState(() {
                        _rewardAudience = value;
                      });
                    },
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      Icons.play_circle_outline,
                      color: Colors.green,
                    ),
                    title: const Text('開始時間'),
                    subtitle: Text(
                      _formatRewardDateTime(
                        _rewardStartAt,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.edit_calendar_rounded,
                    ),
                    onTap: () {
                      _pickRewardDateTime(
                        isStart: true,
                      );
                    },
                  ),
                  const Divider(),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      Icons.event_busy_outlined,
                      color: Colors.orange,
                    ),
                    title: const Text('結束時間'),
                    subtitle: Text(
                      _formatRewardDateTime(
                        _rewardEndAt,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.edit_calendar_rounded,
                    ),
                    onTap: () {
                      _pickRewardDateTime(
                        isStart: false,
                      );
                    },
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _isCreatingRewardCampaign
                          ? null
                          : _createRewardCampaign,
                      icon: _isCreatingRewardCampaign
                          ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                          : const Icon(
                        Icons.send_rounded,
                      ),
                      label: Text(
                        _isCreatingRewardCampaign ? '發布中…' : '發布活動禮物',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 26),
          Row(
            children: [
              const Expanded(
                child: Text(
                  '已建立的活動',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                tooltip: '重新整理',
                onPressed:
                _isLoadingRewardCampaigns ? null : _loadRewardCampaigns,
                icon: const Icon(
                  Icons.refresh_rounded,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (_isLoadingRewardCampaigns)
            const Padding(
              padding: EdgeInsets.all(28),
              child: Center(
                child: CircularProgressIndicator(),
              ),
            )
          else if (_rewardCampaigns.isEmpty)
            const Card(
              elevation: 0,
              child: Padding(
                padding: EdgeInsets.all(28),
                child: Column(
                  children: [
                    Icon(
                      Icons.card_giftcard_rounded,
                      size: 42,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 10),
                    Text(
                      '目前還沒有活動禮物',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ..._rewardCampaigns.map(
                  (campaign) {
                final String status =
                    campaign['status']?.toString() ?? 'active';

                final DateTime? startAt =
                _parseRewardCampaignTime(campaign['startAt']);

                final DateTime? endAt =
                _parseRewardCampaignTime(campaign['endAt']);

                final DateTime now = DateTime.now();

                String statusText;
                Color statusColor;

                if (status != 'active') {
                  statusText = '已停止';
                  statusColor = Colors.grey;
                } else if (startAt != null && now.isBefore(startAt)) {
                  statusText = '尚未開始';
                  statusColor = Colors.blue;
                } else if (endAt != null && now.isAfter(endAt)) {
                  statusText = '已結束';
                  statusColor = Colors.orange;
                } else if (startAt == null || endAt == null) {
                  statusText = '時間待確認';
                  statusColor = Colors.orange;
                } else {
                  statusText = '進行中';
                  statusColor = Colors.green;
                }

                final int rewardAmount =
                    (campaign['rewardAmount'] as num?)?.toInt() ?? 0;

                return Card(
                  elevation: 0,
                  margin: const EdgeInsets.only(
                    bottom: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: theme.colorScheme.outlineVariant,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                campaign['title']?.toString() ?? '活動禮物',
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: statusColor.withValues(
                                  alpha: 0.12,
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                statusText,
                                style: TextStyle(
                                  color: statusColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          campaign['description']?.toString() ?? '',
                          style: TextStyle(
                            color: theme.colorScheme.onSurface.withValues(
                              alpha: 0.7,
                            ),
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(
                              campaign['rewardType'] == 'sticker' ? Icons.emoji_emotions_outlined
                                  : campaign['rewardType'] == 'avatar_frame' ? Icons.crop_square_rounded
                                  : Icons.local_florist_rounded,
                              size: 17, color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 5),
                            Expanded(child: Text(
                              campaign['rewardType'] == 'sticker'
                                ? '貼紙・${(campaign['rewardItem'] is Map ? campaign['rewardItem']['name'] : '') ?? ''}'
                                : campaign['rewardType'] == 'avatar_frame'
                                  ? '頭像框・${(campaign['rewardItem'] is Map ? campaign['rewardItem']['name'] : '') ?? ''}'
                                  : '$rewardAmount 朵花花',
                              style: TextStyle(fontWeight: FontWeight.bold, color: theme.colorScheme.primary),
                            )),
                          ],
                        ),
                        if (startAt != null) ...[
                          const SizedBox(height: 8),
                          Text(
                            '開始：${_formatRewardDateTime(startAt)}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                        Text(
                          endAt == null
                              ? '結束：無法解析後端時間'
                              : '結束：${_formatRewardDateTime(endAt)}',
                          style: TextStyle(
                            fontSize: 12,
                            color: endAt == null ? Colors.orange : Colors.grey,
                          ),
                        ),
                        if (status == 'active') ...[
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton.icon(
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.redAccent,
                              ),
                              onPressed: () {
                                _disableRewardCampaign(
                                  campaign,
                                );
                              },
                              icon: const Icon(
                                Icons.stop_circle_outlined,
                              ),
                              label: const Text('停止活動'),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  // ============================================================
  // 後台 2.0 共用元件
  // ============================================================
  ThemeData _adminTheme(BuildContext context) {
    final base = Theme.of(context);
    final primary = base.colorScheme.primary;

    return base.copyWith(
      textTheme: GoogleFonts.notoSerifTcTextTheme(base.textTheme),
      primaryTextTheme: GoogleFonts.notoSerifTcTextTheme(base.primaryTextTheme),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: base.colorScheme.surface.withValues(alpha: 0.94),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: primary.withValues(alpha: 0.13),
            width: 0.8,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: base.colorScheme.surface.withValues(alpha: 0.78),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: primary.withValues(alpha: 0.18)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: primary.withValues(alpha: 0.16)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: primary.withValues(alpha: 0.58), width: 1.2),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: GoogleFonts.notoSerifTc(fontWeight: FontWeight.w600),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: primary.withValues(alpha: 0.10),
          foregroundColor: primary,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: GoogleFonts.notoSerifTc(fontWeight: FontWeight.w600),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: primary.withValues(alpha: 0.12),
        thickness: 0.7,
      ),
    );
  }

  Widget _adminPageHeader({
    required String title,
    required String subtitle,
    IconData? icon,
  }) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final onSurface = theme.colorScheme.onSurface;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: primary.withValues(alpha: 0.09),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: primary, size: 22),
            ),
            const SizedBox(width: 13),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.notoSerifTc(
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.9,
                    color: onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.notoSerifTc(
                    fontSize: 12.5,
                    height: 1.45,
                    color: onSurface.withValues(alpha: 0.52),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _adminStatCard({
    required String label,
    required String value,
    required IconData icon,
    String? caption,
  }) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final onSurface = theme.colorScheme.onSurface;

    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: primary.withValues(alpha: 0.13), width: 0.8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 18,
                color: primary.withValues(alpha: 0.78),
              ),
              const SizedBox(width: 6),
              if (caption != null)
                Expanded(
                  child: Text(
                    caption,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.right,
                    style: GoogleFonts.notoSerifTc(
                      fontSize: 10.5,
                      color: onSurface.withValues(alpha: 0.42),
                    ),
                  ),
                )
              else
                const Spacer(),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.notoSerifTc(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: onSurface,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.notoSerifTc(
              fontSize: 11.5,
              height: 1.2,
              color: onSurface.withValues(alpha: 0.56),
            ),
          ),
        ],
      ),
    );
  }

  DateTime? _dateFromDynamic(dynamic raw) {
    if (raw is Timestamp) return raw.toDate();
    if (raw is DateTime) return raw;
    if (raw is String) return DateTime.tryParse(raw);
    return null;
  }

  String _formatRetentionText(
      Map<String, dynamic> item,
      ) {
    final rate =
    (item['rate'] as num?)
        ?.toDouble();

    if (rate == null) {
      return '—';
    }

    return '${rate.toStringAsFixed(1)}%';
  }

  Future<Map<String, dynamic>> _loadDashboardData() async {
    final serial = ++_dashboardRequestSerial;
    final dashboardCallable = _usAdminFunctions.httpsCallable(
      'getAdminDashboardStatsUsTest',
      options: HttpsCallableOptions(timeout: const Duration(seconds: 120)),
    );
    // 先取得總覽基本資料；其他四個獨立統計不再卡住第一畫面。
    final dashboardResult = await dashboardCallable.call();
    if (dashboardResult.data is! Map) {
      throw Exception('管理後台統計資料格式不正確');
    }
    final data = Map<String, dynamic>.from(dashboardResult.data as Map);
    if (mounted && serial == _dashboardRequestSerial) {
      _dashboardExtras = <String, dynamic>{'operationsAnalyticsLoading': true};
      unawaited(_loadDashboardExtras(data, serial));
    }
    return data;
  }

  // v2.0: 營運分析與基本總覽分開監聽，避免非同步 extras 更新後被隱藏。
  Future<Map<String, dynamic>> _loadOperationsAnalyticsDirect() async {
    // 後端 Functions 上限為 120 秒；讓前端保留額外的網路傳輸時間。
    // 長期仍需優化 Firestore 查詢，不能只靠延長 timeout。
    final stopwatch = Stopwatch()..start();
    debugPrint('📊 [v2.0] 營運分析專用 Future 開始請求');
    try {
      final result = await _usAdminFunctions.httpsCallable(
        'getAdminOperationsAnalyticsUs',
        options: HttpsCallableOptions(timeout: const Duration(seconds: 135)),
      ).call().timeout(const Duration(seconds: 140));
      debugPrint('📊 [v2.0] 營運分析網路請求耗時：${stopwatch.elapsedMilliseconds}ms');
      if (result.data is! Map) {
        throw const FormatException('營運分析回傳格式不是 Map');
      }
      final analytics = Map<String, dynamic>.from(result.data as Map);
      debugPrint('📊 [v2.0] 營運分析已取得，欄位=${analytics.keys.toList()}, month=${analytics['month'] is Map}');
      if (analytics.isEmpty) {
        throw const FormatException('營運分析回傳空資料');
      }
      return analytics;
    } catch (error, stackTrace) {
      debugPrint('❌ [v2.0] 營運分析專用 Future 失敗：$error');
      debugPrintStack(stackTrace: stackTrace);
      rethrow;
    }
  }

  Future<void> _loadDashboardExtras(Map<String, dynamic> data, int serial) async {
    // 每次載入總覽，都讓營運分析呈現明確的等待 / 失敗 / 成功狀態。
    data['operationsAnalyticsLoading'] = true;
    debugPrint('📊 營運分析開始載入，serial=$serial');
    data.remove('operationsAnalyticsError');

    void publish() {
      if (!mounted || serial != _dashboardRequestSerial) return;
      setState(() {
        _dashboardExtras = Map<String, dynamic>.from(data);
      });
    }

    Future<void> loadOne(
        String functionName,
        void Function(Map<String, dynamic>) merge,
        ) async {
      try {
        debugPrint('📊 $functionName 開始請求');
        // 額外在 Future 層設置明確的逾時，避免 SDK/連線等待無限停住。
        final result = await _functions.httpsCallable(
          functionName,
          options: HttpsCallableOptions(timeout: const Duration(seconds: 90)),
        ).call().timeout(
          const Duration(seconds: 95),
          onTimeout: () => throw TimeoutException('$functionName 等待超過 95 秒'),
        );
        debugPrint('📊 $functionName 已收到回應');
        if (!mounted || serial != _dashboardRequestSerial) return;
        if (result.data is! Map) {
          throw const FormatException('後端回傳資料格式不是 Map');
        }
        merge(Map<String, dynamic>.from(result.data as Map));
        if (functionName == 'getAdminOperationsAnalytics') {
          data['operationsAnalyticsLoading'] = false;
          data.remove('operationsAnalyticsError');
          debugPrint('✅ 營運分析已成功載入');
        }
        publish();
      } catch (error, stackTrace) {
        debugPrint('⚠️ $functionName 載入失敗，其他統計保持可用：$error');
        debugPrintStack(stackTrace: stackTrace);
        if (!mounted || serial != _dashboardRequestSerial) return;
        if (functionName == 'getAdminOperationsAnalytics') {
          data['operationsAnalyticsLoading'] = false;
          debugPrint('❌ 營運分析讀取失敗，顯示錯誤卡片：$error');
          data['operationsAnalyticsError'] = error is FirebaseFunctionsException
              ? '[${error.code}] ${error.message ?? '未提供詳細原因'}'
              : error.toString();
          publish();
        }
      }
    }

    await Future.wait<void>([
      loadOne('getRecommendationConversionStats', (value) => data['recommendationConversion'] = value),
      loadOne('getAdminRevenueStats', (value) => data['revenue'] = value),
      loadOne('getAdminFlowerStats', (value) {
        data['flowerGranted'] = (value['flowerGranted'] as num?)?.toInt() ?? 0;
        data['flowerSpent'] = (value['flowerSpent'] as num?)?.toInt() ?? 0;
      }),
    ]);
  }

  void _onAdminPlayerSearchChanged(String value) {
    final query = value.trim();
    _playerSearchDebounce?.cancel();
    _playerSearchDebounce = Timer(const Duration(milliseconds: 350), () {
      if (!mounted || query == _playerSearch) return;
      setState(() {
        _playerSearch = query;
        _playersFuture = _queryAdminPlayers(query);
      });
    });
  }

  Future<List<DocumentSnapshot<Map<String, dynamic>>>> _queryAdminPlayers(String query) async {
    final users = FirebaseFirestore.instance.collection('users');
    final needle = query.trim().toLowerCase();
    if (needle.isEmpty) {
      final snapshot = await users.limit(35).get();
      return snapshot.docs;
    }

    // 先用索引查常見欄位；再有限量地補查中文暱稱包含搜尋。
    // Firestore 原生不支援 contains；避免無限制掃描所有玩家。
    final fields = <String>[
      'nickname', 'playerID', 'email', 'displayName', 'name', 'username',
    ];
    final requests = <Future<QuerySnapshot<Map<String, dynamic>>>>[];
    for (final field in fields) {
      requests.add(users.where(field, isEqualTo: query.trim()).limit(15).get());
      requests.add(users.orderBy(field).startAt([query.trim()]).endAt(['${query.trim()}\uf8ff']).limit(25).get());
    }
    final results = await Future.wait(requests.map((request) async {
      try {
        return await request;
      } catch (error) {
        debugPrint('⚠️ 玩家搜尋索引查詢失敗：$error');
        return null;
      }
    }));
    final output = <String, DocumentSnapshot<Map<String, dynamic>>>{};
    for (final result in results) {
      for (final doc in result?.docs ?? <QueryDocumentSnapshot<Map<String, dynamic>>>[]) {
        output[doc.id] = doc;
      }
    }
    try {
      final doc = await users.doc(query.trim()).get();
      if (doc.exists) output[doc.id] = doc;
    } catch (error) {
      debugPrint('⚠️ 玩家 UID 搜尋失敗：$error');
    }

    // 索引無結果時，最多補查前 300 位玩家的顯示名稱包含比對。
    // 這不是完整全站搜尋；資料量大時應建立 searchKeywords 索引。
    if (output.isEmpty) {
      try {
        final candidates = await users.limit(300).get();
        for (final doc in candidates.docs) {
          final data = doc.data();
          final searchable = <String>[
            doc.id,
            for (final field in fields) data[field]?.toString() ?? '',
          ];
          if (searchable.any((text) => text.toLowerCase().contains(needle))) {
            output[doc.id] = doc;
          }
        }
        debugPrint('🔎 玩家包含搜尋：掃描 ${candidates.docs.length} 筆，符合 ${output.length} 筆');
      } catch (error) {
        debugPrint('⚠️ 玩家包含搜尋失敗：$error');
      }
    }
    debugPrint('🔎 玩家搜尋「$query」結果：${output.length} 筆');
    return output.values.toList();
  }


  Future<Map<String, dynamic>>
  _loadSystemHealth() async {
    try {
      final callable =
      _usAdminFunctions.httpsCallable(
        'getAdminSystemHealthUsTest',
        options:
        HttpsCallableOptions(
          timeout:
          const Duration(
            seconds: 30,
          ),
        ),
      );

      final result =
      await callable.call();

      if (result.data is! Map) {
        throw Exception(
          '系統健康資料格式不正確',
        );
      }

      return Map<String, dynamic>.from(
        result.data as Map,
      );
    } on FirebaseFunctionsException catch (
    error,
    stackTrace
    ) {
      debugPrint(
        '❌ 系統健康資料讀取失敗：'
            '${error.code} '
            '${error.message}',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      rethrow;
    } catch (error, stackTrace) {
      debugPrint(
        '❌ 系統健康資料錯誤：'
            '$error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      rethrow;
    }
  }

  Widget _miniBarChart({
    required List<int> values,
    required String title,
  }) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final maxValue = values.fold<int>(0, (max, value) => value > max ? value : max);
    final labels = <String>['-6', '-5', '-4', '-3', '-2', '昨天', '今天'];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(17),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.notoSerifTc(
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              height: 132,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(values.length, (index) {
                  final value = values[index];
                  final ratio = maxValue == 0 ? 0.05 : (value / maxValue).clamp(0.05, 1.0);
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '$value',
                            style: GoogleFonts.notoSerifTc(fontSize: 10.5),
                          ),
                          const SizedBox(height: 5),
                          Flexible(
                            child: FractionallySizedBox(
                              heightFactor: ratio,
                              alignment: Alignment.bottomCenter,
                              child: Container(
                                width: 18,
                                decoration: BoxDecoration(
                                  color: primary.withValues(alpha: 0.52),
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(7),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            labels[index],
                            style: GoogleFonts.notoSerifTc(
                              fontSize: 9.5,
                              color: theme.colorScheme.onSurface.withValues(alpha: 0.48),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Map<String, dynamic> _asStringMap(dynamic raw) {
    if (raw is Map) {
      return Map<String, dynamic>.from(raw);
    }
    return <String, dynamic>{};
  }

  int _analyticsInt(dynamic raw) => (raw as num?)?.toInt() ?? 0;

  double _analyticsDouble(dynamic raw) => (raw as num?)?.toDouble() ?? 0;

  String _formatTwd(dynamic raw) {
    final value = _analyticsDouble(raw);
    final formatter = NumberFormat('#,##0', 'zh_TW');
    return 'NT\$${formatter.format(value.round())}';
  }

  String _formatCount(dynamic raw) {
    return NumberFormat('#,##0', 'zh_TW').format(_analyticsInt(raw));
  }

  Widget _analyticsSectionTitle({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: primary.withValues(alpha: 0.09),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: primary, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.notoSerifTc(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: GoogleFonts.notoSerifTc(
                  fontSize: 12,
                  height: 1.4,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.58),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _analyticsBreakdownCard({
    required String title,
    required Map<String, dynamic> values,
    required List<(String, String)> rows,
    String suffix = '朵',
  }) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final total = rows.fold<int>(
      0,
          (sum, row) => sum + _analyticsInt(values[row.$1]),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(17),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.notoSerifTc(
                fontSize: 15.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 14),
            ...rows.map((row) {
              final value = _analyticsInt(values[row.$1]);
              final ratio = total <= 0 ? 0.0 : value / total;
              return Padding(
                padding: const EdgeInsets.only(bottom: 11),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            row.$2,
                            style: GoogleFonts.notoSerifTc(fontSize: 12.5),
                          ),
                        ),
                        Text(
                          '${_formatCount(value)} $suffix',
                          style: GoogleFonts.notoSerifTc(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          width: 46,
                          child: Text(
                            '${(ratio * 100).toStringAsFixed(1)}%',
                            textAlign: TextAlign.right,
                            style: GoogleFonts.notoSerifTc(
                              fontSize: 11,
                              color: theme.colorScheme.onSurface.withValues(alpha: 0.56),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: LinearProgressIndicator(
                        minHeight: 6,
                        value: ratio.clamp(0.0, 1.0),
                        backgroundColor: primary.withValues(alpha: 0.08),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          primary.withValues(alpha: 0.52),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildModeUsageCard(Map<String, dynamic> analytics) {
    final theme = Theme.of(context);
    final modeUsage = _asStringMap(analytics['modeUsage']);
    // 閒聊獨立統計 gemini；舊 daily 不冒充新的閒聊使用次數。
    final normalUsage = <String, dynamic>{
      'gemini': _analyticsInt(modeUsage['gemini']),
      'story': _analyticsInt(modeUsage['story']),
      'immersive': _analyticsInt(modeUsage['immersive']),
      'resonance': _analyticsInt(modeUsage['resonance']),
      'other': _analyticsInt(modeUsage['other']),
    };
    final normalTotal = ['gemini', 'story', 'immersive', 'resonance']
        .fold<int>(0, (sum, key) => sum + _analyticsInt(normalUsage[key]));
    final modes = <(String, String)>[
      ('gemini', '閒聊'),
      ('story', '劇情'),
      ('immersive', '沉浸'),
      ('resonance', '共鳴'),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(17),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '本月一般聊天模式使用比例',
              style: GoogleFonts.notoSerifTc(
                fontSize: 15.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              '一般聊天：閒聊單獨統計；舊日常不併入閒聊，開放世界另行統計。這是使用比例，不是曝光轉換率。',
              style: GoogleFonts.notoSerifTc(
                fontSize: 11.5,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.58),
              ),
            ),
            const SizedBox(height: 15),
            ...modes.map((mode) {
              final value = _analyticsInt(normalUsage[mode.$1]);
              final ratio = normalTotal <= 0 ? 0.0 : value / normalTotal;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    SizedBox(
                      width: 46,
                      child: Text(
                        mode.$2,
                        style: GoogleFonts.notoSerifTc(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(99),
                        child: LinearProgressIndicator(
                          minHeight: 8,
                          value: ratio.clamp(0.0, 1.0),
                          backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.08),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            theme.colorScheme.primary.withValues(alpha: 0.54),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      width: 92,
                      child: Text(
                        '${_formatCount(value)} 次 · ${(ratio * 100).toStringAsFixed(1)}%',
                        textAlign: TextAlign.right,
                        style: GoogleFonts.notoSerifTc(fontSize: 11.5),
                      ),
                    ),
                  ],
                ),
              );
            }),
            if (_analyticsInt(modeUsage['other']) > 0)
              Text(
                '其他 / 無法辨識：${_formatCount(modeUsage['other'])} 次',
                style: GoogleFonts.notoSerifTc(
                  fontSize: 11,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.52),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrendMetricBars({
    required List<Map<String, dynamic>> items,
    required String valueKey,
    required String label,
    required bool money,
  }) {
    final theme = Theme.of(context);
    final values = items
        .map((item) => _analyticsDouble(item[valueKey]))
        .toList();
    final maxValue = values.fold<double>(
      0,
          (max, value) => value > max ? value : max,
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: GoogleFonts.notoSerifTc(
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 145,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(items.length, (index) {
                  final value = values[index];
                  final ratio = maxValue <= 0
                      ? 0.04
                      : (value / maxValue).clamp(0.04, 1.0);
                  final text = money
                      ? _formatTwd(value)
                      : _formatCount(value.round());
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2.5),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              text,
                              style: GoogleFonts.notoSerifTc(fontSize: 9.5),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Flexible(
                            child: FractionallySizedBox(
                              heightFactor: ratio,
                              alignment: Alignment.bottomCenter,
                              child: Container(
                                width: 17,
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.primary.withValues(alpha: 0.50),
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(6),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              items[index]['label']?.toString() ?? '',
                              style: GoogleFonts.notoSerifTc(
                                fontSize: 9,
                                color: theme.colorScheme.onSurface.withValues(alpha: 0.50),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFlowerInventoryStatsCard({
    required String title,
    required Map<String, dynamic> stats,
    String? subtitle,
  }) {
    final theme = Theme.of(context);
    final rawBuckets = stats['buckets'];
    final buckets = rawBuckets is List
        ? rawBuckets
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList()
        : <Map<String, dynamic>>[];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(17),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.notoSerifTc(
                fontSize: 15.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (subtitle != null && subtitle.trim().isNotEmpty) ...[
              const SizedBox(height: 5),
              Text(
                subtitle,
                style: GoogleFonts.notoSerifTc(
                  fontSize: 11.5,
                  height: 1.45,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
                ),
              ),
            ],
            const SizedBox(height: 14),
            _adminInfoLine(
              '玩家數',
              '${_formatCount(stats['playerCount'])} 人',
            ),
            _adminInfoLine(
              '花花總庫存',
              '${_formatCount(stats['totalFlowers'])} 朵',
            ),
            _adminInfoLine(
              '平均餘額',
              '${_formatCount(_analyticsDouble(stats['averageFlowers']).round())} 朵',
            ),
            _adminInfoLine(
              '中位數',
              '${_formatCount(_analyticsDouble(stats['medianFlowers']).round())} 朵',
            ),
            if (buckets.isNotEmpty) ...[
              const SizedBox(height: 12),
              Divider(
                color: theme.colorScheme.primary.withValues(alpha: 0.10),
              ),
              const SizedBox(height: 6),
              ...buckets.map((bucket) {
                final players = _analyticsInt(bucket['players']);
                final ratio = _analyticsDouble(bucket['playerRatio']) * 100;
                final flowers = _analyticsInt(bucket['flowerTotal']);
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          bucket['label']?.toString() ?? '',
                          style: GoogleFonts.notoSerifTc(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Text(
                        '$players 人 · ${ratio.toStringAsFixed(1)}% · ${_formatCount(flowers)} 朵',
                        textAlign: TextAlign.right,
                        style: GoogleFonts.notoSerifTc(
                          fontSize: 11.5,
                          color: theme.colorScheme.onSurface.withValues(alpha: 0.62),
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
    );
  }

  Widget _buildOperationsAnalytics(
      Map<String, dynamic> analytics, {
        required ValueChanged<String> onTrendPeriodChanged,
        required VoidCallback onAudienceChanged,
      }) {
    final comparison = _asStringMap(analytics['economyComparison']);
    final audienceData = _asStringMap(comparison[
    _analyticsIncludeTesters ? 'allPlayers' : 'excludingInternalTesters'
    ]);
    final displayedAnalytics = audienceData.isNotEmpty ? audienceData : analytics;
    if (displayedAnalytics.isEmpty) {
      return const SizedBox.shrink();
    }

    final month = _asStringMap(displayedAnalytics['month']);
    final grants = _asStringMap(displayedAnalytics['grantSources']);
    final spend = _asStringMap(displayedAnalytics['spendUses']);
    final trends = _asStringMap(displayedAnalytics['trends']);
    final inventory = _asStringMap(analytics['flowerInventory']);
    final inventoryAll = _asStringMap(inventory['allPlayers']);
    final inventoryNormal = _asStringMap(inventory['excludingInternalTesters']);
    final inventoryTesters = _asStringMap(inventory['internalTesters']);
    final inventoryDetection = _asStringMap(inventory['internalTesterDetection']);
    final selectedRaw = trends[_analyticsTrendPeriod];
    final selectedTrend = selectedRaw is List
        ? selectedRaw
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList()
        : <Map<String, dynamic>>[];

    final paid = _analyticsInt(month['paidRelatedGranted']);
    final free = _analyticsInt(month['freeGranted']);
    final sourceTotal = paid + free;
    final paidRatio = sourceTotal <= 0 ? 0.0 : paid / sourceTotal;
    final freeRatio = sourceTotal <= 0 ? 0.0 : free / sourceTotal;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 28),
          _analyticsSectionTitle(
            title: '營運數據分析',
            subtitle: '在原本後台資料之外，加上本月營收、花花來源 / 用途、模式比例與趨勢。',
            icon: Icons.insights_outlined,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              ChoiceChip(
                label: const Text('正式玩家（排除內測）'),
                selected: !_analyticsIncludeTesters,
                onSelected: (_) => onAudienceChanged(),
              ),
              ChoiceChip(
                label: const Text('全體玩家（含內測）'),
                selected: _analyticsIncludeTesters,
                onSelected: (_) => onAudienceChanged(),
              ),
            ],
          ),
          const SizedBox(height: 14),
          GridView.count(
            crossAxisCount: MediaQuery.sizeOf(context).width >= 900 ? 4 : 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 0.88,
            children: [
              _adminStatCard(
                label: '本月總營收',
                value: _formatTwd(month['revenueTwd']),
                icon: Icons.payments_outlined,
                caption: '${_formatCount(month['purchaseCount'])} 筆付款',
              ),
              _adminStatCard(
                label: '本月花花發放',
                value: _formatCount(month['flowerGranted']),
                icon: Icons.local_florist_outlined,
              ),
              _adminStatCard(
                label: '本月花花消耗',
                value: _formatCount(month['flowerSpent']),
                icon: Icons.spa_outlined,
              ),
              _adminStatCard(
                label: '本月付費玩家',
                value: _formatCount(month['payingUsers']),
                icon: Icons.person_pin_circle_outlined,
                caption: 'ARPPU ${month['arppuTwd'] == null ? '—' : _formatTwd(month['arppuTwd'])}',
              ),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(17),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '月卡 vs 儲值',
                    style: GoogleFonts.notoSerifTc(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _adminInfoLine(
                    '月卡',
                    '${_formatTwd(month['monthlyCardRevenueTwd'])} · ${_formatCount(month['monthlyCardPurchaseCount'])} 筆',
                  ),
                  _adminInfoLine(
                    '儲值',
                    '${_formatTwd(month['topupRevenueTwd'])} · ${_formatCount(month['topupPurchaseCount'])} 筆',
                  ),
                  if (_analyticsInt(month['unpricedPurchaseCount']) > 0)
                    _adminInfoLine(
                      '未計入金額的付款紀錄',
                      '${_formatCount(month['unpricedPurchaseCount'])} 筆',
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(17),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '免費 vs 付費來源花花',
                    style: GoogleFonts.notoSerifTc(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _adminInfoLine(
                    '付費來源（含月卡日領）',
                    '${_formatCount(paid)} 朵 · ${(paidRatio * 100).toStringAsFixed(1)}%',
                  ),
                  _adminInfoLine(
                    '免費 / 官方來源',
                    '${_formatCount(free)} 朵 · ${(freeRatio * 100).toStringAsFixed(1)}%',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _analyticsSectionTitle(
            title: '玩家花花庫存分布',
            subtitle: '內測標記同時套用至發放、消耗、儲值、營收及日／週／月趨勢；上方可切換全體與正式玩家。',
            icon: Icons.inventory_2_outlined,
          ),
          const SizedBox(height: 10),
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 820;
              final allCard = _buildFlowerInventoryStatsCard(
                title: '全體玩家',
                stats: inventoryAll,
                subtitle: '包含內測 / 測試帳號。',
              );
              final normalCard = _buildFlowerInventoryStatsCard(
                title: '排除內測玩家',
                stats: inventoryNormal,
                subtitle: '較適合拿來判斷正式玩家是否囤花。',
              );

              if (wide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: allCard),
                    const SizedBox(width: 12),
                    Expanded(child: normalCard),
                  ],
                );
              }

              return Column(
                children: [
                  allCard,
                  const SizedBox(height: 12),
                  normalCard,
                ],
              );
            },
          ),
          const SizedBox(height: 12),
          _buildFlowerInventoryStatsCard(
            title: '內測玩家庫存',
            stats: inventoryTesters,
            subtitle:
            '辨識到 ${_formatCount(inventoryDetection['detectedPlayerCount'])} 位內測玩家；這批花花不建議拿來判斷正式經濟。',
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 820;

              final grantCard = _analyticsBreakdownCard(
                title: '本月花花發放來源',
                values: grants,
                rows: const [
                  ('freeTask', '免費 / 任務'),
                  ('monthlyDaily', '月卡每日'),
                  ('monthlyCardPurchase', '購買月卡'),
                  ('topup', '儲值'),
                  ('compensation', '客服 / 官方補償'),
                  ('event', '活動'),
                  ('admin', '管理員補發'),
                  ('other', '其他'),
                ],
              );

              final spendCard = _analyticsBreakdownCard(
                title: '本月花花消耗用途',
                values: spend,
                rows: const [
                  ('gemini', '閒聊'),
                  ('story', '劇情'),
                  ('immersive', '沉浸'),
                  ('resonance', '共鳴'),
                  ('interaction', '小互動'),
                  ('gift', '禮物'),
                  ('other', '其他'),
                ],
              );

              if (wide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: grantCard),
                    const SizedBox(width: 12),
                    Expanded(child: spendCard),
                  ],
                );
              }

              return Column(
                children: [
                  grantCard,
                  const SizedBox(height: 12),
                  spendCard,
                ],
              );
            },
          ),
          const SizedBox(height: 12),
          _buildModeUsageCard(analytics),
          const SizedBox(height: 12),
          _analyticsBreakdownCard(
            title: '本月開放世界模式使用比例（${_formatCount(_analyticsInt(analytics['worldModeUsageTotal']))} 次）',
            values: _asStringMap(analytics['worldModeUsage']),
            rows: const [
              ('story', '世界觀・劇情'),
              ('immersive', '世界觀・沉浸'),
              ('resonance', '世界觀・共鳴'),
              ('interaction', '世界觀・互動模式'),
              ('gift', '世界觀・送禮互動'),
            ],
            suffix: '次',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
            child: Text(
              '開放世界開聊房間：${_formatCount(analytics['worldStartedRooms'])} 間（當月有成功回覆的房間）。目前沒有世界介紹頁曝光埋點，故暫不計算進入→開聊轉換率。',
              style: const TextStyle(fontSize: 12),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '花花 / 營收趨勢',
                      style: GoogleFonts.notoSerifTc(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Wrap(
                    spacing: 6,
                    children: [
                      for (final option in const [
                        ('day', '日'),
                        ('week', '週'),
                        ('month', '月'),
                      ])
                        ChoiceChip(
                          label: Text(option.$2),
                          selected: _analyticsTrendPeriod == option.$1,
                          showCheckmark: false,
                          onSelected: (_) {
                            if (_analyticsTrendPeriod == option.$1) return;
                            onTrendPeriodChanged(option.$1);
                          },
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          KeyedSubtree(
            key: ValueKey('granted_$_analyticsTrendPeriod'),
            child: _buildTrendMetricBars(
              items: selectedTrend,
              valueKey: 'granted',
              label: '花花發放（${_analyticsTrendPeriod == 'day' ? '日' : _analyticsTrendPeriod == 'week' ? '週' : '月'}）',
              money: false,
            ),
          ),
          const SizedBox(height: 10),
          KeyedSubtree(
            key: ValueKey('spent_$_analyticsTrendPeriod'),
            child: _buildTrendMetricBars(
              items: selectedTrend,
              valueKey: 'spent',
              label: '花花消耗（${_analyticsTrendPeriod == 'day' ? '日' : _analyticsTrendPeriod == 'week' ? '週' : '月'}）',
              money: false,
            ),
          ),
          const SizedBox(height: 10),
          KeyedSubtree(
            key: ValueKey('revenue_$_analyticsTrendPeriod'),
            child: _buildTrendMetricBars(
              items: selectedTrend,
              valueKey: 'revenueTwd',
              label: '營收（${_analyticsTrendPeriod == 'day' ? '日' : _analyticsTrendPeriod == 'week' ? '週' : '月'}）',
              money: true,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardTab() {
    return FutureBuilder<Map<String, dynamic>>(
      future: _dashboardFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text('讀取營運總覽失敗：\n${snapshot.error}', textAlign: TextAlign.center),
            ),
          );
        }

        final data = <String, dynamic>{...?(snapshot.data), ..._dashboardExtras};
        String v(String key) => '${data[key] ?? 0}';

        return RefreshIndicator(
          onRefresh: () async {
            final nextFuture = _loadDashboardData();
            setState(() {
              _dashboardFuture = nextFuture;
              _operationsAnalyticsFuture = _loadOperationsAnalyticsDirect();
            });
            await nextFuture;
          },
          child: ListView(
            padding: const EdgeInsets.only(bottom: 80),
            children: [
              _adminPageHeader(
                title: '營運總覽',
                subtitle: '今天的戀戀拾光，一眼掌握。部分進階分析會在埋點完成後自動升級。',
                icon: Icons.space_dashboard_outlined,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                child: Card(child: ListTile(
                  leading: const Icon(Icons.fact_check_outlined),
                  title: const Text('開放世界聊天數核對'),
                  subtitle: const Text('掃描歷史紀錄，核對差異後補正聊天數'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
                    builder: (_) => const AdminWorldChatCountPage(),
                  )),
                )),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.count(
                  crossAxisCount: MediaQuery.sizeOf(context).width >= 900 ? 5 : 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.82,
                  children: [
                    _adminStatCard(label: '總玩家數', value: v('totalUsers'), icon: Icons.people_alt_outlined),
                    _adminStatCard(label: '今日新增玩家', value: v('todayNewUsers'), icon: Icons.person_add_alt_1_outlined),
                    _adminStatCard(label: '今日活躍玩家', value: v('todayActiveUsers'), icon: Icons.bolt_outlined, caption: '聊天室活動'),
                    _adminStatCard(label: '目前公開角色', value: v('publicCharacters'), icon: Icons.auto_awesome_outlined),
                    _adminStatCard(label: '今日新增角色', value: v('todayNewCharacters'), icon: Icons.person_pin_circle_outlined),
                    _adminStatCard(label: '公開開放世界', value: v('publicWorlds'), icon: Icons.public_outlined),
                    _adminStatCard(label: '今日新增開放世界', value: v('todayNewWorlds'), icon: Icons.add_circle_outline),
                    _adminStatCard(label: '待處理／處理中客服', value: v('pendingReports'), icon: Icons.support_agent_outlined),
                    _adminStatCard(label: '今日活躍聊天室', value: v('todayChatSessions'), icon: Icons.forum_outlined),
                    _adminStatCard(label: '今日花花發放 / 消耗', value: '${v('flowerGranted')} / ${v('flowerSpent')}', icon: Icons.local_florist_outlined),
                    _adminStatCard(label: '有效月卡人數', value: v('monthlyActive'), icon: Icons.workspace_premium_outlined),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: _miniBarChart(
                  values: List<int>.from(data['userGrowth'] ?? const [0,0,0,0,0,0,0]),
                  title: '最近 7 天玩家成長',
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: _miniBarChart(
                  values: List<int>.from(data['chatTrend'] ?? const [0,0,0,0,0,0,0]),
                  title: '最近 7 天聊天室活動',
                ),
              ),
              FutureBuilder<Map<String, dynamic>>(
                future: _operationsAnalyticsFuture,
                builder: (context, analyticsSnapshot) {
                  if (analyticsSnapshot.connectionState != ConnectionState.done) {
                    return const Padding(
                      padding: EdgeInsets.all(20),
                      child: Center(child: Text('營運數據分析載入中…')),
                    );
                  }
                  if (analyticsSnapshot.hasError) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('營運數據分析讀取失敗',
                                  style: TextStyle(fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              SelectableText(analyticsSnapshot.error.toString()),
                            ],
                          ),
                        ),
                      ),
                    );
                  }
                  final analytics = analyticsSnapshot.data ?? <String, dynamic>{};
                  if (analytics.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.all(20),
                      child: Text('營運分析回傳空資料，尚無可顯示圖表。'),
                    );
                  }
                  // 僅重建營運圖表，不必重新呼叫後端或等待總覽 Future。
                  return StatefulBuilder(
                    builder: (context, refreshAnalytics) =>
                        _buildOperationsAnalytics(
                          analytics,
                          onTrendPeriodChanged: (period) {
                            refreshAnalytics(() {
                              _analyticsTrendPeriod = period;
                            });
                          },
                          onAudienceChanged: () {
                            refreshAnalytics(() {
                              _analyticsIncludeTesters = !_analyticsIncludeTesters;
                            });
                          },
                        ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _adjustUserFlowerPoints({
    required String uid,
    required String displayName,
  }) async {
    final controller = TextEditingController();
    final result = await showDialog<int>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('調整 $displayName 的花花'),
        content: TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(signed: true),
          decoration: const InputDecoration(
            labelText: '調整數量',
            hintText: '例如 20；扣除請輸入 -20',
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('取消')),
          FilledButton(
            onPressed: () {
              final amount = int.tryParse(controller.text.trim());
              if (amount == null || amount == 0 || amount.abs() > 10000) return;
              Navigator.pop(dialogContext, amount);
            },
            child: const Text('確認調整'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (result == null || !mounted) return;

    final adminUid = FirebaseAuth.instance.currentUser?.uid ?? '';
    final userRef = FirebaseFirestore.instance.collection('users').doc(uid);
    final logRef = userRef.collection('flower_logs').doc();

    final batch = FirebaseFirestore.instance.batch();
    batch.update(userRef, {'flowerPoints': FieldValue.increment(result)});
    batch.set(logRef, {
      'title': result > 0 ? '管理後台補發' : '管理後台扣除',
      'amount': result,
      'type': 'admin_adjustment',
      'adminUid': adminUid,
      'createdAt': FieldValue.serverTimestamp(),
    });
    await batch.commit();

    if (!mounted) return;
    ToastUtils.showCenterToast(
      context,
      result > 0 ? '已補發 $result 點花花' : '已扣除 ${result.abs()} 點花花',
      customIcon: Icons.local_florist_rounded,
    );
  }

  Future<void> _toggleInternalTesterFlag({
    required String uid,
    required String displayName,
    required bool currentlyTester,
  }) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(currentlyTester ? '取消內測標記' : '標記為內測玩家'),
        content: Text(
          currentlyTester
              ? '取消後，$displayName 會重新納入正式營運統計（花花、營收、趨勢）。'
              : '標記後，$displayName 仍會出現在全體數據，但會從正式玩家營運統計中排除。',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(currentlyTester ? '取消標記' : '確認標記'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final targetValue = !currentlyTester;
    final userRef = FirebaseFirestore.instance.collection('users').doc(uid);
    try {
      debugPrint('🧪 內測標記準備寫入：uid=$uid, target=$targetValue');
      // 直接更新既有玩家文件；文件不存在時不能誤建一個空白帳號。
      await userRef.update({
        'analyticsExcludeFromEconomy': targetValue,
        'analyticsTesterUpdatedAt': FieldValue.serverTimestamp(),
        'analyticsTesterUpdatedBy': FirebaseAuth.instance.currentUser?.uid ?? '',
      });

      // 強制向伺服器驗證，不以 Firestore 本機快取判斷是否成功。
      final verifiedDoc = await userRef.get(const GetOptions(source: Source.server));
      final actualValue = verifiedDoc.data()?['analyticsExcludeFromEconomy'];
      if (!verifiedDoc.exists || actualValue != targetValue) {
        throw StateError('伺服器驗證失敗：預期 $targetValue，實際 $actualValue');
      }
      debugPrint('✅ 內測標記伺服器驗證成功：uid=$uid, value=$actualValue');

      if (!mounted) return;
      setState(() {
        _playersFuture = _queryAdminPlayers(_playerSearch.trim());
        _dashboardFuture = _loadDashboardData();
        _operationsAnalyticsFuture = _loadOperationsAnalyticsDirect();
      });
      ToastUtils.showCenterToast(
        context,
        targetValue ? '內測標記已儲存並通過伺服器驗證' : '已取消內測標記並通過伺服器驗證',
        customIcon: targetValue ? Icons.science_outlined : Icons.person_outline_rounded,
      );
    } catch (error, stackTrace) {
      debugPrint('❌ 內測標記寫入或驗證失敗：uid=$uid, error=$error');
      debugPrintStack(stackTrace: stackTrace);
      if (!mounted) return;
      ToastUtils.showCenterToast(
        context,
        '內測標記未能確認儲存：$error',
        isError: true,
      );
      // 刷新清單，避免畫面留著可能過期的標記。
      setState(() {
        _playersFuture = _queryAdminPlayers(_playerSearch.trim());
      });
    }
  }

  Future<void> _toggleUserAdminRestriction({
    required String uid,
    required String displayName,
    required bool currentlySuspended,
  }) async {
    final reasonController = TextEditingController();
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(currentlySuspended ? '解除停權' : '停權 $displayName'),
        content: currentlySuspended
            ? const Text('解除後，請確認玩家端已接入 suspended 欄位判斷。')
            : TextField(
          controller: reasonController,
          minLines: 2,
          maxLines: 4,
          decoration: const InputDecoration(labelText: '停權原因'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('取消')),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(currentlySuspended ? '解除' : '確認停權'),
          ),
        ],
      ),
    );

    final reason = reasonController.text.trim();
    reasonController.dispose();
    if (confirmed != true || !mounted) return;

    await FirebaseFirestore.instance.collection('users').doc(uid).set({
      'suspended': !currentlySuspended,
      'suspensionReason': currentlySuspended ? FieldValue.delete() : reason,
      'suspendedAt': currentlySuspended ? FieldValue.delete() : FieldValue.serverTimestamp(),
      'suspendedBy': currentlySuspended
          ? FieldValue.delete()
          : (FirebaseAuth.instance.currentUser?.uid ?? ''),
    }, SetOptions(merge: true));

    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('admin_actions')
        .add({
      'type': currentlySuspended ? 'unsuspend' : 'suspend',
      'reason': reason,
      'adminUid': FirebaseAuth.instance.currentUser?.uid ?? '',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Widget _buildPlayersTab() {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Column(
      children: [
        _adminPageHeader(
          title: '玩家管理',
          subtitle: '以 UID、玩家 ID 或暱稱搜尋。可寄信、調整花花與查看帳號狀態。',
          icon: Icons.manage_accounts_outlined,
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          child: TextField(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search_rounded),
              hintText: '搜尋暱稱 / 玩家 ID / UID / Email',
            ),
            onChanged: _onAdminPlayerSearchChanged,
          ),
        ),
        Expanded(
          child: FutureBuilder<List<DocumentSnapshot<Map<String, dynamic>>>>(
            future: _playersFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text('讀取玩家失敗：${snapshot.error}'));
              }

              final docs = snapshot.data ?? <DocumentSnapshot<Map<String, dynamic>>>[];

              if (docs.isEmpty) {
                return Center(child: Text(_playerSearch.isEmpty
                    ? '目前沒有玩家資料'
                    : '找不到「$_playerSearch」；包含搜尋僅補查前 300 筆玩家資料'));
              }

              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 80),
                itemCount: docs.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final doc = docs[index];
                  final data = doc.data() ?? <String, dynamic>{};
                  final nickname = data['nickname']?.toString().trim();
                  final playerId = data['playerID']?.toString().trim() ?? '';
                  final flowers = (data['flowerPoints'] as num?)?.toInt() ?? 0;
                  final monthlyEnd = _dateFromDynamic(data['monthlySubEndDate']);
                  final monthlyActive = monthlyEnd != null && monthlyEnd.isAfter(DateTime.now());
                  final suspended = data['suspended'] == true;
                  final internalTester =
                      data['analyticsExcludeFromEconomy'] == true ||
                          data['isInternalTester'] == true ||
                          data['internalTester'] == true ||
                          data['isTester'] == true ||
                          data['isTestUser'] == true ||
                          data['testUser'] == true ||
                          data['isBetaTester'] == true ||
                          data['betaTester'] == true;
                  final created = _dateFromDynamic(data['createdAt'] ?? data['registeredAt']);

                  return Card(
                    child: ExpansionTile(
                      tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      leading: CircleAvatar(
                        backgroundColor: primary.withValues(alpha: 0.10),
                        child: Text(
                          (nickname?.isNotEmpty == true ? nickname!.characters.first : '?'),
                          style: TextStyle(color: primary),
                        ),
                      ),
                      title: Text(
                        nickname?.isNotEmpty == true ? nickname! : '未設定暱稱',
                        style: GoogleFonts.notoSerifTc(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(playerId.isEmpty ? doc.id : 'ID：$playerId'),
                      trailing: suspended
                          ? const Icon(Icons.block_rounded, color: Colors.redAccent)
                          : null,
                      children: [
                        _adminInfoLine('UID', doc.id),
                        _adminInfoLine('花花餘額', '$flowers'),
                        _adminInfoLine('月卡狀態', monthlyActive ? '有效' : '未啟用 / 已到期'),
                        _adminInfoLine('註冊時間', created == null ? '未記錄' : DateFormat('yyyy/MM/dd HH:mm').format(created)),
                        _adminInfoLine('帳號狀態', suspended ? '已停權' : '正常'),
                        _adminInfoLine('營運統計身分', internalTester ? '內測玩家（正式營運統計排除）' : '一般玩家'),
                        const SizedBox(height: 14),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            OutlinedButton.icon(
                              onPressed: () => _showSendAdminMailDialog(initialRecipientId: doc.id),
                              icon: const Icon(Icons.mail_outline_rounded),
                              label: const Text('寄信'),
                            ),
                            OutlinedButton.icon(
                              onPressed: () => _adjustUserFlowerPoints(uid: doc.id, displayName: nickname ?? '玩家'),
                              icon: const Icon(Icons.local_florist_outlined),
                              label: const Text('調整花花'),
                            ),
                            OutlinedButton.icon(
                              onPressed: () => _toggleInternalTesterFlag(
                                uid: doc.id,
                                displayName: nickname ?? '玩家',
                                currentlyTester: internalTester,
                              ),
                              icon: Icon(
                                internalTester
                                    ? Icons.science_rounded
                                    : Icons.science_outlined,
                              ),
                              label: Text(
                                internalTester ? '取消內測標記' : '標記內測',
                              ),
                            ),
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: suspended ? primary : Colors.redAccent,
                              ),
                              onPressed: () => _toggleUserAdminRestriction(
                                uid: doc.id,
                                displayName: nickname ?? '玩家',
                                currentlySuspended: suspended,
                              ),
                              icon: Icon(suspended ? Icons.lock_open_rounded : Icons.block_rounded),
                              label: Text(suspended ? '解除停權' : '停權標記'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '註：停權 / 禁言真正生效仍需玩家端登入、聊天、發文流程讀取對應欄位。此頁已先建立管理資料與操作紀錄。',
                          style: GoogleFonts.notoSerifTc(
                            fontSize: 10.5,
                            height: 1.45,
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.46),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _adminInfoLine(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 74,
            child: Text(
              label,
              style: GoogleFonts.notoSerifTc(
                fontSize: 12,
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ),
          Expanded(
            child: SelectableText(
              value,
              style: GoogleFonts.notoSerifTc(fontSize: 12.5),
            ),
          ),
        ],
      ),
    );
  }

  String _reportOwnerId(Map<String, dynamic> data) {
    return (data['reporterId'] ?? data['userId'] ?? data['createdBy'] ?? '')
        .toString()
        .trim();
  }

  String _reportDisplayText(Map<String, dynamic> data) {
    final content = data['content']?.toString().trim() ?? '';
    if (content.isNotEmpty) return content;
    final details = data['details']?.toString().trim() ?? '';
    if (details.isNotEmpty) return details;
    final message = data['reportedMessage']?.toString().trim() ?? '';
    if (message.isNotEmpty) return message;
    final blockedName = data['blockedCharacterName']?.toString().trim() ?? '';
    if (blockedName.isNotEmpty) return '封鎖角色：$blockedName';
    return '未提供文字內容';
  }

  String _reportStatusOf(Map<String, dynamic> data) {
    final status = data['status']?.toString().trim() ?? '';
    return status.isEmpty ? 'pending' : status;
  }

  Future<String> _loadAdminNickname(String uid) async {
    if (uid.isEmpty) return '未知玩家';
    final cached = _adminNicknameCache[uid];
    if (cached != null) return cached;
    try {
      final doc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
      final name = doc.data()?['nickname']?.toString().trim();
      final value = name?.isNotEmpty == true ? name! : '未設定暱稱';
      _adminNicknameCache[uid] = value;
      return value;
    } catch (_) {
      return '未設定暱稱';
    }
  }

  Future<void> _deletePendingReport({
    required String reportId,
    required String preview,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('刪除客服案件'),
        content: Text('確定刪除此未處理案件嗎？\n\n$preview\n\n刪除後不會寄信給玩家。'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('取消')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('刪除'),
          ),
        ],
      ),
    ) ??
        false;
    if (!confirmed) return;
    await FirebaseFirestore.instance.collection('reports').doc(reportId).delete();
  }

  Future<void> _setReportStatus(String reportId, String status) async {
    FocusManager.instance.primaryFocus?.unfocus();

    await FirebaseFirestore.instance.collection('reports').doc(reportId).set({
      'status': status,
      'adminUpdatedAt': FieldValue.serverTimestamp(),
      'adminUpdatedBy': FirebaseAuth.instance.currentUser?.uid ?? '',
    }, SetOptions(merge: true));

    if (!mounted) return;
    // 狀態變更後同步刷新總覽計數。客服列表由 snapshots 自動更新。
    setState(() {
      _dashboardFuture = _loadDashboardData();
    });

    // 待處理案件改成「處理中」後，直接切到處理中清單，
    // 避免案件看起來像突然消失。
    if ((status == 'processing' || status == 'reviewing') && _supportStatus != status) {
      setState(() {
        _supportStatus = status;
      });
    }

    ToastUtils.showCenterToast(
      context,
      status == 'processing'
          ? '案件已移到「處理中」，仍可繼續回覆玩家'
          : status == 'reviewing'
          ? '案件已移到「審核中」，仍可繼續回覆玩家'
          : status == 'rejected'
          ? '案件已標記為駁回'
          : '案件狀態已更新',
      customIcon: status == 'reviewing'
          ? Icons.fact_check_outlined
          : status == 'processing'
          ? Icons.hourglass_top_rounded
          : status == 'rejected'
          ? Icons.do_not_disturb_alt_rounded
          : Icons.check_circle_outline_rounded,
    );
  }

  Future<void> _showSupportReportImage(String imageUrl) async {
    final url = imageUrl.trim();
    if (url.isEmpty || !mounted) return;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850, maxHeight: 700),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 4, 4),
                child: Row(
                  children: [
                    const Expanded(child: Text('玩家回報附圖')),
                    IconButton(
                      tooltip: '關閉',
                      onPressed: () => Navigator.of(dialogContext).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: InteractiveViewer(
                  minScale: 0.5,
                  maxScale: 5,
                  child: Image.network(
                    url,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      debugPrint('❌ 客服附圖放大讀取失敗：$error');
                      return Padding(
                        padding: const EdgeInsets.all(20),
                        child: SelectableText(
                          '圖片無法讀取，請檢查 Firebase Storage 權限或圖片網址。\n\n錯誤：$error\n\n圖片網址：$url',
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSupportCenterTab() {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final statusOptions = <String, String>{
      'pending': '待處理',
      'processing': '處理中',
      'reviewing': '審核中',
      'resolved': '已回覆',
      'rejected': '已駁回',
    };

    return Column(
      children: [
        Padding(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8), child: SizedBox(width: double.infinity, child: OutlinedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CreatorSupportAdminPage())), child: const Text('創作者問題回報案件')))),
        _adminPageHeader(
          title: '客服案件中心',
          subtitle: '同一位玩家的客服與檢舉會收在同一張卡片裡。每一件仍可獨立回覆、駁回或刪除。',
          icon: Icons.support_agent_outlined,
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: statusOptions.entries.map((entry) {
                final selected = _supportStatus == entry.key;

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: selected
                      ? FilledButton(
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      visualDensity: VisualDensity.compact,
                    ),
                    onPressed: () {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    child: Text(entry.value),
                  )
                      : OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      visualDensity: VisualDensity.compact,
                      side: BorderSide(
                        color: primary.withValues(alpha: 0.22),
                      ),
                    ),
                    onPressed: () {
                      FocusManager.instance.primaryFocus?.unfocus();
                      setState(() => _supportStatus = entry.key);
                    },
                    child: Text(entry.value),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          child: TextField(
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search_rounded),
              hintText: '搜尋 UID / 案件編號 / 客服內容',
              suffixIcon: _supportSearch.isEmpty
                  ? null
                  : IconButton(
                tooltip: '清除搜尋',
                onPressed: () {
                  FocusManager.instance.primaryFocus?.unfocus();
                  setState(() => _supportSearch = '');
                },
                icon: const Icon(Icons.close_rounded),
              ),
            ),
            onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
            onSubmitted: (_) => FocusManager.instance.primaryFocus?.unfocus(),
            onChanged: (value) => setState(
                  () => _supportSearch = value.trim().toLowerCase(),
            ),
          ),
        ),
        Expanded(
          child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
            stream: FirebaseFirestore.instance.collection('reports').snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text('讀取客服案件失敗：${snapshot.error}'));
              }

              final docs = (snapshot.data?.docs ?? []).where((doc) {
                final data = doc.data();
                if (_reportStatusOf(data) != _supportStatus) return false;
                if (_supportSearch.isEmpty) return true;
                final uid = _reportOwnerId(data);
                final caseNo = data['caseNumber']?.toString() ?? '';
                final text = _reportDisplayText(data);
                return '$uid $caseNo $text'.toLowerCase().contains(_supportSearch);
              }).toList();

              docs.sort((a, b) {
                final aDate = _dateFromDynamic(a.data()['createdAt']) ?? DateTime.fromMillisecondsSinceEpoch(0);
                final bDate = _dateFromDynamic(b.data()['createdAt']) ?? DateTime.fromMillisecondsSinceEpoch(0);
                return bDate.compareTo(aDate);
              });

              final groups = <String, List<QueryDocumentSnapshot<Map<String, dynamic>>>>{};
              for (final doc in docs) {
                final uid = _reportOwnerId(doc.data());
                final key = uid.isEmpty ? 'unknown:${doc.id}' : uid;
                groups.putIfAbsent(key, () => []).add(doc);
              }

              if (groups.isEmpty) {
                return Center(child: Text('目前沒有「${statusOptions[_supportStatus]}」案件'));
              }

              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 80),
                itemCount: groups.length,
                separatorBuilder: (_, __) => const SizedBox(height: 11),
                itemBuilder: (context, index) {
                  final entry = groups.entries.elementAt(index);
                  final uid = entry.key.startsWith('unknown:') ? '' : entry.key;
                  final cases = entry.value;

                  return Card(
                    child: ExpansionTile(
                      tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      title: FutureBuilder<String>(
                        future: _loadAdminNickname(uid),
                        builder: (_, nameSnapshot) => Text(
                          nameSnapshot.data ?? (uid.isEmpty ? '未知玩家' : '讀取玩家中…'),
                          style: GoogleFonts.notoSerifTc(fontWeight: FontWeight.w700),
                        ),
                      ),
                      subtitle: Text(uid.isEmpty ? '${cases.length} 件案件' : 'UID：$uid · ${cases.length} 件'),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                        decoration: BoxDecoration(
                          color: primary.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          '${cases.length} 件',
                          style: TextStyle(color: primary, fontSize: 11),
                        ),
                      ),
                      children: List.generate(cases.length, (caseIndex) {
                        final doc = cases[caseIndex];
                        final data = doc.data();
                        final text = _reportDisplayText(data);
                        final created = _dateFromDynamic(data['createdAt']);
                        final caseNo = data['caseNumber']?.toString().trim() ?? '';
                        final imageUrl = data['imageUrl']?.toString().trim() ?? '';
                        final reportedContent = data['reportedContent']?.toString().trim() ?? '';
                        final reportCharacter = data['characterName']?.toString().trim() ?? '';
                        final reportSessionId = data['sessionId']?.toString().trim() ?? '';
                        final reportMessageId = data['messageId']?.toString().trim() ?? '';
                        final reportSegmentIndex = data['segmentIndex'];
                        final isChatReport = data['category'] == 'aiReply' || data['relatedType'] == 'chat';
                        final resolved = _reportStatusOf(data) == 'resolved';

                        return Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(top: 10),
                          padding: const EdgeInsets.all(13),
                          decoration: BoxDecoration(
                            color: primary.withValues(alpha: 0.035),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: primary.withValues(alpha: 0.10)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    '${caseIndex + 1}.',
                                    style: GoogleFonts.notoSerifTc(fontWeight: FontWeight.w700, color: primary),
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      caseNo.isEmpty ? '客服案件' : '案件 $caseNo',
                                      style: GoogleFonts.notoSerifTc(fontWeight: FontWeight.w700, fontSize: 13),
                                    ),
                                  ),
                                  if (created != null)
                                    Text(
                                      DateFormat('MM/dd HH:mm').format(created),
                                      style: GoogleFonts.notoSerifTc(
                                        fontSize: 10.5,
                                        color: theme.colorScheme.onSurface.withValues(alpha: 0.43),
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(text, style: GoogleFonts.notoSerifTc(fontSize: 12.5, height: 1.55)),
                              if (isChatReport) ...[
                                const SizedBox(height: 12),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(13),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.surface,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: primary.withValues(alpha: 0.25)),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(children: [
                                        Icon(Icons.flag_outlined, color: primary, size: 17),
                                        const SizedBox(width: 7),
                                        Text('被檢舉的原始訊息', style: GoogleFonts.notoSerifTc(
                                            color: primary, fontSize: 13, fontWeight: FontWeight.w700)),
                                      ]),
                                      const SizedBox(height: 8),
                                      SelectableText(
                                        reportedContent.isNotEmpty
                                            ? reportedContent
                                            : '此案件未保存原始訊息（舊版或非訊息檢舉），無法還原。',
                                        style: GoogleFonts.notoSerifTc(fontSize: 12.5, height: 1.6),
                                      ),
                                      if (reportCharacter.isNotEmpty) ...[
                                        const SizedBox(height: 8),
                                        Text('角色／世界：$reportCharacter', style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant)),
                                      ],
                                      if (reportSessionId.isNotEmpty)
                                        SelectableText('聊天室 ID：$reportSessionId', style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant)),
                                      if (reportMessageId.isNotEmpty)
                                        SelectableText('訊息 ID：$reportMessageId', style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant)),
                                      if (reportSegmentIndex is num)
                                        Text('NPC 段落：${reportSegmentIndex.toInt() + 1}', style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant)),
                                    ],
                                  ),
                                ),
                              ],
                              if (imageUrl.isNotEmpty) ...[
                                const SizedBox(height: 12),
                                Text('玩家附圖', style: TextStyle(fontSize: 12, color: primary, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 7),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Material(
                                    color: theme.colorScheme.surfaceContainerHighest,
                                    child: InkWell(
                                      onTap: () => _showSupportReportImage(imageUrl),
                                      child: SizedBox(
                                        width: 220,
                                        height: 145,
                                        child: Image.network(
                                          imageUrl,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) {
                                            debugPrint('❌ 客服附圖縮圖讀取失敗：$error');
                                            return Padding(
                                              padding: const EdgeInsets.all(12),
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  const Icon(Icons.broken_image_outlined, size: 30),
                                                  const SizedBox(height: 7),
                                                  const Text('圖片無法讀取', style: TextStyle(fontSize: 12)),
                                                  const SizedBox(height: 4),
                                                  const Text('點此查看錯誤及圖片網址', textAlign: TextAlign.center, style: TextStyle(fontSize: 10)),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text('點圖片可放大查看', style: TextStyle(fontSize: 11, color: Colors.grey)),
                              ],
                              if (resolved && (data['adminReply']?.toString().trim().isNotEmpty ?? false)) ...[
                                const SizedBox(height: 10),
                                Text(
                                  '已回覆：${data['adminReply']}',
                                  style: GoogleFonts.notoSerifTc(
                                    fontSize: 11.5,
                                    height: 1.45,
                                    color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
                                  ),
                                ),
                              ],
                              const SizedBox(height: 11),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  if (!resolved && _supportStatus != 'rejected')
                                    FilledButton.icon(
                                      style: FilledButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 11,
                                        ),
                                      ),
                                      onPressed: uid.isEmpty
                                          ? null
                                          : () {
                                        FocusManager.instance.primaryFocus?.unfocus();
                                        _showReplyDialog(doc.id, uid, text);
                                      },
                                      icon: const Icon(Icons.reply_rounded, size: 17),
                                      label: Text(
                                        _supportStatus == 'processing'
                                            ? '回覆玩家'
                                            : '直接回覆',
                                      ),
                                    ),
                                  if (_supportStatus == 'pending')
                                    OutlinedButton.icon(
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 13,
                                          vertical: 11,
                                        ),
                                      ),
                                      onPressed: () =>
                                          _setReportStatus(doc.id, 'processing'),
                                      icon: const Icon(
                                        Icons.hourglass_top_rounded,
                                        size: 17,
                                      ),
                                      label: const Text('開始處理'),
                                    ),
                                  if (_supportStatus == 'processing')
                                    OutlinedButton.icon(
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 13,
                                          vertical: 11,
                                        ),
                                      ),
                                      onPressed: () => _setReportStatus(doc.id, 'reviewing'),
                                      icon: const Icon(Icons.fact_check_outlined, size: 17),
                                      label: const Text('轉審核中'),
                                    ),
                                  if (_supportStatus == 'reviewing')
                                    OutlinedButton.icon(
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 13,
                                          vertical: 11,
                                        ),
                                      ),
                                      onPressed: () => _setReportStatus(doc.id, 'processing'),
                                      icon: const Icon(Icons.hourglass_top_rounded, size: 17),
                                      label: const Text('轉處理中'),
                                    ),
                                  if (!resolved && _supportStatus != 'rejected')
                                    OutlinedButton.icon(
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 13,
                                          vertical: 11,
                                        ),
                                        foregroundColor:
                                        theme.colorScheme.onSurface.withValues(alpha: 0.72),
                                      ),
                                      onPressed: () =>
                                          _setReportStatus(doc.id, 'rejected'),
                                      icon: const Icon(
                                        Icons.do_not_disturb_alt_outlined,
                                        size: 17,
                                      ),
                                      label: const Text('駁回'),
                                    ),
                                  if (_supportStatus == 'pending')
                                    TextButton.icon(
                                      style: TextButton.styleFrom(
                                        foregroundColor: Colors.redAccent,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 11,
                                        ),
                                      ),
                                      onPressed: () {
                                        FocusManager.instance.primaryFocus?.unfocus();
                                        _deletePendingReport(
                                          reportId: doc.id,
                                          preview: text,
                                        );
                                      },
                                      icon: const Icon(
                                        Icons.delete_outline_rounded,
                                        size: 17,
                                      ),
                                      label: const Text('刪除'),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildContentCenterTab() {
    return DefaultTabController(
      length: 5,
      child: Column(
        children: [
          _adminPageHeader(
            title: '內容審核中心',
            subtitle: '角色審核沿用既有完整功能；拾光牆、留言、個人檔案與創作者先統一收入口，後續可再接自動審核與違規紀錄。',
            icon: Icons.verified_user_outlined,
          ),
          const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: '角色'),
              Tab(text: '拾光牆'),
              Tab(text: '留言'),
              Tab(text: '個人檔案'),
              Tab(text: '創作者'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                _buildCharacterManagementTab(),
                _buildReportedContentList('moment', '拾光牆貼文'),
                _buildReportedContentList('comment', '留言'),
                _buildReportedContentList('profile', '玩家個人檔案'),
                _buildReportedContentList('creator', '創作者'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReportedContentList(String relatedType, String title) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance.collection('reports').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) return Center(child: Text('讀取$title檢舉失敗'));
        final docs = (snapshot.data?.docs ?? []).where((doc) {
          final data = doc.data();
          final type = (data['relatedType'] ?? data['type'])?.toString() ?? '';
          return type == relatedType;
        }).toList();
        if (docs.isEmpty) {
          return Center(child: Text('目前沒有$title相關案件'));
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: docs.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final doc = docs[index];
            final data = doc.data();
            return Card(
              child: ListTile(
                title: Text(_reportDisplayText(data), maxLines: 2, overflow: TextOverflow.ellipsis),
                subtitle: Text('狀態：${_reportStatusOf(data)} · UID：${_reportOwnerId(data)}'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _tabController.animateTo(2),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildCampaignCenterTab() {
    return DefaultTabController(
      length: 4,
      child: Column(
        children: [
          _adminPageHeader(
            title: '活動與獎勵',
            subtitle: '公告、活動禮物與通用活動頁集中管理。',
            icon: Icons.celebration_outlined,
          ),
          const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: '公告與信件'),
              Tab(text: '活動禮物'),
              Tab(text: '活動頁'),
              Tab(text: '兌換碼 / 分眾'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                _LazyAdminTab(builder: _buildAnnouncementTab),
                _LazyAdminTab(
                  builder: () => _RewardCampaignLazyLoader(
                    onFirstBuild: _loadRewardCampaigns,
                    childBuilder: () => ValueListenableBuilder<int>(
                      valueListenable: _rewardCampaignViewRevision,
                      builder: (context, revision, child) => _buildRewardCampaignTab(),
                    ),
                  ),
                ),
                _LazyAdminTab(
                  builder: _buildReusableEventAdminTab,
                  cacheChild: false,
                ),
                _LazyAdminTab(builder: _buildCampaignSegmentationPlaceholder),
              ],
            ),
          ),
        ],
      ),
    );
  }


  CollectionReference<Map<String, dynamic>> _eventAdminCollection() {
    return FirebaseFirestore.instance
        .collection('artifacts')
        .doc(AppConfig.appId)
        .collection(_eventAdminOnly ? 'admin_test_events' : 'events');
  }

  String _eventSlugify(String value) {
    final normalized = value
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9_\-]+'), '_')
        .replaceAll(RegExp(r'_+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
    return normalized;
  }

  Future<void> _pickEventDateTime({required bool isStart}) async {
    final initial = isStart ? _eventStartAt : _eventEndAt;

    final selectedDate = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 3650)),
    );

    if (selectedDate == null || !mounted) return;

    final selectedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );

    if (selectedTime == null || !mounted) return;

    final result = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      selectedTime.hour,
      selectedTime.minute,
    );

    setState(() {
      if (isStart) {
        _eventStartAt = result;
        if (!_eventEndAt.isAfter(result)) {
          _eventEndAt = result.add(const Duration(days: 14));
        }
      } else {
        _eventEndAt = result;
      }
    });
  }

  String _eventImageContentType(XFile file) {
    final name = file.name.toLowerCase();
    if (name.endsWith('.png')) return 'image/png';
    if (name.endsWith('.webp')) return 'image/webp';
    if (name.endsWith('.gif')) return 'image/gif';
    if (name.endsWith('.heic') || name.endsWith('.heif')) return 'image/heic';
    return 'image/jpeg';
  }

  String _eventImageExtension(XFile file) {
    final name = file.name.toLowerCase();
    final dot = name.lastIndexOf('.');
    if (dot >= 0 && dot < name.length - 1) {
      final ext = name.substring(dot + 1).replaceAll(RegExp(r'[^a-z0-9]'), '');
      if (ext.isNotEmpty && ext.length <= 5) return ext;
    }
    return 'jpg';
  }

  CropAspectRatio _eventCropAspectRatioForSlot(String slot) {
    switch (slot) {
      case 'banner':
        return const CropAspectRatio(ratioX: 8, ratioY: 3);
      case 'hero':
      case 'shop_hero':
        return const CropAspectRatio(ratioX: 16, ratioY: 9);
      case 'memory_card':
      case 'shop_card':
      case 'memory_cover':
        return const CropAspectRatio(ratioX: 4, ratioY: 3);
      case 'memory_background':
        return const CropAspectRatio(ratioX: 16, ratioY: 9);
      case 'memory_character':
        return const CropAspectRatio(ratioX: 3, ratioY: 4);
      case 'shop_frame':
      case 'shop':
      default:
        return const CropAspectRatio(ratioX: 1, ratioY: 1);
    }
  }

  String _eventCropLabelForSlot(String slot) {
    switch (slot) {
      case 'banner':
        return '推薦頁活動卡（8:3）';
      case 'hero':
        return '活動主頁主視覺（16:9）';
      case 'shop_hero':
        return '活動商店主圖片（16:9）';
      case 'memory_card':
        return '限定回憶卡裝飾（4:3）';
      case 'memory_cover':
        return '限定回憶封面（4:3）';
      case 'memory_background':
        return '回憶演出背景（16:9）';
      case 'memory_character':
        return '回憶角色立繪（3:4，可使用透明 PNG）';
      case 'shop_card':
        return '活動商店卡裝飾（4:3）';
      case 'tasks_icon':
      case 'milestones_icon':
      case 'info_icon':
      case 'page_top_left':
      case 'page_top_right':
      case 'progress_decor':
      case 'info_decor':
      case 'page_bottom_left':
      case 'page_bottom_right':
        return '活動裝飾圖（1:1，可使用透明 PNG）';
      case 'shop_frame':
        return '頭像框 PNG（1:1，保留透明背景）';
      case 'shop':
      default:
        return '商店商品圖（1:1）';
    }
  }

  Future<String?> _pickAndUploadReusableEventImage({
    required String slot,
  }) async {
    if (_uploadingEventImageSlot != null) return null;

    try {
      final bool keepOriginal = slot == 'shop_background';
      final bool preserveAlpha = slot == 'shop_frame' ||
          slot == 'memory_character' ||
          slot.endsWith('_icon') ||
          slot.contains('decor') ||
          slot.startsWith('page_');

      final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: (preserveAlpha || keepOriginal) ? null : 95,
        maxWidth: (preserveAlpha || keepOriginal)
            ? null
            : (slot == 'banner' ? 2400 : 2200),
      );
      if (picked == null) return null;

      if (mounted) setState(() => _uploadingEventImageSlot = slot);

      late final Uint8List bytes;
      late final String extension;
      late final String contentType;

      if (keepOriginal) {
        bytes = await picked.readAsBytes();
        extension = _eventImageExtension(picked);
        contentType = _eventImageContentType(picked);
      } else {
        final cropped = await ImageCropper().cropImage(
          sourcePath: picked.path,
          compressFormat: preserveAlpha
              ? ImageCompressFormat.png
              : ImageCompressFormat.jpg,
          compressQuality: preserveAlpha ? 100 : 92,
          aspectRatio: _eventCropAspectRatioForSlot(slot),
          uiSettings: [
            AndroidUiSettings(
              toolbarTitle: _eventCropLabelForSlot(slot),
              lockAspectRatio: true,
              hideBottomControls: false,
            ),
            IOSUiSettings(
              title: _eventCropLabelForSlot(slot),
              aspectRatioLockEnabled: true,
              resetAspectRatioEnabled: false,
            ),
            WebUiSettings(
              context: context,
            ),
          ],
        );
        if (cropped == null) return null;

        bytes = await cropped.readAsBytes();
        extension = preserveAlpha ? 'png' : 'jpg';
        contentType = preserveAlpha ? 'image/png' : 'image/jpeg';
      }

      if (bytes.isEmpty) throw Exception('圖片檔案是空的');

      final rawEventId = _eventSlugify(_eventIdController.text);
      final safeEventId = rawEventId.isEmpty ? 'draft' : rawEventId;
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final storageRef = FirebaseStorage.instance
          .ref()
          .child('artifacts/${AppConfig.appId}/events/$safeEventId/images')
          .child('${slot}_$timestamp.$extension');

      final task = await storageRef.putData(
        bytes,
        SettableMetadata(contentType: contentType),
      );
      final url = await task.ref.getDownloadURL();

      if (mounted) {
        ToastUtils.showCenterToast(
          context,
          keepOriginal ? '完整圖片已上傳' : '裁切並上傳完成',
          customIcon: keepOriginal
              ? Icons.photo_size_select_large_rounded
              : Icons.crop_rounded,
        );
      }
      return url;
    } catch (error, stackTrace) {
      debugPrint('❌ 活動圖片處理／上傳失敗：$error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) {
        ToastUtils.showCenterToast(
          context,
          '圖片處理失敗：$error',
          isError: true,
        );
      }
      return null;
    } finally {
      if (mounted) setState(() => _uploadingEventImageSlot = null);
    }
  }

  Future<void> _showReusableEventImagePreview({
    required String imageUrl,
    required String title,
  }) async {
    final url = imageUrl.trim();
    if (url.isEmpty || !mounted) return;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final size = MediaQuery.sizeOf(dialogContext);
        return Dialog(
          insetPadding: const EdgeInsets.all(18),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: size.width > 1100 ? 1000 : size.width - 36,
              maxHeight: size.height - 50,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 8, 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: GoogleFonts.notoSerifTc(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: '關閉',
                        onPressed: () => Navigator.of(dialogContext).pop(),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Flexible(
                  child: Container(
                    color: Colors.black,
                    alignment: Alignment.center,
                    child: InteractiveViewer(
                      minScale: 0.6,
                      maxScale: 5,
                      boundaryMargin: const EdgeInsets.all(80),
                      child: Image.network(
                        url,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const Padding(
                          padding: EdgeInsets.all(40),
                          child: Text(
                            '圖片預覽失敗',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text(
                    '可拖曳圖片，並以手勢或滑鼠滾輪縮放。',
                    style: GoogleFonts.notoSerifTc(fontSize: 11),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _eventImageUploadField({
    required String label,
    required String slot,
    required TextEditingController controller,
    required double aspectRatio,
  }) {
    final uploading = _uploadingEventImageSlot == slot;
    final url = controller.text.trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  labelText: label,
                  hintText: '可直接貼 URL，或按右側選圖並裁切',
                  border: const OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              height: 56,
              child: FilledButton.tonalIcon(
                onPressed: _uploadingEventImageSlot != null
                    ? null
                    : () async {
                  final uploaded = await _pickAndUploadReusableEventImage(
                    slot: slot,
                  );
                  if (uploaded == null || !mounted) return;
                  setState(() => controller.text = uploaded);
                },
                icon: uploading
                    ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                    : const Icon(Icons.crop_rounded),
                label: Text(uploading ? '上傳中' : '選圖裁切'),
              ),
            ),
          ],
        ),
        if (url.isNotEmpty) ...[
          const SizedBox(height: 10),
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => _showReusableEventImagePreview(
              imageUrl: url,
              title: label,
            ),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: AspectRatio(
                    aspectRatio: aspectRatio,
                    child: Image.network(
                      url,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: Theme.of(context)
                            .colorScheme
                            .surfaceContainerHighest,
                        alignment: Alignment.center,
                        child: const Text('圖片預覽失敗'),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 10,
                  top: 10,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(7),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.58),
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: const Icon(
                          Icons.zoom_out_map_rounded,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 7),
                      Material(
                        color: Colors.black.withValues(alpha: 0.58),
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () {
                            setState(() => controller.clear());
                          },
                          child: const Padding(
                            padding: EdgeInsets.all(7),
                            child: Icon(
                              Icons.close_rounded,
                              size: 18,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 5),
          Text(
            '點圖片可放大預覽 · ${_eventCropLabelForSlot(slot)}',
            style: GoogleFonts.notoSerifTc(
              fontSize: 10.5,
              color: Theme.of(context)
                  .colorScheme
                  .onSurface
                  .withValues(alpha: 0.48),
            ),
          ),
        ],
      ],
    );
  }

  Future<Map<String, dynamic>?> _analyzeEventStickerImage(
      String imageUrl,
      ) async {
    final trimmed = imageUrl.trim();
    if (trimmed.isEmpty) {
      ToastUtils.showCenterToast(
        context,
        '請先上傳貼紙圖片',
        isError: true,
      );
      return null;
    }

    try {
      final callable = _usAdminFunctions.httpsCallable(
        'analyzeEventStickerImageUs',
        options: HttpsCallableOptions(
          timeout: const Duration(seconds: 90),
        ),
      );

      final result = await callable.call(<String, dynamic>{
        'imageUrl': trimmed,
      });

      final raw = result.data;
      if (raw is! Map) {
        throw Exception('AI 回傳格式不正確');
      }

      final data = Map<String, dynamic>.from(raw);
      final analysisRaw = data['analysis'];
      if (analysisRaw is! Map) {
        throw Exception('AI 沒有回傳分析結果');
      }

      return Map<String, dynamic>.from(analysisRaw);
    } on FirebaseFunctionsException catch (error) {
      if (!mounted) return null;
      ToastUtils.showCenterToast(
        context,
        error.message ?? '貼紙 AI 分析失敗',
        isError: true,
      );
      return null;
    } catch (error) {
      if (!mounted) return null;
      ToastUtils.showCenterToast(
        context,
        '貼紙 AI 分析失敗：$error',
        isError: true,
      );
      return null;
    }
  }

  Future<Map<String, dynamic>?> _showEventItemDialog({
    required String type,
    Map<String, dynamic>? initial,
  }) async {
    // 不在這個短生命週期 Dialog 裡建立 / dispose TextEditingController。
    // showDialog 關閉時 Overlay 仍可能有一個 frame 在重建；
    // 若 controller 已先 dispose，就會觸發
    // "A TextEditingController was used after being disposed."
    String titleValue =
        initial?['title']?.toString() ?? initial?['name']?.toString() ?? '';
    String amountValue =
    (initial?['rewardAmount'] ?? initial?['target'] ?? initial?['price'] ?? '')
        .toString();
    String imageValue = initial?['imageUrl']?.toString() ?? '';
    String descriptionValue = initial?['description']?.toString() ?? '';
    String taskTargetValue = (initial?['target'] ?? '1').toString();
    String shopRewardAmountValue =
    (initial?['rewardAmount'] ?? '10').toString();
    String stickerNameValue = initial?['stickerName']?.toString() ?? '';
    String stickerTagsValue = ((initial?['visualTags'] as List?) ?? const [])
        .map((e) => e.toString())
        .join('、');
    String stickerBaseEmotionValue =
        initial?['baseEmotion']?.toString() ?? '';
    String stickerVisualDescriptionValue =
        initial?['visualDescription']?.toString() ?? '';

    return showDialog<Map<String, dynamic>>(
      context: context,
      builder: (dialogContext) {
        String itemType = initial?['itemType']?.toString() ?? 'flower';
        String taskType = initial?['taskType']?.toString() ?? 'any_chat';
        bool resetTaskProgress = false;
        final rawMaxRedemptions = initial?['maxRedemptions'];
        final int initialMaxRedemptions = rawMaxRedemptions is num
            ? rawMaxRedemptions.toInt()
            : int.tryParse(rawMaxRedemptions?.toString() ?? '') ??
            (initial?['limitOne'] == true ? 1 : 0);
        String maxRedemptionsValue =
        (initialMaxRedemptions < 0 ? 0 : initialMaxRedemptions).toString();
        bool analyzingSticker = false;

        return StatefulBuilder(
          builder: (context, setDialogState) {
            String dialogTitle;
            String amountLabel;

            if (type == 'task') {
              dialogTitle = initial == null ? '新增每日任務' : '編輯每日任務';
              amountLabel = '獎勵活動貨幣';
            } else if (type == 'milestone') {
              dialogTitle = initial == null ? '新增累積獎勵' : '編輯累積獎勵';
              amountLabel = '達成門檻';
            } else {
              dialogTitle = initial == null ? '新增商店商品' : '編輯商店商品';
              amountLabel = '兌換價格';
            }

            return AlertDialog(
              insetPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 24,
              ),
              titlePadding: const EdgeInsets.fromLTRB(24, 22, 24, 10),
              contentPadding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
              actionsPadding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
              title: Text(dialogTitle),
              content: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        initialValue: titleValue,
                        onChanged: (value) => titleValue = value,
                        decoration: InputDecoration(
                          labelText: type == 'shop' ? '商品名稱' : '名稱',
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      if (type == 'task') ...[
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          initialValue: taskType,
                          decoration: const InputDecoration(
                            labelText: '任務條件',
                            border: OutlineInputBorder(),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'any_chat',
                              child: Text('任意聊天回覆'),
                            ),
                            DropdownMenuItem(
                              value: 'mode_gemini',
                              child: Text('閒聊'),
                            ),
                            DropdownMenuItem(
                              value: 'mode_daily',
                              child: Text('日常（舊模式）'),
                            ),
                            DropdownMenuItem(
                              value: 'mode_story',
                              child: Text('劇情'),
                            ),
                            DropdownMenuItem(
                              value: 'mode_immersive',
                              child: Text('沉浸'),
                            ),
                            DropdownMenuItem(
                              value: 'mode_resonance',
                              child: Text('共鳴'),
                            ),
                            DropdownMenuItem(
                              value: 'interaction',
                              child: Text('小互動'),
                            ),
                            DropdownMenuItem(
                              value: 'gift',
                              child: Text('送禮'),
                            ),
                          ],
                          onChanged: (value) {
                            if (value == null) return;
                            setDialogState(() => taskType = value);
                          },
                        ),
                        if (initial != null) ...[
                          const SizedBox(height: 8),
                          CheckboxListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('重新開始這項任務的進度'),
                            subtitle: const Text(
                              '此任務會取得新的識別碼；玩家須重新完成才能領取。'
                                  '已發放的活動貨幣不會扣回，請勿無故重複發獎。',
                            ),
                            value: resetTaskProgress,
                            onChanged: (value) => setDialogState(
                                  () => resetTaskProgress = value ?? false,
                            ),
                          ),
                        ],
                        const SizedBox(height: 12),
                        TextFormField(
                          initialValue: taskTargetValue,
                          onChanged: (value) => taskTargetValue = value,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: '完成次數',
                            hintText: '例如：5',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                      TextFormField(
                        initialValue: amountValue,
                        onChanged: (value) => amountValue = value,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: amountLabel,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      if (type == 'shop') ...[
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          initialValue: itemType,
                          decoration: const InputDecoration(
                            labelText: '商品類型',
                            border: OutlineInputBorder(),
                          ),
                          items: const [
                            DropdownMenuItem(value: 'flower', child: Text('花花')),
                            DropdownMenuItem(value: 'avatar_frame', child: Text('頭像框')),
                            DropdownMenuItem(value: 'title', child: Text('稱號')),
                            DropdownMenuItem(
                              value: 'chat_background',
                              child: Text('聊天室限定背景'),
                            ),
                            DropdownMenuItem(
                              value: 'memory_card',
                              child: Text('限定回憶卡'),
                            ),
                            DropdownMenuItem(
                              value: 'sticker',
                              child: Text('貼紙'),
                            ),
                            DropdownMenuItem(value: 'other', child: Text('其他')),
                          ],
                          onChanged: (value) {
                            if (value == null) return;
                            setDialogState(() => itemType = value);
                          },
                        ),
                        const SizedBox(height: 12),
                        if (itemType == 'flower') ...[
                          TextFormField(
                            initialValue: shopRewardAmountValue,
                            onChanged: (value) =>
                            shopRewardAmountValue = value,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: '發放花花數量',
                              hintText: '例如：20',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        TextFormField(
                          initialValue: descriptionValue,
                          onChanged: (value) => descriptionValue = value,
                          minLines: 2,
                          maxLines: 3,
                          decoration: const InputDecoration(
                            labelText: '商品說明',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          key: ValueKey('shop_image_$imageValue'),
                          initialValue: imageValue,
                          onChanged: (value) => imageValue = value,
                          decoration: const InputDecoration(
                            labelText: '商品圖片 URL',
                            hintText: '可貼 URL；聊天室背景會保留原始完整比例',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: FilledButton.tonalIcon(
                            onPressed: _uploadingEventImageSlot != null
                                ? null
                                : () async {
                              final imageSlot = itemType == 'avatar_frame'
                                  ? 'shop_frame'
                                  : (itemType == 'chat_background' ||
                                  itemType == 'background' ||
                                  itemType == 'scene_background' ||
                                  itemType == 'special_background')
                                  ? 'shop_background'
                                  : 'shop';
                              final uploaded =
                              await _pickAndUploadReusableEventImage(
                                slot: imageSlot,
                              );
                              if (uploaded == null || !mounted) return;
                              setDialogState(() => imageValue = uploaded);
                            },
                            icon: (_uploadingEventImageSlot == 'shop' ||
                                _uploadingEventImageSlot == 'shop_frame' ||
                                _uploadingEventImageSlot == 'shop_background')
                                ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                                : const Icon(Icons.photo_library_outlined),
                            label: Text(
                              (_uploadingEventImageSlot == 'shop' ||
                                  _uploadingEventImageSlot == 'shop_frame' ||
                                  _uploadingEventImageSlot == 'shop_background')
                                  ? '上傳中'
                                  : (itemType == 'avatar_frame'
                                  ? '選透明 PNG 並裁切'
                                  : (itemType == 'chat_background' ||
                                  itemType == 'background' ||
                                  itemType == 'scene_background' ||
                                  itemType == 'special_background')
                                  ? '選完整背景圖（不裁切）'
                                  : '選圖並裁切'),
                            ),
                          ),
                        ),
                        if (imageValue.trim().isNotEmpty) ...[
                          const SizedBox(height: 10),
                          InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () => _showReusableEventImagePreview(
                              imageUrl: imageValue.trim(),
                              title: '商店商品圖片',
                            ),
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: (itemType == 'chat_background' ||
                                      itemType == 'background' ||
                                      itemType == 'scene_background' ||
                                      itemType == 'special_background')
                                      ? Container(
                                    width: double.infinity,
                                    constraints: const BoxConstraints(
                                      minHeight: 180,
                                      maxHeight: 240,
                                    ),
                                    color: Theme.of(context)
                                        .colorScheme
                                        .surfaceContainerHighest,
                                    alignment: Alignment.center,
                                    child: Image.network(
                                      imageValue.trim(),
                                      fit: BoxFit.contain,
                                      errorBuilder: (_, __, ___) =>
                                      const Center(
                                        child: Text('商品圖片預覽失敗'),
                                      ),
                                    ),
                                  )
                                      : Center(
                                    child: SizedBox.square(
                                      dimension: 230,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: Image.network(
                                          imageValue.trim(),
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, __, ___) => Container(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .surfaceContainerHighest,
                                            alignment: Alignment.center,
                                            child: const Text('商品圖片預覽失敗'),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  right: 9,
                                  top: 9,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(7),
                                        decoration: BoxDecoration(
                                          color: Colors.black.withValues(alpha: 0.58),
                                          borderRadius: BorderRadius.circular(99),
                                        ),
                                        child: const Icon(
                                          Icons.zoom_out_map_rounded,
                                          size: 17,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(width: 7),
                                      Material(
                                        color: Colors.black.withValues(alpha: 0.58),
                                        shape: const CircleBorder(),
                                        child: InkWell(
                                          customBorder: const CircleBorder(),
                                          onTap: () {
                                            setDialogState(() => imageValue = '');
                                          },
                                          child: const Padding(
                                            padding: EdgeInsets.all(7),
                                            child: Icon(
                                              Icons.close_rounded,
                                              size: 17,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '點圖片可放大預覽 · 商店商品圖固定 1:1 裁切',
                            style: GoogleFonts.notoSerifTc(
                              fontSize: 10.5,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withValues(alpha: 0.48),
                            ),
                          ),
                        ],
                        if (itemType == 'sticker') ...[
                          const SizedBox(height: 14),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .surfaceContainerHighest
                                  .withValues(alpha: 0.42),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        'AI 貼紙語意資料',
                                        style: GoogleFonts.notoSerifTc(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    FilledButton.tonalIcon(
                                      onPressed: analyzingSticker
                                          ? null
                                          : () async {
                                        setDialogState(
                                              () => analyzingSticker = true,
                                        );

                                        final analysis =
                                        await _analyzeEventStickerImage(
                                          imageValue,
                                        );

                                        if (!mounted) return;

                                        if (analysis != null) {
                                          final tagsRaw =
                                          analysis['visualTags'];
                                          final tags = tagsRaw is List
                                              ? tagsRaw
                                              .map((e) => e.toString())
                                              .where(
                                                (e) => e.trim().isNotEmpty,
                                          )
                                              .toList()
                                              : <String>[];

                                          setDialogState(() {
                                            stickerNameValue =
                                                (analysis['stickerName'] ?? '')
                                                    .toString();
                                            stickerTagsValue =
                                                tags.join('、');
                                            stickerBaseEmotionValue =
                                                (analysis['baseEmotion'] ?? '')
                                                    .toString();
                                            stickerVisualDescriptionValue =
                                                (analysis['visualDescription'] ?? '')
                                                    .toString();
                                            analyzingSticker = false;
                                          });

                                          ToastUtils.showCenterToast(
                                            context,
                                            'AI 已完成貼紙分析，可再手動調整',
                                            customIcon:
                                            Icons.auto_awesome_rounded,
                                          );
                                        } else {
                                          setDialogState(
                                                () => analyzingSticker = false,
                                          );
                                        }
                                      },
                                      icon: analyzingSticker
                                          ? const SizedBox.square(
                                        dimension: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                          : const Icon(
                                        Icons.auto_awesome_rounded,
                                      ),
                                      label: Text(
                                        analyzingSticker
                                            ? '分析中…'
                                            : 'AI 分析貼紙',
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'AI 只描述貼紙畫面與基礎情緒，不會把「撒嬌／求和／挑釁」等玩家意圖寫死；真正語意之後會交給聊天上下文判斷。',
                                  style: GoogleFonts.notoSerifTc(
                                    fontSize: 10.5,
                                    height: 1.5,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withValues(alpha: 0.55),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                TextFormField(
                                  key: ValueKey(
                                    'sticker_name_$stickerNameValue',
                                  ),
                                  initialValue: stickerNameValue,
                                  onChanged: (value) =>
                                  stickerNameValue = value,
                                  decoration: const InputDecoration(
                                    labelText: '貼紙名稱',
                                    hintText: '例如：害羞遮臉',
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                TextFormField(
                                  key: ValueKey(
                                    'sticker_tags_$stickerTagsValue',
                                  ),
                                  initialValue: stickerTagsValue,
                                  onChanged: (value) =>
                                  stickerTagsValue = value,
                                  decoration: const InputDecoration(
                                    labelText: '視覺標籤',
                                    hintText: '例如：臉紅、遮臉、躲避視線',
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                TextFormField(
                                  key: ValueKey(
                                    'sticker_emotion_$stickerBaseEmotionValue',
                                  ),
                                  initialValue: stickerBaseEmotionValue,
                                  onChanged: (value) =>
                                  stickerBaseEmotionValue = value,
                                  decoration: const InputDecoration(
                                    labelText: '基礎情緒',
                                    hintText: '例如：害羞、不好意思',
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                TextFormField(
                                  key: ValueKey(
                                    'sticker_desc_$stickerVisualDescriptionValue',
                                  ),
                                  initialValue: stickerVisualDescriptionValue,
                                  onChanged: (value) =>
                                  stickerVisualDescriptionValue = value,
                                  minLines: 2,
                                  maxLines: 4,
                                  decoration: const InputDecoration(
                                    labelText: '畫面描述',
                                    hintText: '只描述看得到的表情與動作',
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 20),
                        TextFormField(
                          initialValue: maxRedemptionsValue,
                          onChanged: (value) => maxRedemptionsValue = value,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: '每位玩家兌換上限',
                            hintText: '0 = 無限次，例如：5',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.repeat_rounded),
                          ),
                        ),
                        const SizedBox(height: 7),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            '輸入 0 代表不限次數；輸入 1、2、5…代表每位玩家最多可兌換幾次。',
                            style: GoogleFonts.notoSerifTc(
                              fontSize: 10.5,
                              height: 1.45,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withValues(alpha: 0.52),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                      ],
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('取消'),
                ),
                FilledButton(
                  onPressed: () {
                    final title = titleValue.trim();
                    final amount = int.tryParse(amountValue.trim());

                    if (title.isEmpty || amount == null || amount < 0) {
                      ScaffoldMessenger.of(dialogContext).showSnackBar(
                        const SnackBar(content: Text('請確認名稱與數值')),
                      );
                      return;
                    }

                    if (type == 'task') {
                      final target =
                      int.tryParse(taskTargetValue.trim());

                      if (target == null || target <= 0) {
                        ScaffoldMessenger.of(dialogContext).showSnackBar(
                          const SnackBar(
                            content: Text('完成次數請輸入大於 0 的整數'),
                          ),
                        );
                        return;
                      }

                      Navigator.of(dialogContext).pop({
                        'title': title,
                        'taskType': taskType,
                        'target': target,
                        'rewardAmount': amount,
                        if (resetTaskProgress) '_resetProgress': true,
                      });
                    } else if (type == 'milestone') {
                      Navigator.of(dialogContext).pop({
                        'title': title,
                        'target': amount,
                      });
                    } else {
                      final shopRewardAmount =
                          int.tryParse(shopRewardAmountValue.trim()) ?? 0;

                      if (itemType == 'flower' && shopRewardAmount <= 0) {
                        ScaffoldMessenger.of(dialogContext).showSnackBar(
                          const SnackBar(
                            content: Text('花花商品請輸入大於 0 的發放數量'),
                          ),
                        );
                        return;
                      }

                      final maxRedemptions =
                      int.tryParse(maxRedemptionsValue.trim());

                      if (maxRedemptions == null ||
                          maxRedemptions < 0 ||
                          maxRedemptions > 1000000) {
                        ScaffoldMessenger.of(dialogContext).showSnackBar(
                          const SnackBar(
                            content: Text('兌換上限請輸入 0～1000000 的整數；0 代表無限次'),
                          ),
                        );
                        return;
                      }

                      if (itemType == 'sticker') {
                        if (imageValue.trim().isEmpty) {
                          ScaffoldMessenger.of(dialogContext).showSnackBar(
                            const SnackBar(content: Text('貼紙商品請先上傳貼紙圖片')),
                          );
                          return;
                        }

                        if (stickerVisualDescriptionValue.trim().isEmpty) {
                          ScaffoldMessenger.of(dialogContext).showSnackBar(
                            const SnackBar(
                              content: Text('請先 AI 分析貼紙，或手動填寫畫面描述'),
                            ),
                          );
                          return;
                        }
                      }

                      Navigator.of(dialogContext).pop({
                        'name': title,
                        'price': amount,
                        'itemType': itemType,
                        'rewardAmount':
                        itemType == 'flower' ? shopRewardAmount : 0,
                        'description': descriptionValue.trim(),
                        'imageUrl': imageValue.trim(),
                        'maxRedemptions': maxRedemptions,
                        // 舊版 App 相容：只有上限恰好是 1 時維持 limitOne=true。
                        // 其他上限由新版欄位 + Cloud Function 強制驗證。
                        'limitOne': maxRedemptions == 1,
                        if (itemType == 'sticker') ...{
                          'stickerName': stickerNameValue.trim(),
                          'visualTags': stickerTagsValue
                              .split(RegExp(r'[,，、\n]'))
                              .map((e) => e.trim())
                              .where((e) => e.isNotEmpty)
                              .toList(),
                          'baseEmotion': stickerBaseEmotionValue.trim(),
                          'visualDescription':
                          stickerVisualDescriptionValue.trim(),
                          'analysisSource': 'ai_or_manual',
                        },
                      });
                    }
                  },
                  child: Text(initial == null ? '加入' : '儲存修改'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _addEventDraftItem(String type) async {
    final result = await _showEventItemDialog(type: type);
    if (result == null || !mounted) return;

    setState(() {
      if (type == 'task') {
        _eventTaskDrafts.add(result);
      } else if (type == 'milestone') {
        _eventMilestoneDrafts.add(result);
      } else {
        _eventShopDrafts.add(result);
      }
    });
  }

  DateTime? _eventDateFromDynamic(dynamic value) {
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value is String) return DateTime.tryParse(value);
    return null;
  }

  String _memoryUnlockLabel(String type) {
    switch (type) {
      case 'total_earned':
        return '累積活動貨幣';
      case 'task':
        return '完成指定任務';
      case 'shop_item':
        return '兌換指定商品';
      case 'free':
      default:
        return '直接開放';
    }
  }

  String _memorySceneTypeLabel(String type) {
    switch (type) {
      case 'dialogue':
        return '角色台詞';
      case 'ending':
        return '特殊收尾';
      case 'narration':
      default:
        return '旁白';
    }
  }

  Future<Map<String, dynamic>?> _showMemorySceneDialog({
    Map<String, dynamic>? initial,
  }) async {
    final textController = TextEditingController(text: initial?['text']?.toString() ?? '');
    final backgroundController = TextEditingController(
      text: initial?['backgroundImageUrl']?.toString() ?? '',
    );
    final characterController = TextEditingController(
      text: initial?['characterImageUrl']?.toString() ?? '',
    );
    final durationController = TextEditingController(
      text: (initial?['durationMs'] ?? 1800).toString(),
    );
    String sceneType = initial?['type']?.toString() ?? 'narration';
    String animation = initial?['animation']?.toString() ?? 'fade';
    String characterAnimation =
        initial?['characterAnimation']?.toString() ?? 'fadeIn';

    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (dialogContext, setDialogState) {
            Future<void> pickImage(String slot, TextEditingController controller) async {
              final url = await _pickAndUploadReusableEventImage(slot: slot);
              if (url != null && dialogContext.mounted) {
                setDialogState(() => controller.text = url);
              }
            }

            return AlertDialog(
              title: Text(initial == null ? '新增 Scene' : '編輯 Scene'),
              content: SizedBox(
                width: 620,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DropdownButtonFormField<String>(
                        initialValue: sceneType,
                        decoration: const InputDecoration(
                          labelText: '文字類型',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'narration', child: Text('旁白')),
                          DropdownMenuItem(value: 'dialogue', child: Text('角色台詞')),
                          DropdownMenuItem(value: 'ending', child: Text('特殊收尾')),
                        ],
                        onChanged: (value) {
                          if (value != null) setDialogState(() => sceneType = value);
                        },
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: textController,
                        minLines: 4,
                        maxLines: 8,
                        decoration: const InputDecoration(
                          labelText: 'Scene 文字',
                          hintText: '輸入這一幕要顯示的旁白或角色台詞',
                          alignLabelWithHint: true,
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          Widget textAnimationField() {
                            return DropdownButtonFormField<String>(
                              initialValue: animation,
                              isExpanded: true,
                              decoration: const InputDecoration(
                                labelText: '文字動畫',
                                border: OutlineInputBorder(),
                              ),
                              items: const [
                                DropdownMenuItem(value: 'fade', child: Text('淡入')),
                                DropdownMenuItem(value: 'typewriter', child: Text('逐字顯示')),
                                DropdownMenuItem(value: 'slideUp', child: Text('向上浮現')),
                              ],
                              onChanged: (value) {
                                if (value != null) {
                                  setDialogState(() => animation = value);
                                }
                              },
                            );
                          }

                          Widget characterAnimationField() {
                            return DropdownButtonFormField<String>(
                              initialValue: characterAnimation,
                              isExpanded: true,
                              decoration: const InputDecoration(
                                labelText: '角色動畫',
                                border: OutlineInputBorder(),
                              ),
                              items: const [
                                DropdownMenuItem(value: 'fadeIn', child: Text('淡入')),
                                DropdownMenuItem(value: 'slideUp', child: Text('向上浮現')),
                                DropdownMenuItem(value: 'none', child: Text('不切換')),
                              ],
                              onChanged: (value) {
                                if (value != null) {
                                  setDialogState(() => characterAnimation = value);
                                }
                              },
                            );
                          }

                          if (constraints.maxWidth < 460) {
                            return Column(
                              children: [
                                textAnimationField(),
                                const SizedBox(height: 12),
                                characterAnimationField(),
                              ],
                            );
                          }

                          return Row(
                            children: [
                              Expanded(child: textAnimationField()),
                              const SizedBox(width: 12),
                              Expanded(child: characterAnimationField()),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: durationController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: '建議停留時間（毫秒）',
                          hintText: '例如 1800',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: backgroundController,
                              decoration: const InputDecoration(
                                labelText: '背景圖（選填）',
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton.filledTonal(
                            tooltip: '選擇背景圖',
                            onPressed: _uploadingEventImageSlot == null
                                ? () => pickImage('memory_background', backgroundController)
                                : null,
                            icon: const Icon(Icons.image_outlined),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: characterController,
                              decoration: const InputDecoration(
                                labelText: '角色立繪（選填）',
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton.filledTonal(
                            tooltip: '選擇角色立繪',
                            onPressed: _uploadingEventImageSlot == null
                                ? () => pickImage('memory_character', characterController)
                                : null,
                            icon: const Icon(Icons.person_outline_rounded),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('取消'),
                ),
                FilledButton(
                  onPressed: () {
                    final text = textController.text.trim();
                    if (text.isEmpty) {
                      ScaffoldMessenger.of(dialogContext).showSnackBar(
                        const SnackBar(content: Text('請輸入 Scene 文字')),
                      );
                      return;
                    }
                    final duration = int.tryParse(durationController.text.trim()) ?? 1800;
                    Navigator.of(dialogContext).pop({
                      'type': sceneType,
                      'text': text,
                      'animation': animation,
                      'characterAnimation': characterAnimation,
                      'durationMs': duration.clamp(300, 15000),
                      'backgroundImageUrl': backgroundController.text.trim(),
                      'characterImageUrl': characterController.text.trim(),
                    });
                  },
                  child: const Text('完成'),
                ),
              ],
            );
          },
        );
      },
    );

    // Do not manually dispose dialog-local controllers here.
    // Flutter may still rebuild the closing route for one more frame after pop,
    // which can otherwise trigger "TextEditingController used after disposed".
    return result;
  }

  Future<Map<String, dynamic>?> _showEventMemoryDialog({
    Map<String, dynamic>? initial,
  }) async {
    final titleController = TextEditingController(text: initial?['title']?.toString() ?? '');
    final subtitleController = TextEditingController(text: initial?['subtitle']?.toString() ?? '');
    final coverController = TextEditingController(text: initial?['coverImageUrl']?.toString() ?? '');
    final themeController = TextEditingController(text: initial?['eventTheme']?.toString() ?? '');
    final decorController = TextEditingController(text: initial?['eventDecor']?.toString() ?? '');
    final costController = TextEditingController(text: (initial?['costFlowers'] ?? 30).toString());
    final unlockValueController = TextEditingController(
      text: (initial?['unlockValue'] ?? 0).toString(),
    );
    final unlockTargetController = TextEditingController(
      text: initial?['unlockTargetId']?.toString() ?? '',
    );
    String unlockType = initial?['unlockType']?.toString() ?? 'free';
    bool isActive = initial?['isActive'] != false;


    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (dialogContext, setDialogState) {
            Future<void> pickImage(String slot, TextEditingController controller) async {
              final url = await _pickAndUploadReusableEventImage(slot: slot);
              if (url != null && dialogContext.mounted) {
                setDialogState(() => controller.text = url);
              }
            }

            return AlertDialog(
              title: Text(initial == null ? '新增限定回憶' : '編輯限定回憶'),
              content: SizedBox(
                width: 760,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: titleController,
                        decoration: const InputDecoration(
                          labelText: '回憶篇章名稱',
                          hintText: '例如：月下的約定',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: subtitleController,
                        decoration: const InputDecoration(
                          labelText: '篇章副標／短介紹',
                          hintText: '例如：那一晚，月色比平常更靠近。',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: coverController,
                              decoration: const InputDecoration(
                                labelText: '篇章封面圖',
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton.filledTonal(
                            tooltip: '選擇封面圖',
                            onPressed: _uploadingEventImageSlot == null
                                ? () => pickImage('memory_cover', coverController)
                                : null,
                            icon: const Icon(Icons.photo_outlined),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      TextField(controller: themeController, decoration: const InputDecoration(labelText: '節慶主題', border: OutlineInputBorder())),
                      const SizedBox(height: 12),
                      TextField(controller: decorController, maxLines: 4, decoration: const InputDecoration(labelText: 'AI 生圖指引', border: OutlineInputBorder())),
                      const SizedBox(height: 12),
                      TextField(controller: costController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: '生成費用（花花）', border: OutlineInputBorder())),
                      const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Text('卡面日期自動使用台灣生成當日；每篇每角色限一張，失敗退款。')),
                      DropdownButtonFormField<String>(
                        initialValue: unlockType,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: '解鎖條件',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'free', child: Text('直接開放')),
                          DropdownMenuItem(value: 'total_earned', child: Text('累積活動貨幣')),
                          DropdownMenuItem(value: 'task', child: Text('完成指定任務')),
                          DropdownMenuItem(value: 'shop_item', child: Text('兌換指定商品')),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() => unlockType = value);
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: unlockValueController,
                        keyboardType: TextInputType.number,
                        enabled: unlockType == 'total_earned',
                        decoration: const InputDecoration(
                          labelText: '解鎖數值',
                          hintText: '例如 100',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      if (unlockType == 'task' || unlockType == 'shop_item') ...[
                        const SizedBox(height: 12),
                        TextField(
                          controller: unlockTargetController,
                          decoration: InputDecoration(
                            labelText: unlockType == 'task' ? '任務 ID' : '商品 ID',
                            hintText: unlockType == 'task' ? '例如 task_1' : '例如 item_1',
                            border: const OutlineInputBorder(),
                          ),
                        ),
                      ],
                      const SizedBox(height: 4),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('啟用這篇回憶'),
                        value: isActive,
                        onChanged: (value) => setDialogState(() => isActive = value),
                      ),

                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('取消'),
                ),
                FilledButton(
                  onPressed: () {
                    final title = titleController.text.trim();
                    if (title.isEmpty) {
                      ScaffoldMessenger.of(dialogContext).showSnackBar(
                        const SnackBar(content: Text('請輸入回憶篇章名稱')),
                      );
                      return;
                    }
                    if (themeController.text.trim().isEmpty || (int.tryParse(costController.text.trim()) ?? -1) < 0 || (int.tryParse(costController.text.trim()) ?? 0) > 10000) {
                      ScaffoldMessenger.of(dialogContext).showSnackBar(
                        const SnackBar(content: Text('請輸入節慶主題及有效費用（0～10000）')),
                      );
                      return;
                    }
                    Navigator.of(dialogContext).pop({
                      'title': title,
                      'subtitle': subtitleController.text.trim(),
                      'coverImageUrl': coverController.text.trim(),
                      'memoryId': initial?['memoryId'] ?? FirebaseFirestore.instance.collection('artifacts').doc().id,
                      'generationMode': 'ai',
                      'eventTheme': themeController.text.trim(),
                      'eventDecor': decorController.text.trim(),
                      'costFlowers': int.parse(costController.text.trim()),
                      'unlockType': unlockType,
                      'unlockValue': int.tryParse(unlockValueController.text.trim()) ?? 0,
                      'unlockTargetId': unlockTargetController.text.trim(),
                      'isActive': isActive,
                      'scenes': <Map<String, dynamic>>[],
                    });
                  },
                  child: const Text('完成'),
                ),
              ],
            );
          },
        );
      },
    );

    // Same reason as the Scene dialog above: leave these short-lived
    // dialog-local controllers to be garbage collected after the route closes.
    return result;
  }

  Future<void> _addEventMemoryDraft() async {
    final memory = await _showEventMemoryDialog();
    if (memory == null || !mounted) return;
    setState(() => _eventMemoryDrafts.add(memory));
  }

  Widget _buildEventMemoryDraftList() {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '限定回憶篇章',
                    style: GoogleFonts.notoSerifTc(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                FilledButton.tonalIcon(
                  onPressed: _addEventMemoryDraft,
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('新增篇章'),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '每篇可設定解鎖條件與 6～12 個 Scene。Scene 支援旁白、角色台詞、特殊收尾、背景與角色立繪。',
              style: GoogleFonts.notoSerifTc(
                fontSize: 11.5,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
              ),
            ),
            const SizedBox(height: 10),
            if (_eventMemoryDrafts.isEmpty)
              Text(
                '尚未新增限定回憶',
                style: GoogleFonts.notoSerifTc(
                  fontSize: 12,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.45),
                ),
              )
            else
              ...List.generate(_eventMemoryDrafts.length, (index) {
                final memory = _eventMemoryDrafts[index];
                final unlockType = memory['unlockType']?.toString() ?? 'free';
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text(memory['title']?.toString() ?? '限定回憶'),
                    subtitle: Text(
                      '${_memoryUnlockLabel(unlockType)} · AI 限定回憶',
                    ),
                    trailing: Wrap(
                      spacing: 0,
                      children: [
                        IconButton(
                          tooltip: '上移',
                          onPressed: index == 0
                              ? null
                              : () => setState(() {
                            final item = _eventMemoryDrafts.removeAt(index);
                            _eventMemoryDrafts.insert(index - 1, item);
                          }),
                          icon: const Icon(Icons.arrow_upward_rounded),
                        ),
                        IconButton(
                          tooltip: '下移',
                          onPressed: index == _eventMemoryDrafts.length - 1
                              ? null
                              : () => setState(() {
                            final item = _eventMemoryDrafts.removeAt(index);
                            _eventMemoryDrafts.insert(index + 1, item);
                          }),
                          icon: const Icon(Icons.arrow_downward_rounded),
                        ),
                        IconButton(
                          tooltip: '編輯',
                          onPressed: () async {
                            final edited = await _showEventMemoryDialog(initial: memory);
                            if (edited != null && mounted) {
                              setState(() => _eventMemoryDrafts[index] = edited);
                            }
                          },
                          icon: const Icon(Icons.edit_outlined),
                        ),
                        IconButton(
                          tooltip: '刪除',
                          onPressed: () => setState(() => _eventMemoryDrafts.removeAt(index)),
                          icon: const Icon(Icons.delete_outline_rounded),
                        ),
                      ],
                    ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }

  Future<void> _loadReusableEventForEditing(
      QueryDocumentSnapshot<Map<String, dynamic>> doc,
      ) async {
    if (_isSavingEvent) return;
    if (doc.reference.parent.id != (_eventAdminOnly ? 'admin_test_events' : 'events')) return;

    try {
      final eventRef = doc.reference;
      final results = await Future.wait([
        eventRef.collection('tasks').get(),
        eventRef.collection('milestones').get(),
        eventRef.collection('shop_items').get(),
      ]);
      final memorySnapshot = await eventRef.collection('memories').get();
      final memoryDocs = memorySnapshot.docs.toList()
        ..sort((a, b) => ((a.data()['order'] as num?)?.toInt() ?? 999999)
            .compareTo((b.data()['order'] as num?)?.toInt() ?? 999999));
      final loadedMemories = <Map<String, dynamic>>[];
      for (final memoryDoc in memoryDocs) {
        final sceneSnapshot = await memoryDoc.reference.collection('scenes').get();
        final sceneDocs = sceneSnapshot.docs.toList()
          ..sort((a, b) => ((a.data()['order'] as num?)?.toInt() ?? 999999)
              .compareTo((b.data()['order'] as num?)?.toInt() ?? 999999));
        loadedMemories.add({
          ...memoryDoc.data(),
          'memoryId': memoryDoc.id,
          'scenes': sceneDocs.map((sceneDoc) => <String, dynamic>{
            ...sceneDoc.data(),
            'sceneId': sceneDoc.id,
          }).toList(),
        });
      }

      List<Map<String, dynamic>> orderedItems(QuerySnapshot<Map<String, dynamic>> snap) {
        final items = snap.docs.map((itemDoc) {
          return <String, dynamic>{
            ...itemDoc.data(),
            '_docId': itemDoc.id,
            '_originalTaskType': itemDoc.data()['taskType']?.toString() ?? '',
            '_originalTarget': itemDoc.data()['target'],
          };
        }).toList();
        items.sort((a, b) {
          final aOrder = (a['order'] as num?)?.toInt() ?? 999999;
          final bOrder = (b['order'] as num?)?.toInt() ?? 999999;
          return aOrder.compareTo(bOrder);
        });
        return items;
      }

      final data = doc.data();
      final startAt = _eventDateFromDynamic(data['startAt']);
      final endAt = _eventDateFromDynamic(data['endAt']);

      if (!mounted) return;
      setState(() {
        _eventAdminOnly = doc.reference.parent.id == 'admin_test_events';
        _editingReusableEventId = doc.id;
        _eventIdController.text = doc.id;
        _eventNameController.text = data['name']?.toString() ?? '';
        _eventSubtitleController.text = data['subtitle']?.toString() ?? '';
        _eventDescriptionController.text = data['description']?.toString() ?? '';
        _eventCurrencyNameController.text = data['currencyName']?.toString() ?? '南瓜糖';
        _eventCurrencyIconController.text = data['currencyIcon']?.toString() ?? '🎃';
        _eventBannerUrlController.text = data['bannerImageUrl']?.toString() ?? '';
        _eventHeroUrlController.text = data['heroImageUrl']?.toString() ?? '';
        _eventShopHeroUrlController.text = data['shopHeroImageUrl']?.toString() ?? '';
        final themeData = data['theme'] is Map
            ? Map<String, dynamic>.from(data['theme'] as Map)
            : <String, dynamic>{};
        final decorationData = data['decorations'] is Map
            ? Map<String, dynamic>.from(data['decorations'] as Map)
            : <String, dynamic>{};

        _eventAccentColorController.text = themeData['accentColor']?.toString() ?? '#8D6CC4';
        _eventAccentColorLightController.text = themeData['accentColorLight']?.toString() ??
            themeData['accentColor2']?.toString() ?? '#E9DFF7';
        _eventBackgroundColorController.text = themeData['backgroundColor']?.toString() ??
            themeData['pageBackgroundColor']?.toString() ?? '#FBF8FF';
        _eventCardColorController.text = themeData['cardColor']?.toString() ?? '#FFFFFF';
        _eventTextPrimaryColorController.text =
            themeData['textPrimaryColor']?.toString() ?? '#3B3340';
        _eventTextSecondaryColorController.text =
            themeData['textSecondaryColor']?.toString() ?? '#6F6673';
        _eventTextMutedColorController.text =
            themeData['textMutedColor']?.toString() ?? '#948A98';

        _eventTasksHeaderIconUrlController.text = decorationData['tasksHeaderIconUrl']?.toString() ?? '';
        _eventMilestonesHeaderIconUrlController.text = decorationData['milestonesHeaderIconUrl']?.toString() ?? '';
        _eventMemoryCardImageUrlController.text = decorationData['memoryCardImageUrl']?.toString() ??
            themeData['memoryFeatureImageUrl']?.toString() ?? data['memoryFeatureImageUrl']?.toString() ?? '';
        _eventShopCardImageUrlController.text = decorationData['shopCardImageUrl']?.toString() ??
            themeData['shopFeatureImageUrl']?.toString() ?? data['shopFeatureImageUrl']?.toString() ?? '';
        _eventInfoHeaderIconUrlController.text = decorationData['infoHeaderIconUrl']?.toString() ?? '';
        _eventPageTopLeftUrlController.text = decorationData['pageTopLeftUrl']?.toString() ?? '';
        _eventPageTopRightUrlController.text = decorationData['pageTopRightUrl']?.toString() ?? '';
        _eventProgressDecorationUrlController.text = decorationData['progressDecorationUrl']?.toString() ?? '';
        _eventInfoDecorationUrlController.text = decorationData['infoDecorationUrl']?.toString() ?? '';
        _eventPageBottomLeftUrlController.text = decorationData['pageBottomLeftUrl']?.toString() ?? '';
        _eventPageBottomRightUrlController.text = decorationData['pageBottomRightUrl']?.toString() ?? '';
        if (startAt != null) _eventStartAt = startAt;
        if (endAt != null) _eventEndAt = endAt;
        _eventIsActive = data['isActive'] == true;
        final checkIn = data['dailyCheckIn'] is Map
            ? Map<String, dynamic>.from(data['dailyCheckIn'] as Map)
            : <String, dynamic>{};
        _eventHasCheckIn = checkIn['enabled'] == true;
        _eventCheckInRewardType = checkIn['rewardType'] == 'flowerPoints'
            ? 'flowerPoints' : 'eventCurrency';
        _eventCheckInRewardAmountController.text =
            (checkIn['rewardAmount'] is num && checkIn['rewardAmount'] > 0)
                ? checkIn['rewardAmount'].toString() : '10';
        _eventHasTasks = data['hasTasks'] != false;
        _eventHasMilestones = data['hasMilestones'] != false;
        _eventHasShop = data['hasShop'] != false;
        _eventHasMemory = data['hasMemory'] != false;

        _eventTaskDrafts
          ..clear()
          ..addAll(orderedItems(results[0] as QuerySnapshot<Map<String, dynamic>>));
        _eventMilestoneDrafts
          ..clear()
          ..addAll(orderedItems(results[1] as QuerySnapshot<Map<String, dynamic>>));
        _eventShopDrafts
          ..clear()
          ..addAll(orderedItems(results[2] as QuerySnapshot<Map<String, dynamic>>));
        _eventMemoryDrafts
          ..clear()
          ..addAll(loadedMemories);
      });

      ToastUtils.showCenterToast(
        context,
        '已載入「${data['name'] ?? doc.id}」，請到上方修改後儲存',
        customIcon: Icons.edit_rounded,
      );
    } catch (error, stackTrace) {
      debugPrint('❌ 載入活動編輯資料失敗：$error');
      debugPrintStack(stackTrace: stackTrace);
      if (!mounted) return;
      ToastUtils.showCenterToast(
        context,
        '載入活動失敗：$error',
        isError: true,
      );
    }
  }

  void _resetReusableEventEditor() {
    setState(() {
      _editingReusableEventId = null;
      _eventAdminOnly = true;
      _eventIdController.clear();
      _eventNameController.clear();
      _eventSubtitleController.clear();
      _eventDescriptionController.clear();
      _eventCurrencyNameController.text = '南瓜糖';
      _eventCurrencyIconController.text = '🎃';
      _eventBannerUrlController.clear();
      _eventHeroUrlController.clear();
      _eventShopHeroUrlController.clear();
      _eventAccentColorController.text = '#8D6CC4';
      _eventAccentColorLightController.text = '#E9DFF7';
      _eventBackgroundColorController.text = '#FBF8FF';
      _eventCardColorController.text = '#FFFFFF';
      _eventTextPrimaryColorController.text = '#3B3340';
      _eventTextSecondaryColorController.text = '#6F6673';
      _eventTextMutedColorController.text = '#948A98';
      _eventTasksHeaderIconUrlController.clear();
      _eventMilestonesHeaderIconUrlController.clear();
      _eventMemoryCardImageUrlController.clear();
      _eventShopCardImageUrlController.clear();
      _eventInfoHeaderIconUrlController.clear();
      _eventPageTopLeftUrlController.clear();
      _eventPageTopRightUrlController.clear();
      _eventProgressDecorationUrlController.clear();
      _eventInfoDecorationUrlController.clear();
      _eventPageBottomLeftUrlController.clear();
      _eventPageBottomRightUrlController.clear();
      _eventStartAt = DateTime.now();
      _eventEndAt = DateTime.now().add(const Duration(days: 14));
      _eventIsActive = true;
      _eventHasCheckIn = false;
      _eventCheckInRewardType = 'eventCurrency';
      _eventCheckInRewardAmountController.text = '10';
      _eventHasTasks = true;
      _eventHasMilestones = true;
      _eventHasShop = true;
      _eventHasMemory = true;
      _eventTaskDrafts.clear();
      _eventMilestoneDrafts.clear();
      _eventShopDrafts.clear();
      _eventMemoryDrafts.clear();
    });
  }


  Map<String, dynamic> _eventZhHantContent({
    required String name,
    required String subtitle,
    required String description,
    required String currencyName,
  }) {
    return <String, dynamic>{
      'name': name,
      'subtitle': subtitle,
      'description': description,
      'currencyName': currencyName,
    };
  }

  Future<Map<String, dynamic>> _translateReusableEventContent({
    required String name,
    required String subtitle,
    required String description,
    required String currencyName,
  }) async {
    final fallback = <String, dynamic>{
      'event': <String, dynamic>{
        'zh_Hant': _eventZhHantContent(
          name: name,
          subtitle: subtitle,
          description: description,
          currencyName: currencyName,
        ),
      },
      'tasks': _eventTaskDrafts
          .map((item) => <String, dynamic>{
        'zh_Hant': <String, dynamic>{
          if (item['title'] != null) 'title': item['title'].toString(),
          if (item['description'] != null)
            'description': item['description'].toString(),
        },
      })
          .toList(),
      'milestones': _eventMilestoneDrafts
          .map((item) => <String, dynamic>{
        'zh_Hant': <String, dynamic>{
          if (item['title'] != null) 'title': item['title'].toString(),
          if (item['description'] != null)
            'description': item['description'].toString(),
        },
      })
          .toList(),
      'shopItems': _eventShopDrafts
          .map((item) => <String, dynamic>{
        'zh_Hant': <String, dynamic>{
          if (item['title'] != null) 'title': item['title'].toString(),
          if (item['name'] != null) 'name': item['name'].toString(),
          if (item['description'] != null)
            'description': item['description'].toString(),
        },
      })
          .toList(),
      'memories': _eventMemoryDrafts
          .map((memory) => <String, dynamic>{
        'zh_Hant': <String, dynamic>{
          if (memory['title'] != null)
            'title': memory['title'].toString(),
          if (memory['subtitle'] != null)
            'subtitle': memory['subtitle'].toString(),
          if (memory['description'] != null)
            'description': memory['description'].toString(),
        },
        'scenes': ((memory['scenes'] is List)
            ? (memory['scenes'] as List)
            .whereType<Map>()
            .map((scene) => <String, dynamic>{
          'zh_Hant': <String, dynamic>{
            if (scene['text'] != null)
              'text': scene['text'].toString(),
          },
        })
            .toList()
            : <Map<String, dynamic>>[]),
      })
          .toList(),
    };

    try {
      final callable = _usAdminFunctions.httpsCallable(
        'translateEventContentUs',
        options: HttpsCallableOptions(
          timeout: const Duration(minutes: 5),
        ),
      );

      final result = await callable.call({
        'sourceLocale': 'zh_Hant',
        'event': {
          'name': name,
          'subtitle': subtitle,
          'description': description,
          'currencyName': currencyName,
        },
        'tasks': _eventTaskDrafts,
        'milestones': _eventMilestoneDrafts,
        'shopItems': _eventShopDrafts,
        'memories': _eventMemoryDrafts,
      });

      final data = result.data is Map
          ? Map<String, dynamic>.from(result.data as Map)
          : <String, dynamic>{};

      final rawLocalized = data['localized'];
      if (rawLocalized is! Map) {
        return fallback;
      }

      final localized = Map<String, dynamic>.from(rawLocalized);

      // 無論後端回什麼，都強制保留繁中原文當 fallback。
      final eventMap = localized['event'] is Map
          ? Map<String, dynamic>.from(localized['event'] as Map)
          : <String, dynamic>{};
      eventMap['zh_Hant'] = fallback['event']['zh_Hant'];
      localized['event'] = eventMap;

      return localized;
    } catch (error, stackTrace) {
      debugPrint('⚠️ 活動自動翻譯失敗，先以繁中內容儲存：$error');
      debugPrintStack(stackTrace: stackTrace);
      return fallback;
    }
  }

  Map<String, dynamic> _localizedListItem(
      dynamic rawList,
      int index,
      Map<String, dynamic> fallback,
      ) {
    if (rawList is List && index >= 0 && index < rawList.length) {
      final raw = rawList[index];
      if (raw is Map) {
        final result = Map<String, dynamic>.from(raw);
        result['zh_Hant'] = fallback;
        return result;
      }
    }

    return <String, dynamic>{
      'zh_Hant': fallback,
    };
  }

  Future<void> _saveReusableEvent() async {
    if (_isSavingEvent) return;

    final name = _eventNameController.text.trim();
    final subtitle = _eventSubtitleController.text.trim();
    final description = _eventDescriptionController.text.trim();
    final currencyName = _eventCurrencyNameController.text.trim();
    final currencyIcon = _eventCurrencyIconController.text.trim();

    String eventId = _editingReusableEventId ?? _eventSlugify(_eventIdController.text);
    if (eventId.isEmpty) {
      eventId = 'event_${DateTime.now().millisecondsSinceEpoch}';
    }

    if (_eventAdminOnly && !isAdminTestEvent(eventId)) eventId = '$eventTestPrefix$eventId';
    if (!_eventAdminOnly && isAdminTestEvent(eventId)) {
      ToastUtils.showCenterToast(context, '公開活動不可使用管理員測試 ID', isError: true);
      return;
    }

    if (name.isEmpty) {
      ToastUtils.showCenterToast(context, '請輸入活動名稱', isError: true);
      return;
    }

    if (!_eventEndAt.isAfter(_eventStartAt)) {
      ToastUtils.showCenterToast(
        context,
        '活動結束時間必須晚於開始時間',
        isError: true,
      );
      return;
    }

    if (currencyName.isEmpty) {
      ToastUtils.showCenterToast(context, '請輸入活動貨幣名稱', isError: true);
      return;
    }

    final checkInAmount = int.tryParse(_eventCheckInRewardAmountController.text.trim());
    if (_eventHasCheckIn && (checkInAmount == null || checkInAmount < 1 ||
        checkInAmount > (_eventCheckInRewardType == 'flowerPoints' ? 10000 : 100000))) {
      ToastUtils.showCenterToast(context, '每日簽到獎勵數量不正確', isError: true);
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(_editingReusableEventId == null ? '儲存活動' : '更新活動'),
        content: Text(
          '活動：$name\n'
              '活動 ID：$eventId\n'
              '開放對象：${_eventAdminOnly ? '僅管理員' : '全體玩家'}\n'
              '開始：${_formatRewardDateTime(_eventStartAt)}\n'
              '結束：${_formatRewardDateTime(_eventEndAt)}\n'
              '任務：${_eventTaskDrafts.length} 個\n'
              '里程碑：${_eventMilestoneDrafts.length} 個\n'
              '商品：${_eventShopDrafts.length} 個\n'
              '限定回憶：${_eventMemoryDrafts.length} 篇\n'
              '每日簽到：${_eventHasCheckIn ? '${checkInAmount ?? 0} ${_eventCheckInRewardType == 'flowerPoints' ? '朵花花' : currencyName}' : '關閉'}\n\n'
              '儲存後 App 會依 isActive 與活動期間自動判斷是否顯示。',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(_editingReusableEventId == null ? '確認儲存' : '確認更新'),
          ),
        ],
      ),
    ) ??
        false;

    if (!confirmed || !mounted) return;

    setState(() => _isSavingEvent = true);

    try {
      final localized = await _translateReusableEventContent(
        name: name,
        subtitle: subtitle,
        description: description,
        currencyName: currencyName,
      );

      final db = FirebaseFirestore.instance;
      final eventRef = _eventAdminCollection().doc(eventId);

      final existing = await eventRef.get();
      if (_editingReusableEventId == null && existing.exists) {
        throw StateError('活動 ID 已存在，請使用新 ID 或載入原活動編輯');
      }
      final existingChildren = await Future.wait([
        eventRef.collection('tasks').get(),
        eventRef.collection('milestones').get(),
        eventRef.collection('shop_items').get(),
      ]);
      final existingMemories = await eventRef.collection('memories').get();
      final existingSceneSnapshots = <QuerySnapshot<Map<String, dynamic>>>[];
      for (final memoryDoc in existingMemories.docs) {
        existingSceneSnapshots.add(await memoryDoc.reference.collection('scenes').get());
      }
      final batch = db.batch();

      // 編輯既有活動時，先移除舊的草稿型子集合再依目前畫面重建，
      // 避免刪掉任務/里程碑/商品後，舊文件殘留在 Firestore。
      for (final childSnapshot in existingChildren) {
        for (final childDoc in childSnapshot.docs) {
          batch.delete(childDoc.reference);
        }
      }
      for (final sceneSnapshot in existingSceneSnapshots) {
        for (final sceneDoc in sceneSnapshot.docs) {
          batch.delete(sceneDoc.reference);
        }
      }
      for (final memoryDoc in existingMemories.docs) {
        batch.delete(memoryDoc.reference);
      }

      batch.set(
        eventRef,
        {
          'eventId': eventId,
          'name': name,
          'subtitle': subtitle,
          'description': description,
          // 動態活動文案不寫死在 l10n；各語系跟著活動資料一起存。
          // 舊欄位 name/subtitle/description/currencyName 繼續保留，舊版 App 可照常讀。
          'content': localized['event'] is Map
              ? Map<String, dynamic>.from(localized['event'] as Map)
              : <String, dynamic>{
            'zh_Hant': _eventZhHantContent(
              name: name,
              subtitle: subtitle,
              description: description,
              currencyName: currencyName,
            ),
          },
          'isActive': _eventIsActive,
          'audience': _eventAdminOnly ? 'admin_only' : 'all',
          'startAt': Timestamp.fromDate(_eventStartAt),
          'endAt': Timestamp.fromDate(_eventEndAt),
          'bannerImageUrl': _eventBannerUrlController.text.trim(),
          'heroImageUrl': _eventHeroUrlController.text.trim(),
          'shopHeroImageUrl': _eventShopHeroUrlController.text.trim(),
          'theme': {
            'accentColor': _eventAccentColorController.text.trim(),
            'accentColor2': _eventAccentColorLightController.text.trim(),
            'accentColorLight': _eventAccentColorLightController.text.trim(),
            'pageBackgroundColor': _eventBackgroundColorController.text.trim(),
            'backgroundColor': _eventBackgroundColorController.text.trim(),
            'cardColor': _eventCardColorController.text.trim(),
            'textPrimaryColor': _eventTextPrimaryColorController.text.trim(),
            'textSecondaryColor': _eventTextSecondaryColorController.text.trim(),
            'textMutedColor': _eventTextMutedColorController.text.trim(),
          },
          'decorations': {
            'tasksHeaderIconUrl': _eventTasksHeaderIconUrlController.text.trim(),
            'milestonesHeaderIconUrl': _eventMilestonesHeaderIconUrlController.text.trim(),
            'memoryCardImageUrl': _eventMemoryCardImageUrlController.text.trim(),
            'shopCardImageUrl': _eventShopCardImageUrlController.text.trim(),
            'infoHeaderIconUrl': _eventInfoHeaderIconUrlController.text.trim(),
            'pageTopLeftUrl': _eventPageTopLeftUrlController.text.trim(),
            'pageTopRightUrl': _eventPageTopRightUrlController.text.trim(),
            'progressDecorationUrl': _eventProgressDecorationUrlController.text.trim(),
            'infoDecorationUrl': _eventInfoDecorationUrlController.text.trim(),
            'pageBottomLeftUrl': _eventPageBottomLeftUrlController.text.trim(),
            'pageBottomRightUrl': _eventPageBottomRightUrlController.text.trim(),
          },
          // 舊版活動頁仍可直接讀這兩個欄位。
          'memoryFeatureImageUrl': _eventMemoryCardImageUrlController.text.trim(),
          'shopFeatureImageUrl': _eventShopCardImageUrlController.text.trim(),
          'currencyName': currencyName,
          'currencyIcon': currencyIcon,
          'dailyCheckIn': <String, dynamic>{
            'enabled': _eventHasCheckIn,
            'rewardType': _eventCheckInRewardType,
            'rewardAmount': _eventHasCheckIn ? checkInAmount : 0,
          },
          'hasTasks': _eventHasTasks,
          'hasMilestones': _eventHasMilestones,
          'hasShop': _eventHasShop,
          'hasMemory': _eventHasMemory,
          'updatedAt': FieldValue.serverTimestamp(),
          if (!existing.exists) 'createdAt': FieldValue.serverTimestamp(),
          'createdBy': FirebaseAuth.instance.currentUser?.uid ?? '',
        },
        SetOptions(merge: true),
      );

      // 任務 ID 代表永久進度身分，不能再依排序產生 task_1、task_2。
      // 修改任務類型/目標或管理員指定重新開始時，改用新 ID；
      // 其他編輯（例如文案、排序）保留原 ID 與玩家已領取紀錄。
      for (int i = 0; i < _eventTaskDrafts.length; i++) {
        final item = _eventTaskDrafts[i];
        final oldId = (item['_docId'] ?? '').toString().trim();
        final oldType = (item['_originalTaskType'] ?? '').toString();
        final oldTarget = int.tryParse((item['_originalTarget'] ?? '').toString()) ?? 1;
        final newType = (item['taskType'] ?? 'any_chat').toString();
        final newTarget = int.tryParse((item['target'] ?? '1').toString()) ?? 1;
        final mustRenew = item['_resetProgress'] == true ||
            (oldId.isNotEmpty && ((oldType.isNotEmpty && oldType != newType) || oldTarget != newTarget));
        final taskDocId = oldId.isNotEmpty && !mustRenew
            ? oldId
            : 'task_${DateTime.now().microsecondsSinceEpoch}_$i';
        final ref = eventRef.collection('tasks').doc(taskDocId);
        final fallbackContent = <String, dynamic>{
          if (item['title'] != null) 'title': item['title'].toString(),
          if (item['description'] != null)
            'description': item['description'].toString(),
        };
        final storedItem = Map<String, dynamic>.from(item)
          ..remove('_docId')
          ..remove('_originalTaskType')
          ..remove('_originalTarget')
          ..remove('_resetProgress');
        batch.set(ref, {
          ...storedItem,
          'content': _localizedListItem(
            localized['tasks'],
            i,
            fallbackContent,
          ),
          'order': i + 1,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }

      for (int i = 0; i < _eventMilestoneDrafts.length; i++) {
        final item = _eventMilestoneDrafts[i];
        final ref = eventRef.collection('milestones').doc('milestone_${i + 1}');
        final fallbackContent = <String, dynamic>{
          if (item['title'] != null) 'title': item['title'].toString(),
          if (item['description'] != null)
            'description': item['description'].toString(),
        };
        batch.set(ref, {
          ...item,
          'content': _localizedListItem(
            localized['milestones'],
            i,
            fallbackContent,
          ),
          'order': i + 1,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }

      for (int i = 0; i < _eventShopDrafts.length; i++) {
        final item = _eventShopDrafts[i];
        final ref = eventRef.collection('shop_items').doc('item_${i + 1}');
        final fallbackContent = <String, dynamic>{
          if (item['title'] != null) 'title': item['title'].toString(),
          if (item['name'] != null) 'name': item['name'].toString(),
          if (item['description'] != null)
            'description': item['description'].toString(),
        };
        batch.set(ref, {
          ...item,
          'content': _localizedListItem(
            localized['shopItems'],
            i,
            fallbackContent,
          ),
          'order': i + 1,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }


      for (int i = 0; i < _eventMemoryDrafts.length; i++) {
        final memory = Map<String, dynamic>.from(_eventMemoryDrafts[i]);
        final rawScenes = memory.remove('scenes');
        final stableMemoryId = memory.remove('memoryId')?.toString();

        final localizedMemories = localized['memories'];
        final rawLocalizedMemory =
        localizedMemories is List && i < localizedMemories.length
            ? localizedMemories[i]
            : null;
        final localizedMemory = rawLocalizedMemory is Map
            ? Map<String, dynamic>.from(rawLocalizedMemory)
            : <String, dynamic>{};
        final localizedScenes = localizedMemory.remove('scenes');

        final memoryFallback = <String, dynamic>{
          if (memory['title'] != null) 'title': memory['title'].toString(),
          if (memory['subtitle'] != null)
            'subtitle': memory['subtitle'].toString(),
          if (memory['description'] != null)
            'description': memory['description'].toString(),
        };
        localizedMemory['zh_Hant'] = memoryFallback;

        final memoryRef = eventRef.collection('memories').doc(stableMemoryId == null || stableMemoryId.isEmpty ? eventRef.collection('memories').doc().id : stableMemoryId);
        batch.set(memoryRef, {
          ...memory,
          'content': localizedMemory,
          'order': i + 1,
          'updatedAt': FieldValue.serverTimestamp(),
        });

        final scenes = rawScenes is List
            ? rawScenes.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList()
            : <Map<String, dynamic>>[];
        for (int j = 0; j < scenes.length; j++) {
          final scene = Map<String, dynamic>.from(scenes[j]);
          scene.remove('sceneId');

          final sceneFallback = <String, dynamic>{
            if (scene['text'] != null) 'text': scene['text'].toString(),
          };

          final localizedScene = _localizedListItem(
            localizedScenes,
            j,
            sceneFallback,
          );

          final sceneRef = memoryRef.collection('scenes').doc('scene_${j + 1}');
          batch.set(sceneRef, {
            ...scene,
            'content': localizedScene,
            'order': j + 1,
            'updatedAt': FieldValue.serverTimestamp(),
          });
        }
      }

      await batch.commit();

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        _editingReusableEventId == null
            ? '活動「$name」已儲存'
            : '活動「$name」已更新',
        customIcon: _editingReusableEventId == null
            ? Icons.celebration_rounded
            : Icons.check_circle_outline_rounded,
      );

      setState(() {
        _editingReusableEventId = eventId;
        _eventIdController.text = eventId;
      });
    } catch (error, stackTrace) {
      debugPrint('❌ 儲存通用活動失敗：$error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '儲存活動失敗：$error',
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() => _isSavingEvent = false);
      }
    }
  }

  Future<void> _toggleReusableEvent(
      DocumentReference<Map<String, dynamic>> ref,
      bool active,
      ) async {
    try {
      await ref.set({
        'isActive': active,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      if (!mounted) return;
      ToastUtils.showCenterToast(
        context,
        active ? '活動已啟用' : '活動已停用',
        customIcon: active ? Icons.play_circle_fill_rounded : Icons.pause_circle_rounded,
      );
    } catch (error) {
      if (!mounted) return;
      ToastUtils.showCenterToast(
        context,
        '更新活動狀態失敗：$error',
        isError: true,
      );
    }
  }

  Widget _buildEventDraftList({
    required String title,
    required String type,
    required List<Map<String, dynamic>> items,
  }) {
    final theme = Theme.of(context);

    String itemText(Map<String, dynamic> item) {
      if (type == 'task') {
        final target = item['target'] ?? 1;
        return '${item['title']}  ·  $target 次  ·  +${item['rewardAmount']}';
      }
      if (type == 'milestone') {
        return '${item['target']}  ·  ${item['title']}';
      }
      final rawMax = item['maxRedemptions'];
      final maxRedemptions = rawMax is num
          ? rawMax.toInt()
          : int.tryParse(rawMax?.toString() ?? '') ??
          (item['limitOne'] == true ? 1 : 0);
      final limitText = maxRedemptions > 0
          ? '每人最多 $maxRedemptions 次'
          : '無限次';
      if (item['itemType'] == 'flower') {
        return '${item['name']}  ·  ${item['price']}  ·  花花 ×${item['rewardAmount'] ?? 0}  ·  $limitText';
      }
      return '${item['name']}  ·  ${item['price']}  ·  $limitText';
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: GoogleFonts.notoSerifTc(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                FilledButton.tonalIcon(
                  onPressed: () => _addEventDraftItem(type),
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('新增'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (items.isEmpty)
              Text(
                '尚未新增',
                style: GoogleFonts.notoSerifTc(
                  fontSize: 12,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.45),
                ),
              )
            else
              ...List.generate(items.length, (index) {
                final item = items[index];
                return ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    itemText(item),
                    style: GoogleFonts.notoSerifTc(fontSize: 12.5),
                  ),
                  trailing: Wrap(
                    spacing: 0,
                    children: [
                      IconButton(
                        tooltip: '編輯',
                        onPressed: () async {
                          final edited = await _showEventItemDialog(
                            type: type,
                            initial: Map<String, dynamic>.from(item),
                          );
                          if (edited == null || !mounted) return;
                          setState(() {
                            items[index] = <String, dynamic>{
                              ...item,
                              ...edited,
                            };
                          });
                        },
                        icon: const Icon(Icons.edit_outlined, size: 18),
                      ),
                      IconButton(
                        tooltip: '移除',
                        onPressed: () {
                          setState(() => items.removeAt(index));
                        },
                        icon: const Icon(Icons.close_rounded, size: 18),
                      ),
                    ],
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }


  Color _eventColorFromText(String raw, Color fallback) {
    var value = raw.trim().replaceAll('#', '');
    if (value.length == 6) value = 'FF$value';
    if (value.length != 8) return fallback;
    try {
      return Color(int.parse(value, radix: 16));
    } catch (_) {
      return fallback;
    }
  }

  String _eventColorToHex(Color color) {
    final value = color.toARGB32() & 0xFFFFFF;
    return '#${value.toRadixString(16).padLeft(6, '0').toUpperCase()}';
  }

  Future<void> _pickEventThemeColor({
    required TextEditingController controller,
    required String title,
  }) async {
    final fallback = Theme.of(context).colorScheme.primary;
    Color selected = _eventColorFromText(controller.text, fallback);
    HSVColor hsv = HSVColor.fromColor(selected);

    const presets = <Color>[
      Color(0xFF8D6CC4), Color(0xFFA888D9), Color(0xFFC7B0ED),
      Color(0xFFE6D7FA), Color(0xFF6B5B95), Color(0xFF5B4B8A),
      Color(0xFFD88FA3), Color(0xFFF0B7C7), Color(0xFFFFD6E2),
      Color(0xFFE7A66D), Color(0xFFF2C48D), Color(0xFFF7D8A8),
      Color(0xFF7DAE9B), Color(0xFFA8CFBA), Color(0xFFD5E9DE),
      Color(0xFF6E9FBF), Color(0xFF9CC4DD), Color(0xFFD6EAF5),
      Color(0xFF4D435F), Color(0xFF766A8A), Color(0xFFB5ACBF),
      Color(0xFFF8F5FC), Color(0xFFFFFFFF), Color(0xFFF4EFE8),
    ];

    final picked = await showDialog<Color>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            void updateHsv(HSVColor next) {
              setDialogState(() {
                hsv = next;
                selected = hsv.toColor();
              });
            }

            return AlertDialog(
              title: Text(title),
              content: SizedBox(
                width: 520,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 58,
                            height: 58,
                            decoration: BoxDecoration(
                              color: selected,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: Colors.black12),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              _eventColorToHex(selected),
                              style: GoogleFonts.notoSerifTc(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text('常用色', style: GoogleFonts.notoSerifTc(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: presets.map((color) {
                          final active = _eventColorToHex(color) == _eventColorToHex(selected);
                          return InkWell(
                            onTap: () {
                              setDialogState(() {
                                selected = color;
                                hsv = HSVColor.fromColor(color);
                              });
                            },
                            borderRadius: BorderRadius.circular(999),
                            child: Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: color,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: active ? Colors.black87 : Colors.black12,
                                  width: active ? 2.2 : 1,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 18),
                      Text('色相', style: GoogleFonts.notoSerifTc(fontWeight: FontWeight.w700)),
                      Slider(
                        min: 0,
                        max: 360,
                        value: hsv.hue,
                        onChanged: (value) => updateHsv(hsv.withHue(value)),
                      ),
                      Text('鮮豔度', style: GoogleFonts.notoSerifTc(fontWeight: FontWeight.w700)),
                      Slider(
                        min: 0,
                        max: 1,
                        value: hsv.saturation,
                        onChanged: (value) => updateHsv(hsv.withSaturation(value)),
                      ),
                      Text('明暗', style: GoogleFonts.notoSerifTc(fontWeight: FontWeight.w700)),
                      Slider(
                        min: 0,
                        max: 1,
                        value: hsv.value,
                        onChanged: (value) => updateHsv(hsv.withValue(value)),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('取消'),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(dialogContext).pop(selected),
                  child: const Text('套用顏色'),
                ),
              ],
            );
          },
        );
      },
    );

    if (picked == null || !mounted) return;
    setState(() {
      controller.text = _eventColorToHex(picked);
    });
  }

  Widget _eventColorField({
    required String label,
    required TextEditingController controller,
    required String hint,
  }) {
    final fallback = Theme.of(context).colorScheme.primary;
    final color = _eventColorFromText(controller.text, fallback);
    return SizedBox(
      width: 210,
      child: TextField(
        controller: controller,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: const OutlineInputBorder(),
          prefixIcon: Padding(
            padding: const EdgeInsets.all(11),
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black12),
              ),
            ),
          ),
          suffixIcon: IconButton(
            tooltip: '選顏色',
            icon: const Icon(Icons.palette_outlined),
            onPressed: () => _pickEventThemeColor(
              controller: controller,
              title: '選擇$label',
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEventThemePreview() {
    final colors = Theme.of(context).colorScheme;
    final accent = _eventColorFromText(
      _eventAccentColorController.text,
      colors.primary,
    );
    final accent2 = _eventColorFromText(
      _eventAccentColorLightController.text,
      Color.lerp(accent, Colors.white, 0.62)!,
    );
    final background = _eventColorFromText(
      _eventBackgroundColorController.text,
      colors.surface,
    );
    final card = _eventColorFromText(
      _eventCardColorController.text,
      colors.surface,
    );
    final textPrimary = _eventColorFromText(
      _eventTextPrimaryColorController.text,
      const Color(0xFF3B3340),
    );
    final textSecondary = _eventColorFromText(
      _eventTextSecondaryColorController.text,
      const Color(0xFF6F6673),
    );
    final textMuted = _eventColorFromText(
      _eventTextMutedColorController.text,
      const Color(0xFF948A98),
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accent.withValues(alpha: 0.18)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '主題預覽',
                style: GoogleFonts.notoSerifTc(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: accent,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: accent2,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '剩餘 12 天',
                  style: GoogleFonts.notoSerifTc(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: card,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: accent.withValues(alpha: 0.08),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _eventNameController.text.trim().isEmpty
                      ? '萬聖奇遇夜'
                      : _eventNameController.text.trim(),
                  style: GoogleFonts.notoSerifTc(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '這是一段活動次要說明文字',
                  style: GoogleFonts.notoSerifTc(
                    fontSize: 11.5,
                    color: textSecondary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '日期、備註等淡化資訊',
                  style: GoogleFonts.notoSerifTc(
                    fontSize: 10.5,
                    color: textMuted,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(99),
                        child: LinearProgressIndicator(
                          minHeight: 7,
                          value: 0.62,
                          backgroundColor: accent.withValues(alpha: 0.10),
                          valueColor: AlwaysStoppedAnimation<Color>(accent),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '南瓜糖 128',
                        style: GoogleFonts.notoSerifTc(
                          fontWeight: FontWeight.w700,
                          color: accent,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '這裡預覽活動主色、背景／卡片底色，以及主要、次要、淡化文字色；儲存後前端活動頁會使用同一組設定。',
            style: GoogleFonts.notoSerifTc(
              fontSize: 11,
              color: colors.onSurface.withValues(alpha: 0.55),
            ),
          ),
        ],
      ),
    );
  }

  // 活動素材純本機預覽：不寫入 Storage、Firestore 或活動商店草稿。
  // 圖片使用 ImagePicker 的 bytes，支援 Web / Android / iOS 後台。
  Future<void> _showEventAvatarFramePreview() async {
    Uint8List? frameBytes;
    String frameLabel = '尚未選擇頭像框';
    double frameSize = 106;
    bool showFrame = true;
    bool selecting = false;
    final uid = FirebaseAuth.instance.currentUser?.uid;
    final avatarFuture = uid == null ? null
        : FirebaseFirestore.instance.collection('users').doc(uid).get();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, updatePreview) {
          Future<void> pickFrame() async {
            if (selecting) return;
            updatePreview(() => selecting = true);
            try {
              final image = await ImagePicker().pickImage(source: ImageSource.gallery);
              if (image == null) return;
              final bytes = await image.readAsBytes();
              if (!dialogContext.mounted) return;
              updatePreview(() {
                frameBytes = bytes;
                frameLabel = image.name;
                showFrame = true;
              });
            } catch (error) {
              debugPrint('活動頭像框本機預覽讀圖失敗：$error');
              if (dialogContext.mounted) {
                ScaffoldMessenger.of(dialogContext).showSnackBar(
                  const SnackBar(content: Text('讀取圖片失敗，請重新選擇 PNG')),
                );
              }
            } finally {
              if (dialogContext.mounted) updatePreview(() => selecting = false);
            }
          }

          Widget avatarPreview(String avatarPath) {
            Widget avatar;
            if (avatarPath.startsWith('https://') || avatarPath.startsWith('http://')) {
              avatar = Image.network(avatarPath, width: 94, height: 94,
                  fit: BoxFit.cover, errorBuilder: (_, __, ___) =>
                  const Icon(Icons.person_rounded, size: 44));
            } else if (avatarPath.startsWith('assets/')) {
              avatar = Image.asset(avatarPath, width: 94, height: 94,
                  fit: BoxFit.cover, errorBuilder: (_, __, ___) =>
                  const Icon(Icons.person_rounded, size: 44));
            } else {
              avatar = const Icon(Icons.person_rounded, size: 44);
            }
            return SizedBox(
              width: 176, height: 176,
              child: Stack(alignment: Alignment.center, children: [
                Container(
                  width: 94, height: 94,
                  clipBehavior: Clip.antiAlias,
                  decoration: const BoxDecoration(shape: BoxShape.circle,
                      color: Color(0xFFEDE4F4)),
                  child: avatar,
                ),
                if (showFrame && frameBytes != null)
                  IgnorePointer(child: Image.memory(frameBytes!,
                      width: frameSize, height: frameSize, fit: BoxFit.contain,
                      gaplessPlayback: true)),
              ]),
            );
          }

          return AlertDialog(
            title: const Text('活動頭像框｜管理員預覽'),
            content: SizedBox(
              width: 440,
              child: SingleChildScrollView(
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  const Text('只在這個視窗顯示，不上傳圖片、不建立商品、不發放收藏。',
                      style: TextStyle(fontSize: 12, color: Colors.grey)),
                  const SizedBox(height: 14),
                  if (uid != null)
                    FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                      future: avatarFuture,
                      builder: (context, snapshot) => avatarPreview(
                        (snapshot.data?.data()?['avatarPath'] ??
                            FirebaseAuth.instance.currentUser?.photoURL ??
                            'assets/images/avatar1.webp').toString(),
                      ),
                    )
                  else avatarPreview('assets/images/avatar1.webp'),
                  const SizedBox(height: 8),
                  Text(frameLabel, maxLines: 2, overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12)),
                  const SizedBox(height: 10),
                  SizedBox(width: double.infinity, child: OutlinedButton.icon(
                    onPressed: selecting ? null : pickFrame,
                    icon: const Icon(Icons.add_photo_alternate_outlined),
                    label: Text(selecting ? '選擇中…' : '選擇本機 PNG 頭像框'),
                  )),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: const Text('顯示頭像框'),
                    value: showFrame,
                    onChanged: (value) => updatePreview(() => showFrame = value),
                  ),
                  Row(children: [
                    const Text('框大小', style: TextStyle(fontSize: 13)),
                    const Spacer(),
                    Text('${frameSize.round()} px', style: const TextStyle(fontSize: 13)),
                  ]),
                  Slider(
                    value: frameSize, min: 96, max: 140, divisions: 22,
                    label: '${frameSize.round()} px',
                    onChanged: (value) => updatePreview(() => frameSize = value),
                  ),
                  TextButton(onPressed: () => updatePreview(() => frameSize = 106),
                      child: const Text('恢復目前 106 px')),
                  const Text('頭像固定為 94 px；調整僅供預覽，不會改動正式 App。',
                      style: TextStyle(fontSize: 11, color: Colors.grey)),
                ]),
              ),
            ),
            actions: [TextButton(onPressed: () => Navigator.of(dialogContext).pop(),
                child: const Text('關閉'))],
          );
        },
      ),
    );
  }

  Widget _buildEventMaterialPreviewCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Row(children: [
            Icon(Icons.preview_outlined), SizedBox(width: 8),
            Expanded(child: Text('活動素材預覽（不公開）',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700))),
          ]),
          const SizedBox(height: 8),
          const Text('從裝置選擇 PNG，套在目前管理員的頭像上預覽大小。'
              '不會新增商店商品，也不會讓玩家看到。',
              style: TextStyle(fontSize: 12)),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _showEventAvatarFramePreview,
            icon: const Icon(Icons.account_circle_outlined),
            label: const Text('預覽頭像框'),
          ),
        ]),
      ),
    );
  }

  Widget _buildReusableEventAdminTab() {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      key: ValueKey(_eventAdminOnly),
      stream: _eventAdminCollection()
          .orderBy('startAt', descending: true)
          .limit(30)
          .snapshots(),
      builder: (context, snapshot) {
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 80),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.auto_awesome_rounded, color: colors.primary),
                        const SizedBox(width: 9),
                        Expanded(
                          child: Text(
                            _editingReusableEventId == null
                                ? '新增通用活動'
                                : '編輯活動：${_eventNameController.text.isEmpty ? _editingReusableEventId : _eventNameController.text}',
                            style: GoogleFonts.notoSerifTc(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        if (_editingReusableEventId != null)
                          TextButton.icon(
                            onPressed: _isSavingEvent ? null : _resetReusableEventEditor,
                            icon: const Icon(Icons.add_rounded),
                            label: const Text('新增活動'),
                          ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    Text(
                      '測試活動獨立儲存，只有管理員能讀取；公開活動依啟用狀態與時間顯示。',
                      style: GoogleFonts.notoSerifTc(
                        fontSize: 12,
                        height: 1.55,
                        color: colors.onSurface.withValues(alpha: 0.58),
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<bool>(
                      value: _eventAdminOnly,
                      decoration: const InputDecoration(labelText: '活動開放對象', border: OutlineInputBorder()),
                      items: const [
                        DropdownMenuItem(value: true, child: Text('僅管理員（測試）')),
                        DropdownMenuItem(value: false, child: Text('全體玩家')),
                      ],
                      onChanged: _isSavingEvent || _editingReusableEventId != null ? null : (value) {
                        if (value != null) setState(() => _eventAdminOnly = value);
                      },
                    ),
                    if (_eventAdminOnly && _editingReusableEventId != null)
                      OutlinedButton.icon(
                        onPressed: _isSavingEvent ? null : () {
                          setState(() {
                            _editingReusableEventId = null;
                            _eventAdminOnly = false;
                            _eventIdController.clear();
                            _eventIsActive = false;
                          });
                        },
                        icon: const Icon(Icons.copy_outlined),
                        label: const Text('複製為公開活動草稿（預設停用）'),
                      ),
                    const SizedBox(height: 18),
                    TextField(
                      controller: _eventIdController,
                      readOnly: _editingReusableEventId != null,
                      decoration: InputDecoration(
                        labelText: '活動 ID（英文，可留空自動產生）',
                        hintText: '例如 halloween_2026',
                        helperText: _editingReusableEventId == null
                            ? null
                            : '編輯既有活動時不允許變更 ID，避免建立成另一個活動。',
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _eventNameController,
                      decoration: const InputDecoration(
                        labelText: '活動名稱',
                        hintText: '例如：萬聖奇遇夜',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _eventSubtitleController,
                      decoration: const InputDecoration(
                        labelText: '活動副標',
                        hintText: '例如：與他一起蒐集南瓜糖，解鎖節日限定回憶',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _eventDescriptionController,
                      minLines: 3,
                      maxLines: 5,
                      decoration: const InputDecoration(
                        labelText: '活動說明',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _eventCurrencyNameController,
                            decoration: const InputDecoration(
                              labelText: '活動貨幣名稱',
                              hintText: '南瓜糖',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        SizedBox(
                          width: 120,
                          child: TextField(
                            controller: _eventCurrencyIconController,
                            decoration: const InputDecoration(
                              labelText: 'Icon',
                              hintText: '🎃',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _eventImageUploadField(
                      label: '推薦頁活動卡圖片',
                      slot: 'banner',
                      controller: _eventBannerUrlController,
                      aspectRatio: 16 / 6,
                    ),
                    const SizedBox(height: 14),
                    _eventImageUploadField(
                      label: '活動主頁主視覺',
                      slot: 'hero',
                      controller: _eventHeroUrlController,
                      aspectRatio: 16 / 9,
                    ),
                    const SizedBox(height: 14),
                    _eventImageUploadField(
                      label: '活動商店主圖片',
                      slot: 'shop_hero',
                      controller: _eventShopHeroUrlController,
                      aspectRatio: 16 / 9,
                    ),
                    const SizedBox(height: 18),
                    Text(
                      '活動主題色',
                      style: GoogleFonts.notoSerifTc(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        _eventColorField(
                          label: '主色',
                          controller: _eventAccentColorController,
                          hint: '#8D6CC4',
                        ),
                        _eventColorField(
                          label: '輔助淡色',
                          controller: _eventAccentColorLightController,
                          hint: '#E9DFF7',
                        ),
                        _eventColorField(
                          label: '頁面背景色',
                          controller: _eventBackgroundColorController,
                          hint: '#FBF8FF',
                        ),
                        _eventColorField(
                          label: '卡片底色',
                          controller: _eventCardColorController,
                          hint: '#FFFFFF',
                        ),
                        _eventColorField(
                          label: '主要文字色',
                          controller: _eventTextPrimaryColorController,
                          hint: '#3B3340',
                        ),
                        _eventColorField(
                          label: '次要文字色',
                          controller: _eventTextSecondaryColorController,
                          hint: '#6F6673',
                        ),
                        _eventColorField(
                          label: '淡化文字色',
                          controller: _eventTextMutedColorController,
                          hint: '#948A98',
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildEventThemePreview(),
                    const SizedBox(height: 18),
                    ExpansionTile(
                      tilePadding: EdgeInsets.zero,
                      childrenPadding: const EdgeInsets.only(bottom: 6),
                      leading: const Icon(Icons.auto_awesome_rounded),
                      title: const Text('活動裝飾圖片（選填）'),
                      subtitle: const Text('沒有上傳就使用預設 icon，不會留下空白。'),
                      children: [
                        _eventImageUploadField(
                          label: '今日任務標題裝飾',
                          slot: 'tasks_icon',
                          controller: _eventTasksHeaderIconUrlController,
                          aspectRatio: 1,
                        ),
                        const SizedBox(height: 12),
                        _eventImageUploadField(
                          label: '累積進度標題裝飾',
                          slot: 'milestones_icon',
                          controller: _eventMilestonesHeaderIconUrlController,
                          aspectRatio: 1,
                        ),
                        const SizedBox(height: 12),
                        _eventImageUploadField(
                          label: '限定回憶卡裝飾',
                          slot: 'memory_card',
                          controller: _eventMemoryCardImageUrlController,
                          aspectRatio: 4 / 3,
                        ),
                        const SizedBox(height: 12),
                        _eventImageUploadField(
                          label: '活動商店卡裝飾',
                          slot: 'shop_card',
                          controller: _eventShopCardImageUrlController,
                          aspectRatio: 4 / 3,
                        ),
                        const SizedBox(height: 12),
                        _eventImageUploadField(
                          label: '活動說明標題裝飾',
                          slot: 'info_icon',
                          controller: _eventInfoHeaderIconUrlController,
                          aspectRatio: 1,
                        ),
                        const SizedBox(height: 12),
                        _eventImageUploadField(
                          label: '頁面左上角裝飾',
                          slot: 'page_top_left',
                          controller: _eventPageTopLeftUrlController,
                          aspectRatio: 1,
                        ),
                        const SizedBox(height: 12),
                        _eventImageUploadField(
                          label: '頁面右上角裝飾',
                          slot: 'page_top_right',
                          controller: _eventPageTopRightUrlController,
                          aspectRatio: 1,
                        ),
                        const SizedBox(height: 12),
                        _eventImageUploadField(
                          label: '累積進度區裝飾',
                          slot: 'progress_decor',
                          controller: _eventProgressDecorationUrlController,
                          aspectRatio: 1,
                        ),
                        const SizedBox(height: 12),
                        _eventImageUploadField(
                          label: '活動說明區裝飾',
                          slot: 'info_decor',
                          controller: _eventInfoDecorationUrlController,
                          aspectRatio: 1,
                        ),
                        const SizedBox(height: 12),
                        _eventImageUploadField(
                          label: '頁面左下角裝飾',
                          slot: 'page_bottom_left',
                          controller: _eventPageBottomLeftUrlController,
                          aspectRatio: 1,
                        ),
                        const SizedBox(height: 12),
                        _eventImageUploadField(
                          label: '頁面右下角裝飾',
                          slot: 'page_bottom_right',
                          controller: _eventPageBottomRightUrlController,
                          aspectRatio: 1,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '選圖後會先依用途裁切，再上傳到 Firebase Storage；點縮圖可放大預覽。URL 欄位仍保留，方便必要時手動替換。',
                      style: GoogleFonts.notoSerifTc(
                        fontSize: 11,
                        color: colors.onSurface.withValues(alpha: 0.48),
                      ),
                    ),
                    const SizedBox(height: 14),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.play_circle_outline_rounded),
                      title: const Text('開始時間'),
                      subtitle: Text(_formatRewardDateTime(_eventStartAt)),
                      trailing: const Icon(Icons.edit_calendar_rounded),
                      onTap: () => _pickEventDateTime(isStart: true),
                    ),
                    const Divider(),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.event_busy_outlined),
                      title: const Text('結束時間'),
                      subtitle: Text(_formatRewardDateTime(_eventEndAt)),
                      trailing: const Icon(Icons.edit_calendar_rounded),
                      onTap: () => _pickEventDateTime(isStart: false),
                    ),
                    const SizedBox(height: 8),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('啟用活動'),
                      subtitle: const Text('仍須同時落在活動開始與結束時間內，玩家才看得到。'),
                      value: _eventIsActive,
                      onChanged: (value) {
                        setState(() => _eventIsActive = value);
                      },
                    ),
                    const SizedBox(height: 12),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('活動每日簽到'),
                      subtitle: const Text('獨立於一般每日簽到；台灣時間每日 00:00 重置。'),
                      value: _eventHasCheckIn,
                      onChanged: (value) => setState(() => _eventHasCheckIn = value),
                    ),
                    if (_eventHasCheckIn) ...[
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: _eventCheckInRewardType,
                        decoration: const InputDecoration(
                          labelText: '每日簽到獎勵類型',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'eventCurrency', child: Text('活動貨幣')),
                          DropdownMenuItem(value: 'flowerPoints', child: Text('花花點數')),
                        ],
                        onChanged: (value) {
                          if (value != null) setState(() => _eventCheckInRewardType = value);
                        },
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _eventCheckInRewardAmountController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: '每天領取數量',
                          helperText: _eventCheckInRewardType == 'flowerPoints'
                              ? '每位玩家每天 1～10000 朵花花'
                              : '每位玩家每天 1～100000 單位活動貨幣',
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text('發布後修改獎勵數量，只影響尚未簽到的日期。',
                          style: TextStyle(fontSize: 12)),
                    ],
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        FilterChip(
                          label: const Text('每日任務'),
                          selected: _eventHasTasks,
                          onSelected: (value) {
                            setState(() => _eventHasTasks = value);
                          },
                        ),
                        FilterChip(
                          label: const Text('累積獎勵'),
                          selected: _eventHasMilestones,
                          onSelected: (value) {
                            setState(() => _eventHasMilestones = value);
                          },
                        ),
                        FilterChip(
                          label: const Text('活動商店'),
                          selected: _eventHasShop,
                          onSelected: (value) {
                            setState(() => _eventHasShop = value);
                          },
                        ),
                        FilterChip(
                          label: const Text('限定回憶'),
                          selected: _eventHasMemory,
                          onSelected: (value) {
                            setState(() => _eventHasMemory = value);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            if (_eventHasTasks)
              _buildEventDraftList(
                title: '每日任務',
                type: 'task',
                items: _eventTaskDrafts,
              ),
            if (_eventHasTasks) const SizedBox(height: 12),
            if (_eventHasMilestones)
              _buildEventDraftList(
                title: '累積進度 / 里程碑',
                type: 'milestone',
                items: _eventMilestoneDrafts,
              ),
            if (_eventHasMilestones) const SizedBox(height: 12),
            _buildEventMaterialPreviewCard(),
            const SizedBox(height: 12),
            if (_eventHasShop)
              _buildEventDraftList(
                title: '活動商店商品',
                type: 'shop',
                items: _eventShopDrafts,
              ),
            if (_eventHasShop) const SizedBox(height: 12),
            if (_eventHasMemory) _buildEventMemoryDraftList(),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _isSavingEvent ? null : _saveReusableEvent,
                icon: _isSavingEvent
                    ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                    : const Icon(Icons.save_rounded),
                label: Text(
                  _isSavingEvent
                      ? '翻譯並儲存中…'
                      : (_editingReusableEventId == null ? '儲存活動' : '更新活動'),
                ),
              ),
            ),
            const SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: Text(
                    _eventAdminOnly ? '已建立的測試活動' : '已建立的公開活動',
                    style: GoogleFonts.notoSerifTc(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  '最多顯示 30 筆',
                  style: GoogleFonts.notoSerifTc(
                    fontSize: 11,
                    color: colors.onSurface.withValues(alpha: 0.42),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: CircularProgressIndicator(),
                ),
              )
            else if (snapshot.hasError)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Text('讀取活動失敗：${snapshot.error}'),
                ),
              )
            else if ((snapshot.data?.docs ?? []).isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(22),
                    child: Center(child: Text('目前還沒有活動頁')),
                  ),
                )
              else
                ...snapshot.data!.docs.map((doc) {
                  final data = doc.data();
                  final active = data['isActive'] == true;
                  final startAt = data['startAt'] is Timestamp
                      ? (data['startAt'] as Timestamp).toDate()
                      : null;
                  final endAt = data['endAt'] is Timestamp
                      ? (data['endAt'] as Timestamp).toDate()
                      : null;
                  final now = DateTime.now();

                  String status;
                  Color statusColor;

                  if (!active) {
                    status = '已停用';
                    statusColor = Colors.grey;
                  } else if (startAt != null && now.isBefore(startAt)) {
                    status = '尚未開始';
                    statusColor = Colors.blue;
                  } else if (endAt != null && now.isAfter(endAt)) {
                    status = '已結束';
                    statusColor = Colors.orange;
                  } else {
                    status = '進行中';
                    statusColor = Colors.green;
                  }

                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  data['name']?.toString() ?? doc.id,
                                  style: GoogleFonts.notoSerifTc(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: statusColor.withValues(alpha: 0.10),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  status,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: statusColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'ID：${doc.id}',
                            style: GoogleFonts.notoSerifTc(
                              fontSize: 11,
                              color: colors.onSurface.withValues(alpha: 0.48),
                            ),
                          ),
                          if (startAt != null || endAt != null) ...[
                            const SizedBox(height: 5),
                            Text(
                              '${startAt == null ? '—' : _formatRewardDateTime(startAt)}'
                                  ' ～ '
                                  '${endAt == null ? '—' : _formatRewardDateTime(endAt)}',
                              style: GoogleFonts.notoSerifTc(
                                fontSize: 11,
                                color: colors.onSurface.withValues(alpha: 0.48),
                              ),
                            ),
                          ],
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Wrap(
                              spacing: 6,
                              children: [
                                if (_eventAdminOnly)
                                  TextButton.icon(
                                    onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => EventPage(eventId: doc.id))),
                                    icon: const Icon(Icons.visibility_outlined),
                                    label: const Text('進入測試活動'),
                                  ),
                                TextButton.icon(
                                  onPressed: () => _loadReusableEventForEditing(doc),
                                  icon: const Icon(Icons.edit_rounded),
                                  label: const Text('編輯'),
                                ),
                                TextButton.icon(
                                  onPressed: () => _toggleReusableEvent(
                                    doc.reference,
                                    !active,
                                  ),
                                  icon: Icon(
                                    active
                                        ? Icons.pause_circle_outline_rounded
                                        : Icons.play_circle_outline_rounded,
                                  ),
                                  label: Text(active ? '停用' : '啟用'),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
          ],
        );
      },
    );
  }

  Widget _buildCampaignSegmentationPlaceholder() {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('分眾活動條件', style: GoogleFonts.notoSerifTc(fontSize: 16, fontWeight: FontWeight.w700)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: const [
                    Chip(label: Text('所有玩家')),
                    Chip(label: Text('指定玩家')),
                    Chip(label: Text('新玩家')),
                    Chip(label: Text('回流玩家')),
                    Chip(label: Text('月卡玩家')),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  '目前活動禮物已支援「管理員測試 / 所有玩家」。其他分眾條件與兌換碼需要 Cloud Functions 增加 eligibility / redeem 邏輯後才能安全啟用。',
                  style: GoogleFonts.notoSerifTc(fontSize: 12, height: 1.55),
                ),
                const SizedBox(height: 16),
                LinearProgressIndicator(value: 0.35, color: primary),
                const SizedBox(height: 8),
                const Text('基礎活動系統已完成，分眾與兌換碼待後端接入。'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAnalyticsTab() {
    return FutureBuilder<Map<String, dynamic>>(
      future: _dashboardFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        final data = <String, dynamic>{...?(snapshot.data), ..._dashboardExtras};
        final recommendation =
        Map<String, dynamic>.from(
          data['recommendationConversion'] ??
              <String, dynamic>{},
        );

        final recommendationClicks =
            (recommendation['clicks'] as num?)
                ?.toInt() ??
                0;

        final recommendationChatStarts =
            (recommendation['chatStarts']
            as num?)
                ?.toInt() ??
                0;

        final revenue =
        Map<String, dynamic>.from(
          data['revenue'] ??
              <String, dynamic>{},
        );

        final revenueTwd =
            (revenue['revenueTwd']
            as num?)
                ?.toDouble() ??
                0;

        final payingUsers =
            (revenue['payingUsers']
            as num?)
                ?.toInt() ??
                0;

        final arppuTwd =
        (revenue['arppuTwd']
        as num?)
            ?.toDouble();

        final recommendationRate =
        (recommendation['conversionRate']
        as num?)
            ?.toDouble();
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.error_outline_rounded,
                    size: 42,
                    color: Colors.redAccent,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '讀取分析資料失敗',
                    style: GoogleFonts.notoSerifTc(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${snapshot.error}',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.notoSerifTc(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        final retention =
        Map<String, dynamic>.from(
          data['retention'] ??
              <String, dynamic>{},
        );

        final d1 =
        Map<String, dynamic>.from(
          retention['d1'] ??
              <String, dynamic>{},
        );

        final d7 =
        Map<String, dynamic>.from(
          retention['d7'] ??
              <String, dynamic>{},
        );

        final d30 =
        Map<String, dynamic>.from(
          retention['d30'] ??
              <String, dynamic>{},
        );
        final sessions7d = (data['sessions7d'] as num?)?.toInt() ?? 0;
        final activeToday = (data['todayActiveUsers'] as num?)?.toInt() ?? 0;
        final todaySessions = (data['todayChatSessions'] as num?)?.toInt() ?? 0;
        final avg = activeToday == 0 ? 0.0 : todaySessions / activeToday;
        final modes = Map<String, int>.from(data['chatModes'] ?? <String, int>{});
        final totalMode = ['gemini', 'story', 'immersive', 'resonance']
            .fold<int>(0, (sum, key) => sum + (modes[key] ?? 0));

        String modePercent(String key) {
          if (totalMode == 0) return '0%';
          return '${((modes[key] ?? 0) / totalMode * 100).toStringAsFixed(1)}%';
        }

        return ListView(
          padding: const EdgeInsets.only(bottom: 80),
          children: [
            const _AdminOperatingCostCard(),
            _adminPageHeader(
              title: '數據分析',
              subtitle: '先使用現有聊天室與會員資料計算可確認的數字；留存與轉換率不會用猜的，等事件埋點後再啟用。',
              icon: Icons.query_stats_outlined,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GridView.count(
                crossAxisCount: MediaQuery.sizeOf(context).width >= 800 ? 4 : 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.85,
                children: [
                  _adminStatCard(label: 'DAU（聊天室活動）', value: '$activeToday', icon: Icons.today_outlined),
                  _adminStatCard(label: '近 7 天活躍聊天室', value: '$sessions7d', icon: Icons.date_range_outlined),
                  _adminStatCard(label: '今日平均活躍聊天室 / 人', value: avg.toStringAsFixed(2), icon: Icons.forum_outlined),
                  _adminStatCard(label: '閒聊模式占比', value: modePercent('gemini'), icon: Icons.chat_bubble_outline),
                  _adminStatCard(label: '劇情模式占比', value: modePercent('story'), icon: Icons.menu_book_outlined),
                  _adminStatCard(label: '沉浸模式占比', value: modePercent('immersive'), icon: Icons.auto_stories_outlined),
                  _adminStatCard(label: '共鳴模式占比', value: modePercent('resonance'), icon: Icons.forum_outlined),
                  _adminStatCard(
                    label: 'D1 留存',
                    value: _formatRetentionText(d1),
                    icon: Icons.looks_one_outlined,
                    caption:
                    '${(d1['returned'] as num?)?.toInt() ?? 0} / '
                        '${(d1['cohortSize'] as num?)?.toInt() ?? 0}',
                  ),

                  _adminStatCard(
                    label: 'D7 留存',
                    value: _formatRetentionText(d7),
                    icon: Icons.calendar_view_week_outlined,
                    caption:
                    '${(d7['returned'] as num?)?.toInt() ?? 0} / '
                        '${(d7['cohortSize'] as num?)?.toInt() ?? 0}',
                  ),

                  _adminStatCard(
                    label: 'D30 留存',
                    value: _formatRetentionText(d30),
                    icon: Icons.calendar_month_outlined,
                    caption:
                    '${(d30['returned'] as num?)?.toInt() ?? 0} / '
                        '${(d30['cohortSize'] as num?)?.toInt() ?? 0}',
                  ),
                  _adminStatCard(
                    label: '推薦 → 開聊轉換',
                    value: recommendationRate == null
                        ? '—'
                        : '${recommendationRate.toStringAsFixed(1)}%',
                    icon: Icons.route_outlined,
                    caption:
                    '$recommendationChatStarts / '
                        '$recommendationClicks',
                  ),
                  _adminStatCard(
                    label: '今日收入',
                    value:
                    'NT\$${revenueTwd.toStringAsFixed(0)}',
                    icon:
                    Icons.payments_outlined,
                    caption: '手機 IAP',
                  ),

                  _adminStatCard(
                    label: '今日付費玩家',
                    value:
                    '$payingUsers',
                    icon:
                    Icons.person_outline_rounded,
                    caption: '不重複玩家',
                  ),

                  _adminStatCard(
                    label: '今日 ARPPU',
                    value:
                    arppuTwd == null
                        ? '—'
                        : 'NT\$${arppuTwd.toStringAsFixed(0)}',
                    icon:
                    Icons.calculate_outlined,
                    caption: '收入 / 付費玩家',
                  ),                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(17),
                  child: Text(
                    '為避免後台顯示錯誤數據，目前沒有足夠事件紀錄的項目會明確標示「待埋點」。下一步可在聊天、推薦曝光、點擊、付費與登入流程寫入 analytics_daily / analytics_events，再讓這些卡片自動變成真實數據。',
                    style: GoogleFonts.notoSerifTc(fontSize: 12, height: 1.6),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Independent chat outcomes; old API-health counters remain below.
  Widget _buildChatOutcomeCard(Map<String, dynamic> data) {
    final raw = data['chatHealth'];
    final health = raw is Map ? raw : const <String, dynamic>{};
    final firstRecordedAt = DateTime.tryParse(health['firstRecordedAt']?.toString() ?? '');
    Widget group(String scope, String title, Map<String, String> modes) {
      final groupData = health[scope];
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          for (final mode in modes.entries)
            Builder(builder: (context) {
              final row = groupData is Map ? groupData[mode.key] : null;
              int n(String key) => row is Map && row[key] is num ? (row[key] as num).toInt() : 0;
              final ok = n('successCount');
              final failed = n('failureCount');
              final cancelled = n('cancelledCount');
              final total = ok + failed;
              final rate = total > 0 ? '${(100 * ok / total).toStringAsFixed(1)}%' : '尚無資料';
              final latency = total > 0 ? '${(n('totalLatencyMs') / total / 1000).toStringAsFixed(1)} 秒' : '—';
              return ListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                title: Text(mode.value),
                subtitle: Text('成功 $ok ・失敗 $failed ・取消 $cancelled ・平均 $latency'),
                trailing: Text(rate, style: Theme.of(context).textTheme.titleMedium),
              );
            }),
        ],
      );
    }
    return Card(child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('聊天室回覆寫入成功率', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 6),
        const Text('台灣時間今日｜V2 獨立統計，不包含 V1 資料。取消、花花不足及背景 AI 不計入成功率。'),
        if (firstRecordedAt != null)
          Text('V2 首筆紀錄：${DateFormat("yyyy/MM/dd HH:mm:ss").format(firstRecordedAt.toUtc().add(const Duration(hours: 8)))}（台灣時間）'),
        const SizedBox(height: 12),
        group('regular', '一般角色', const {'casual':'閒聊','story':'劇情','immersive':'沉浸','resonance':'共鳴'}),
        const Divider(),
        group('world', '開放世界', const {'story':'劇情','immersive':'沉浸','resonance':'共鳴','interaction':'互動'}),
      ]),
    ));
  }

  Widget _buildSystemHealthTab() {
    final theme = Theme.of(context);
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          _adminPageHeader(
            title: '系統健康',
            subtitle:
            '即時掌握 AI 請求成功率、失敗、Fallback、Timeout、回覆速度與使用量。',
            icon:
            Icons.monitor_heart_outlined,
          ),
          const TabBar(
            tabs: [
              Tab(text: '健康狀態'),
              Tab(text: '系統工具'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                FutureBuilder<Map<String, dynamic>>(
                  future: _loadSystemHealth(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const Center(
                        child:
                        CircularProgressIndicator(),
                      );
                    }

                    if (snapshot.hasError) {
                      return Center(
                        child: Padding(
                          padding:
                          const EdgeInsets.all(
                            24,
                          ),
                          child: Column(
                            mainAxisSize:
                            MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons
                                    .error_outline_rounded,
                                size: 42,
                                color:
                                Colors.redAccent,
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              Text(
                                '健康資料讀取失敗',
                                style:
                                GoogleFonts
                                    .notoSerifTc(
                                  fontSize: 17,
                                  fontWeight:
                                  FontWeight.w600,
                                ),
                              ),
                              const SizedBox(
                                height: 8,
                              ),
                              Text(
                                '${snapshot.error}',
                                textAlign:
                                TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    final data =
                        snapshot.data ??
                            <String, dynamic>{};

                    final requests =
                        (data['requests']
                        as num?)
                            ?.toInt() ??
                            0;

                    final apiAttempts =
                        (data['apiAttempts']
                        as num?)
                            ?.toInt() ??
                            0;

                    final failureCount =
                        (data['failureCount']
                        as num?)
                            ?.toInt() ??
                            0;

                    final fallbackCount =
                        (data['fallbackCount']
                        as num?)
                            ?.toInt() ??
                            0;

                    final filterCount =
                        (data['contentFilterCount']
                        as num?)
                            ?.toInt() ??
                            0;

                    final timeoutCount =
                        (data['timeoutCount']
                        as num?)
                            ?.toInt() ??
                            0;

                    // 新增的最終失敗原因統計；舊後端未提供時顯示 0。
                    final failureReasons = data['failureReasonCounts'] is Map
                        ? Map<String, dynamic>.from(data['failureReasonCounts'] as Map)
                        : <String, dynamic>{};
                    int failedBy(String key) =>
                        (failureReasons[key] as num?)?.toInt() ?? 0;

                    final totalTokens =
                        (data['totalTokens']
                        as num?)
                            ?.toInt() ??
                            0;

                    final successRate =
                        (data['successRate']
                        as num?)
                            ?.toDouble() ??
                            0;

                    final failureRate =
                        (data['failureRate']
                        as num?)
                            ?.toDouble() ??
                            0;

                    final avgLatencyMs =
                        (data['averageLatencyMs']
                        as num?)
                            ?.toDouble() ??
                            0;

                    final avgSeconds =
                        avgLatencyMs / 1000;

                    final bool healthy =
                        requests == 0 ||
                            successRate >= 95;

                    final Color statusColor =
                    requests == 0
                        ? Colors.grey
                        : healthy
                        ? Colors.green
                        : successRate >= 85
                        ? Colors.orange
                        : Colors.redAccent;

                    final String statusText =
                    requests == 0
                        ? '今天尚無 AI 請求'
                        : healthy
                        ? 'AI 系統運作正常'
                        : successRate >= 85
                        ? 'AI 系統需要留意'
                        : 'AI 系統異常偏高';

                    String formatTokens(
                        int value) {
                      if (value >= 1000000) {
                        return '${(value / 1000000).toStringAsFixed(2)}M';
                      }

                      if (value >= 1000) {
                        return '${(value / 1000).toStringAsFixed(1)}K';
                      }

                      return '$value';
                    }

                    return RefreshIndicator(
                      onRefresh: () async {
                        setState(() {});
                      },
                      child: ListView(
                        padding:
                        const EdgeInsets.all(
                          20,
                        ),
                        children: [
                          _buildChatOutcomeCard(data),
                          const SizedBox(height: 12),
                          Card(
                            child: Padding(
                              padding:
                              const EdgeInsets.all(
                                18,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 10,
                                    height: 10,
                                    decoration:
                                    BoxDecoration(
                                      color:
                                      statusColor,
                                      shape:
                                      BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 9,
                                  ),
                                  Expanded(
                                    child: Text(
                                      statusText,
                                      style:
                                      GoogleFonts
                                          .notoSerifTc(
                                        fontWeight:
                                        FontWeight
                                            .w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(
                            height: 12,
                          ),

                          GridView.count(
                            crossAxisCount:
                            MediaQuery.sizeOf(
                                context)
                                .width >=
                                800
                                ? 4
                                : 2,
                            shrinkWrap: true,
                            physics:
                            const NeverScrollableScrollPhysics(),
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                            childAspectRatio: 1.15,
                            children: [
                              _adminStatCard(
                                label:
                                'AI 呼叫成功率',
                                value:
                                '${successRate.toStringAsFixed(1)}%',
                                icon: Icons
                                    .check_circle_outline_rounded,
                              ),

                              _adminStatCard(
                                label:
                                'AI 呼叫失敗率',
                                value:
                                '${failureRate.toStringAsFixed(1)}%',
                                icon: Icons
                                    .error_outline_rounded,
                                caption:
                                '$failureCount 次',
                              ),

                              _adminStatCard(
                                label:
                                'Content Filter',
                                value:
                                '$filterCount',
                                icon: Icons
                                    .shield_outlined,
                                caption: '今日',
                              ),

                              _adminStatCard(
                                label:
                                'Fallback',
                                value:
                                '$fallbackCount',
                                icon: Icons
                                    .swap_horiz_rounded,
                                caption: '今日切換',
                              ),

                              _adminStatCard(
                                label:
                                'Timeout',
                                value:
                                '$timeoutCount',
                                icon: Icons
                                    .timer_off_outlined,
                                caption: '今日',
                              ),

                              _adminStatCard(
                                label:
                                '平均回覆時間',
                                value:
                                '${avgSeconds.toStringAsFixed(1)} 秒',
                                icon: Icons
                                    .timer_outlined,
                              ),

                              _adminStatCard(
                                label:
                                '今日 AI 請求',
                                value:
                                '$requests',
                                icon: Icons
                                    .data_usage_outlined,
                                caption:
                                '實際 API 呼叫 $apiAttempts 次',
                              ),

                              _adminStatCard(
                                label:
                                '今日 Token',
                                value:
                                formatTokens(
                                  totalTokens,
                                ),
                                icon: Icons
                                    .token_outlined,
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('今日 AI 最終失敗原因',
                                    style: TextStyle(fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 8),
                                  Text('逾時：${failedBy('timeout')} 次｜網路：${failedBy('network')} 次'),
                                  Text('HTTP 402 額度／付款：${failedBy('http402')} 次'),
                                  Text('HTTP 403 拒絕：${failedBy('http403')} 次｜HTTP 429 限流：${failedBy('http429')} 次'),
                                  Text('HTTP 401 權限：${failedBy('http401')} 次｜HTTP 5xx：${failedBy('http5xx')} 次'),
                                  Text('內容過濾：${failedBy('contentFiltered')} 次｜空回覆：${failedBy('emptyResponse')} 次'),
                                  Text('格式異常：${failedBy('invalidResponse')} 次｜其他：${failedBy('other')} 次'),
                                  const SizedBox(height: 6),
                                  const Text('此區僅統計新版部署後的最終失敗；不包含主模型失敗但備援成功的情況。',
                                    style: TextStyle(fontSize: 12)),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                _buildVoiceBankTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _loadCreatorApplications() async {
    if (_isLoadingCreatorApplications) return;

    setState(() {
      _isLoadingCreatorApplications = true;
      _creatorApplicationLoadError = null;
    });

    try {
      final callable = _usAdminFunctions.httpsCallable('listCreatorApplicationsUs');
      final result = await callable.call();
      final data = result.data is Map
          ? Map<String, dynamic>.from(result.data as Map)
          : <String, dynamic>{};
      final rawItems = data['items'];
      final items = rawItems is List
          ? rawItems
          .whereType<Map>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList()
          : <Map<String, dynamic>>[];

      if (!mounted) return;
      setState(() {
        _creatorApplications = items;
        _creatorApplicationLoadError = null;
      });
    } on FirebaseFunctionsException catch (e) {
      if (!mounted) return;
      setState(() => _creatorApplicationLoadError =
      '創作者申請讀取失敗：${e.code} / ${e.message ?? '請確認 listCreatorApplications 已部署及管理員權限'}');
      ToastUtils.showCenterToast(
        context,
        e.message ?? '讀取創作者申請失敗',
        isError: true,
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _creatorApplicationLoadError = '創作者申請讀取失敗：$e');
      ToastUtils.showCenterToast(
        context,
        '讀取創作者申請失敗：$e',
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() => _isLoadingCreatorApplications = false);
      }
    }
  }

  String _creatorStatusText(String status) {
    switch (status) {
      case 'pending':
        return '待審核';
      case 'approved':
        return '已認證';
      case 'contract_pending':
        return '舊待簽約案件';
      case 'rejected':
        return '未通過';
      case 'suspended':
        return '已暫停';
      case 'revoked':
        return '已取消';
      default:
        return status;
    }
  }

  Color _creatorStatusColor(String status) {
    switch (status) {
      case 'approved':
        return Colors.green;
      case 'contract_pending':
        return Colors.blue;
      case 'pending':
        return Colors.orange;
      case 'suspended':
        return Colors.deepOrange;
      case 'revoked':
      case 'rejected':
        return Colors.redAccent;
      default:
        return Colors.grey;
    }
  }

  Future<void> _updateCreatorStatus(
      Map<String, dynamic> creator,
      String targetStatus,
      ) async {
    final uid = creator['uid']?.toString() ?? '';
    final nickname = creator['nickname']?.toString().trim();
    if (uid.isEmpty) return;

    final bool needsReason =
        targetStatus == 'rejected' ||
            targetStatus == 'suspended' ||
            targetStatus == 'revoked';

    // 使用 TextField.onChanged 保留文字，避免 Dialog 關閉動畫期間提前釋放 Controller。
    String reasonInput = '';
    final String actionText;
    final String title;

    switch (targetStatus) {
      case 'approved':
        actionText = '審核通過並開通';
        title = '確認開通創作者資格';
        break;
      case 'rejected':
        actionText = '確認未通過';
        title = '申請未通過';
        break;
      case 'suspended':
        actionText = '確認暫停';
        title = '暫停創作者資格';
        break;
      case 'revoked':
        actionText = '確認取消';
        title = '取消創作者資格';
        break;
      default:
        return;
    }

    final Map<String, dynamic>? result =
    await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('對象：${nickname?.isNotEmpty == true ? nickname : uid}'),
            if (needsReason) ...[
              const SizedBox(height: 14),
              const Text(
                '請自行填寫處理原因。送出後會同步寄到對方的戀戀信箱。',
                style: TextStyle(fontSize: 12.5, color: Colors.grey),
              ),
              const SizedBox(height: 10),
              TextField(
                onChanged: (value) => reasonInput = value,
                minLines: 3,
                maxLines: 6,
                maxLength: 300,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: '原因（必填）',
                  hintText: '請輸入實際處理原因',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
              ),
            ] else ...[
              const SizedBox(height: 12),
              Text(targetStatus == 'approved'
                  ? '審核通過後會立即開通創作者後台並寄送通知；此操作不代表已完成合約簽署。'
                  : '系統會寄送資格異動通知。'),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () {
              final reason = reasonInput.trim();
              if (needsReason && reason.isEmpty) {
                ScaffoldMessenger.of(dialogContext).showSnackBar(
                  const SnackBar(content: Text('請先填寫原因')),
                );
                return;
              }
              Navigator.of(dialogContext).pop({'reason': reason});
            },
            child: Text(actionText),
          ),
        ],
      ),
    );

    final reason = result?['reason']?.toString().trim() ?? '';
    if (result == null || !mounted) return;

    try {
      final callable = _usAdminFunctions.httpsCallable('adminUpdateCreatorStatusUs');
      await callable.call({
        'creatorUid': uid,
        'targetStatus': targetStatus,
        'reason': reason,
      });

      if (!mounted) return;
      ToastUtils.showCenterToast(
        context,
        '$actionText完成，已寄送通知',
        customIcon: Icons.verified_user_outlined,
      );
      await _loadCreatorApplications();
    } on FirebaseFunctionsException catch (e) {
      if (!mounted) return;
      ToastUtils.showCenterToast(
        context,
        e.message ?? '更新創作者資格失敗',
        isError: true,
      );
    } catch (e) {
      if (!mounted) return;
      ToastUtils.showCenterToast(
        context,
        '更新創作者資格失敗：$e',
        isError: true,
      );
    }
  }

  Future<void> _findManualCreatorCandidate() async {
    final query = _manualCreatorSearchController.text.trim();
    if (query.isEmpty || _manualCreatorSearching) return;
    setState(() {
      _manualCreatorSearching = true;
      _manualCreatorCandidate = null;
    });
    try {
      final result = await _usAdminFunctions.httpsCallable('adminFindCreatorCandidateUs').call({
        'query': query,
      });
      final raw = result.data;
      final candidate = raw is Map && raw['user'] is Map
          ? Map<String, dynamic>.from(raw['user'] as Map)
          : null;
      if (!mounted) return;
      setState(() => _manualCreatorCandidate = candidate);
      if (candidate == null) {
        ToastUtils.showCenterToast(context, '找不到符合的玩家', isError: true);
      }
    } on FirebaseFunctionsException catch (e) {
      if (!mounted) return;
      ToastUtils.showCenterToast(context, e.message ?? '搜尋失敗', isError: true);
    } catch (e) {
      if (!mounted) return;
      ToastUtils.showCenterToast(context, '搜尋失敗：$e', isError: true);
    } finally {
      if (mounted) setState(() => _manualCreatorSearching = false);
    }
  }

  Future<void> _manualActivateCreator() async {
    final candidate = _manualCreatorCandidate;
    final uid = candidate?['uid']?.toString() ?? '';
    if (uid.isEmpty || _manualCreatorActivating) return;
    bool activationConfirmed = false;
    final bool confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, refreshDialog) => AlertDialog(
          title: const Text('手動開通官方合作創作者'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('玩家：${candidate?['nickname'] ?? uid}'),
              const SizedBox(height: 10),
              const Text('此操作會立即開通專屬創作者後台並寄送通知。此操作不代表已完成合作契約簽署。'),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: activationConfirmed,
                title: const Text('我確認要直接開通此玩家的創作者資格'),
                onChanged: (value) => refreshDialog(() => activationConfirmed = value == true),
                controlAffinity: ListTileControlAffinity.leading,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('取消'),
            ),
            FilledButton(
              onPressed: activationConfirmed
                  ? () => Navigator.pop(dialogContext, true)
                  : null,
              child: const Text('確認開通'),
            ),
          ],
        ),
      ),
    ) ?? false;
    if (!confirmed || !mounted) return;
    setState(() => _manualCreatorActivating = true);
    try {
      await _usAdminFunctions.httpsCallable('adminManuallyVerifyCreatorUs').call({
        'creatorUid': uid,
        'activationConfirmed': true,
      });
      if (!mounted) return;
      ToastUtils.showCenterToast(
        context, '已開通官方合作創作者資格',
        customIcon: Icons.verified_user_outlined,
      );
      setState(() => _manualCreatorCandidate = null);
      await _loadCreatorApplications();
    } on FirebaseFunctionsException catch (e) {
      if (!mounted) return;
      ToastUtils.showCenterToast(context, e.message ?? '手動認證失敗', isError: true);
    } catch (e) {
      if (!mounted) return;
      ToastUtils.showCenterToast(context, '手動認證失敗：$e', isError: true);
    } finally {
      if (mounted) setState(() => _manualCreatorActivating = false);
    }
  }

  Widget _buildManualCreatorVerificationCard(ThemeData theme) {
    final user = _manualCreatorCandidate;
    final status = user?['creatorStatus']?.toString() ?? 'none';
    final isApproved = status == 'approved';
    return Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('手動開通創作者',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            Text('使用 UID 或玩家 ID 精確搜尋。管理員確認後即可直接開通，並保留審計紀錄。',
                style: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.65))),
            const SizedBox(height: 12),
            TextField(
              controller: _manualCreatorSearchController,
              decoration: InputDecoration(
                labelText: '玩家 UID / 玩家 ID',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  tooltip: '搜尋玩家',
                  onPressed: _manualCreatorSearching ? null : _findManualCreatorCandidate,
                  icon: _manualCreatorSearching
                      ? const SizedBox.square(dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.search_rounded),
                ),
              ),
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _findManualCreatorCandidate(),
            ),
            if (user != null) ...[
              const SizedBox(height: 12),
              Text('暱稱：${user['nickname'] ?? '未命名玩家'}'),
              SelectableText('UID：${user['uid'] ?? ''}'),
              Text('玩家 ID：${user['playerID'] ?? '—'}'),
              Text('目前資格：${_creatorStatusText(status)}'),
              const SizedBox(height: 10),
              FilledButton.icon(
                onPressed: isApproved || _manualCreatorActivating
                    ? null : _manualActivateCreator,
                icon: const Icon(Icons.verified_user_outlined),
                label: Text(isApproved ? '已是認證創作者' :
                _manualCreatorActivating ? '開通中…' : '手動開通'),
              ),
            ],
          ],
        ),
      ),
    );
  }


  // 創作者推薦橫幅：僅管理員後台操作，實際寫入由 callable 二次驗證權限。
  Future<void> _manageCreatorPromo(String uid, String action) async {
    final reasonController = TextEditingController();
    try {
      final reason = action == 'restore' ? '' : await showDialog<String>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(action == 'ban' ? '取消未來推薦資格' : '下架橫幅並通知創作者'),
          content: TextField(controller: reasonController, maxLength: 500,
            minLines: 3, maxLines: 5,
            decoration: const InputDecoration(labelText: '請填寫具體原因', border: OutlineInputBorder())),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('取消')),
            FilledButton(onPressed: () => Navigator.pop(dialogContext, reasonController.text.trim()),
              child: const Text('確認')),
          ],
        ),
      );
      if (!mounted) return;
      if (action != 'restore' && (reason == null || reason.length < 3)) {
        if (reason != null) ToastUtils.showCenterToast(context, '請填寫至少 3 字的原因', isError: true);
        return;
      }
      if (action == 'restore') {
        final confirm = await showDialog<bool>(context: context,
          builder: (ctx) => AlertDialog(title: const Text('恢復推薦資格'),
            content: const Text('確定要解除推薦資格限制嗎？先前被下架的圖片不會恢復曝光；創作者必須上傳不同的新圖片才能重新參與推薦。'),
            actions: [TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('取消')),
              FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('恢復'))]));
        if (confirm != true || !mounted) return;
      }
      await _functions.httpsCallable('manageCreatorPromotion').call({
        'creatorId':uid, 'action':action, 'reason':reason ?? '',
      });
      if (mounted) ToastUtils.showCenterToast(context, '推薦橫幅管理已更新');
    } on FirebaseFunctionsException catch (e) {
      if (mounted) ToastUtils.showCenterToast(context, e.message ?? '操作失敗', isError: true);
    } catch (e) {
      if (mounted) ToastUtils.showCenterToast(context, '操作失敗：$e', isError: true);
    } finally { reasonController.dispose(); }
  }

  // 管理紀錄僅管理員可讀；不影響創作者公開橫幅與一般信箱。
  Future<void> _showCreatorPromoHistory(String uid, String creatorName) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('$creatorName・推薦處理紀錄'),
        content: SizedBox(
          width: 520,
          height: 360,
          child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
            stream: FirebaseFirestore.instance
                .collection('artifacts').doc(AppConfig.appId)
                .collection('creator_promo_banners').doc(uid)
                .collection('moderation_logs')
                .orderBy('createdAt', descending: true)
                .limit(30)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return const Center(child: Text('讀取紀錄失敗，請確認管理員權限與 Firestore 規則'));
              }
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.data!.docs.isEmpty) {
                return const Center(child: Text('目前沒有處理紀錄'));
              }
              return ListView.separated(
                shrinkWrap: true,
                itemCount: snapshot.data!.docs.length,
                separatorBuilder: (_, __) => const Divider(height: 16),
                itemBuilder: (context, index) {
                  final data = snapshot.data!.docs[index].data();
                  final action = (data['action'] ?? '').toString();
                  final label = switch (action) {
                    'remove' => '下架並通知',
                    'ban' => '取消推薦資格',
                    'restore' => '解除限制',
                    _ => action,
                  };
                  final when = data['createdAt'];
                  final time = when is Timestamp
                      ? DateFormat('yyyy/MM/dd HH:mm').format(when.toDate())
                      : '時間未記錄';
                  final reason = (data['reason'] ?? '').toString().trim();
                  final adminUid = (data['adminUid'] ?? '').toString();
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text('$time\n${reason.isEmpty ? '無附加原因' : '原因：$reason'}\n操作管理員：$adminUid'),
                    isThreeLine: true,
                  );
                },
              );
            },
          ),
        ),
        actions: [TextButton(onPressed: () => Navigator.of(dialogContext).pop(), child: const Text('關閉'))],
      ),
    );
  }

  Widget _buildCreatorPromoManagement() {
    final theme = Theme.of(context);
    return Card(
      child: Padding(padding: const EdgeInsets.all(14), child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('推薦橫幅管理', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
          const SizedBox(height: 5),
          const Text('免申請自動入選；下架會通知創作者修改，反覆違規可取消推薦資格。',
            style: TextStyle(fontSize: 12)),
          const SizedBox(height: 12),
          StreamBuilder<QuerySnapshot<Map<String,dynamic>>>(
            stream: FirebaseFirestore.instance.collection('artifacts').doc(AppConfig.appId)
              .collection('creator_promo_banners').snapshots(),
            builder: (context, snap) {
              if (snap.hasError) return const Text('讀取宣傳橫幅失敗，請確認 Firestore 規則');
              if (!snap.hasData) return const LinearProgressIndicator();
              final docs = snap.data!.docs;
              if (docs.isEmpty) return const Text('暫無推薦橫幅；創作者重新上傳圖片後將自動建立候選資料。');
              return Column(children: [for (final doc in docs) Builder(builder: (context) {
                final data = doc.data();
                final url = (data['bannerImageUrl'] ?? '').toString();
                final uid = (data['creatorId'] ?? doc.id).toString();
                final banned = data['banned'] == true;
                final enabled = data['enabled'] == true;
                final nickname = (data['creatorName'] ?? uid).toString();
                final violations = (data['violationCount'] as num?)?.toInt() ?? 0;
                return Padding(padding: const EdgeInsets.only(bottom: 8), child: Container(
                  decoration: BoxDecoration(border: Border.all(color: theme.colorScheme.outlineVariant),
                    borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.all(10),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    if (url.startsWith('https://') || url.startsWith('http://'))
                      AspectRatio(aspectRatio: 2.5, child: ClipRRect(borderRadius: BorderRadius.circular(8),
                        child: Image.network(url, fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const Center(child: Text('圖片無法載入'))))),
                    const SizedBox(height: 6),
                    Text(nickname, style: const TextStyle(fontWeight: FontWeight.w600)),
                    Text('UID：$uid', style: const TextStyle(fontSize: 11)),
                    Text(banned ? '已取消推薦資格 · 違規紀錄 $violations 次' :
                      enabled ? '推薦候選中 · 違規紀錄 $violations 次' : '目前未展示 · 違規紀錄 $violations 次'),
                    const SizedBox(height: 8),
                    Wrap(spacing: 8, runSpacing: 6, children: [
                      OutlinedButton(onPressed: () => _showCreatorPromoHistory(uid, nickname),
                        child: const Text('查看處理紀錄')),
                      if (enabled && !banned) OutlinedButton(onPressed: () => _manageCreatorPromo(uid, 'remove'),
                        child: const Text('下架並通知')),
                      if (!banned) OutlinedButton(onPressed: () => _manageCreatorPromo(uid, 'ban'),
                        child: const Text('取消推薦資格')),
                      if (banned || !enabled) OutlinedButton(onPressed: () => _manageCreatorPromo(uid, 'restore'),
                        child: const Text('解除限制')),
                    ]),
                  ]),
                ));
              })]);
            },
          ),
        ],
      )),
    );
  }

  Widget _buildCreatorAdminTab() {
    final theme = Theme.of(context);
    final filtered = _creatorAdminFilter == 'all'
        ? _creatorApplications
        : _creatorApplications
        .where(
          (item) =>
      item['creatorStatus']?.toString() == _creatorAdminFilter,
    )
        .toList();

    return RefreshIndicator(
      onRefresh: _loadCreatorApplications,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 80),
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  '創作者計畫管理',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              IconButton(
                tooltip: '重新整理',
                onPressed: _isLoadingCreatorApplications
                    ? null
                    : _loadCreatorApplications,
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '審核通過立即開通創作者後台；合作合約另行公告。取消認證不影響原有作品。',
            style: TextStyle(
              fontSize: 12.5,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.58),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final entry in const <String, String>{
                'pending': '待審核',
                'contract_pending': '舊待簽約',
                'approved': '已認證',
                'suspended': '已暫停',
                'revoked': '已取消',
                'rejected': '未通過',
                'all': '全部',
              }.entries)
                ChoiceChip(
                  label: Text(entry.value),
                  selected: _creatorAdminFilter == entry.key,
                  onSelected: (_) {
                    setState(() => _creatorAdminFilter = entry.key);
                  },
                ),
            ],
          ),
          const SizedBox(height: 16),
          _buildCreatorPromoManagement(),
          const SizedBox(height: 14),
          _buildManualCreatorVerificationCard(theme),
          const SizedBox(height: 18),
          if (_creatorApplicationLoadError != null)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_creatorApplicationLoadError!,
                        style: TextStyle(color: theme.colorScheme.error)),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      onPressed: _isLoadingCreatorApplications ? null : _loadCreatorApplications,
                      icon: const Icon(Icons.refresh),
                      label: const Text('重新讀取申請'),
                    ),
                  ],
                ),
              ),
            ),
          if (_isLoadingCreatorApplications)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (_creatorApplicationLoadError != null)
            const SizedBox.shrink()
          else if (filtered.isEmpty)
              const Card(
                elevation: 0,
                child: Padding(
                  padding: EdgeInsets.all(28),
                  child: Center(child: Text('目前沒有符合條件的創作者資料')),
                ),
              )
            else
              ...filtered.map((creator) {
                final status = creator['creatorStatus']?.toString() ?? 'none';
                final nickname = creator['nickname']?.toString().trim() ?? '';
                final playerId = creator['playerID']?.toString().trim() ?? '';
                final direction = creator['creatorDirection']?.toString().trim() ?? '';
                final reason = creator['creatorApplicationReason']?.toString().trim() ?? '';
                final statusReason = creator['creatorStatusReason']?.toString().trim() ?? '';
                final publicCount = (creator['publicCharacterCount'] as num?)?.toInt() ?? 0;
                final followerCount = (creator['followerCount'] as num?)?.toInt() ?? 0;
                final totalLikes = (creator['totalLikes'] as num?)?.toInt() ?? 0;
                final uid = creator['uid']?.toString() ?? '';

                return Card(
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: BorderSide(color: theme.colorScheme.outlineVariant),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    nickname.isNotEmpty ? nickname : '未命名創作者',
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    playerId.isNotEmpty ? 'Player ID：$playerId' : 'UID：$uid',
                                    style: const TextStyle(fontSize: 11.5, color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                              decoration: BoxDecoration(
                                color: _creatorStatusColor(status).withValues(alpha: 0.10),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                _creatorStatusText(status),
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: _creatorStatusColor(status),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 14,
                          runSpacing: 6,
                          children: [
                            Text('公開角色 $publicCount'),
                            Text('粉絲 $followerCount'),
                            Text('總愛心 $totalLikes'),
                          ],
                        ),
                        if (direction.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          Text('創作方向：$direction'),
                        ],
                        if (reason.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text('申請原因：$reason'),
                        ],
                        if (status == 'contract_pending') ...[
                          const SizedBox(height: 8),
                          const Text('這是舊版待簽約案件，請由管理員逐筆確認是否開通。',
                              style: TextStyle(fontSize: 12.5, color: Colors.blueGrey)),
                        ],
                        if (statusReason.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(
                            '最近處理原因：$statusReason',
                            style: const TextStyle(color: Colors.deepOrange),
                          ),
                        ],
                        const SizedBox(height: 14),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            if (status == 'pending') ...[
                              FilledButton.icon(
                                onPressed: () => _updateCreatorStatus(creator, 'approved'),
                                icon: const Icon(Icons.check_rounded, size: 18),
                                label: const Text('審核通過・直接開通'),
                              ),
                              OutlinedButton.icon(
                                onPressed: () => _updateCreatorStatus(creator, 'rejected'),
                                icon: const Icon(Icons.close_rounded, size: 18),
                                label: const Text('未通過'),
                              ),
                            ],
                            if (status == 'contract_pending') ...[
                              FilledButton.icon(
                                onPressed: () => _updateCreatorStatus(creator, 'approved'),
                                icon: const Icon(Icons.verified_outlined, size: 18),
                                label: const Text('確認開通'),
                              ),
                              OutlinedButton.icon(
                                onPressed: () => _updateCreatorStatus(creator, 'revoked'),
                                icon: const Icon(Icons.close_rounded, size: 18),
                                label: const Text('取消合作'),
                              ),
                            ],
                            if (status == 'approved') ...[
                              OutlinedButton.icon(
                                onPressed: () => _updateCreatorStatus(creator, 'suspended'),
                                icon: const Icon(Icons.pause_circle_outline_rounded, size: 18),
                                label: const Text('暫停資格'),
                              ),
                              OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.redAccent,
                                ),
                                onPressed: () => _updateCreatorStatus(creator, 'revoked'),
                                icon: const Icon(Icons.person_off_outlined, size: 18),
                                label: const Text('移除身份'),
                              ),
                            ],
                            if (status == 'suspended' || status == 'revoked')
                              FilledButton.icon(
                                onPressed: () => _updateCreatorStatus(creator, 'approved'),
                                icon: const Icon(Icons.restore_rounded, size: 18),
                                label: const Text('重新開通'),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final adminTheme = _adminTheme(context);
    final primary = adminTheme.colorScheme.primary;
    final onSurface = adminTheme.colorScheme.onSurface;

    return Theme(
      data: adminTheme,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          backgroundColor: adminTheme.scaffoldBackgroundColor,
          appBar: AppBar(
            toolbarHeight: 68,
            titleSpacing: 20,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '拾光管理',
                  style: GoogleFonts.notoSerifTc(
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.7,
                    color: onSurface,
                  ),
                ),
                Text(
                  'Administration',
                  style: GoogleFonts.notoSerifTc(
                    fontSize: 10.5,
                    letterSpacing: 1.2,
                    color: onSurface.withValues(alpha: 0.38),
                  ),
                ),
              ],
            ),
            actions: [
              if (FirebaseAuth.instance.currentUser?.uid == 'B71k2kyooubYsOtIO1nkiBwyBXt2')
              IconButton(
                tooltip: '限定回憶生圖測試',
                icon: const Icon(Icons.auto_awesome_outlined),
                onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(
                  builder: (_) => Theme(data: adminTheme, child: const AdminLimitedMemoryPreviewPage()))),
              ),
              IconButton(
                tooltip: '創作者宣傳申請',
                icon: const Icon(Icons.campaign_outlined),
                onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(
                  builder: (_) => Theme(data: adminTheme, child: const AdminSocialPromotionPage()))),
              ),
            ],
            backgroundColor: adminTheme.scaffoldBackgroundColor,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(48),
              child: Align(
                alignment: Alignment.centerLeft,
                child: TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  onTap: (_) => FocusManager.instance.primaryFocus?.unfocus(),
                  tabAlignment: TabAlignment.start,
                  dividerColor: Colors.transparent,
                  indicatorSize: TabBarIndicatorSize.label,
                  indicatorWeight: 1.8,
                  indicatorColor: primary,
                  labelColor: primary,
                  unselectedLabelColor: onSurface.withValues(alpha: 0.48),
                  labelStyle: GoogleFonts.notoSerifTc(fontSize: 12.5, fontWeight: FontWeight.w700),
                  unselectedLabelStyle: GoogleFonts.notoSerifTc(fontSize: 12.5),
                  tabs: const [
                    Tab(text: '總覽'),
                    Tab(text: '玩家'),
                    Tab(text: '客服'),
                    Tab(text: '創作者'),
                    Tab(text: '內容'),
                    Tab(text: '營運'),
                    Tab(text: '分析'),
                    Tab(text: '系統'),
                    Tab(text: '記憶'),
                  ],
                ),
              ),
            ),
          ),
          body: TabBarView(
            controller: _tabController,
            children: [
              _LazyAdminTab(
                builder: _buildDashboardTab,
                cacheChild: false, // 讓客服狀態更新後總覽計數同步顯示
              ),
              _LazyAdminTab(
                builder: _buildPlayersTab,
                cacheChild: false, // 玩家搜尋與內測標記更新需重建畫面
              ),
              _LazyAdminTab(
                builder: _buildSupportCenterTab,
                cacheChild: false, // 讓客服狀態篩選、案件操作立即重建
              ),
              _LazyAdminTab(
                builder: _buildCreatorAdminTab,
                cacheChild: false, // 創作者審核狀態、篩選及操作按鈕需即時更新
              ),
              _LazyAdminTab(builder: _buildContentCenterTab),
              _LazyAdminTab(
                builder: _buildCampaignCenterTab,
                cacheChild: false,
              ),
              _LazyAdminTab(builder: _buildAnalyticsTab),
              _LazyAdminTab(builder: _buildSystemHealthTab),
              _LazyAdminTab(
                builder: _buildMemoryHealthTab,
                cacheChild: false, // 健檢結果與操作狀態必須即時更新
              ),
            ],
          ),
        ),
      ),
    );
  }


  void _memoryTargetChanged(String _) {
    setState(() {
      _memoryHealthData = null;
      _memoryHealthError = null;
      _memoryDebugError = null;
      _memoryDebugEnabled = null;
    });
  }

  String _memoryFailure(Object error) {
    if (error is FirebaseFunctionsException) {
      final message = error.message?.trim() ?? '';
      return message.isEmpty ? error.code : '${error.code}：$message';
    }
    if (error is TimeoutException) return '請求逾時，請重新健檢。';
    if (error is FormatException) return error.message.toString();
    // 不將完整玩家資料或異常物件輸出到瀏覽器 console。
    return '發生未預期錯誤（${error.runtimeType}）';
  }

  dynamic _memoryJsonValue(dynamic value) {
    if (value is Map) {
      return <String, dynamic>{
        for (final entry in value.entries)
          entry.key.toString(): _memoryJsonValue(entry.value),
      };
    }
    if (value is List) return value.map(_memoryJsonValue).toList();
    if (value == null || value is String || value is bool || value is num) {
      return value;
    }
    throw const FormatException('健檢回傳了不支援的資料型別');
  }

  Map<String, dynamic> _memoryFilterResult(Map<String, dynamic> data) {
    // 後端 jobs / debug logs 查詢目前是帳號級，且先限制筆數。
    // 指定聊天室時，避免將其他聊天室的資料呈現在此案件或匯出。
    final sessionId = _memorySessionIdController.text.trim();
    if (sessionId.isEmpty) return data;
    final rawJobs = data['jobs'];
    if (rawJobs is Map) {
      final jobs = Map<String, dynamic>.from(rawJobs);
      final rawRows = jobs['rows'];
      final rows = rawRows is List
          ? rawRows.whereType<Map>().where((row) => row['sessionId'] == sessionId).toList()
          : <Map>[];
      final counts = <String, int>{};
      for (final row in rows) {
        final status = (row['status'] ?? 'unknown').toString();
        counts[status] = (counts[status] ?? 0) + 1;
      }
      data['jobs'] = <String, dynamic>{
        ...jobs,
        'accountTotalLoaded': jobs['totalLoaded'],
        'totalLoaded': rows.length,
        'counts': counts,
        'rows': rows,
        'scopeLimited': true,
      };
    }
    final logs = data['ragDebugLogs'];
    if (logs is List) {
      data['ragDebugLogs'] = logs.whereType<Map>()
          .where((row) => row['sessionId'] == sessionId).toList();
    }
    return data;
  }

  Future<void> _loadMemoryHealth({bool afterDebugUpdate = false}) async {
    if (_memoryHealthLoading || _memoryExporting ||
        (_memoryDebugUpdating && !afterDebugUpdate)) return;
    final userId = _memoryUserIdController.text.trim();
    if (userId.isEmpty) {
      setState(() => _memoryHealthError = '請先輸入玩家 UID');
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _memoryHealthLoading = true;
      _memoryHealthData = null;
      _memoryHealthError = null;
      if (!afterDebugUpdate) _memoryDebugError = null;
    });

    try {
      final callable = _usAdminFunctions.httpsCallable(
        'getMemoryHealthDiagnosticsUs',
        options: HttpsCallableOptions(timeout: const Duration(seconds: 60)),
      );
      final result = await callable.call({
        'userId': userId,
        'characterId': _memoryCharacterIdController.text.trim(),
        'sessionId': _memorySessionIdController.text.trim(),
        'playerProfileId': _memoryProfileIdController.text.trim(),
        'appId': AppConfig.appId,
      });
      if (!mounted) return;
      final raw = _memoryJsonValue(result.data);
      if (raw is! Map<String, dynamic> || raw['success'] != true ||
          raw['target'] is! Map || raw['target']['userId'] != userId ||
          raw['debugEnabled'] is! bool) {
        throw const FormatException('健檢回傳格式或玩家識別不符，請確認後端版本。');
      }
      final data = _memoryFilterResult(raw);
      setState(() {
        _memoryHealthData = data;
        _memoryDebugEnabled = data['debugEnabled'] == true;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _memoryHealthError = '記憶健檢失敗：${_memoryFailure(error)}');
      debugPrint('Memory health failed: ${error is FirebaseFunctionsException ? error.code : error.runtimeType}');
    } finally {
      if (mounted) setState(() => _memoryHealthLoading = false);
    }
  }

  Future<void> _setMemoryDebugEnabled(bool enabled) async {
    final userId = _memoryUserIdController.text.trim();
    if (userId.isEmpty || _memoryBusy || _memoryDebugEnabled == null) return;
    if (enabled) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('開啟記憶追蹤？'),
          content: const Text('追蹤以玩家帳號為單位，會記錄後續對話的檢索文字與選中記憶。僅在必要診斷且符合玩家隱私規範時啟用，完成後請關閉。'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('取消')),
            FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('確認開啟')),
          ],
        ),
      );
      if (!mounted || confirmed != true || _memoryBusy ||
          _memoryUserIdController.text.trim() != userId || _memoryDebugEnabled != false) return;
    }
    setState(() {
      _memoryDebugUpdating = true;
      _memoryDebugError = null;
    });
    try {
      final callable = _usAdminFunctions.httpsCallable(
        'setMemoryDebugEnabledUs',
        options: HttpsCallableOptions(timeout: const Duration(seconds: 30)),
      );
      final result = await callable.call({'userId': userId, 'enabled': enabled});
      if (!mounted) return;
      final raw = _memoryJsonValue(result.data);
      if (raw is! Map || raw['success'] != true || raw['enabled'] != enabled) {
        throw const FormatException('追蹤設定未獲後端確認，請重新健檢。');
      }
      setState(() => _memoryDebugEnabled = enabled);
      await _loadMemoryHealth(afterDebugUpdate: true);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _memoryDebugEnabled = null;
        _memoryHealthData = null;
        _memoryDebugError = '更新記憶追蹤失敗或結果不明：${_memoryFailure(error)}；請重新健檢確認實際狀態。';
      });
    } finally {
      if (mounted) setState(() => _memoryDebugUpdating = false);
    }
  }

  Future<void> _exportMemoryHealth({required bool download}) async {
    final data = _memoryHealthData;
    if (data == null || _memoryBusy) return;
    setState(() => _memoryExporting = true);
    try {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(download ? '下載健檢 JSON？' : '複製健檢 JSON？'),
          content: const Text('包含玩家記憶、原始檢索文字及相關識別碼。Profile／Character 記憶可能涵蓋其他聊天室；請先確認有診斷及分享權限，必要時去識別化。'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('取消')),
            FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('確認')),
          ],
        ),
      );
      if (!mounted || confirmed != true || !identical(data, _memoryHealthData)) return;
      final json = const JsonEncoder.withIndent('  ').convert({
        ...data,
        'exportedAt': DateTime.now().toUtc().toIso8601String(),
        'exportNotes': [
          '目前健檢快照，非歷史回覆生成時的完整 Prompt。',
          '各資料來源有讀取上限；指定 Session 時，Jobs 和 RAG 紀錄在已回傳的帳號級資料內篩選。',
          'Profile 與 Character 記憶可能包含其他聊天室。',
        ],
      });
      if (download) {
        await downloadMemoryDiagnosticsJson(
          'memory_health_${DateTime.now().millisecondsSinceEpoch}.json', json,
        );
      } else {
        await Clipboard.setData(ClipboardData(text: json));
      }
      if (!mounted) return;
      ToastUtils.showCenterToast(context, download ? '已發出 JSON 下載請求，請查看瀏覽器下載清單' : '已複製健檢 JSON');
    } catch (error) {
      if (!mounted) return;
      ToastUtils.showCenterToast(context, '匯出失敗：${_memoryFailure(error)}', isError: true);
    } finally {
      if (mounted) setState(() => _memoryExporting = false);
    }
  }

  String _memoryTime(dynamic millis) {
    final value = millis is num ? millis.toInt() : 0;
    if (value <= 0) return '—';
    final date = DateTime.fromMillisecondsSinceEpoch(value);
    final two = (int n) => n.toString().padLeft(2, '0');
    return '${date.year}/${two(date.month)}/${two(date.day)} '
        '${two(date.hour)}:${two(date.minute)}';
  }

  Widget _memoryInfoChip(String label, dynamic value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '$label：$value',
        style: const TextStyle(fontSize: 12.5),
      ),
    );
  }

  Widget _buildMemoryScopeCard(String title, dynamic raw) {
    final data = raw is Map
        ? Map<String, dynamic>.from(raw)
        : <String, dynamic>{};

    final rows = data['rows'] is List
        ? (data['rows'] as List)
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList()
        : <Map<String, dynamic>>[];

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: ExpansionTile(
        initiallyExpanded: true,
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          '載入 ${data['totalLoaded'] ?? 0} 筆｜'
              '啟用 ${data['active'] ?? 0}｜'
              '被取代 ${data['inactive'] ?? 0}',
        ),
        children: [
          if (rows.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('目前沒有這一層的記憶'),
            )
          else
            ...rows.take(40).map((row) {
              final active = row['active'] != false;
              final confidence =
              (row['confidence'] is num)
                  ? (row['confidence'] as num).toDouble()
                  : 0.0;
              return ListTile(
                dense: true,
                leading: Icon(
                  active
                      ? Icons.psychology_alt_outlined
                      : Icons.history_toggle_off_rounded,
                  color: active
                      ? Theme.of(context).colorScheme.primary
                      : Colors.grey,
                ),
                title: Text(
                  (row['text'] ?? '').toString().isEmpty
                      ? '(空白記憶)'
                      : (row['text'] ?? '').toString(),
                ),
                subtitle: Text(
                  'factKey=${row['factKey'] ?? ''}  '
                      'value=${row['factValue'] ?? ''}\n'
                      'confidence=${confidence.toStringAsFixed(2)}  '
                      '${_memoryTime(row['timestampMs'])}\n'
                      '來源：${row['sourceMessage'] ?? ''}',
                ),
                isThreeLine: true,
              );
            }),
        ],
      ),
    );
  }

  Widget _buildMemoryJobsCard(dynamic raw) {
    final data = raw is Map
        ? Map<String, dynamic>.from(raw)
        : <String, dynamic>{};

    final counts = data['counts'] is Map
        ? Map<String, dynamic>.from(data['counts'] as Map)
        : <String, dynamic>{};

    final rows = data['rows'] is List
        ? (data['rows'] as List)
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList()
        : <Map<String, dynamic>>[];

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: ExpansionTile(
        initiallyExpanded: true,
        title: const Text(
          'Memory Jobs',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          '共 ${data['totalLoaded'] ?? 0} 筆｜'
              'completed ${counts['completed'] ?? 0}｜'
              'failed ${counts['failed'] ?? 0}｜'
              'skipped ${counts['skipped'] ?? 0}｜'
              'pending ${counts['pending'] ?? 0}',
        ),
        children: [
          if (rows.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('目前沒有 Memory Job'),
            )
          else
            ...rows.take(50).map((row) {
              final status = (row['status'] ?? 'unknown').toString();
              final isBad = status == 'failed';
              return ListTile(
                dense: true,
                leading: Icon(
                  isBad
                      ? Icons.error_outline_rounded
                      : Icons.task_alt_rounded,
                  color: isBad ? Colors.redAccent : Colors.green,
                ),
                title: Text(
                  '[$status] ${(row['userMessage'] ?? '').toString()}',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text(
                  '${_memoryTime(row['createdAtMs'])}  '
                      'attempts=${row['attempts'] ?? 0}\n'
                      'memoryCreated=${row['memoryCreated'] == true}  '
                      'memoryId=${row['memoryId'] ?? ''}\n'
                      '${row['errorCode'] ?? ''} ${row['errorMessage'] ?? ''}',
                ),
                isThreeLine: true,
              );
            }),
        ],
      ),
    );
  }

  Widget _buildRagDebugCard(dynamic raw) {
    final rows = raw is List
        ? raw
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList()
        : <Map<String, dynamic>>[];

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: ExpansionTile(
        initiallyExpanded: true,
        title: const Text(
          'RAG 本輪實際抓到的記憶',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          rows.isEmpty
              ? '本次未取回符合條件的追蹤紀錄；不代表資料庫一定沒有紀錄'
              : '本次載入 ${rows.length} 筆追蹤紀錄',
        ),
        children: [
          if (rows.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                '這裡只在記憶追蹤開啟時記錄，不會讓所有玩家平常聊天增加 debug 寫入。',
              ),
            )
          else
            ...rows.take(20).map((row) {
              final selected = row['selectedMemories'] is List
                  ? row['selectedMemories'] as List
                  : const [];

              final candidateCounts = row['candidateCounts'] is Map
                  ? Map<String, dynamic>.from(row['candidateCounts'] as Map)
                  : <String, dynamic>{};

              return ExpansionTile(
                title: Text(
                  '${_memoryTime(row['createdAtMs'])} · '
                      '${row['chatMode'] ?? ''} · Session ${row['sessionId'] ?? ''}',
                ),
                subtitle: Text(
                  '候選 ${candidateCounts['sharedMemory'] ?? 0} '
                      '→ 實際送入 ${selected.length} 條',
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '檢索文字：${row['retrievalQuery'] ?? ''}',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ),
                  if (row['selectedLores'] is List && (row['selectedLores'] as List).isNotEmpty)
                    ExpansionTile(
                      title: const Text('本輪選中的世界觀資料'),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: SelectableText(const JsonEncoder.withIndent('  ').convert(row['selectedLores'])),
                        ),
                      ],
                    ),
                  ...selected.asMap().entries.map((entry) {
                    final item = entry.value is Map
                        ? Map<String, dynamic>.from(entry.value as Map)
                        : <String, dynamic>{};
                    return ListTile(
                      dense: true,
                      leading: CircleAvatar(
                        radius: 13,
                        child: Text('${entry.key + 1}'),
                      ),
                      title: Text(
                        '[${item['scope'] ?? ''}] '
                            '${item['content'] ?? ''}',
                      ),
                      subtitle: Text(
                        'factKey=${item['factKey'] ?? ''}  '
                            'confidence=${item['confidence'] ?? 0}',
                      ),
                    );
                  }),
                ],
              );
            }),
        ],
      ),
    );
  }

  Widget _buildMemoryHealthTab() {
    final data = _memoryHealthData;
    final debugEnabled = _memoryDebugEnabled == true;
    final limits = data?['limits'] is Map
        ? Map<String, dynamic>.from(data!['limits'] as Map)
        : <String, dynamic>{};

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _adminPageHeader(
            title: 'AI 記憶健檢',
            subtitle: '只做診斷，不改記憶內容。可查看三層記憶、Memory Jobs 與 RAG 本輪實際取回內容。',
            icon: Icons.psychology_alt_outlined,
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              SizedBox(
                width: 300,
                child: TextField(
                  controller: _memoryUserIdController,
                  enabled: !_memoryBusy,
                  onChanged: _memoryTargetChanged,
                  decoration: const InputDecoration(
                    labelText: '玩家 UID（必填）',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(
                width: 300,
                child: TextField(
                  controller: _memoryCharacterIdController,
                  enabled: !_memoryBusy,
                  onChanged: _memoryTargetChanged,
                  decoration: const InputDecoration(
                    labelText: '角色 ID（選填）',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(
                width: 300,
                child: TextField(
                  controller: _memorySessionIdController,
                  enabled: !_memoryBusy,
                  onChanged: _memoryTargetChanged,
                  decoration: const InputDecoration(
                    labelText: 'Session ID（建議填）',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(
                width: 300,
                child: TextField(
                  controller: _memoryProfileIdController,
                  enabled: !_memoryBusy,
                  onChanged: _memoryTargetChanged,
                  decoration: const InputDecoration(
                    labelText: 'Player Profile ID（選填）',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              FilledButton.icon(
                onPressed:
                _memoryBusy ? null : () => _loadMemoryHealth(),
                icon: _memoryHealthLoading
                    ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                    : const Icon(Icons.health_and_safety_outlined),
                label: Text(_memoryHealthLoading ? '健檢中…' : '開始健檢'),
              ),
              OutlinedButton.icon(
                onPressed: _memoryBusy || _memoryDebugEnabled == null ||
                    _memoryUserIdController.text.trim().isEmpty
                    ? null
                    : () => _setMemoryDebugEnabled(!debugEnabled),
                icon: Icon(
                  debugEnabled
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
                label: Text(
                  _memoryDebugUpdating ? '更新追蹤中…' : (debugEnabled ? '關閉記憶追蹤' : '開啟記憶追蹤'),
                ),
              ),
              if (_memoryDebugEnabled != null)
                _memoryInfoChip('帳號追蹤', debugEnabled ? '已開啟' : '已關閉'),
              if (data != null) ...[
                if (kIsWeb)
                  OutlinedButton.icon(
                    onPressed: _memoryBusy ? null : () => _exportMemoryHealth(download: true),
                    icon: const Icon(Icons.download_outlined),
                    label: const Text('下載 JSON'),
                  ),
                OutlinedButton.icon(
                  onPressed: _memoryBusy ? null : () => _exportMemoryHealth(download: false),
                  icon: const Icon(Icons.copy_outlined),
                  label: const Text('複製 JSON'),
                ),
                _memoryInfoChip(
                  'RAG 每層候選讀取',
                  limits['currentRagCandidateReadPerScope'] ?? 20,
                ),
                _memoryInfoChip(
                  '一般模式實際取回',
                  limits['currentRagSelectedMemories'] ?? 3,
                ),
                _memoryInfoChip(
                  '共鳴模式實際取回',
                  limits['currentRagSelectedMemoriesResonance'] ?? 4,
                ),
              ],
            ],
          ),
          const SizedBox(height: 18),
          if (_memoryHealthLoading) ...[
            const LinearProgressIndicator(),
            const SizedBox(height: 8),
            const Text('正在查詢記憶與檢索紀錄，請勿重複點擊。'),
            const SizedBox(height: 12),
          ],
          for (final error in [_memoryHealthError, _memoryDebugError])
            if (error != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: SelectableText(error, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                ),
              ),
          if (data == null && !_memoryHealthLoading && _memoryHealthError == null)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(18),
                child: Text(
                  '輸入玩家 UID 後按「開始健檢」。成功取得目前追蹤狀態後，才能開啟或關閉記憶追蹤。玩家同意後實際聊天一輪，再重新健檢。',
                ),
              ),
            ),
          if (data != null) ...[
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: Text('資料有讀取上限；指定 Session 時，Jobs 與 RAG 僅顯示已回傳資料中符合該聊天室的紀錄。Profile／Character 記憶仍可能跨聊天室。'),
            ),
            _buildMemoryScopeCard('Profile 記憶', data['profile']),
            _buildMemoryScopeCard('Character 記憶', data['character']),
            _buildMemoryScopeCard('Session 記憶', data['session']),
            _buildMemoryJobsCard(data['jobs']),
            _buildRagDebugCard(data['ragDebugLogs']),
          ],
        ],
      ),
    );
  }

  Widget _buildAnnouncementTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                  labelText: '公告標題', border: OutlineInputBorder())),
          const SizedBox(height: 20),
          TextField(
              controller: _contentController,
              maxLines: 8,
              decoration: const InputDecoration(
                  labelText: '內容 (支援換行)',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder())),
          CheckboxListTile(
            title: const Text('同時傳送小鈴鐺通知'),
            value: _sendNotification,
            onChanged: (val) =>
                setState(() => _sendNotification = val ?? false),
            controlAffinity: ListTileControlAffinity.leading,
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: _isPublishing ? null : _publish,
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink[50],
                  foregroundColor: Colors.pinkAccent),
              child: _isPublishing
                  ? const CircularProgressIndicator()
                  : const Text('發布公告並推播'),
            ),
          ),
          const SizedBox(height: 28),
          const Divider(),
          const SizedBox(height: 16),
          Card(
            elevation: 0,
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.forward_to_inbox_rounded),
              ),
              title: const Text('寄送玩家信件'),
              subtitle: const Text('選擇單一玩家，自訂標題與信件內容'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => _showSendAdminMailDialog(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCharacterManagementTab() {
    return DefaultTabController(
      length: 4,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).colorScheme.surface,
            child: const TabBar(
              isScrollable: true,
              tabs: [
                Tab(
                  icon: Icon(Icons.public_rounded),
                  text: '公開角色',
                ),
                Tab(
                  icon: Icon(Icons.lock_outline_rounded),
                  text: '私人角色',
                ),
                Tab(
                  icon: Icon(Icons.hourglass_top_rounded),
                  text: '審核中',
                ),
                Tab(
                  icon: Icon(Icons.gpp_bad_outlined),
                  text: '違規角色',
                ),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                _buildPublicCharactersAdminTab(),
                _buildPrivateCharactersAdminTab(),
                _buildPendingCharactersAdminTab(),
                const _AdminCharacterPlaceholder(
                  icon: Icons.gpp_bad_outlined,
                  title: '違規角色',
                  description: '管理已下架或標記違規的角色',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPendingCharactersAdminTab() {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('pending_characters')
          .orderBy(
        'submittedAt',
        descending: true,
      )
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                '讀取待審角色失敗：\n${snapshot.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.redAccent,
                ),
              ),
            ),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final docs = snapshot.data?.docs ?? [];

        if (docs.isEmpty) {
          return const _AdminCharacterPlaceholder(
            icon: Icons.fact_check_outlined,
            title: '目前沒有待審角色',
            description: '玩家送出角色審核後會顯示在這裡',
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: docs.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final doc = docs[index];
            final data = doc.data();

            final String characterId = doc.id;

            final String name = data['name']?.toString().trim() ?? '未命名角色';

            final String avatar = data['avatarPath']?.toString().trim() ?? '';

            final String creatorName =
                data['creatorName']?.toString().trim() ?? '未知創作者';

            final String creatorId = data['createdBy']?.toString().trim() ?? '';

            final String occupation =
                data['occupation']?.toString().trim() ?? '';

            final Timestamp? submittedTimestamp =
            data['submittedAt'] as Timestamp?;

            final String submittedText = submittedTimestamp == null
                ? '送審時間未知'
                : DateFormat(
              'yyyy/MM/dd HH:mm',
            ).format(
              submittedTimestamp.toDate(),
            );

            return Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color:
                  Theme.of(context).colorScheme.outlineVariant.withValues(
                    alpha: 0.55,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 34,
                      backgroundColor: Colors.grey.shade200,
                      backgroundImage: avatar.isNotEmpty
                          ? getAvatarImageProvider(
                        avatar,
                      )
                          : null,
                      child: avatar.isEmpty
                          ? const Icon(
                        Icons.person_rounded,
                      )
                          : null,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.orange.withValues(
                                    alpha: 0.10,
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    20,
                                  ),
                                ),
                                child: const Text(
                                  '待審',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.orange,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (occupation.isNotEmpty) ...[
                            const SizedBox(
                              height: 4,
                            ),
                            Text(
                              occupation,
                              style: TextStyle(
                                fontSize: 13,
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurface.withValues(
                                  alpha: 0.65,
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(
                            height: 5,
                          ),
                          Text(
                            '創作者：$creatorName',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withValues(
                                alpha: 0.55,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 2,
                          ),
                          Text(
                            'UID：$creatorId',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withValues(
                                alpha: 0.40,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.schedule_rounded,
                                size: 14,
                                color: Colors.grey,
                              ),
                              const SizedBox(
                                width: 4,
                              ),
                              Text(
                                submittedText,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    PopupMenuButton<String>(
                      tooltip: '審核角色',
                      onSelected: (value) async {
                        switch (value) {
                          case 'approve':
                            await _adminApprovePendingCharacter(
                              characterId: characterId,
                              characterName: name,
                              creatorId: creatorId,
                              characterData: data,
                            );
                            break;

                          case 'reject':
                            await _adminRejectPendingCharacter(
                              characterId: characterId,
                              characterName: name,
                              creatorId: creatorId,
                              characterData: data,
                            );
                            break;

                          case 'violation':
                            await _adminPendingCharacterToViolation(
                              characterId: characterId,
                              characterName: name,
                              creatorId: creatorId,
                              characterData: data,
                            );
                            break;
                        }
                      },
                      itemBuilder: (_) => const [
                        PopupMenuItem(
                          value: 'approve',
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              Icons.check_circle_outline_rounded,
                              color: Colors.green,
                            ),
                            title: Text('審核通過'),
                          ),
                        ),
                        PopupMenuItem(
                          value: 'reject',
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              Icons.undo_rounded,
                              color: Colors.orange,
                            ),
                            title: Text('退回修改'),
                          ),
                        ),
                        PopupMenuItem(
                          value: 'violation',
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              Icons.gpp_bad_outlined,
                              color: Colors.redAccent,
                            ),
                            title: Text(
                              '判定違規',
                              style: TextStyle(
                                color: Colors.redAccent,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildPublicCharactersAdminTab() {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('public_characters')
          .orderBy('createdAt', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                '讀取公開角色失敗：\n${snapshot.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final docs = snapshot.data?.docs ?? [];

        if (docs.isEmpty) {
          return const _AdminCharacterPlaceholder(
            icon: Icons.public_off_rounded,
            title: '目前沒有公開角色',
            description: '公開角色上架後會顯示在這裡',
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: docs.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final doc = docs[index];
            final data = doc.data();

            final String characterId = doc.id;
            final String name = data['name']?.toString().trim() ?? '未命名角色';
            final String avatar = data['avatarPath']?.toString().trim() ?? '';
            final String creatorName =
                data['creatorName']?.toString().trim() ?? '未知創作者';
            final String creatorId = data['createdBy']?.toString().trim() ?? '';

            final int playCount = (data['playCount'] as num?)?.toInt() ?? 0;
            final int likesCount = (data['likesCount'] as num?)?.toInt() ?? 0;

            return Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: Theme.of(context)
                      .colorScheme
                      .outlineVariant
                      .withValues(alpha: 0.55),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundImage: getAvatarImageProvider(avatar),
                      backgroundColor: Colors.grey.shade200,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '創作者：$creatorName',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withValues(alpha: 0.65),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'UID：$creatorId',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withValues(alpha: 0.45),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 12,
                            runSpacing: 4,
                            children: [
                              _buildAdminCharacterStat(
                                icon: Icons.play_arrow_rounded,
                                value: playCount,
                              ),
                              _buildAdminCharacterStat(
                                icon: Icons.favorite_rounded,
                                value: likesCount,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    PopupMenuButton<String>(
                      tooltip: '角色管理',
                      onSelected: (value) async {
                        switch (value) {
                          case 'adjustment_notice':
                            await _showSendAdminMailDialog(
                              initialRecipientId: creatorId,
                              initialTitle: '角色「$name」內容調整通知',
                              initialBody:
                              '你好，我們在查看角色「$name」時，發現部分內容可能需要調整。\n\n請在此說明需要調整的內容。',
                            );
                            break;

                          case 'private':
                            await _adminMoveCharacterToPrivate(
                              characterId: characterId,
                              characterName: name,
                              creatorId: creatorId,
                              characterData: data,
                            );
                            break;

                          case 'violation':
                            await _adminMarkCharacterViolation(
                              characterId: characterId,
                              characterName: name,
                              creatorId: creatorId,
                              characterData: data,
                            );
                            break;
                        }
                      },
                      itemBuilder: (_) => const [
                        PopupMenuItem(
                          value: 'adjustment_notice',
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              Icons.mark_email_unread_outlined,
                              color: Colors.orangeAccent,
                            ),
                            title: Text('寄送玩家信件'),
                          ),
                        ),
                        PopupMenuItem(
                          value: 'private',
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(Icons.lock_outline),
                            title: Text('轉為私人'),
                          ),
                        ),
                        PopupMenuItem(
                          value: 'violation',
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              Icons.gpp_bad_outlined,
                              color: Colors.redAccent,
                            ),
                            title: Text(
                              '標記違規',
                              style: TextStyle(
                                color: Colors.redAccent,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _adminApprovePendingCharacter({
    required String characterId,
    required String characterName,
    required String creatorId,
    required Map<String, dynamic> characterData,
  }) async {
    if (creatorId.trim().isEmpty) {
      ToastUtils.showCenterToast(
        context,
        '找不到角色創作者 UID，無法通過審核',
        isError: true,
      );
      return;
    }

    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('審核通過'),
          content: Text(
            '確定要讓「$characterName」通過審核並公開嗎？\n\n'
                '通過後，角色會從「審核中」移至「公開角色」。',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  dialogContext,
                  false,
                );
              },
              child: const Text('取消'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(
                  dialogContext,
                  true,
                );
              },
              child: const Text('確認通過'),
            ),
          ],
        );
      },
    );

    if (confirmed != true) return;

    try {
      final db = FirebaseFirestore.instance;

      final pendingRef = db
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('pending_characters')
          .doc(characterId);

      final publicRef = db
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('public_characters')
          .doc(characterId);

      final batch = db.batch();

      final Map<String, dynamic> publicData = {
        ...characterData,

        // 公開狀態
        'isPublic': true,

        // 審核狀態
        'moderationStatus': 'approved',

        // 清掉退回或違規可能留下來的欄位
        'rejectionReason': FieldValue.delete(),
        'violationReason': FieldValue.delete(),

        // 管理後台紀錄
        'adminAction': 'approved',
        'adminUpdatedAt': FieldValue.serverTimestamp(),

        // 正式公開時間
        'publishedAt': FieldValue.serverTimestamp(),

        // 保留創作者
        'createdBy': creatorId,
      };

      // 1. 建立 / 更新公開角色
      batch.set(
        publicRef,
        publicData,
        SetOptions(merge: true),
      );

      // 2. 刪除待審角色
      batch.delete(
        pendingRef,
      );

      await batch.commit();

      // 3. 清角色快取
      CharacterRepository.invalidate(
        characterId,
      );

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '「$characterName」已通過審核並公開',
        customIcon: Icons.check_circle_rounded,
      );
    } catch (e, stackTrace) {
      debugPrint(
        '❌ 審核角色通過失敗：$e',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '審核通過失敗：$e',
        isError: true,
      );
    }
  }

  Future<void> _adminRejectPendingCharacter({
    required String characterId,
    required String characterName,
    required String creatorId,
    required Map<String, dynamic> characterData,
  }) async {
    if (creatorId.trim().isEmpty) {
      ToastUtils.showCenterToast(
        context,
        '找不到角色創作者 UID，無法退回修改',
        isError: true,
      );
      return;
    }

    final TextEditingController reasonController = TextEditingController();

    final String? reason = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('退回修改'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '確定要將「$characterName」退回給創作者修改嗎？',
              ),
              const SizedBox(height: 16),
              TextField(
                controller: reasonController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: '退回原因',
                  hintText: '例如：角色描述需要補充、圖片不符合規範、設定內容需調整',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('取消'),
            ),
            FilledButton(
              onPressed: () {
                final value = reasonController.text.trim();

                if (value.isEmpty) {
                  ToastUtils.showCenterToast(
                    context,
                    '請先填寫退回原因',
                    isError: true,
                  );
                  return;
                }

                Navigator.pop(
                  dialogContext,
                  value,
                );
              },
              child: const Text('確認退回'),
            ),
          ],
        );
      },
    );

    reasonController.dispose();

    if (reason == null || reason.trim().isEmpty) {
      return;
    }

    try {
      final db = FirebaseFirestore.instance;

      final pendingRef = db
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('pending_characters')
          .doc(characterId);

      final privateRef = db
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('users')
          .doc(creatorId)
          .collection('private_characters')
          .doc(characterId);

      final batch = db.batch();

      final Map<String, dynamic> privateData = {
        ...characterData,

        'isPublic': false,

        // 退回狀態
        'moderationStatus': 'rejected',
        'rejectionReason': reason.trim(),

        // 後台紀錄
        'adminAction': 'rejected',
        'adminUpdatedAt': FieldValue.serverTimestamp(),
        'rejectedAt': FieldValue.serverTimestamp(),

        // 保留創作者 UID
        'createdBy': creatorId,
      };

      // 搬回創作者私人角色
      batch.set(
        privateRef,
        privateData,
        SetOptions(merge: true),
      );

      // 從待審區移除
      batch.delete(
        pendingRef,
      );

      await batch.commit();

      CharacterRepository.invalidate(
        characterId,
      );

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '已將「$characterName」退回修改',
        customIcon: Icons.undo_rounded,
      );
    } catch (e, stackTrace) {
      debugPrint(
        '❌ 退回角色修改失敗：$e',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '退回修改失敗：$e',
        isError: true,
      );
    }
  }

  Future<void> _adminPendingCharacterToViolation({
    required String characterId,
    required String characterName,
    required String creatorId,
    required Map<String, dynamic> characterData,
  }) async {
    final TextEditingController reasonController = TextEditingController();

    final String? reason = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('判定違規'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '確定要將「$characterName」判定為違規並封存嗎？',
              ),
              const SizedBox(height: 16),
              TextField(
                controller: reasonController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: '違規原因',
                  hintText: '例如：侵權、未成年內容、違反創作者規範',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('取消'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
              onPressed: () {
                final value = reasonController.text.trim();

                if (value.isEmpty) {
                  ToastUtils.showCenterToast(
                    context,
                    '請先填寫違規原因',
                    isError: true,
                  );
                  return;
                }

                Navigator.pop(
                  dialogContext,
                  value,
                );
              },
              child: const Text('確認判定違規'),
            ),
          ],
        );
      },
    );

    reasonController.dispose();

    if (reason == null || reason.trim().isEmpty) {
      return;
    }

    try {
      final db = FirebaseFirestore.instance;

      final pendingRef = db
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('pending_characters')
          .doc(characterId);

      final violationRef = db
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('violation_characters')
          .doc(characterId);

      final batch = db.batch();

      final Map<String, dynamic> violationData = {
        ...characterData,
        'isPublic': false,
        'moderationStatus': 'violation',
        'violationReason': reason.trim(),
        'originalOwnerId': creatorId,
        'adminAction': 'pending_to_violation',
        'adminUpdatedAt': FieldValue.serverTimestamp(),
        'violatedAt': FieldValue.serverTimestamp(),
        'createdBy': creatorId,
      };

      // 搬到違規角色區
      batch.set(
        violationRef,
        violationData,
        SetOptions(merge: true),
      );

      // 從待審區移除
      batch.delete(
        pendingRef,
      );

      await batch.commit();

      CharacterRepository.invalidate(
        characterId,
      );

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '已將「$characterName」判定為違規並封存',
        customIcon: Icons.gpp_bad_outlined,
      );
    } catch (e, stackTrace) {
      debugPrint(
        '❌ 待審角色判定違規失敗：$e',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '判定違規失敗：$e',
        isError: true,
      );
    }
  }

  Widget _buildPrivateCharactersAdminTab() {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collectionGroup('private_characters')
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                '讀取私人角色失敗：\n${snapshot.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.redAccent,
                ),
              ),
            ),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        // collectionGroup 可能讀到其他路徑下同名集合，
        // 所以只保留本 App 的私人角色。
        final docs = (snapshot.data?.docs ?? []).where((doc) {
          final path = doc.reference.path;

          return path.startsWith(
            'artifacts/${AppConfig.appId}/users/',
          );
        }).toList();

        docs.sort((a, b) {
          final aData = a.data();
          final bData = b.data();

          final aTime = aData['adminUpdatedAt'] ??
              aData['updatedAt'] ??
              aData['createdAt'];

          final bTime = bData['adminUpdatedAt'] ??
              bData['updatedAt'] ??
              bData['createdAt'];

          final int aMillis =
          aTime is Timestamp ? aTime.millisecondsSinceEpoch : 0;

          final int bMillis =
          bTime is Timestamp ? bTime.millisecondsSinceEpoch : 0;

          return bMillis.compareTo(aMillis);
        });

        if (docs.isEmpty) {
          return const _AdminCharacterPlaceholder(
            icon: Icons.lock_open_outlined,
            title: '目前沒有私人角色',
            description: '創作者的私人角色會顯示在這裡',
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: docs.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final doc = docs[index];
            final data = doc.data();

            final String characterId = doc.id;

            final String characterName =
                data['name']?.toString().trim() ?? '未命名角色';

            final String avatarPath =
                data['avatarPath']?.toString().trim() ?? '';

            final String creatorName =
                data['creatorName']?.toString().trim() ?? '未知創作者';

            final String createdBy = data['createdBy']?.toString().trim() ?? '';

            // 路徑：
            // artifacts/appId/users/UID/private_characters/characterId
            final String ownerUid =
                doc.reference.parent.parent?.id ?? createdBy;

            final int playCount = (data['playCount'] as num?)?.toInt() ?? 0;

            final int likesCount = (data['likesCount'] as num?)?.toInt() ?? 0;

            return Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: Theme.of(context)
                      .colorScheme
                      .outlineVariant
                      .withValues(alpha: 0.55),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: Colors.grey.shade200,
                      backgroundImage: avatarPath.isNotEmpty
                          ? getAvatarImageProvider(
                        avatarPath,
                      )
                          : null,
                      child: avatarPath.isEmpty
                          ? const Icon(
                        Icons.person_rounded,
                      )
                          : null,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  characterName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.grey.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  '私人',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '創作者：$creatorName',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withValues(alpha: 0.65),
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'UID：$ownerUid',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withValues(alpha: 0.45),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 12,
                            runSpacing: 4,
                            children: [
                              _buildAdminCharacterStat(
                                icon: Icons.play_arrow_rounded,
                                value: playCount,
                              ),
                              _buildAdminCharacterStat(
                                icon: Icons.favorite_rounded,
                                value: likesCount,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    PopupMenuButton<String>(
                      tooltip: '角色管理',
                      onSelected: (value) async {
                        switch (value) {
                          case 'public':
                            await _adminRestorePrivateCharacterToPublic(
                              characterId: characterId,
                              characterName: characterName,
                              ownerUid: ownerUid,
                              characterData: data,
                            );
                            break;

                          case 'violation':
                            await _adminMovePrivateCharacterToViolation(
                              characterId: characterId,
                              characterName: characterName,
                              ownerUid: ownerUid,
                              characterData: data,
                            );
                            break;
                        }
                      },
                      itemBuilder: (_) => const [
                        PopupMenuItem(
                          value: 'public',
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              Icons.public_rounded,
                              color: Colors.green,
                            ),
                            title: Text('恢復公開'),
                          ),
                        ),
                        PopupMenuItem(
                          value: 'violation',
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              Icons.gpp_bad_outlined,
                              color: Colors.redAccent,
                            ),
                            title: Text(
                              '標記違規',
                              style: TextStyle(
                                color: Colors.redAccent,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildAdminCharacterStat({
    required IconData icon,
    required int value,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 16,
          color: Colors.grey,
        ),
        const SizedBox(width: 3),
        Text(
          '$value',
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // 舊版角色專屬寄信流程先保留，確認通用寄信穩定後可刪除。
  // ignore: unused_element
  Future<void> _sendCharacterAdjustmentNotice({
    required String characterId,
    required String characterName,
    required String creatorId,
  }) async {
    if (creatorId.isEmpty) {
      ToastUtils.showCenterToast(
        context,
        '此角色沒有 createdBy，無法寄送通知',
        isError: true,
      );
      return;
    }

    final reasonController = TextEditingController();
    bool requirePrivate = true;

    final Map<String, dynamic>? notice = await showDialog<Map<String, dynamic>>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Row(
                children: [
                  Icon(
                    Icons.mark_email_unread_outlined,
                    color: Colors.orangeAccent,
                  ),
                  SizedBox(width: 9),
                  Expanded(child: Text('寄送角色調整通知')),
                ],
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('角色：「$characterName」'),
                    const SizedBox(height: 6),
                    Text(
                      '創作者 UID：$creatorId',
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 18),
                    TextField(
                      controller: reasonController,
                      minLines: 4,
                      maxLines: 8,
                      maxLength: 1000,
                      decoration: const InputDecoration(
                        labelText: '需要調整的內容',
                        hintText: '例如：角色介紹含有不符合創作者規範的內容，請調整後再公開。',
                        alignLabelWithHint: true,
                        border: OutlineInputBorder(),
                      ),
                    ),
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      value: requirePrivate,
                      title: const Text('建議先將角色轉為私人'),
                      subtitle: const Text(
                        '這是信件提醒，不會自動將角色下架。',
                      ),
                      onChanged: (value) {
                        setDialogState(() {
                          requirePrivate = value ?? true;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('取消'),
                ),
                FilledButton.icon(
                  onPressed: () {
                    final reason = reasonController.text.trim();

                    if (reason.isEmpty) {
                      ToastUtils.showCenterToast(
                        context,
                        '請填寫需要調整的內容',
                        isError: true,
                      );
                      return;
                    }

                    Navigator.pop(dialogContext, {
                      'reason': reason,
                      'requirePrivate': requirePrivate,
                    });
                  },
                  icon: const Icon(Icons.send_rounded),
                  label: const Text('確認寄送'),
                ),
              ],
            );
          },
        );
      },
    );

    reasonController.dispose();

    if (notice == null || !mounted) return;

    try {
      final callable = _usAdminFunctions.httpsCallable(
        'sendCharacterAdjustmentNoticeUs',
      );

      await callable.call({
        'characterId': characterId,
        'reason': notice['reason'],
        'requirePrivate': notice['requirePrivate'] == true,
      });

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '已將調整通知寄給「$characterName」的創作者',
        customIcon: Icons.mark_email_read_rounded,
      );
    } on FirebaseFunctionsException catch (error) {
      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        error.message ?? '寄送調整通知失敗',
        isError: true,
      );
    } catch (error, stackTrace) {
      debugPrint('❌ 寄送角色調整通知失敗：$error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '寄送調整通知失敗，請稍後再試',
        isError: true,
      );
    }
  }

  Future<void> _showSendAdminMailDialog({
    String initialRecipientId = '',
    String initialTitle = '',
    String initialBody = '',
  }) async {
    // 從 PopupMenuButton 進入時，先等選單 Overlay 完全關閉。
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;

    final recipientController = TextEditingController(
      text: initialRecipientId,
    );
    final mailTitleController = TextEditingController(
      text: initialTitle,
    );
    final mailBodyController = TextEditingController(
      text: initialBody,
    );

    final attachmentController = TextEditingController();
    String verifiedUid = '';
    String recipientName = '';
    bool isChecking = false;
    bool isSending = false;

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            Future<void> verifyRecipient() async {
              final uid = recipientController.text.trim();

              if (uid.isEmpty) {
                ToastUtils.showCenterToast(
                  context,
                  '請輸入玩家 UID',
                  isError: true,
                );
                return;
              }

              setDialogState(() => isChecking = true);

              try {
                final result = await _usAdminFunctions
                    .httpsCallable('lookupAdminMailboxRecipientUs')
                    .call({'recipientUid': uid});

                final data = result.data is Map
                    ? Map<String, dynamic>.from(result.data as Map)
                    : <String, dynamic>{};

                if (!dialogContext.mounted) return;

                if (data['exists'] != true) {
                  setDialogState(() {
                    verifiedUid = '';
                    recipientName = '';
                  });
                  ToastUtils.showCenterToast(
                    context,
                    '找不到這位玩家，請檢查 UID',
                    isError: true,
                  );
                  return;
                }

                setDialogState(() {
                  verifiedUid = uid;
                  recipientName =
                      data['recipientName']?.toString().trim() ?? '未設定暱稱的玩家';
                });
              } on FirebaseFunctionsException catch (error) {
                if (!dialogContext.mounted) return;
                ToastUtils.showCenterToast(
                  context,
                  error.message ?? '查詢玩家失敗',
                  isError: true,
                );
              } finally {
                if (dialogContext.mounted) {
                  setDialogState(() => isChecking = false);
                }
              }
            }

            Future<void> sendMail() async {
              final currentUid = recipientController.text.trim();
              final title = mailTitleController.text.trim();
              final body = mailBodyController.text.trim();

              if (verifiedUid.isEmpty || verifiedUid != currentUid) {
                ToastUtils.showCenterToast(
                  context,
                  '請先查詢並確認收件人',
                  isError: true,
                );
                return;
              }

              if (title.isEmpty || body.isEmpty) {
                ToastUtils.showCenterToast(
                  context,
                  '請填寫信件標題與內容',
                  isError: true,
                );
                return;
              }

              final attachmentRefs = <Map<String, String>>[];
              for (final line in attachmentController.text.split('\n')) {
                if (line.trim().isEmpty) continue;
                final parts = line.trim().split('/');
                if (parts.length != 2 || parts.any((part) => part.trim().isEmpty)) {
                  ToastUtils.showCenterToast(context, '附件請使用 eventId/itemId 格式', isError: true);
                  return;
                }
                attachmentRefs.add({'eventId': parts[0].trim(), 'itemId': parts[1].trim()});
              }
              setDialogState(() => isSending = true);

              try {
                await _usAdminFunctions.httpsCallable('sendAdminMailboxMessageUs').call({
                  'recipientUid': verifiedUid,
                  'title': title,
                  'body': body,
                  'attachmentRefs': attachmentRefs,
                });

                if (!dialogContext.mounted) return;
                Navigator.pop(dialogContext);

                if (!mounted) return;
                ToastUtils.showCenterToast(
                  this.context,
                  '信件已寄給 $recipientName',
                  customIcon: Icons.mark_email_read_rounded,
                );
              } on FirebaseFunctionsException catch (error) {
                if (!dialogContext.mounted) return;
                ToastUtils.showCenterToast(
                  context,
                  error.message ?? '寄信失敗',
                  isError: true,
                );
              } finally {
                if (dialogContext.mounted) {
                  setDialogState(() => isSending = false);
                }
              }
            }

            return AlertDialog(
              title: const Row(
                children: [
                  Icon(Icons.forward_to_inbox_rounded),
                  SizedBox(width: 8),
                  Text('寄送玩家信件'),
                ],
              ),
              content: SizedBox(
                width: 520,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: recipientController,
                        decoration: InputDecoration(
                          labelText: '收件人 UID',
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            tooltip: '查詢收件人',
                            onPressed: isChecking ? null : verifyRecipient,
                            icon: isChecking
                                ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                                : const Icon(Icons.person_search_rounded),
                          ),
                        ),
                        onChanged: (_) {
                          if (verifiedUid.isNotEmpty) {
                            setDialogState(() {
                              verifiedUid = '';
                              recipientName = '';
                            });
                          }
                        },
                      ),
                      if (verifiedUid.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text('✓ 收件人：$recipientName'),
                        ),
                      ],
                      const SizedBox(height: 16),
                      TextField(
                        controller: mailTitleController,
                        maxLength: 100,
                        decoration: const InputDecoration(
                          labelText: '信件標題',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: mailBodyController,
                        minLines: 6,
                        maxLines: 12,
                        maxLength: 3000,
                        decoration: const InputDecoration(
                          labelText: '信件內容',
                          alignLabelWithHint: true,
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: attachmentController,
                        minLines: 2, maxLines: 5,
                        decoration: const InputDecoration(
                          labelText: '收藏品附件（選填）',
                          helperText: '每行一件：eventId/itemId，最多12件',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed:
                  isSending ? null : () => Navigator.pop(dialogContext),
                  child: const Text('取消'),
                ),
                FilledButton.icon(
                  onPressed: isSending ? null : sendMail,
                  icon: isSending
                      ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                      : const Icon(Icons.send_rounded),
                  label: Text(isSending ? '寄送中…' : '寄送信件'),
                ),
              ],
            );
          },
        );
      },
    );

    // 等待 Dialog 關閉動畫完成後再釋放 Controller。
    await Future<void>.delayed(
      const Duration(milliseconds: 350),
    );

    recipientController.dispose();
    mailTitleController.dispose();
    mailBodyController.dispose();
    attachmentController.dispose();
  }

  Future<void> _adminMoveCharacterToPrivate({
    required String characterId,
    required String characterName,
    required String creatorId,
    required Map<String, dynamic> characterData,
  }) async {
    if (creatorId.isEmpty) {
      ToastUtils.showCenterToast(
        context,
        '此角色沒有 createdBy，無法轉為私人',
        isError: true,
      );
      return;
    }

    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('轉為私人角色'),
        content: Text(
          '確定要將「$characterName」轉為私人嗎？\n\n'
              '轉換後，角色會從公開區下架，'
              '但仍保留在創作者的私人角色中。',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('確認轉為私人'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      final db = FirebaseFirestore.instance;
      final batch = db.batch();

      final publicRef = db
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('public_characters')
          .doc(characterId);

      final privateRef = db
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('users')
          .doc(creatorId)
          .collection('private_characters')
          .doc(characterId);

      final Map<String, dynamic> privateData = {
        ...characterData,
        'isPublic': false,
        'moderationStatus': 'normal',
        'adminUpdatedAt': FieldValue.serverTimestamp(),
        'adminAction': 'moved_to_private',
      };

      batch.set(
        privateRef,
        privateData,
        SetOptions(merge: true),
      );

      batch.delete(publicRef);

      await batch.commit();
      CharacterRepository.invalidate(
        characterId,
      );

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '已將「$characterName」轉為私人',
        customIcon: Icons.lock_rounded,
      );
    } catch (e, stackTrace) {
      debugPrint('❌ 管理員轉私人失敗：$e');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '轉為私人失敗：$e',
        isError: true,
      );
    }
  }

  Future<void> _adminMarkCharacterViolation({
    required String characterId,
    required String characterName,
    required String creatorId,
    required Map<String, dynamic> characterData,
  }) async {
    final TextEditingController reasonController = TextEditingController();

    final String? reason = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('標記違規角色'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '確定要將「$characterName」標記為違規並下架嗎？',
            ),
            const SizedBox(height: 16),
            TextField(
              controller: reasonController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: '違規原因',
                hintText: '例如：侵權、未成年內容、違反創作者規範',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('取消'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.redAccent,
            ),
            onPressed: () {
              final value = reasonController.text.trim();

              if (value.isEmpty) {
                return;
              }

              Navigator.pop(
                dialogContext,
                value,
              );
            },
            child: const Text('確認下架'),
          ),
        ],
      ),
    );

    reasonController.dispose();

    if (reason == null || reason.isEmpty) {
      return;
    }

    try {
      final db = FirebaseFirestore.instance;
      final batch = db.batch();

      final publicRef = db
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('public_characters')
          .doc(characterId);

      final violationRef = db
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('violation_characters')
          .doc(characterId);

      final Map<String, dynamic> violationData = {
        ...characterData,
        'isPublic': false,
        'moderationStatus': 'violation',
        'violationReason': reason,
        'violatedAt': FieldValue.serverTimestamp(),
        'adminUpdatedAt': FieldValue.serverTimestamp(),
        'originalOwnerId': creatorId,
      };

      batch.set(
        violationRef,
        violationData,
        SetOptions(merge: true),
      );

      batch.delete(publicRef);

      await batch.commit();

      CharacterRepository.invalidate(
        characterId,
      );

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '已將「$characterName」標記違規並下架',
        customIcon: Icons.gpp_bad_outlined,
      );
    } catch (e, stackTrace) {
      debugPrint('❌ 標記違規失敗：$e');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '標記違規失敗：$e',
        isError: true,
      );
    }
  }

  Future<void> _adminRestorePrivateCharacterToPublic({
    required String characterId,
    required String characterName,
    required String ownerUid,
    required Map<String, dynamic> characterData,
  }) async {
    if (ownerUid.trim().isEmpty) {
      ToastUtils.showCenterToast(
        context,
        '找不到角色創作者 UID，無法恢復公開',
        isError: true,
      );
      return;
    }

    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('恢復公開角色'),
          content: Text(
            '確定要將「$characterName」恢復公開嗎？\n\n'
                '恢復後會重新出現在公開角色區。',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('取消'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('確認恢復公開'),
            ),
          ],
        );
      },
    );

    if (confirmed != true) return;

    try {
      final db = FirebaseFirestore.instance;
      final batch = db.batch();

      final privateRef = db
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('users')
          .doc(ownerUid)
          .collection('private_characters')
          .doc(characterId);

      final publicRef = db
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('public_characters')
          .doc(characterId);

      final Map<String, dynamic> publicData = {
        ...characterData,
        'isPublic': true,
        'moderationStatus': 'normal',
        'adminAction': 'restored_to_public',
        'adminUpdatedAt': FieldValue.serverTimestamp(),
        'publishedAt':
        characterData['publishedAt'] ?? FieldValue.serverTimestamp(),
      };

      batch.set(
        publicRef,
        publicData,
        SetOptions(merge: true),
      );

      batch.delete(privateRef);

      await batch.commit();

      CharacterRepository.invalidate(
        characterId,
      );

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '已將「$characterName」恢復公開',
        customIcon: Icons.public_rounded,
      );
    } catch (e, stackTrace) {
      debugPrint('❌ 恢復公開失敗：$e');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '恢復公開失敗：$e',
        isError: true,
      );
    }
  }

  Future<void> _adminMovePrivateCharacterToViolation({
    required String characterId,
    required String characterName,
    required String ownerUid,
    required Map<String, dynamic> characterData,
  }) async {
    final TextEditingController reasonController = TextEditingController();

    final String? reason = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('標記私人角色違規'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '確定要將「$characterName」標記為違規嗎？',
              ),
              const SizedBox(height: 16),
              TextField(
                controller: reasonController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: '違規原因',
                  hintText: '例如：侵權、未成年內容、違反創作者規範',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('取消'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
              onPressed: () {
                final value = reasonController.text.trim();

                if (value.isEmpty) {
                  ToastUtils.showCenterToast(
                    context,
                    '請先填寫違規原因',
                    isError: true,
                  );
                  return;
                }

                Navigator.pop(
                  dialogContext,
                  value,
                );
              },
              child: const Text('確認標記違規'),
            ),
          ],
        );
      },
    );

    reasonController.dispose();

    if (reason == null || reason.trim().isEmpty) {
      return;
    }

    try {
      final db = FirebaseFirestore.instance;
      final batch = db.batch();

      final privateRef = db
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('users')
          .doc(ownerUid)
          .collection('private_characters')
          .doc(characterId);

      final violationRef = db
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('violation_characters')
          .doc(characterId);

      final Map<String, dynamic> violationData = {
        ...characterData,
        'isPublic': false,
        'moderationStatus': 'violation',
        'violationReason': reason.trim(),
        'originalOwnerId': ownerUid,
        'violatedAt': FieldValue.serverTimestamp(),
        'adminUpdatedAt': FieldValue.serverTimestamp(),
        'adminAction': 'private_to_violation',
      };

      batch.set(
        violationRef,
        violationData,
        SetOptions(merge: true),
      );

      batch.delete(privateRef);

      await batch.commit();

      CharacterRepository.invalidate(
        characterId,
      );

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '已將「$characterName」標記違規',
        customIcon: Icons.gpp_bad_outlined,
      );
    } catch (e, stackTrace) {
      debugPrint('❌ 私人角色標記違規失敗：$e');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        '標記違規失敗：$e',
        isError: true,
      );
    }
  }

  Widget _buildVoiceBankTab() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('voice_bank')
          .orderBy('name')
          .snapshots(),
      builder: (context, snapshot) {
        final docs = snapshot.data?.docs ?? [];

        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // 🌍 遊玩指南翻譯同步
            _buildHelpTranslationAdminCard(
              context,
            ),

            const SizedBox(height: 20),

            // 🔎 拾光牆搜尋索引管理
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.manage_search_rounded,
                          color: Colors.blueAccent,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            '拾光牆搜尋索引',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '掃描所有舊公開貼文，依貼文內容與作者名稱補上 '
                          'searchKeywords，讓歷史貼文也能在拾光牆被搜尋。'
                          '重複執行會重新整理索引，不會建立重複貼文。',
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: _isBackfillingMomentSearch
                            ? null
                            : _backfillMomentSearchKeywords,
                        icon: _isBackfillingMomentSearch
                            ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                            : const Icon(Icons.saved_search_rounded),
                        label: Text(
                          _isBackfillingMomentSearch
                              ? '正在補建搜尋索引...'
                              : '補建舊公開貼文搜尋索引',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 👤 創作者名稱同步
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.manage_accounts_rounded,
                          color: Colors.deepPurple,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            '創作者名稱同步',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '根據角色的 createdBy，從 users/{uid} 讀取 nickname，'
                          '並補上 creatorName 與 creatorNameLower。',
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed:
                        _isSyncingCreatorNames ? null : _syncCreatorNames,
                        icon: _isSyncingCreatorNames
                            ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                            : const Icon(
                          Icons.sync_rounded,
                        ),
                        label: Text(
                          _isSyncingCreatorNames ? '同步創作者名稱中...' : '一鍵同步創作者名稱',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 🎤 Voice Bank 管理
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.record_voice_over_rounded,
                          color: Colors.pinkAccent,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Voice Bank 管理',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '探索共享音色、試聽與管理推薦。'
                          '原始初始化不再從此入口執行。',
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed:
                        () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AdminVoiceBankPage())),
                        icon: const Icon(Icons.library_music_outlined),
                        label: Text(
                          '開啟聲音管理中心',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AdminEnvironmentSoundPage())),
                icon: const Icon(Icons.surround_sound_outlined),
                label: const Text('開啟環境音效庫'),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '目前共 ${docs.length} 個聲音',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            // 下面原本的讀取狀態與 Voice 清單
            if (snapshot.connectionState == ConnectionState.waiting)
              const Padding(
                padding: EdgeInsets.all(30),
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              )
            else if (snapshot.hasError)
              Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  '讀取聲音庫失敗：${snapshot.error}',
                  style: const TextStyle(
                    color: Colors.red,
                  ),
                ),
              )
            else if (docs.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(
                      child: Text(
                        '目前尚未建立 Voice Bank',
                      ),
                    ),
                  ),
                )
              else
                ...docs.map((doc) {
                  // 你原本這裡的內容全部保留
                  final data = doc.data() as Map<String, dynamic>;

                  final String name = data['name']?.toString() ?? '未命名聲音';

                  final String voiceId = data['voiceId']?.toString() ?? '';

                  final String gender = data['gender']?.toString() ?? '';

                  final String age = data['age']?.toString() ?? '';

                  final bool enabled = data['enabled'] == true;

                  final tags = data['tags'] is List
                      ? List<String>.from(
                    data['tags'],
                  )
                      : <String>[];

                  return Card(
                    margin: const EdgeInsets.only(
                      bottom: 10,
                    ),
                    child: ListTile(
                      // 你原本 ListTile 內容全部保留
                      title: Text(name),
                    ),
                  );
                }),
          ],
        );
      },
    );
  }

  Widget _buildReportTab() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('reports').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          print("🚨 檢舉頁面報錯：${snapshot.error}");
          return Center(
              child: Text('載入失敗：\n${snapshot.error}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red)));
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData) {
          return const Center(
            child: Text('目前沒有待處理的案件 ✨'),
          );
        }

        final docs = snapshot.data!.docs.where((doc) {
          final data = doc.data() as Map<String, dynamic>;

          final status = data['status']?.toString().trim();

          return status == null || status.isEmpty || status == 'pending';
        }).toList();

        if (docs.isEmpty) {
          return const Center(
            child: Text('目前沒有待處理的案件 ✨'),
          );
        }

        return ListView.builder(
          itemCount: docs.length,
          itemBuilder: (context, index) {
            var data = docs[index].data() as Map<String, dynamic>;
            final String imageUrl = data['imageUrl']?.toString().trim() ?? '';
            // ✨ 1. 智慧解析檢舉類型與標題
            String typeText = '一般檢舉';
            String targetName = '';
            String displayContent = data['content']?.toString() ?? '無具體文字';

            if (data['type'] == 'character' ||
                data['relatedType'] == 'character') {
              typeText = '🚩 角色檢舉';

              final characterName =
              data['reportedCharacterName']?.toString().trim();

              if (characterName != null && characterName.isNotEmpty) {
                targetName = '角色：$characterName';
              }

              final reason = data['reason']?.toString().trim() ?? '';

              final details = data['details']?.toString().trim() ?? '';

              if (details.isNotEmpty) {
                displayContent = '檢舉原因：$reason\n補充說明：$details';
              } else {
                displayContent = '檢舉原因：$reason';
              }
            } else if (data['type'] == 'block_character') {
              typeText = '🚫 封鎖角色';

              targetName = data['blockedCharacterName'] != null
                  ? '角色：${data['blockedCharacterName']}'
                  : '';
            } else if (data['relatedType'] == 'moment') {
              typeText = '💬 貼文相關';
            } else if (data['reportedMessage'] != null ||
                data['reason'] == '回覆不恰當') {
              typeText = '💬 聊天回覆檢舉';

              if (data['reason'] != null) {
                targetName = '原因：${data['reason']}';
              }

              if (data['reportedMessage'] != null) {
                displayContent = '被檢舉訊息：「${data['reportedMessage']}」';
              }
            }

// 組合顯示的主標題
            String mainTitle =
            targetName.isNotEmpty ? '$typeText - $targetName' : typeText;

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              elevation: 2,
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                title: Text(
                  mainTitle,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.pinkAccent),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '回報內容：'
                            '${data['content'] ?? '無具體文字'}',
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '回報者 UID：'
                            '${data['reporterId'] ?? data['userId'] ?? data['createdBy'] ?? '未知'}',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                      if (imageUrl.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: InkWell(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (_) => Dialog(
                                  backgroundColor: Colors.transparent,
                                  child: InteractiveViewer(
                                    child: Image.network(
                                      imageUrl,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              );
                            },
                            child: Image.network(
                              imageUrl,
                              width: double.infinity,
                              height: 180,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                trailing: ElevatedButton(
                  onPressed: () => _showReplyDialog(
                      docs[index].id,
                      data['reporterId'] ??
                          data['userId'] ??
                          data['createdBy'] ??
                          '',
                      data['content'] ??
                          data['blockedCharacterName'] ??
                          '該檢舉項目'),
                  child: const Text('處理'),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _AdminCharacterPlaceholder extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _AdminCharacterPlaceholder({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const SizedBox(height: 50),
        Icon(
          icon,
          size: 68,
          color: theme.colorScheme.primary.withValues(
            alpha: 0.45,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          description,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            height: 1.5,
            color: theme.colorScheme.onSurface.withValues(
              alpha: 0.58,
            ),
          ),
        ),
      ],
    );
  }
}



// 2026/10：管理員手動營運成本帳。僅呼叫 us-central1；不寫任何玩家資料。
class _AdminOperatingCostCard extends StatefulWidget {
  const _AdminOperatingCostCard();

  @override
  State<_AdminOperatingCostCard> createState() => _AdminOperatingCostCardState();
}

class _AdminOperatingCostCardState extends State<_AdminOperatingCostCard> {
  static const _labels = <String,String>{
    'gemini': 'Gemini API',
    'firebase': 'Firebase / Google Cloud',
    'runpod': 'Runpod',
    'elevenlabs': 'ElevenLabs',
    'otherAi': '其他 AI 平台',
    'marketing': '廣告與行銷',
    'other': '其他營運費用',
    'platformFees': 'Apple / Google Play 平台抽成（僅未扣除部分）',
  };
  final _controllers = <String, TextEditingController>{
    for (final key in _labels.keys) key: TextEditingController(),
  };
  final _revenue = TextEditingController();
  final _notes = TextEditingController();
  final _api = FirebaseFunctions.instanceFor(region: 'us-central1');
  late DateTime _month;
  bool _loading = true;
  bool _saving = false;
  String? _error;
  bool _exists = false;

  @override
  void initState() {
    super.initState();
    _month = DateTime(DateTime.now().year, DateTime.now().month);
    _load();
  }

  String get _monthKey => '${_month.year}-${_month.month.toString().padLeft(2, '0')}';
  double _amount(String text) => double.tryParse(text.trim()) ?? 0;
  String _money(double n) => 'NT\$${NumberFormat('#,##0.##').format(n)}';

  Future<void> _load() async {
    setState(() { _loading = true; _error = null; });
    try {
      final result = await _api.httpsCallable('getAdminOperatingCostsUs')
          .call(<String,dynamic>{'month': _monthKey});
      final data = Map<String,dynamic>.from(result.data as Map);
      final costs = Map<String,dynamic>.from(data['costs'] as Map? ?? {});
      if (!mounted) return;
      _exists = data['exists'] == true;
      _revenue.text = (data['revenueGross'] ?? 0).toString();
      _notes.text = (data['notes'] ?? '').toString();
      for (final entry in _controllers.entries) {
        entry.value.text = (costs[entry.key] ?? 0).toString();
      }
    } on FirebaseFunctionsException catch (e) {
      if (mounted) _error = '[${e.code}] ${e.message ?? '讀取失敗'}';
    } catch (e) {
      if (mounted) _error = e.toString();
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _moveMonth(int diff) {
    if (_saving || _loading) return;
    _month = DateTime(_month.year, _month.month + diff);
    _load();
  }

  Future<void> _save() async {
    if (_saving || _loading) return;
    final all = <String, String>{
      'revenueGross': _revenue.text,
      for (final e in _controllers.entries) e.key: e.value.text,
    };
    for (final e in all.entries) {
      final v = double.tryParse(e.value.trim());
      if (v == null || !v.isFinite || v < 0 || v > 100000000) {
        setState(() => _error = '金額「${e.key}」請輸入 0 以上的有效數字');
        return;
      }
    }
    setState(() { _saving = true; _error = null; });
    try {
      await _api.httpsCallable('saveAdminOperatingCostsUs').call({
        'month': _monthKey,
        'revenueGross': double.parse(_revenue.text.trim()),
        'costs': {for (final e in _controllers.entries) e.key: double.parse(e.value.text.trim())},
        'notes': _notes.text.trim(),
      });
      if (!mounted) return;
      _exists = true;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('營運成本已儲存')));
    } on FirebaseFunctionsException catch (e) {
      if (mounted) _error = '[${e.code}] ${e.message ?? '儲存失敗'}';
    } catch (e) {
      if (mounted) _error = e.toString();
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  void dispose() {
    for (final c in _controllers.values) { c.dispose(); }
    _revenue.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final costs = _controllers.entries.fold<double>(0,(sum,e) => sum + _amount(e.value.text));
    final gross = _amount(_revenue.text);
    final fee = _amount(_controllers['platformFees']!.text);
    return Card(
      margin: const EdgeInsets.fromLTRB(16,16,16,20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,children: [
          const Text('每月營運成本與損益', style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('手動填寫已發生的實際帳單金額（新台幣）。不會修改訂單、玩家花花或扣款。', style: TextStyle(fontSize: 12)),
          Row(children: [
            IconButton(onPressed: _loading ? null : () => _moveMonth(-1),icon: const Icon(Icons.chevron_left)),
            Expanded(child: Center(child: Text(_monthKey,style: const TextStyle(fontWeight: FontWeight.bold)))),
            IconButton(onPressed: _loading ? null : () => _moveMonth(1),icon: const Icon(Icons.chevron_right)),
            IconButton(onPressed: _loading ? null : _load,icon: const Icon(Icons.refresh),tooltip:'重新讀取'),
          ]),
          if (_loading) const LinearProgressIndicator(),
          if (_error != null) Padding(padding: const EdgeInsets.symmetric(vertical:8), child: Text(_error!,style: const TextStyle(color:Colors.red))),
          if (!_loading) ...[
            Text(_exists ? '已建立月份紀錄' : '尚無此月份紀錄，以下預設值均為 0',style: const TextStyle(fontSize:12)),
            const SizedBox(height:12),
            TextField(controller:_revenue,keyboardType:const TextInputType.numberWithOptions(decimal:true),
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(labelText:'玩家付款總收入（尚未扣平台抽成）',prefixText:'NT\$ ',border:OutlineInputBorder())),
            const SizedBox(height:12),
            for (final entry in _labels.entries) ...[
              TextField(controller:_controllers[entry.key], keyboardType: const TextInputType.numberWithOptions(decimal:true),
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(labelText:entry.value,prefixText:'NT\$ ',border: const OutlineInputBorder())),
              const SizedBox(height:10),
            ],
            TextField(controller:_notes,maxLines:2,maxLength:1000,decoration: const InputDecoration(labelText:'本月備註（選填）',border:OutlineInputBorder())),
            const SizedBox(height:8),
            Text('平台抽成後收入：${_money(gross-fee)}'),
            Text('全部成本（含平台抽成）：${_money(costs)}'),
            Text('營運結餘：${_money(gross-costs)}',style:const TextStyle(fontSize:17,fontWeight:FontWeight.bold)),
            const SizedBox(height:6),
            const Text('注意：若填寫的是商店實際撥款淨額，請先換算為付款總收入；平台抽成請勿重複列入其他成本。此為營運結餘，非會計稅後淨利。',style:TextStyle(fontSize:12)),
            const SizedBox(height:12),
            Align(alignment:Alignment.centerRight,child: FilledButton.icon(
              onPressed:_saving ? null : _save,
              icon:_saving ? const SizedBox(width:16,height:16,child:CircularProgressIndicator(strokeWidth:2)) : const Icon(Icons.save_outlined),
              label:Text(_saving ? '儲存中…' : '儲存本月帳務'),
            )),
          ],
        ]),
      ),
    );
  }
}

class _LazyAdminTab extends StatefulWidget {
  final Widget Function() builder;
  final bool cacheChild;

  const _LazyAdminTab({
    required this.builder,
    this.cacheChild = true,
  });

  @override
  State<_LazyAdminTab> createState() => _LazyAdminTabState();
}

class _LazyAdminTabState extends State<_LazyAdminTab>
    with AutomaticKeepAliveClientMixin {
  Widget? _child;

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    // 一般後台頁面繼續快取，避免每次切 Tab 都重新建立。
    // 活動編輯頁需要即時反映 parent state，
    // 所以 cacheChild = false 時每次重新 build。
    if (!widget.cacheChild) {
      return widget.builder();
    }

    return _child ??= widget.builder();
  }
}
class _RewardCampaignLazyLoader extends StatefulWidget {
  final Future<void> Function() onFirstBuild;
  final Widget Function() childBuilder;

  const _RewardCampaignLazyLoader({
    required this.onFirstBuild,
    required this.childBuilder,
  });

  @override
  State<_RewardCampaignLazyLoader> createState() =>
      _RewardCampaignLazyLoaderState();
}

class _RewardCampaignLazyLoaderState extends State<_RewardCampaignLazyLoader> {
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onFirstBuild();
    });
  }

  @override
  Widget build(BuildContext context) => widget.childBuilder();
}
