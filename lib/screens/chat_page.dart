import '../widgets/latest_message_arrow.dart';
import '../widgets/styled_player_message.dart';
import '../services/chat_status_display.dart';
import '../services/chat_reply_recovery.dart';
import 'dart:async';
import 'dart:io';
import 'chat_search_page.dart';
import 'chat_transcript_book_page.dart';
import 'dart:math';
import 'interaction_play_page.dart';
import 'package:crypto/crypto.dart' show sha256;
import 'dart:convert'; // ✨✨✨ 加上這行！專門處理 JSON 和 utf8 的內建工具箱
import 'dart:ui' show ImageFilter;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_firestore/cloud_firestore.dart' as fs show Source;
import 'package:audioplayers/audioplayers.dart' hide Source;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import '../services/toast_utils.dart';
import '../utils/character_navigator.dart';
import 'about_us_page.dart';
import 'call_screen.dart';
import 'login_page.dart';
import 'user_profile_popup.dart';
import 'package:lianlian_shiguang/main.dart';
import '../services/theme_notifier.dart';
import '../utils/image_utils.dart';
import 'about_me_page.dart';
import 'character_model.dart';
import 'memo_page.dart';
import '../services/role_agreement_candidate.dart';
import 'period_tracker_page.dart';
import 'story_summary_page.dart';
import 'package:intl/intl.dart';
import 'store_page.dart';
import 'backpack_page.dart';
import 'background_settings_page.dart';
import '../widgets/dice_duel_overlay.dart';
import '../services/app_constants.dart';
import '../services/birthday_chat_service.dart';
import 'desktop_widget_service.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:audioplayers/audioplayers.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'feedback_page.dart';
import 'chat_header.dart';
import 'chat_side_menu.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:showcaseview/showcaseview.dart';
import 'chat_input_bar.dart';
import 'scene_page.dart';
import 'package:lianlian_shiguang/l10n/app_l10n.dart';

//聊天頁面ˋ
enum ChatMode { daily, story, immersive, resonance, gemini }

class FlowerStage {
  final int threshold;
  final String imagePath;
  const FlowerStage({required this.threshold, required this.imagePath});
}

class ChatMessage {
  final String id; // 資料庫的 ID
  final String sender; // 'user' 或 'ai'
  String text; // 👈 拿掉 final，這樣 AI 說話時才能「一段一段加進去」
  final String type; // 'text', 'image', 'audio'
  final String path; // 圖片或音檔的路徑
  final Timestamp timestamp;
  final bool isAI; // 方便 UI 判斷要靠左還是靠右

  // ☁️ 這一則 AI 回覆當下的狀態欄快照。
  // 舊訊息保存自己的狀態，不會被後續最新狀態覆蓋。
  final Map<String, dynamic> statusBar;
  final Map<String, dynamic> statusBarChanges;
  final int? creatorStatusBodyEnd;
  final String? creatorStatusTextHash;

  ChatMessage({
    required this.id,
    required this.sender,
    required this.text,
    this.type = 'text', // 預設為純文字
    this.path = '',
    required this.timestamp,
    required this.isAI,
    this.statusBar = const <String, dynamic>{},
    this.statusBarChanges = const <String, dynamic>{},
    this.creatorStatusBodyEnd,
    this.creatorStatusTextHash,
  });

  // ✨ 從 Firestore 轉回模型的方法 (如果您之後要讀取歷史紀錄會用到)
  factory ChatMessage.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

    final rawStatusBar = data['statusBar'];
    final rawStatusBarChanges = data['statusBarChanges'];

    return ChatMessage(
      id: doc.id,
      sender: data['sender'] ?? '',
      text: data['text'] ?? '',
      type: data['type'] ?? 'text',
      path: data['path'] ?? '',
      timestamp: data['timestamp'] ?? Timestamp.now(),
      isAI: data['sender'] == 'ai', // 如果發送者是 ai，那 isAI 就是 true
      creatorStatusBodyEnd: data['creatorStatusBodyEnd'] is int
          ? data['creatorStatusBodyEnd'] as int : null,
      creatorStatusTextHash: data['creatorStatusTextHash'] is String
          ? data['creatorStatusTextHash'] as String : null,
      statusBar: rawStatusBar is Map
          ? Map<String, dynamic>.from(rawStatusBar)
          : const <String, dynamic>{},
      statusBarChanges: rawStatusBarChanges is Map
          ? Map<String, dynamic>.from(rawStatusBarChanges)
          : const <String, dynamic>{},
    );
  }
}

class ChatPage extends StatefulWidget {
  final Character character;
  final String? charIdFromPush; // 👈 身分證字號
  final String? chatMode;
  final String? sessionId;
  final String selectedLanguage;
  final bool isTestMode;
  final bool forceNewRoom;
  // A notification must open the exact existing room, never recreate it.
  final bool existingRoomOnly;
  final String? initialText;
  final String characterId;
  // 僅桌面雙欄的右側內嵌聊天室隱藏返回鍵。
  final bool embeddedInDesktopPane;

  const ChatPage({
    super.key,
    this.charIdFromPush,
    required this.character,
    this.chatMode,
    this.sessionId,
    this.isTestMode = false,
    required this.selectedLanguage,
    this.initialText,
    this.forceNewRoom = false,
    this.existingRoomOnly = false,
    required this.characterId,
    this.embeddedInDesktopPane = false,
  }) : assert(chatMode != null || sessionId != null,
  'Either chatMode or sessionId must be provided');

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> with WidgetsBindingObserver {
  final GlobalKey _replyModelMenuShowcaseKey = GlobalKey();
  final GlobalKey _regenerateBottomShowcaseKey = GlobalKey();
  final GlobalKey _continueBottomShowcaseKey = GlobalKey();

  // 在 _ChatPageState 的變數宣告區加上這行：
  final Map<String, String> _imageDownloadUrlCache = {};

  // 聊天室頭像共用 ImageProvider。
  // 使用與聊天列表相同的 168px 解碼寬度，讓從聊天列表進聊天室時
  // 可以直接命中同一份圖片快取，避免頭像先空白再閃一下。
  static final Map<String, ImageProvider> _chatAvatarProviderCache =
  <String, ImageProvider>{};
  bool _hasLoadedBirthdayFreeStatus = false;
  bool _hasPromptedProfileSetup = false; // 用來記住「已經問過玩家了」
  Map<String, dynamic>? _roomConfig;
  bool _isMonthlyPassActive = false;
  bool _isBirthdayFreeToday = false;
  // 七夕限定聊天室
  bool _isQixiRoom = false;
  bool _isQixiProgressExpanded = false;
  List<String> _qixiInteractionDates = [];
  bool _isGeneratingQixiOpening = false;
  bool _hasRequestedQixiOpeningThisVisit = false;
  bool _qixiLetterSent = false;
  final Map<String, String> _imageUrlCache = {};
  bool _isInputFocused = false;
  bool _isLoadingRoom = true;
  final List<Map<String, dynamic>> _pendingMediaMessages = [];
  final Map<String, String> _audioDownloadUrlCache = {};
  int _profileCheckRevision = 0; // Ignore superseded async profile reads.
  String _userProfileText = ""; // 用來顯示檔案內容的變數
  String? _selectedChatImagePath;
  int _watermarkStyle = 0;
  // 🌟 請確保這行加在這裡！這樣整個頁面才都認識它
  int _maxRegenerateCount = 3;
  bool _isMultiSelectMode = false;
  static Set<String> generatingRooms = {};
  // Shared only within this process; an old route cannot release a newer request.
  static final Map<String, String> _roomGenerationRequests = {};
  Timer? _inheritedGenerationTimer;
  String? _inheritedGenerationRequest;
  ModalRoute<dynamic>? _chatRoute;

  bool get _canShowChatNotice => mounted && _chatRoute?.isCurrent != false &&
      WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed &&
      FirebaseAuth.instance.currentUser?.uid == _userId;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if(state != AppLifecycleState.resumed) { _dismissChatNotice(); return; }
    final sid = _sessionId;
    if(sid != null && !widget.isTestMode && _activeAiRequestId == null) unawaited(_restorePendingReply(sid));
  }

  bool _restoringReply = false;
  Future<void> _restorePendingReply(String sid) async {
    final uid = _userId;
    if (uid == null || widget.isTestMode || _restoringReply || !mounted || _activeAiRequestId != null) return;
    _restoringReply = true;
    String? requestId;
    final key = '$uid:$sid';
    try {
      final pending=await ChatReplyRecovery.pending(uid,'regular',sid);
      if(pending==null || !mounted || _sessionId!=sid || _activeAiRequestId!=null || FirebaseAuth.instance.currentUser?.uid!=uid) return;
      requestId=pending.id;
      final existing=_roomGenerationRequests[key];
      if(existing!=null && existing!=pending.id)return;
      _inheritedGenerationTimer?.cancel();
      _roomGenerationRequests[key]=pending.id;
      generatingRooms.add(key);
      _inheritedGenerationRequest=pending.id;
      setState(()=>_isGenerating=true);
      final result=await ChatReplyRecovery.wait(uid,'regular',sid,pending,keepWaiting:()=>mounted && _sessionId==sid && _activeAiRequestId==null && !_cancelledAiRequestIds.contains(pending.id));
      if(ChatReplyRecovery.isTerminal(result)) {
        await ChatReplyRecovery.clear(uid,'regular',sid,pending.id);
        if(result?['status']=='success' && mounted && _sessionId==sid && _activeAiRequestId==null) {
          final t=(result?['storyTime']??'').toString();final l=(result?['storyLocation']??'').toString();
          setState(() { if(t.isNotEmpty)_currentStoryTime=t;if(l.isNotEmpty)_currentStoryLocation=l; });
        }
      }
      // Re-entry is intentionally silent, including confirmed old failures.
    } finally {
      _restoringReply=false;
      if(requestId!=null && mounted && _sessionId==sid && _activeAiRequestId==null && _inheritedGenerationRequest==requestId) {
        _releaseGeneration(key,requestId);
        _inheritedGenerationRequest=null;
        setState(()=>_isGenerating=false);
      }
    }
  }

  void _claimGeneration(String roomKey, String requestId) {
    _inheritedGenerationTimer?.cancel();
    _inheritedGenerationRequest = null;
    _roomGenerationRequests[roomKey] = requestId;
    generatingRooms.add(roomKey);
  }

  void _releaseGeneration(String roomKey, String requestId) {
    final current = _roomGenerationRequests[roomKey];
    if (current != null && current != requestId) return;
    _roomGenerationRequests.remove(roomKey);
    generatingRooms.remove(roomKey);
  }

  void _watchInheritedGeneration() {
    if (!_isGenerating || widget.isTestMode) return;
    final key = _roomLockKey;
    _inheritedGenerationRequest = _roomGenerationRequests[key];
    _inheritedGenerationTimer?.cancel();
    // Only wait on in-process state; no repeated Firestore reads.
    _inheritedGenerationTimer = Timer.periodic(const Duration(milliseconds: 350), (timer) {
      if (!mounted || _activeAiRequestId != null) {
        timer.cancel();
        return;
      }
      if (!generatingRooms.contains(key)) {
        timer.cancel();
        _inheritedGenerationRequest = null;
        setState(() { _isGenerating = false; });
      } else {
        _inheritedGenerationRequest = _roomGenerationRequests[key];
      }
    });
  }

  bool _isCommittedReply(DocumentSnapshot doc, String requestId) {
    if (!doc.exists || doc.metadata.hasPendingWrites) return false;
    final value = doc.data();
    if (value is! Map) return false;
    return value['clientRequestId'] == requestId &&
        (value['sender'] == 'ai' || value['role'] == 'assistant') &&
        (value['text'] ?? value['content'] ?? '').toString().trim().isNotEmpty;
  }

  // The backend's deterministic message ID identifies this exact paid request.
  // Do not re-send the AI call or infer success from an unrelated newer message.
  Future<Map<String, dynamic>?> _findCommittedReply({
    required String uid,
    required String sessionId,
    required String requestId,
    required bool isQixiOpening,
  }) async {
    if (_replyWidget.isTestMode || sessionId.isEmpty || requestId.isEmpty ||
        FirebaseAuth.instance.currentUser?.uid != uid) return null;
    final hash = sha256.convert(utf8.encode('$uid|$sessionId|$requestId')).toString();
    final id = isQixiOpening ? 'qixi_opening_ai' : 'req_${hash.substring(0, 40)}';
    final ref = _db.collection('artifacts').doc(_appId)
        .collection('chat_sessions').doc(sessionId).collection('messages').doc(id);
    Map<String, dynamic>? readReply(DocumentSnapshot doc) {
      if (FirebaseAuth.instance.currentUser?.uid != uid ||
          _activeAiRequestId != requestId ||
          _cancelledAiRequestIds.contains(requestId) || !_isCommittedReply(doc, requestId)) return null;
      final data = Map<String, dynamic>.from(doc.data() as Map);
      return {
        'status': 'success',
        'response': (data['text'] ?? data['content'] ?? '').toString(),
        'voiceText': data['voiceText'],
        'affectionChange': data['affectionChange'],
        'storyTime': data['storyTime'],
        'storyLocation': data['storyLocation'],
        'statusBar': data['statusBar'],
        'statusBarChanges': data['statusBarChanges'],
        'creatorStatusBodyEnd': data['creatorStatusBodyEnd'],
        'creatorStatusTextHash': data['creatorStatusTextHash'],
        'atomicRegenerate':data['atomicRegenerate']==true,
      };
    }
    // The active message stream may already have delivered the committed reply.
    for (final doc in _lastParsedMessageSnapshot?.docs ?? <QueryDocumentSnapshot>[]) {
      if (doc.id == id) {
        final found = readReply(doc);
        if (found != null) return found;
      }
    }
    try {
      final doc = await ref.get(const GetOptions(source: fs.Source.cache))
          .timeout(const Duration(seconds: 2));
      final found = readReply(doc);
      if (found != null) return found;
    } catch (_) { /* cache miss is not a failed AI request */ }
    try {
      final doc = await ref.get(const GetOptions(source: fs.Source.server))
          .timeout(const Duration(seconds: 5));
      return readReply(doc);
    } catch (_) { return null; }
  }

  bool _statusBarEnabled = true;
  bool _statusSettingsSaving = false;
  bool _statusShowMood = false;
  bool _statusShowOutfit = false;
  bool _statusShowRelationship = false;
  bool _statusShowThought = false;
  bool _statusShowWeather = false;
  bool _statusShowCurrentState = false;
  bool _statusShowAction = false;
  bool _statusShowAffinity = false;

  // 🧭 每個聊天室自己的持續聊天偏好。
  // 只有玩家明確在「聊天偏好」中儲存的內容才會跨輪生效，
  // 不會把一般聊天中的臨時抱怨誤判成永久規則。
  String _persistentInstructions = '';

  // 同一次 App 執行期間保留已看過的聊天室內容。
  // 玩家離開聊天室再回來時，先直接畫上次的訊息，
  // Firestore 再於背景接手同步，不需要每次都先看全螢幕轉圈。
  static final Map<String, ({List<ChatMessage> messages, ChatMode mode, bool statusBarEnabled})>
      _sessionMessageCache =
      <String, ({List<ChatMessage> messages, ChatMode mode, bool statusBarEnabled})>{};
  static const int _previewLimit = 60;
  static const int _previewRoomLimit = 8;
  List<ChatMessage> _entryPreviewMessages = [];
  QuerySnapshot? _lastParsedMessageSnapshot;
  int _lastParsedCancelledCount = -1;
  bool _roomEntryFailed = false;

  String? _messageCacheKey(String sessionId) {
    final uid = _userId;
    if (widget.isTestMode || uid == null || uid.isEmpty || sessionId.isEmpty ||
        FirebaseAuth.instance.currentUser?.uid != uid) return null;
    return '$uid/$sessionId';
  }

  void _cacheRoomPreview(List<ChatMessage> messages) {
    final key = _messageCacheKey((_sessionId ?? widget.sessionId ?? '').trim());
    if (key == null) return;
    _sessionMessageCache.remove(key);
    if (messages.isEmpty) return;
    _sessionMessageCache[key] = (
      messages: messages.take(_previewLimit).toList(growable: false),
      mode: _currentMode ?? ChatMode.gemini,
      statusBarEnabled: _statusBarEnabled,
    );
    while (_sessionMessageCache.length > _previewRoomLimit) {
      _sessionMessageCache.remove(_sessionMessageCache.keys.first);
    }
  }

  // Keep the preview mode in sync after a successful mode update, even
  // when no new message snapshot has arrived yet.
  void _updateCachedRoomMode(String sessionId, ChatMode mode) {
    final key = _messageCacheKey(sessionId);
    if (key == null) return;
    final cached = _sessionMessageCache[key];
    if (cached == null) return;
    _sessionMessageCache[key] = (messages: cached.messages, mode: mode, statusBarEnabled: cached.statusBarEnabled);
  }

  // Only a visual preview; never substitute partial history for _localMessages.
  Future<void> _readCachedRoomPreview(DocumentReference room) async {
    if (_entryPreviewMessages.isNotEmpty || !mounted) return;
    final key = _messageCacheKey(room.id);
    if (key == null) return;
    try {
      final cached = await room.collection('messages')
          .orderBy('timestamp', descending: true).limit(_previewLimit)
          .get(const GetOptions(source: fs.Source.cache));
      if (!mounted || _roomEntryFailed || _messageCacheKey(room.id) != key ||
          _lastParsedMessageSnapshot != null || cached.docs.isEmpty) return;
      final preview = cached.docs.map(ChatMessage.fromFirestore).toList();
      setState(() => _entryPreviewMessages = preview);
    } catch (_) {
      // No local cache on first visit; normal live synchronization continues.
    }
  }

  Widget _entryMessageBody(AppLocalizations l10n) {
    if (_roomEntryFailed) return Center(child: Text(l10n.chat_loading_failed));
    if (_entryPreviewMessages.isNotEmpty) {
      // Same Column/ListView structure as the live message body.
      // Ignore taps on preview rows until real message references are ready.
      return Column(children: [Expanded(child: IgnorePointer(
        ignoring: true,
        child: _buildMessageList(_entryPreviewMessages, isEntryPreview: true),
      ))]);
    }
    if (_localMessages.isNotEmpty) {
      return Column(children: [Expanded(child: _buildMessageList(_localMessages))]);
    }
    if (!_isLoading && _messagesStream == null) {
      return Center(child: Text(l10n.chat_loading_failed));
    }
    return const Center(child: CircularProgressIndicator());
  }

  // 🌟 總裁的聊天室監控探針
  bool _isReferralTrackerActive = false; // 是否需要啟動邀請計數器
  int _freeRegenerateCount = 3; // 預設免費 3 次
  bool _hasMonthlyPass = false; // 是否有買月卡 (預設沒有)
  // ✨ 截圖模式專用變數
  bool _isScreenshotMode = false; // 是否正在截圖模式中？
  Set<String> _selectedMessageIds = {}; // 裝著被玩家「打勾勾」的對話 ID
  final ScreenshotController _screenshotController = ScreenshotController();
  bool _hasShownAffectionCard = false;
  bool _isInit = false;
  bool _hasTriggeredCheck = false;
  final FocusNode _focusNode = FocusNode(); // ✨ 控制鍵盤的遙控器
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _appearanceController = TextEditingController();
  final TextEditingController _occupationController = TextEditingController();
  final TextEditingController _introController = TextEditingController();
  bool _isCalling = false;
  // 只在一般角色閒聊模式保存本次尚待玩家同意的提案。
  RoleAgreementCandidate? _pendingRoleAgreement;
  bool _roleAgreementDialogOpen = false;
  List<ChatMessage> _testMessages = [];
  Set<String> _triggeredEggKeywords = {};
  late AudioPlayer _audioPlayer;
  DocumentReference? _sessionDocRef;
  CollectionReference? _messagesCollection;
  Stream<QuerySnapshot>? _messagesStream;
  late Character _currentCharacter;
  StreamSubscription? _recorderSub;
  StreamSubscription? _qixiProgressSubscription;
  bool _isRecordingVoice = false;
  bool _isPreviewPlaying = false;
  String? _recordingFilePath;
  String? _pendingAudioPath;
  double _recordDb = -60.0;
  Duration _recordDuration = Duration.zero;
  // --- 狀態變數 ---
  bool _isGenerating = false; // 正在生成中
  bool _isRegenerating = false;
  bool _regenerateFlowBusy = false;
  bool get _modeSwitchLocked => _regenerateFlowBusy || _isGenerating || _isRegenerating || generatingRooms.contains(_roomLockKey);
  String? _selectedImagePath;
  // ✨ 補上我們的遊戲 App ID
  // 🌟 總裁指令：拒絕預設值！統一從 AppConfig 抓取 ID
  final String _appId = AppConfig.appId;
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final TextEditingController _textController = TextEditingController();
  // 草稿讀取與寫入版本：避免快速退出／進入時舊草稿覆蓋已送出訊息。
  int _draftRevision = 0;
  static final Map<String, Future<void>> _draftWriteQueues = <String, Future<void>>{};
  OverlayEntry? _chatNoticeEntry;
  Timer? _chatNoticeTimer;
  final ScrollController _chatScrollController = ScrollController();
  final ScrollController _menuScrollController = ScrollController();
  // 🚀 請確保您是這樣宣告的：
  ChatMode? _currentMode = ChatMode.gemini;
  int _currentFriendship = 0;
  FlutterSoundRecorder? _recorder;
  Future<void>? _recorderOpening;
  StreamSubscription? _pointsSubscription; // 用來管理點數的監聽器
  int _flowerPoints = 0;
  // ✨ 煞車系統專用變數，必須放在類別最上方
  http.Client? _httpClient;
  static const List<FlowerStage> _flowerStages = [
    FlowerStage(threshold: 0, imagePath: 'assets/images/flower_stage_1.webp'),
    FlowerStage(threshold: 60, imagePath: 'assets/images/flower_stage_2.webp'),
    FlowerStage(threshold: 150, imagePath: 'assets/images/flower_stage_3.webp'),
    FlowerStage(threshold: 550, imagePath: 'assets/images/flower_stage_4.webp'),
    FlowerStage(threshold: 1720, imagePath: 'assets/images/flower_stage_5.webp'),
    FlowerStage(threshold: 2430, imagePath: 'assets/images/flower_stage_6.webp'),
    FlowerStage(threshold: 5000, imagePath: 'assets/images/flower_stage_6.webp'),
  ];
  String? _activeAiRequestId;
  // 已停止的請求即使晚到，也不能重新出現在目前聊天室。
  final Set<String> _cancelledAiRequestIds = <String>{};
  String _createAiRequestId() {
    final userId = FirebaseAuth.instance.currentUser?.uid ?? 'anonymous';

    return '${userId}_${DateTime.now().microsecondsSinceEpoch}';
  }

  String? _sessionId;
  late final String _testSessionId;
  bool _isLoading = true;
  String? _currentStoryTime; //時間
  String? _currentStoryLocation; //地點
  String? _highlightedMessageId; // 🌟 用來記住現在要「發光」的是誰
  // Match explicit creator tokens only; replacement names are literal text.
  String _replaceCreatorPlayerName(String text) {
    final name = _playerNickname.trim();
    if (name.isEmpty) return text;
    final pattern = RegExp(
      r'\{\{\s*(?:user|uers|player|user_name|username|player_name|玩家名字|玩家姓名|玩家名稱|玩家昵称|玩家暱稱|玩家)\s*\}\}|\(\s*(?:玩家名字|玩家姓名|玩家名稱|玩家昵称|玩家暱稱)\s*\)|（\s*(?:玩家名字|玩家姓名|玩家名稱|玩家昵称|玩家暱稱)\s*）',
      caseSensitive: false,
    );
    return text.replaceAllMapped(pattern, (_) => name);
  }

  String _playerNickname = "玩家"; // ✨ 新增：專門用來記住玩家的暱稱，方便替換字串！
  List<ChatMessage> _localMessages = [];
  String? _userId;
  Map<String, dynamic> _currentAiProfile = {'type': 'basic', 'name': '玩家'};
  String _activePlayerProfileId = 'default';

  Map<String, dynamic>? _runtimeCharacterTranslation;
  String? _runtimeCharacterTranslationLocale;
  bool _runtimeCharacterTranslationLoading = false;

  // CHAT_REQUEST_LIFECYCLE_V1_3: cache inherited data while the route is alive.
  // A submitted turn must not depend on State.context after an await.
  late Locale _replyLocale;
  late AppLocalizations _replyLocalizations;
  late ChatPage _replyWidget;

  String _currentContentLocaleKey() {
    final locale = _replyLocale;

    if (locale.languageCode == 'zh') {
      final script = locale.scriptCode?.toLowerCase();
      final country = locale.countryCode?.toUpperCase();

      if (script == 'hans' || country == 'CN' || country == 'SG') {
        return 'zh_Hans';
      }
      return 'zh_Hant';
    }

    return locale.languageCode;
  }

  String _currentAiLanguageName() {
    switch (_currentContentLocaleKey()) {
      case 'zh_Hans':
        return '简体中文';
      case 'zh_Hant':
        return '台灣繁體中文';
      case 'en':
        return 'English';
      case 'ja':
        return '日本語';
      case 'ko':
        return '한국어';
      case 'vi':
        return 'Tiếng Việt';
      case 'id':
        return 'Bahasa Indonesia';
      case 'th':
        return 'ภาษาไทย';
      case 'ar':
        return 'العربية';
      case 'fr':
        return 'Français';
      case 'ms':
        return 'Bahasa Melayu';
      case 'es':
        return 'Español';
      case 'hi':
        return 'हिन्दी';
      case 'pt':
        return 'Português';
      default:
        return _currentContentLocaleKey();
    }
  }

  String _normalizeCharacterSourceLocale(String? rawValue) {
    final raw = (rawValue ?? 'zh_Hant')
        .trim()
        .replaceAll('-', '_')
        .toLowerCase();

    if (raw == 'zh' ||
        raw == 'zh_tw' ||
        raw == 'zh_hant' ||
        raw == 'zh_hk' ||
        raw == 'zh_mo') {
      return 'zh_Hant';
    }

    if (raw == 'zh_cn' || raw == 'zh_hans' || raw == 'zh_sg') {
      return 'zh_Hans';
    }

    return raw.split('_').first;
  }

  Map<String, dynamic>? _characterTranslationForCurrentLocale() {
    final localeKey = _currentContentLocaleKey();

    if (_runtimeCharacterTranslationLocale == localeKey &&
        _runtimeCharacterTranslation != null) {
      return _runtimeCharacterTranslation;
    }

    return _currentCharacter.translationForLocale(localeKey);
  }

  String _localizedCharacterText(
      String field,
      String originalValue,
      ) {
    final translated = _characterTranslationForCurrentLocale()?[field];
    final value = translated?.toString().trim() ?? '';
    return value.isNotEmpty ? value : originalValue;
  }

  Future<void> _ensureCharacterTranslationForChat() async {
    if (!mounted || _runtimeCharacterTranslationLoading) return;

    final localeKey = _currentContentLocaleKey();
    final sourceLocale =
    _normalizeCharacterSourceLocale(_currentCharacter.contentLanguage);

    if (localeKey == sourceLocale) {
      _runtimeCharacterTranslation = null;
      _runtimeCharacterTranslationLocale = localeKey;
      return;
    }

    final cached = _currentCharacter.translationForLocale(localeKey);
    if (cached != null && cached.isNotEmpty) {
      _runtimeCharacterTranslation = cached;
      _runtimeCharacterTranslationLocale = localeKey;
      return;
    }

    _runtimeCharacterTranslationLoading = true;

    try {
      final callable = FirebaseFunctions.instanceFor(
        region: 'asia-east1',
      ).httpsCallable(
        'getCharacterTranslation',
        options: HttpsCallableOptions(
          timeout: const Duration(seconds: 90),
        ),
      );

      final result = await callable.call({
        'characterId': _currentCharacter.id,
        'targetLocale': localeKey,
      });

      final data = result.data;
      if (data is Map && data['translation'] is Map) {
        _runtimeCharacterTranslation =
        Map<String, dynamic>.from(data['translation'] as Map);
        _runtimeCharacterTranslationLocale = localeKey;
      }
    } catch (e) {
      // 翻譯失敗不能阻擋玩家聊天。
      debugPrint('⚠️ 角色設定翻譯失敗，改用原文繼續聊天：$e');
    } finally {
      _runtimeCharacterTranslationLoading = false;
    }
  }

  String get _roomLockKey {
    final sid = (_sessionId ?? _replyWidget.sessionId ?? '').trim();
    final uid = _userId ?? FirebaseAuth.instance.currentUser?.uid ?? 'anonymous';
    return '$uid:${sid.isNotEmpty ? sid : _replyWidget.character.id}';
  }

  // 🌟 在 _ChatPageState 裡面補上這個工具
  String _formatPoints(int points) {
    final safePoints = points < 0 ? 0 : points;
    // 如果妳沒裝 intl 套件，就先用最簡單的 toString()
    // 如果有裝，可以用 NumberFormat('#,##0').format(safePoints)
    return safePoints.toString();
  }

  Widget _buildQixiProgressCard(ThemeData theme) {
    final int completedCount = _qixiInteractionDates.length.clamp(0, 3);
    final l10n = AppLocalizations.of(context)!;
    final taipeiNow = DateTime.now().toUtc().add(const Duration(hours: 8));

    final todayKey = DateFormat('yyyy-MM-dd').format(taipeiNow);

    final bool todayCompleted = _qixiInteractionDates.contains(todayKey);

    String progressMessage;

    if (_qixiLetterSent) {
      progressMessage = l10n.chatQixiLetterSent;
    } else if (completedCount >= 3) {
      progressMessage = l10n.chatQixiLetterPendingTonight;
    } else if (todayCompleted) {
      progressMessage = l10n.chatQixiTodayCompleted;
    } else {
      progressMessage = l10n.chatQixiTodayNotCompleted;
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(12, 10, 12, 4),
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFFFFEDF4).withValues(alpha: 0.96),
            const Color(0xFFF0E9FF).withValues(alpha: 0.96),
          ],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFE5B8D0).withValues(alpha: 0.65),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFAF7E9E).withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 點這一列即可展開或收合
          InkWell(
            onTap: () {
              setState(() {
                _isQixiProgressExpanded = !_isQixiProgressExpanded;
              });
            },
            borderRadius: BorderRadius.circular(14),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 2,
              ),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/qixi_chat_badge.png',
                    width: 28,
                    height: 28,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox(width: 28, height: 28);
                    },
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.chatQixiPromiseTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Color(0xFF68425F),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    l10n.chatQixiStarProgress(completedCount),
                    style: const TextStyle(
                      color: Color(0xFF9B4269),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 4),
                  AnimatedRotation(
                    turns: _isQixiProgressExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 22,
                      color: Color(0xFF806779),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 展開內容
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            child: _isQixiProgressExpanded
                ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 8),
                Text(
                  l10n.chatQixiProgressRule,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF806779),
                    fontSize: 11,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: todayCompleted || completedCount >= 3
                        ? const Color(0xFFFFD6E5)
                        : const Color(0xFFE4DDEA),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    progressMessage,
                    style: TextStyle(
                      color: todayCompleted || completedCount >= 3
                          ? const Color(0xFF9B4269)
                          : const Color(0xFF766B78),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 9),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(3, (index) {
                    final bool isCompleted = index < completedCount;

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedSwitcher(
                          duration: const Duration(
                            milliseconds: 300,
                          ),
                          child: Image.asset(
                            isCompleted
                                ? 'assets/images/qixi_progress_on.webp'
                                : 'assets/images/qixi_progress_off.webp',
                            key: ValueKey(
                              'qixi_${index}_$isCompleted',
                            ),
                            width: 46,
                            height: 46,
                            fit: BoxFit.contain,
                            errorBuilder: (
                                context,
                                error,
                                stackTrace,
                                ) {
                              return const SizedBox(width: 46, height: 46);
                            },
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          l10n.chatQixiDayNumber(index + 1),
                          style: TextStyle(
                            color: isCompleted
                                ? const Color(0xFF9B4269)
                                : const Color(0xFF817684),
                            fontSize: 10,
                            fontWeight: isCompleted
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ],
            )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  // 故事既有關係與好感階段分開提供，避免低分覆蓋夫妻、兄妹等身分。
  String _buildAiRelationshipContext(
    AppLocalizations l10n,
    String affectionStage,
  ) {
    final raw = _currentCharacter.initialRelationship.trim();
    String initialRelationship;
    switch (raw) {
      case 'relationship_childhood_friend':
        initialRelationship = l10n.relationship_childhood_friend;
        break;
      case 'relationship_senior_junior':
        initialRelationship = l10n.relationship_senior_junior;
        break;
      case 'relationship_bickering_couple':
        initialRelationship = l10n.relationship_bickering_couple;
        break;
      case 'relationship_colleagues':
        initialRelationship = l10n.relationship_colleagues;
        break;
      case '':
      case 'relationship_none':
      case 'relationship_other':
        initialRelationship = '';
        break;
      default:
        initialRelationship = raw;
    }
    initialRelationship = initialRelationship
        .replaceAll('{{玩家名字}}', _playerNickname)
        .replaceAll('(玩家名字)', _playerNickname)
        .replaceAll('（玩家名字）', _playerNickname);
    return [
      if (initialRelationship.isNotEmpty)
        '創作者設定的初始身分關係：$initialRelationship',
      if (initialRelationship.isEmpty)
        '創作者未另外指定初始關係；依核心人設、世界觀、開場及本聊天室已發生事件判斷，不預設為初識。',
      '好感數值對應階段（僅供情感參考）：$affectionStage',
      '好感階段不是身分或相識時間，不得因此把既有夫妻、親屬、朋友等關係改成陌生人，也不得僅因高分建立戀愛關係。',
      '初始關係是故事起點；後續關係變化須承接本聊天室已確立的事件，不得重置故事進度。',
    ].join('\n');
  }

  // ✨ 總裁級專屬：動態人設字串產生器
  String _buildDynamicUserProfileString() {
    // 防呆機制：如果沒有讀到，給個最基本的預設值
    final profile = _currentAiProfile;

    if (profile['type'] == 'advanced') {
      // 🎭 軌道 A：玩家有設定平行時空人設
      return """
【與你對話的主角當前時空設定】
- 稱呼：${profile['name'] ?? '未填寫'}
- 性別：${_normalizePlayerGenderForAi(profile['gender']?.toString())}
- 年齡：${profile['age'] ?? '未填寫'}
- 身高：${profile['height'] ?? '未填寫'}
- 外貌特徵：${profile['appearance'] ?? '未填寫'}
- 職業背景：${profile['occupation'] ?? '未填寫'}
- 個性與自我介紹：${profile['intro'] ?? '未填寫'}

請嚴格根據這個時空的具體設定與對方互動，展現專屬默契。
""";
    } else {
      // 🛡️ 軌道 B：兜底機制，玩家按了「稍後填寫」
      return """
【與你對話的主角基本資料】
- 稱呼：${profile['name'] ?? '玩家'}
- 性別：${profile['gender'] ?? '未填寫'}
- 生日：${profile['birthday'] ?? '未填寫'}

說明：以上僅為玩家已提供的基本資料；未填寫的職業或外貌細節保持未知。資料完整程度不代表相識時間、親密程度或故事進度；請依角色設定與本聊天室已確立的關係及事件自然互動。
""";
    }
  }

  @override
  void initState() {
    super.initState();
    _replyWidget = widget;
    WidgetsBinding.instance.addObserver(this);
    _testSessionId =
    'TEST_${FirebaseAuth.instance.currentUser?.uid ?? 'anonymous'}_'
        '${widget.character.id}_'
        '${DateTime.now().millisecondsSinceEpoch}';

    _focusNode.addListener(
      _handleInputFocusChange,
    );
    _isGenerating = generatingRooms.contains(_roomLockKey);
    _currentCharacter = widget.character;

    _userId = FirebaseAuth.instance.currentUser?.uid;
    _watchInheritedGeneration();
    final initialSessionId = widget.sessionId?.trim() ?? '';
    final cacheKey = _messageCacheKey(initialSessionId);
    final cachedRoom = cacheKey == null ? null : _sessionMessageCache[cacheKey];

    if (initialSessionId.isNotEmpty &&
        cachedRoom != null &&
        cachedRoom.messages.isNotEmpty) {
      _currentMode = cachedRoom.mode;
      _statusBarEnabled = cachedRoom.statusBarEnabled;
      _entryPreviewMessages = List<ChatMessage>.from(cachedRoom.messages);

      debugPrint(
        '⚡ 聊天室先顯示快取內容：session=$initialSessionId，'
            '訊息數=${_entryPreviewMessages.length}',
      );
    }
    // Audio playback is retained; the recorder opens only when recording is requested.
    _audioPlayer = AudioPlayer();

    // 🌟🌟🌟 總裁無敵星星：測試模式攔截器 🌟🌟🌟
    // 這裡我們直接幫妳把所有「開關」都打開，不讓它有機會去轉圈圈！
    if (widget.isTestMode) {
      _sessionId = _testSessionId;
      _currentCharacter = widget.character;
      _currentMode = ChatMode.gemini;

      final DateTime now = DateTime.now();

      final String initialStory = (_currentCharacter.initialStory ?? '').trim();

      final String firstLine = (_currentCharacter.firstLine ?? '').trim();

      // 訊息列表採用「最新在前」的順序：
      // 第一個是角色開場白，第二個是較早出現的初始故事。
      if (firstLine.isNotEmpty) {
        _testMessages.add(
          ChatMessage(
            id: 'test_first_line_${now.microsecondsSinceEpoch}',
            sender: 'ai',
            text: firstLine,
            type: 'text',
            path: '',
            timestamp: Timestamp.fromDate(
              now.add(const Duration(milliseconds: 1)),
            ),
            isAI: true,
          ),
        );
      }

      if (initialStory.isNotEmpty) {
        _testMessages.add(
          ChatMessage(
            id: 'test_initial_story_${now.microsecondsSinceEpoch}',
            sender: 'system',
            text: initialStory,
            type: 'text',
            path: '',
            timestamp: Timestamp.fromDate(now),
            isAI: false,
          ),
        );
      }

      _isLoading = false;
      _loadRoomData();
      return;
    }
    // --- 下面是正常模式的邏輯，只有不是測試模式才會跑到這裡 ---
    // 🎯 總裁雷達防線：加在正常模式的第一槍！
    // 一進聊天室，立刻暗中偵測該玩家是不是「被邀請的新人」，如果是就打開計數器！
    _checkReferralEligibility();
    _loadDraft();
    _initRegenerateCount();
    _loadRegenerateCount();
// 🛡️ 總裁級防護罩：第一，確保畫面已經畫完 (保護 context 跟多國語言 l10n)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        // 🌟 總裁級無縫接軌：有真實 ID 就用真實的，沒有就發放「臨時身分證」
        final String safeRoomId =
            _sessionId ?? widget.sessionId ?? 'draft_${widget.characterId}';

        // ✨ 直接放行！所有的檢查、兜底跟迎賓彈窗，都交給大腦去處理！
        _checkProfileCompletion(safeRoomId, widget.characterId);
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _replyLocale = Localizations.localeOf(context);
    _replyLocalizations = AppLocalizations.of(context)!;
    _replyWidget = widget;
    _chatRoute = ModalRoute.of(context);
    if (_chatRoute?.isCurrent == false) _dismissChatNotice();

    // 3. 檢查是不是第一次進來
    if (!_isInit) {
      // 現在可以安全地拿翻譯字典了
      final l10n = AppLocalizations.of(context)!;

      // 把妳的判斷式放進來
      if (widget.character.name == l10n.chat_loading_status) {
        _loadCharacterDataById(widget.character.id);
      } else {
        _currentCharacter = widget.character;
        _finishInitialization();
      }
      _loadExistingProfile();
      _loadUnlockedEggs();
      // 4. 事情做完後，把旗標鎖上 (設為 true)！
      // 這樣下次鍵盤彈出或畫面變化時，就不會再重複撈資料了。
      _isInit = true;
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    // 如果玩家是正常返回聊天列表，清掉「最後聊天室」；
    // App 被系統直接關閉時通常不會走 dispose，因此仍能保留最後所在房間。
    unawaited(_clearRememberedChatIfCurrent());

    _storySummaryDisposing = true;
    _storySummaryBackfillTimer?.cancel();
    _inheritedGenerationTimer?.cancel();
    _dismissChatNotice();
    _chatScrollController.dispose();
    _menuScrollController.dispose();
    final recorder = _recorder;
    final opening = _recorderOpening;
    _recorder = null;
    if (recorder != null) {
      unawaited(() async {
        try {
          if (opening != null) await opening;
          await recorder.closeRecorder();
        } catch (e) {
          debugPrint('關閉錄音設備失敗：$e');
        }
      }());
    }
    _textController.dispose();
    _focusNode.removeListener(
      _handleInputFocusChange,
    );
    _focusNode.dispose();
    _pointsSubscription?.cancel();
    _qixiProgressSubscription?.cancel();
    _audioPlayer.dispose();
    _triggerStorySummary(); //劇情摘要
    super.dispose();
  }

  // ============================================================
  // 🧭 記住玩家最後停留的聊天室
  // ============================================================
  String? get _lastChatCharacterKey {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || uid.isEmpty) return null;
    return 'last_chat_character_$uid';
  }

  String? get _lastChatSessionKey {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || uid.isEmpty) return null;
    return 'last_chat_session_$uid';
  }

  String? get _lastMainTabKey {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || uid.isEmpty) return null;
    return 'last_main_tab_$uid';
  }

  Future<void> _rememberCurrentChat(String sessionId) async {
    if (widget.isTestMode) return;

    final characterKey = _lastChatCharacterKey;
    final sessionKey = _lastChatSessionKey;
    final mainTabKey = _lastMainTabKey;

    final safeSessionId = sessionId.trim();
    final safeCharacterId = widget.characterId.trim().isNotEmpty
        ? widget.characterId.trim()
        : _currentCharacter.id.trim();

    if (characterKey == null ||
        sessionKey == null ||
        mainTabKey == null ||
        safeSessionId.isEmpty ||
        safeCharacterId.isEmpty) {
      return;
    }

    try {
      final prefs = await SharedPreferences.getInstance();

      // 2 = 聊天分頁
      await prefs.setInt(mainTabKey, 2);
      // 最後進入一般角色聊天室時，覆蓋世界觀的「最後聊天室類型」。
      // 保留原本角色／房間的記錄格式，讓舊玩家資料繼續相容。
      await prefs.setString('last_chat_type_${FirebaseAuth.instance.currentUser!.uid}', 'character');
      await prefs.setString(characterKey, safeCharacterId);
      await prefs.setString(sessionKey, safeSessionId);

      debugPrint(
        '🧭 已記住最後聊天室：character=$safeCharacterId, session=$safeSessionId',
      );
    } catch (e) {
      debugPrint('⚠️ 儲存最後聊天室失敗：$e');
    }
  }

  Future<void> _clearRememberedChatIfCurrent() async {
    if (widget.isTestMode) return;

    final characterKey = _lastChatCharacterKey;
    final sessionKey = _lastChatSessionKey;
    final mainTabKey = _lastMainTabKey;

    if (characterKey == null || sessionKey == null || mainTabKey == null) {
      return;
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final savedSessionId = prefs.getString(sessionKey)?.trim() ?? '';
      final currentSessionId = (_sessionId ?? widget.sessionId ?? '').trim();

      // 只有目前離開的就是「被記住的那一間」時才清掉，
      // 避免其他導頁流程誤刪新紀錄。
      if (currentSessionId.isNotEmpty &&
          savedSessionId.isNotEmpty &&
          savedSessionId == currentSessionId &&
          prefs.getString('last_chat_type_${FirebaseAuth.instance.currentUser!.uid}') != 'world') {
        await prefs.remove(characterKey);
        await prefs.remove(sessionKey);
        await prefs.remove('last_chat_type_${FirebaseAuth.instance.currentUser!.uid}');

        // 離開聊天室後，玩家仍停在「聊天」主分頁。
        await prefs.setInt(mainTabKey, 2);

        debugPrint('🧭 已離開最後聊天室，保留聊天主分頁');
      }
    } catch (e) {
      debugPrint('⚠️ 清除最後聊天室失敗：$e');
    }
  }

  // 👇 把這整段貼在 initState 的下方
  String get _chatDraftKey => 'chat_draft_${widget.sessionId}';

  Future<void> _loadDraft() async {
    final revisionAtStart = _draftRevision;
    try {
      // 等同房間尚未完成的清除／儲存寫入，避免回到聊天室讀到舊草稿。
      final pendingWrite = _draftWriteQueues[_chatDraftKey];
      if (pendingWrite != null) await pendingWrite;
      final prefs = await SharedPreferences.getInstance();
      final savedDraft = prefs.getString(_chatDraftKey) ?? '';
      // 載入期間玩家可能已輸入或已送出，絕不能以舊草稿覆蓋。
      if (!mounted || revisionAtStart != _draftRevision ||
          _textController.text.isNotEmpty || savedDraft.isEmpty) return;
      _textController.text = savedDraft;
    } catch (e) {
      debugPrint('聊天室草稿讀取略過：$e');
    }
  }

  void _handleInputFocusChange() {
    if (!mounted) return;

    final bool isFocused = _focusNode.hasFocus;

    if (_isInputFocused == isFocused) return;

    setState(() {
      _isInputFocused = isFocused;
    });
  }

  Future<void> _loadRoomData() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      if (mounted) {
        setState(() {
          _isLoadingRoom = false;
        });
      }
      return;
    }

    // 測試聊天室沒有正式房間 ID，不讀取 rooms 資料
    if (widget.isTestMode ||
        widget.sessionId == null ||
        widget.sessionId!.trim().isEmpty) {
      if (mounted) {
        setState(() {
          _roomConfig = null;
          _isLoadingRoom = false;
        });
      }

      debugPrint('🧪 測試聊天室：略過正式房間資料讀取');
      return;
    }

    final String sessionId = widget.sessionId!.trim();

    final roomRef =
    FirebaseFirestore.instance.collection('rooms').doc(sessionId).get();

    final userRef =
    FirebaseFirestore.instance.collection('users').doc(user.uid).get();

    final results = await Future.wait([
      roomRef,
      userRef,
    ]);

    final roomDoc = results[0];
    final userDoc = results[1];

    if (!mounted) return;

    setState(() {
      _roomConfig = roomDoc.data();

      final userData = userDoc.data() as Map<String, dynamic>?;
      final endDateStr = userData?['monthlySubEndDate'] as String?;

      _isMonthlyPassActive = _calculateIsActive(endDateStr);

      _isLoadingRoom = false;
    });

    _checkProfileCompletion(
      sessionId,
      widget.character.id,
    );

    _initRegenerateCount();
  }

// 輔助函式：判斷月卡是否有效
  bool _calculateIsActive(String? dateStr) {
    if (dateStr == null) return false;
    try {
      return DateTime.parse(dateStr).isAfter(DateTime.now());
    } catch (e) {
      return false;
    }
  }

  // ✨ 總裁級迎賓流程：自動彈出與後續追蹤 (已升級安全 ID 裝甲)
  void _showWelcomeProfilePopup() {
    bool didSave = false; // 追蹤玩家有沒有乖乖存檔
    final l10n = AppLocalizations.of(context)!;
    // 🌟 總裁級修復：取得安全的房間 ID，保護新房間不崩潰！
    final String safeRoomId = _sessionId ?? widget.sessionId ?? 'draft_${widget.characterId}';
    UserProfilePopup.show(
      context,
      roomId: safeRoomId, // 🛡️ 換成安全的 ID
      characterId: widget.characterId,
      onSaved: () {
        didSave = true; // 玩家有按儲存！
        FirebaseFirestore.instance
            .collection('users')
            .doc(
          FirebaseAuth.instance.currentUser!.uid,
        )
            .set({
          // 全帳號已處理過第一次拾光檔案提示
          'hasHandledProfileIntro': true,

          // 舊版相容
          'hasSkippedProfile': true,
        }, SetOptions(merge: true));
        _checkProfileCompletion(
            safeRoomId, widget.characterId); // 🛡️ 這裡也換成安全的 ID
      },
    ).then((_) async {
      if (!didSave && mounted) {
        final user = FirebaseAuth.instance.currentUser;

        if (user != null) {
          await FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .set({
            // 全帳號已處理過第一次拾光檔案提示
            'hasHandledProfileIntro': true,

            // 舊版相容
            'hasSkippedProfile': true,
          }, SetOptions(merge: true));
        }

        if (!mounted) return;

        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Text(
              l10n.friendlyReminderTitle,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            content: Text(
              l10n.editProfileHint,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(
                  l10n.common_got_it,
                ),
              ),
            ],
          ),
        );
      }
    });
  }

  Future<void> _loadBirthdayFreeStatus() async {
    try {
      final bool result = await _isBirthdayFreeChatActive();

      if (!mounted) return;

      setState(() {
        _isBirthdayFreeToday = result;
        _hasLoadedBirthdayFreeStatus = true;
      });
    } catch (e) {
      debugPrint(
        '⚠️ 讀取生日免費狀態失敗：$e',
      );

      if (!mounted) return;

      setState(() {
        _hasLoadedBirthdayFreeStatus = true;
      });
    }
  }

  // ✨ 總裁專屬：全域共用的次數查帳系統
  Future<void> _initRegenerateCount() async {
    final user = FirebaseAuth.instance.currentUser;
    final String? regenerateSessionId = _sessionId ?? widget.sessionId;

    if (user == null || regenerateSessionId == null) return;

    try {
      // 🌟🌟🌟 總裁查水表：絕對不要相信本地變數，直接去雲端看最新狀態！
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      final userData = userDoc.data() ?? {};
      // 根據月卡到期日判斷是否仍有效
      final now = DateTime.now();

      bool hasPass = false;

      final endDateString = userData['monthlySubEndDate'] as String?;

      if (endDateString != null) {
        try {
          final endDate = DateTime.parse(endDateString);

          if (endDate.isAfter(now)) {
            hasPass = true;
          } else {
            // 避免每次都重複寫 Firestore
            if (userData['isMonthlySubscribed'] == true ||
                userData['monthlyCardStatus'] != 'expired') {
              await userDoc.reference.update({
                'isMonthlySubscribed': false,
                'monthlyCardStatus': 'expired',
              });
            }
          }
        } catch (e) {
          debugPrint("❌ monthlySubEndDate 格式錯誤: $e");
        }
      }
      final int maxCount = hasPass ? 20 : 3;
      final todayStr = DateTime.now().toString().substring(0, 10);

      // 1. 定義路徑 (宣告 docRef)
      final docRef = FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('aiRequests')
          .doc(regenerateSessionId);

      // 2. 先去抓對話次數資料
      final docSnapshot = await docRef.get();
      final data = docSnapshot.data() ?? {};

      final lastDate = data['lastRegenerateDate'] as String?;
      int currentCount = data['regenerateCount'] as int? ?? maxCount;

      // 額度只能由後端成功交易扣減／跨日判定，前端不可補發或覆寫。
      currentCount = currentCount.clamp(0, maxCount).toInt();

      // 3. 判斷是否需要重置
      if (lastDate != todayStr) {
        // 🎉 新的一天 (或是全新對話)：補滿次數
        if (mounted) {
          setState(() {
            _hasMonthlyPass = hasPass; // 更新 UI 的狀態
            _maxRegenerateCount = maxCount;
            _freeRegenerateCount = maxCount;
          });
        }

        // 不寫入 Firestore；後端才是免費額度的唯一權威來源。
      } else {
        // 🕰️ 同一天：讀取雲端現有的次數 (已經經過上面的 VIP 霸氣補發了！)
        if (mounted) {
          setState(() {
            _hasMonthlyPass = hasPass;
            _maxRegenerateCount = maxCount;
            _freeRegenerateCount = currentCount;
          });
        }
      }
    } catch (e) {
      debugPrint("❌ 讀取對話次數失敗: $e");
    }
  }

  String get _webPurchaseUnavailableMessage {
    final l10n = AppLocalizations.of(context)!;
    return l10n.chat_web_purchase_unavailable;
  }

  void _showSubscriptionDialog() {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Text(l10n.starlightContractTitle),
          ],
        ),
        // 在 content 裡面：
        content: Text(
          '${l10n.dailyLimitReachedPrefix}'
              '${_hasMonthlyPass ? l10n.monthlyPassExhausted : l10n.subscribeMonthlyPassPrompt}'
              '${kIsWeb ? '\n\n$_webPurchaseUnavailableMessage' : ''}',
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancelButton,
                style: const TextStyle(color: Colors.grey)),
          ),
          if (!kIsWeb)
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary, // 跟隨你的主題色
                  foregroundColor: Colors.white,
                  shape: const StadiumBorder(),
                ),
                onPressed: () {
                  // 1. 關掉警告視窗
                  Navigator.pop(context);

                  // 2. 飛向商城
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const StorePage(),
                    ),
                  );
                },
                child: Text(l10n.goToSubscribeButton)),
        ],
      ),
    );
  }

  Future<void> _checkReferralEligibility() async {
    final uid = _userId;
    if (uid == null) return;
    try {
      final doc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
      if (!mounted || FirebaseAuth.instance.currentUser?.uid != uid) return;
      final data = doc.data() ?? {};
      _isReferralTrackerActive = (data['invitedBy']?.toString().isNotEmpty ?? false) && data['referralRewardClaimed'] != true;
    } catch (e) { debugPrint('Referral status read failed: $e'); }
  }

  void _showReferralSuccessDialog() {
    final l10n = AppLocalizations.of(context)!; // 🌟 載入翻譯字典

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Text(l10n.referral_success_title), // 🌟 換成翻譯變數
          ],
        ),
        content: Text(l10n.referral_success_content), // 🌟 換成翻譯變數
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.shop_purchase_awesome,
                style:
                const TextStyle(fontWeight: FontWeight.bold)), // 🌟 換成翻譯變數
          )
        ],
      ),
    );
  }

  // 讀取 Firebase 舊資料並填入輸入框
  Future<void> _loadExistingProfile() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      final data = doc.data();

      // 如果以前有填寫過 profile，就把資料拿出來塞進輸入框
      if (data != null && data.containsKey('profile')) {
        final profile = data['profile'];
        if (mounted)
          setState(() {
            _heightController.text = profile['height'] ?? '';
            _appearanceController.text = profile['appearance'] ?? '';
            _occupationController.text = profile['occupation'] ?? '';
            _introController.text = profile['intro'] ?? '';
          });
      }
    } catch (e) {
      print("讀取舊名片失敗: $e");
    }
  }

  // ✨ 專屬的儲存/清除草稿功能
  Future<void> _saveDraft(String text) {
    _draftRevision++;
    final key = _chatDraftKey;
    // 同一聊天室所有寫入排隊進行：後送的清除動作不會被舊寫入蓋回。
    final previous = _draftWriteQueues[key] ?? Future<void>.value();
    final pending = previous.catchError((Object error) {
      debugPrint('前一筆草稿操作失敗：$error');
    }).then<void>((_) async {
      final prefs = await SharedPreferences.getInstance();
      if (text.trim().isEmpty) {
        await prefs.remove(key);
      } else {
        await prefs.setString(key, text);
      }
    });
    _draftWriteQueues[key] = pending;
    // 避免未等待的 onChanged Future 造成未處理例外。
    return pending.catchError((Object error) {
      debugPrint('聊天室草稿儲存失敗：$error');
    });
  }

  // 🌟 3. 實作：根據 ID 撈取真實角色資料 (通用版，不分角色)
  Future<void> _loadCharacterDataById(String charId) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final doc = await FirebaseFirestore.instance
          .collection('characters')
          .doc(charId)
          .get();
      // 💡 防護網：如果找不到資料，直接拋出錯誤，交給下方的 catch 統一處理
      if (!doc.exists) throw '找不到角色資料 ($charId)';
      final char = await Character.fromFirestoreAsync(doc);
      if (mounted) {
        setState(() => _currentCharacter = char);
        _finishInitialization();
      }
    } catch (e) {
      print("❌ 讀取角色失敗: $e");
      if (mounted) {
        setState(() => _isLoading = false); // 確保一定會關閉讀取圈圈
        // ✨ 總裁級：換成帶有紅色驚嘆號的置中錯誤小彈窗！
        _showCenterToast(l10n.chat_load_char_failed, isError: true);
      }
    }
  }

  // 🌟 4. 集中處理剩餘的初始化動作
  void _finishInitialization() {
    _initializeChat();
    _listenToFlowerPoints();

    // 進聊天室時先載入生日免費狀態，
    // 送訊息時不用再次等待 Firestore。
    unawaited(_loadBirthdayFreeStatus());

  }

  // 🌟 大合體版本：精準跳轉 ＋ 視覺回饋 ＋ 發光特效
  void _jumpToMessage(String messageId) {
    final l10n = AppLocalizations.of(context)!;
    // 1. 在目前的清單中找出這則訊息的 index
    final index = _localMessages.indexWhere((msg) => msg.id == messageId);
    if (index != -1) {
      // 🕵️‍♀️ 2. 視覺特效開關：標記這則訊息，讓它開始「發光」！
      if (mounted)
        setState(() {
          _highlightedMessageId = messageId;
        });
      // 3. 計算大概的滾動位置 (ListView 為 reverse: true，估計一個氣泡高 100)
      double targetOffset = index * 100.0;
      // 4. 帥氣地滾動過去！
      _chatScrollController.animateTo(
        targetOffset,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutQuart,
      );
      // ✨ 5. 給玩家視覺回饋：在畫面上方跳出 SnackBar (比原本的灰色質感更升級！)
      _showCenterToast(l10n.chat_jump_success,
          customIcon:
          Icons.auto_awesome); // 🕵️‍♀️ 6. 時效設定：2 秒後自動「關燈」，把光芒消失，恢復正常
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          if (mounted)
            setState(() {
              _highlightedMessageId = null; // ✅ 關閉標記
            });
        }
      });
    }
  }

  Future<void> _ensureRecorderReady() async {
    if (!mounted) throw StateError('Chat page closed');
    if (_recorderOpening != null) {
      await _recorderOpening;
      return;
    }
    final recorder = _recorder = FlutterSoundRecorder();
    final opening = () async { await recorder.openRecorder(); }();
    _recorderOpening = opening;
    try {
      await opening;
    } catch (_) {
      if (identical(_recorder, recorder)) {
        _recorder = null;
        _recorderOpening = null;
        try { await recorder.closeRecorder(); } catch (_) {}
      }
      rethrow;
    }
  }

  Future<String> _resolvePlayerProfileIdForRoom({
    required String roomId,
    required String characterId,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return 'default';

    try {
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get(const GetOptions(source: fs.Source.server));

      final data = userDoc.data() ?? <String, dynamic>{};
      final rawRoomProfiles = data['roomProfiles'];

      final Map<String, dynamic> roomProfiles = rawRoomProfiles is Map
          ? Map<String, dynamic>.from(rawRoomProfiles)
          : <String, dynamic>{};

      // An explicit existing room ID must never inherit another room's draft.
      final String candidateId =
          roomProfiles[roomId]
              ?.toString()
              .trim() ??
              '';

      // Preserve an explicit custom selection even if its document is temporarily missing.
      return candidateId.isEmpty ? 'default' : candidateId;
    } catch (e) {
      debugPrint('⚠️ 解析聊天室玩家檔案 ID 失敗：$e');
      rethrow;
    }
  }

  Future<void> _initializeChat() async {
    // 🌟 總裁補位：如果是測試模式，直接開門！
    if (widget.isTestMode) {
      const String modeName = 'gemini';
      if (mounted)
        setState(() {
          _currentMode = ChatMode.values.firstWhere((e) => e.name == modeName,
              orElse: () => ChatMode.story);
          _isLoading = false;
        });
      return;
    }

    // --- 🚀 總裁無敵帶位員：正式模式 ---
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    // 情況 1：玩家有直接帶鑰匙 (sessionId) 來
    if (widget.sessionId != null && widget.sessionId!.trim().isNotEmpty) {
      await _loadExistingChat(widget.sessionId!.trim());
    } else if (widget.existingRoomOnly) {
      if (mounted) setState(() {
        _roomEntryFailed = true;
        _isLoading = false;
      });
    } else if (widget.forceNewRoom == true) {
      print("✨ 收到強制開新房指令，直接呼叫工程隊！");
      const modeName = 'gemini';
      _currentMode = ChatMode.values
          .firstWhere((e) => e.name == modeName, orElse: () => ChatMode.story);
      await _createNewChat(modeName);
    }
    // 情況 2：玩家沒帶鑰匙，管家親自去幫他找或蓋房子！
    else {
      try {
        // 🔍 先查查看，他們以前有沒有開過房間？
        final existingSession = await FirebaseFirestore.instance
            .collection('artifacts')
            .doc(const String.fromEnvironment('APP_ID',
            defaultValue: 'lianlianshiguang')) // 確保找到對的 App
            .collection('chat_sessions')
            .where('userId', isEqualTo: user.uid)
            .where('characterId', isEqualTo: widget.character.id)
            .limit(1) // 只要找到一間就好
            .get();

        if (existingSession.docs.isNotEmpty) {
          // 🎉 找到了！帶入他們以前的舊房間
          await _loadExistingChat(existingSession.docs.first.id);
        } else {
          // 🏗️ 沒找到舊房間！管家現場直接呼叫工程隊蓋一間！
          const modeName = 'gemini'; // 進入聊天室一律預設為閒聊
          _currentMode = ChatMode.values.firstWhere((e) => e.name == modeName,
              orElse: () => ChatMode.story);
          await _createNewChat(modeName);
        }
      } catch (e) {
        print("❌ 管家尋找房間時發生錯誤: $e");
        // 萬一查資料庫出錯，為了不讓玩家卡住，強制蓋一間新房間給他！
        const modeName = 'gemini';
        await _createNewChat(modeName);
      }
    }
  }

  void _listenToQixiProgress(
      DocumentReference sessionDocRef,
      ) {
    _qixiProgressSubscription?.cancel();

    _qixiProgressSubscription = sessionDocRef.snapshots().listen((snapshot) {
      if (!mounted || !snapshot.exists) return;

      final data = snapshot.data() as Map<String, dynamic>?;

      if (data == null || data['isQixiRoom'] != true) {
        return;
      }

      final interactionDates =
      (data['qixiInteractionDates'] as List<dynamic>? ?? const <dynamic>[])
          .map((date) => date.toString())
          .where((date) => date.trim().isNotEmpty)
          .toSet()
          .toList()
        ..sort();

      final letterSent = data['qixiLetterSent'] == true;

      setState(() {
        _isQixiRoom = true;
        _qixiInteractionDates = interactionDates;
        _qixiLetterSent = letterSent;
      });
    });
  }

  Future<void> _triggerQixiOpeningIfNeeded(
      Map<String, dynamic> sessionData,
      ) async {
    if (widget.isTestMode ||
        sessionData['isQixiRoom'] != true ||
        sessionData['eventId'] != 'qixi_2026' ||
        sessionData['qixiOpeningGenerated'] == true ||
        _isGeneratingQixiOpening ||
        _hasRequestedQixiOpeningThisVisit ||
        _sessionId == null) {
      return;
    }

    final roomLockKey = _roomLockKey;

    if (_isGenerating || generatingRooms.contains(roomLockKey)) {
      return;
    }

    _isGeneratingQixiOpening = true;
    _hasRequestedQixiOpeningThisVisit = true;

    final clientRequestId = _createAiRequestId();

    _activeAiRequestId = clientRequestId;

    _claimGeneration(roomLockKey, clientRequestId);

    if (mounted) {
      setState(() {
        _isGenerating = true;
        _isLoading = false;

      });
    }

    try {
      await _executeMessageSending(
        userText: '',
        clientRequestId: clientRequestId,
        showInChat: false,
        isContinue: false,
        userMessageAlreadySaved: false,
        isQixiOpening: true,
      );
    } catch (e, stackTrace) {
      debugPrint(
        '🌙 七夕首次赴約生成失敗：$e',
      );
      debugPrint('$stackTrace');
    } finally {
      _isGeneratingQixiOpening = false;
      _releaseGeneration(roomLockKey, clientRequestId);

      if (mounted) {
        setState(() {
          _isGenerating = false;
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _loadExistingChat(String sessionId) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }
    String stage = 'room_read';
    bool roomReady = false;
    try {
      final sessionDocRef = FirebaseFirestore.instance
          .collection('artifacts')
          .doc(_appId)
          .collection('chat_sessions')
          .doc(sessionId);

      final doc = await sessionDocRef.get();
      if (!mounted || FirebaseAuth.instance.currentUser?.uid != user.uid) return;

      // ✨ 如果房間存在，正常讀取
      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        stage = 'room_identity';
        if (data['userId'] != user.uid || data['characterId'] != _currentCharacter.id) {
          throw StateError('Chat room ownership or character mismatch');
        }
        // 已驗證房間擁有者後，立即啟動背景同步，不等待開場白與訊息載入。
        unawaited(context.read<ThemeNotifier>().loadChatRoomBackground(
          sessionId, allowLegacyLocal: true,
        ));
        final bool isQixiRoom = data['isQixiRoom'] == true;

        final List<String> qixiInteractionDates = (data['qixiInteractionDates']
        as List<dynamic>? ??
            const <dynamic>[])
            .map((date) => date.toString())
            .where((date) => date.trim().isNotEmpty)
            .toSet()
            .toList()
          ..sort();

        final bool qixiLetterSent = data['qixiLetterSent'] == true;
        stage = 'room_metadata';
        final rawScore = data['friendshipScore'];
        final int initialFriendship = rawScore is num && rawScore.isFinite
            ? rawScore.toInt() : int.tryParse(rawScore?.toString() ?? '') ?? 0;

        // 🧭 每個聊天室記住自己最後使用的聊天模式。
        // 舊版 daily 已不再提供前台入口，因此遇到舊資料時自動遷移到 gemini。
        final String storedModeName =
            data['chatMode']?.toString().trim() ?? '';
        final String resolvedModeName =
        storedModeName == 'daily' || storedModeName.isEmpty
            ? 'gemini'
            : storedModeName;

        final ChatMode restoredMode = ChatMode.values.firstWhere(
              (mode) => mode.name == resolvedModeName,
          orElse: () => ChatMode.gemini,
        );

        _currentMode = restoredMode;
        _statusBarEnabled = data['statusBarEnabled'] != false;
        unawaited(_readCachedRoomPreview(sessionDocRef));

        // 只有舊資料、空值或無效值才校正 Firestore；
        // 正常已儲存的 story / immersive / resonance / gemini 不再被覆寫。
        if (storedModeName != restoredMode.name) {
          unawaited(
            sessionDocRef.set(
              {'chatMode': restoredMode.name},
              SetOptions(merge: true),
            ),
          );
        }

        String resolvedProfileId =
            data['playerProfileId']?.toString().trim() ?? '';
        if (resolvedProfileId.isEmpty) {
          stage = 'legacy_profile';
          try {
            resolvedProfileId = await _resolvePlayerProfileIdForRoom(
              roomId: sessionId,
              characterId: _currentCharacter.id,
            );
            if (!mounted || FirebaseAuth.instance.currentUser?.uid != user.uid) return;
            // The later profile refresh (or server) repairs the legacy mirror
            // transactionally. Never write a stale selection from entry cache.
          } catch (error) {
            debugPrint('⚠️ chat entry legacy profile unavailable: $error');
            // Display existing history; do not persist an invented profile ID.
          }
        }
        if (!mounted || FirebaseAuth.instance.currentUser?.uid != user.uid) return;
        _activePlayerProfileId =
        resolvedProfileId.isEmpty ? 'default' : resolvedProfileId;

        _sessionDocRef = sessionDocRef;
        _messagesCollection = sessionDocRef.collection('messages'); // 這裡確保賦值

        // 修復舊版曾因 gemini 條件而漏掉的「背景故事 + 角色第一句話」。
        stage = 'opening_seed';
        try {
          await _seedCharacterOpeningMessagesIfEmpty(sessionDocRef);
        } catch (error) {
          // An optional opening repair must not hide existing history.
          debugPrint('⚠️ chat entry opening repair failed: $error');
        }
        if (!mounted || FirebaseAuth.instance.currentUser?.uid != user.uid) return;

        stage = 'messages_stream';
        _messagesStream = _messagesCollection!
            .orderBy('timestamp', descending: true)
            .snapshots(includeMetadataChanges: true);
        _listenToQixiProgress(sessionDocRef);

        // 已讀狀態是背景工作，不要為了把 unreadCount 歸零而卡住聊天室畫面。
        unawaited(
          sessionDocRef
              .update({'unreadCount': 0})
              .catchError((error) {
            debugPrint('⚠️ 更新聊天室未讀數失敗：$error');
          }),
        );

        if (mounted) {
          if (mounted)
            setState(() {
              _sessionId = sessionId;
              _currentFriendship = initialFriendship;
              _currentStoryTime = data['lastStoryTime']?.toString();
              _currentStoryLocation = data['lastStoryLocation']?.toString();

              // ☁️ 每個聊天室各自保存狀態欄顯示設定；舊房間沒有資料時全部預設關閉。
              final rawStatusBarSettings = data['statusBarSettings'];
              final Map<String, dynamic> statusBarSettings =
              rawStatusBarSettings is Map
                  ? Map<String, dynamic>.from(rawStatusBarSettings)
                  : <String, dynamic>{};

              _statusBarEnabled = data['statusBarEnabled'] != false;
              _statusShowMood = statusBarSettings['mood'] == true;
              _statusShowOutfit = statusBarSettings['outfit'] == true;
              _statusShowRelationship =
                  statusBarSettings['relationship'] == true;
              _statusShowThought = statusBarSettings['thought'] == true;
              _statusShowWeather = statusBarSettings['weather'] == true;
              _statusShowCurrentState =
                  statusBarSettings['currentState'] == true;
              _statusShowAction = statusBarSettings['action'] == true;
              _statusShowAffinity = statusBarSettings['affinity'] == true;

              // 🧭 每個聊天室各自保存玩家明確設定的持續聊天偏好。
              _persistentInstructions =
                  (data['persistentInstructions'] ?? '').toString().trim();

// 七夕房間狀態
              _isQixiRoom = isQixiRoom;
              _qixiInteractionDates = qixiInteractionDates;
              _qixiLetterSent = qixiLetterSent;

              _isLoading = false;
            });
        }

        if (!mounted) return;
        roomReady = true;
        stage = 'post_entry';
        unawaited(_restorePendingReply(sessionId));
        unawaited(_rememberCurrentChat(sessionId));
        unawaited(_triggerStorySummary(onEntry: true));
        await _checkProfileCompletion(sessionId, widget.characterId);

        if (data['isQixiRoom'] == true &&
            data['qixiOpeningGenerated'] != true) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;

            unawaited(
              _triggerQixiOpeningIfNeeded(data),
            );
          });
        }
      }
      // ✨ 只有一個 else！如果房間不存在，自動原地建房
      else {
        if (widget.existingRoomOnly) {
          stage = 'notification_room_missing';
          throw StateError('Notification room no longer exists');
        }
        final cacheKey = _messageCacheKey(sessionId);
        if (cacheKey != null) _sessionMessageCache.remove(cacheKey);
        if (mounted && _entryPreviewMessages.isNotEmpty) {
          setState(() => _entryPreviewMessages = []);
        }
        print("✨ 發現新房間或幽靈房間，啟動自動建房程序！");

        // 1. 房間資料遺失時依入口重建：
        // 閒聊入口維持 gemini；其餘新版劇情入口預設 story。
        const String fallbackMode = 'gemini';
        final String resolvedProfileId =
        await _resolvePlayerProfileIdForRoom(
          roomId: sessionId,
          characterId: _currentCharacter.id,
        );

        _activePlayerProfileId = resolvedProfileId;
        await sessionDocRef.set({
          'userId': user.uid,
          'characterId': _currentCharacter.id,
          'chatMode': fallbackMode,
          'playerProfileId': resolvedProfileId,
          'friendshipScore': 0,
          // ☁️ 狀態欄預設全部關閉，玩家可在每個聊天室自行選擇。
          'statusBarSettings': {
            'mood': false,
            'outfit': false,
            'relationship': false,
            'thought': false,
            'weather': false,
            'currentState': false,
            'action': false,
            'affinity': false,
          },
          // 🧭 新聊天室預設沒有持續指令，等玩家主動設定。
          'persistentInstructions': '',
          'createdAt': FieldValue.serverTimestamp(),
          'lastActivity': FieldValue.serverTimestamp(),
        });

        // 2. 乖乖把管線接好，絕對不讓 _messagesCollection 變成 Null！
        _sessionDocRef = sessionDocRef;
        _messagesCollection = sessionDocRef.collection('messages');

        await _seedCharacterOpeningMessagesIfEmpty(sessionDocRef);
        if (!mounted || FirebaseAuth.instance.currentUser?.uid != user.uid) return;

        _messagesStream = _messagesCollection!
            .orderBy('timestamp', descending: true)
            .snapshots(includeMetadataChanges: true);
        _listenToQixiProgress(sessionDocRef);

        if (mounted) {
          if (mounted)
            setState(() {
              _sessionId = sessionId; // 保持原本帶進來的 ID
              _statusBarEnabled = true;
              _statusShowMood = false;
              _statusShowOutfit = false;
              _statusShowRelationship = false;
              _statusShowThought = false;
              _statusShowWeather = false;
              _statusShowCurrentState = false;
              _statusShowAction = false;
              _statusShowAffinity = false;
              _currentMode = ChatMode.values.firstWhere(
                    (mode) => mode.name == fallbackMode,
                orElse: () => ChatMode.story,
              );
              _currentFriendship = 0;
              _activePlayerProfileId = resolvedProfileId;
              _isLoading = false; // 讓畫面停止轉圈圈，順利進入聊天室
            });
        }

        if (!mounted) return;
        unawaited(context.read<ThemeNotifier>().loadChatRoomBackground(sessionId));

        unawaited(_rememberCurrentChat(sessionId));
      }
    } catch (e, stack) {
      debugPrint('❌ chat entry failed: stage=$stage, type=${e.runtimeType}, error=$e');
      debugPrintStack(stackTrace: stack, maxFrames: 8);
      // Once the authorized room and stream are ready, ancillary work cannot
      // turn the entire conversation into an initialization error screen.
      if (roomReady) return;
      if (mounted) setState(() {
        _isLoading = false;
        _roomEntryFailed = true;
        _entryPreviewMessages = [];
        final cacheKey = _messageCacheKey(sessionId);
        if (cacheKey != null) _sessionMessageCache.remove(cacheKey);
      });
    }
  }


  Future<void> _seedCharacterOpeningMessagesIfEmpty(
      DocumentReference sessionRef,
      ) async {
    final l10n = AppLocalizations.of(context)!;

    final messagesRef = sessionRef.collection('messages');

    // 已經有任何對話就完全不補，避免舊聊天室被重複插入開場。
    final existing = await messagesRef.limit(1).get();
    if (!mounted || existing.docs.isNotEmpty) return;

    if (!widget.isTestMode) {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) throw StateError('請先登入');
      final root = _db.collection('artifacts').doc(_appId);
      var latest = await root.collection('public_characters')
          .doc(_currentCharacter.id).get(const GetOptions(source: fs.Source.server));
      if (!latest.exists) {
        latest = await root.collection('users').doc(uid).collection('private_characters')
            .doc(_currentCharacter.id).get(const GetOptions(source: fs.Source.server));
      }
      if (!latest.exists) throw StateError('角色已不存在，請重新開啟角色頁');
      final freshCharacter = await Character.fromFirestoreAsync(latest);
      if (!mounted) return;
      setState(() => _currentCharacter = freshCharacter);
    }
    await _refreshChatPlayerName(roomIdOverride: sessionRef.id);
    if (!mounted) return;
    String rawFirstLine = _currentCharacter.firstLine ?? '';
    if (rawFirstLine.trim().isEmpty) {
      rawFirstLine = l10n.chat_first_line_fallback;
    }

    final String firstLine = _replaceCreatorPlayerName(rawFirstLine).trim();

    final String rawInitialStory = _currentCharacter.initialStory ?? '';
    final String initialStoryText = _replaceCreatorPlayerName(rawInitialStory).trim();

    final DateTime now = DateTime.now();
    final batch = FirebaseFirestore.instance.batch();

    // 背景故事先出現。
    if (initialStoryText.isNotEmpty) {
      final systemMsgRef = messagesRef.doc();
      batch.set(systemMsgRef, {
        'sender': 'system',
        'text': initialStoryText,
        'timestamp': Timestamp.fromDate(now),
        'type': 'text',
        'path': '',
        'orderIndex': 0,
      });
    }

    // 角色第一句話接在背景故事後面。
    if (firstLine.isNotEmpty) {
      final aiMsgRef = messagesRef.doc();
      batch.set(aiMsgRef, {
        'sender': 'ai',
        'text': firstLine,
        'type': 'text',
        'path': '',
        'timestamp': Timestamp.fromDate(
          now.add(const Duration(milliseconds: 1)),
        ),
        'orderIndex': 1,
      });
    }

    await batch.commit();
  }

  Future<void> _createNewChat(String chatMode) async {
    final l10n = AppLocalizations.of(context)!;
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    try {
      final db = FirebaseFirestore.instance;
      // 1. 取得新房間的 Reference
      final newSessionRef = db
          .collection('artifacts')
          .doc(_appId)
          .collection('chat_sessions')
          .doc();

      // LLSG_PROFILE_BINDING_CONSISTENCY_V1: consume the current draft atomically.
      final roomCharacterId = _currentCharacter.id;
      final roomCharacterName = _currentCharacter.name;
      final roomCharacterAvatar = _currentCharacter.avatarPath;
      final userRef = db.collection('users').doc(user.uid);
      final draftKey = 'draft_$roomCharacterId';
      final resolvedProfileId = await db.runTransaction<String>((tx) async {
        final owner = await tx.get(userRef);
        if (!owner.exists || FirebaseAuth.instance.currentUser?.uid != user.uid) {
          throw StateError('Account changed or unavailable');
        }
        final data = owner.data() ?? <String, dynamic>{};
        final rawRooms = data['roomProfiles'];
        if (rawRooms != null && rawRooms is! Map) {
          throw StateError('Invalid room profile bindings');
        }
        final rooms = rawRooms is Map ? rawRooms : <String, dynamic>{};
        final draft = (rooms[draftKey] ?? '').toString().trim();
        final existing = (rooms[newSessionRef.id] ?? '').toString().trim();
        if (existing.isNotEmpty) throw StateError('New chat ID already bound');
        final selected = draft.isEmpty ? 'default' : draft;
        final profiles = data['profiles'];
        if (selected != 'default' && (profiles is! List || !profiles.any(
            (p) => p is Map && (p['id'] ?? '').toString().trim() == selected &&
                (p['name'] ?? '').toString().trim().isNotEmpty))) {
          throw StateError('Selected profile is no longer available');
        }
        tx.set(newSessionRef, {
          'userId': user.uid,
          'characterId': roomCharacterId,
          'characterName': roomCharacterName,
          'characterAvatarPath': roomCharacterAvatar,
          'friendshipScore': 0,
          'createdAt': FieldValue.serverTimestamp(),
          'lastMessage': l10n.chat_new_room_created,
          'lastActivity': FieldValue.serverTimestamp(),
          'chatMode': chatMode,
          'playerProfileId': selected,
          'unreadCount': 0,
        });
        tx.update(userRef, {
          'roomProfiles.${newSessionRef.id}': selected,
          if (rooms.containsKey(draftKey)) 'roomProfiles.$draftKey': FieldValue.delete(),
        });
        return selected;
      });
      if (!mounted || FirebaseAuth.instance.currentUser?.uid != user.uid) return;
      _activePlayerProfileId = resolvedProfileId;
      await _seedCharacterOpeningMessagesIfEmpty(newSessionRef);
      if (!mounted || FirebaseAuth.instance.currentUser?.uid != user.uid) return;

      // 5. 確保資料庫真的寫入成功後，才切換畫面狀態
      if (mounted) {
        if (mounted)
          setState(() {
            _sessionId = newSessionRef.id;
            _statusBarEnabled = true;
            _statusShowMood = false;
            _statusShowOutfit = false;
            _statusShowRelationship = false;
            _statusShowThought = false;
            _statusShowWeather = false;
            _statusShowCurrentState = false;
            _statusShowAction = false;
            _statusShowAffinity = false;
            _sessionDocRef = newSessionRef;
            _messagesCollection = newSessionRef.collection('messages');
            _messagesStream = _messagesCollection!
                .orderBy('timestamp', descending: true)
                .snapshots();
            _currentFriendship = 0;
            _activePlayerProfileId = resolvedProfileId;
            _isLoading = false;
          });
      }

      if (!mounted) return;
      unawaited(context.read<ThemeNotifier>().loadChatRoomBackground(newSessionRef.id));

      unawaited(_rememberCurrentChat(newSessionRef.id));
      await _checkProfileCompletion(newSessionRef.id, widget.characterId);
    } catch (e) {
      print("❌ 建立新聊天室失敗: $e");
      if (mounted) {
        setState(() => _isLoading = false);

        // ✨ 總裁級：用置中錯誤小彈窗優雅地提示玩家
        _showCenterToast(l10n.chat_create_room_failed, isError: true);
      }
    }
  }

  // ✨ 總裁專屬：聊天室跳轉角色檔案 (已對齊 widget.character 結構)
  bool _openingChatCharacterProfile = false;

  Future<void> _navigateToProfileFromChat(
      String charId,
      String charName,
      String avatarUrl,
      ) async {
    if (!mounted || _openingChatCharacterProfile || _isScreenshotMode || _isMultiSelectMode) return;
    _openingChatCharacterProfile = true;
    FocusManager.instance.primaryFocus?.unfocus();
    try {
      await CharacterNavigator.open(
        context,
        characterId: charId,
        fallbackName: charName,
        sessionId: _sessionId,
        rootNavigator: kIsWeb,
      );
    } finally {
      _openingChatCharacterProfile = false;
    }
  }

  // 🔒 這是那個神祕的「檔案已封存」彈窗
  void _showEncryptedProfileDialog(String name, String avatar) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(l10n.chat_secret_file_title,
            style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.grey[300],
              backgroundImage: _getAvatarProvider(avatar),
              child: Container(
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: Colors.black38)),
            ),
            const SizedBox(height: 16),
            Text(name,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey)),
            const SizedBox(height: 12),
            Text(l10n.chat_secret_file_desc,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey)),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.chat_understood)),
        ],
      ),
    );
  }

  Future<String> _resolveImageUrl(String path) async {
    if (_imageUrlCache.containsKey(path)) {
      return _imageUrlCache[path]!;
    }

    final url = await FirebaseStorage.instance.ref(path).getDownloadURL();

    _imageUrlCache[path] = url;

    return url;
  }

  Future<String?> _uploadFileToStorage(String filePath, String fileType) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || _sessionId == null) return null;

    try {
      final timestamp = DateTime.now().millisecondsSinceEpoch;

      String fileExtension = fileType == 'audio' ? 'm4a' : 'png';

      if (!kIsWeb && filePath.contains('.')) {
        fileExtension = filePath.split('.').last.toLowerCase();
      }

      final storagePath =
          'user_uploads/${user.uid}/$_sessionId/$fileType-$timestamp.$fileExtension';

      final ref = FirebaseStorage.instance.ref(storagePath);

      String contentType;

      if (fileType == 'audio') {
        if (fileExtension == 'aac') {
          contentType = 'audio/aac';
        } else if (fileExtension == 'webm') {
          contentType = 'audio/webm';
        } else {
          contentType = 'audio/mp4'; // m4a 建議用 audio/mp4
        }
      } else {
        if (fileExtension == 'jpg' || fileExtension == 'jpeg') {
          contentType = 'image/jpeg';
        } else {
          contentType = 'image/png';
        }
      }

      final metadata = SettableMetadata(
        contentType: contentType,
        cacheControl:
        fileType == 'image' ? 'public,max-age=31536000,immutable' : null,
      );

      if (kIsWeb) {
        final bytes = await XFile(filePath).readAsBytes();
        await ref.putData(bytes, metadata);
      } else {
        final file = File(filePath);
        await ref.putFile(file, metadata);
      }

      final downloadUrl = await ref.getDownloadURL();

      debugPrint('✅ 上傳 $fileType 成功');
      debugPrint('📦 storagePath=$storagePath');
      debugPrint('🔗 downloadUrl=$downloadUrl');

      // 重點：回傳真正可播放 / 可顯示的網址
      return downloadUrl;
    } catch (e) {
      debugPrint("❌ 上傳 $fileType 失敗: $e");
      return null;
    }
  }

  void _dismissChatNotice() {
    _chatNoticeTimer?.cancel();
    _chatNoticeTimer = null;
    _chatNoticeEntry?.remove();
    _chatNoticeEntry?.dispose();
    _chatNoticeEntry = null;
  }

  void _showCenterToast(
      String message, {
        bool isError = false,
        IconData? customIcon,
      }) {
    if (!_canShowChatNotice) return;
    _dismissChatNotice();

    // 不再掛到 root navigator 的 DialogRoute：
    // 快速離開聊天室時，舊頁面的錯誤提示不會殘留到新頁面。
    final entry = OverlayEntry(
      builder: (_) => Positioned.fill(
        child: IgnorePointer(
          child: Center(
            child: Material(
              color: Colors.black.withValues(alpha: 0.8),
              borderRadius: BorderRadius.circular(24),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      customIcon ??
                          (isError ? Icons.error_outline : Icons.check_circle_outline),
                      color: isError ? Colors.redAccent : Colors.white,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        message,
                        style: const TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    _chatNoticeEntry = entry;
    Overlay.of(context).insert(entry);
    _chatNoticeTimer = Timer(const Duration(milliseconds: 1500), () {
      if (_chatNoticeEntry == entry) _dismissChatNotice();
    });
  }

  Future<void> _incrementCharacterPlayCount() async {
    if (_replyWidget.isTestMode) return;

    final characterId = _currentCharacter.id.trim().isNotEmpty
        ? _currentCharacter.id.trim()
        : _replyWidget.character.id.trim();

    if (characterId.isEmpty) return;

    try {
      late final DocumentReference<Map<String, dynamic>> characterRef;

      if (_currentCharacter.isPublic) {
        characterRef = _db
            .collection('artifacts')
            .doc(_appId)
            .collection('public_characters')
            .doc(characterId);
      } else {
        final currentUid = FirebaseAuth.instance.currentUser?.uid ?? '';
        final creatorUid = _currentCharacter.createdBy.trim().isNotEmpty
            ? _currentCharacter.createdBy.trim()
            : currentUid;

        if (creatorUid.isEmpty) return;

        characterRef = _db
            .collection('artifacts')
            .doc(_appId)
            .collection('users')
            .doc(creatorUid)
            .collection('private_characters')
            .doc(characterId);
      }

      await characterRef.set(
        {
          'playCount': FieldValue.increment(1),
        },
        SetOptions(merge: true),
      );
    } catch (e) {
      // 聊天訊息已成功送出時，計數失敗不能反過來讓聊天顯示失敗。
      debugPrint('⚠️ 更新角色聊天次數失敗：$e');
    }
  }

  Future<void> _saveUserMessageOnly({
    required String userText,
    String? imagePath,
    String? audioPath,
  }) async {
    if (_messagesCollection == null) return;

    String messageType = 'text';
    String lastMessageText = userText.trim();
    String? storagePath;

    if (imagePath != null) {
      storagePath = await _uploadFileToStorage(imagePath, 'image');
      messageType = 'image';
      lastMessageText = '[圖片]';
    }

    if (audioPath != null) {
      storagePath = await _uploadFileToStorage(audioPath, 'audio');
      messageType = 'audio';
      lastMessageText = '[錄音]';
    }

    await _messagesCollection!.add({
      'sender': 'user',
      'text': userText.trim(),
      'content': userText.trim(),
      'type': messageType,
      'path': storagePath ?? '',
      'timestamp': FieldValue.serverTimestamp(),
    });

    await _incrementCharacterPlayCount();

    await _sessionDocRef?.update({
      'lastMessage': lastMessageText,
      'lastActivity': FieldValue.serverTimestamp(),
    });
  }

  Future<bool> _showUseEasterEggDialog(dynamic egg) async {
    if (!mounted) return false;

    // ✨ 1. 取得 l10n 實例
    final l10n = AppLocalizations.of(context)!;

    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          // ✨ 2. 替換標題
          title: Text(l10n.easter_egg_title),
          // ✨ 3. 替換內容，並把 egg.title 當作參數傳給字典！
          content: Text(
            l10n.easter_egg_content(egg.title),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              // ✨ 4. 替換「不使用」按鈕
              child: Text(l10n.easter_egg_cancel),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              // ✨ 5. 替換「使用彩蛋」按鈕
              child: Text(l10n.easter_egg_confirm),
            ),
          ],
        );
      },
    );

    return result == true;
  }

  String _todayTaipeiDateKey() {
    final now = DateTime.now().toUtc().add(const Duration(hours: 8));
    return DateFormat('yyyy-MM-dd').format(now);
  }

  String get _paidGeminiConsentPrefsKey {
    final uid = FirebaseAuth.instance.currentUser?.uid ?? 'anonymous';
    return 'paid_gemini_chat_consent_${uid}_${_todayTaipeiDateKey()}';
  }

  Future<bool> _hasPaidGeminiConsentToday() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_paidGeminiConsentPrefsKey) ?? false;
  }

  Future<void> _savePaidGeminiConsentToday() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_paidGeminiConsentPrefsKey, true);
  }

  Future<int> _loadTodayFreeGeminiUsed() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return 0;

    try {
      final snap = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('daily_chat_usage')
          .doc(_todayTaipeiDateKey())
          .get();

      final raw = snap.data()?['usedCount'];
      return raw is num ? raw.toInt() : 0;
    } catch (e) {
      debugPrint('⚠️ 讀取每日免費閒聊次數失敗，交由後端最終判斷：$e');
      return 0;
    }
  }

  Future<bool> _showPaidGeminiChatConfirmDialog() async {
    if (!mounted) return false;

    final theme = Theme.of(context);
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(appL10n.chat_text),
            ),
          ],
        ),
        content: Text(
          appL10n.chat_message_flowers_today_continue,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(AppLocalizations.of(dialogContext)!.cancelButton),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.primary,
              foregroundColor: Colors.white,
              shape: const StadiumBorder(),
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(appL10n.chat_text_continue),
          ),
        ],
      ),
    );

    return result == true;
  }

  Future<bool> _preparePaidGeminiChatIfNeeded({
    required String billingType,
    required bool isContinue,
  }) async {
    if (widget.isTestMode ||
        billingType != 'chat' ||
        _currentMode != ChatMode.gemini) {
      return false;
    }

    // 生日免費與七夕特殊開場由後端判斷，不需要玩家確認付費。
    if (await BirthdayChatService.isActive()) {
      return false;
    }

    if (await _hasPaidGeminiConsentToday()) {
      return true;
    }

    final used = await _loadTodayFreeGeminiUsed();
    if (used < 10) {
      return false;
    }

    final agreed = await _showPaidGeminiChatConfirmDialog();
    if (!agreed) {
      return false;
    }

    await _savePaidGeminiConsentToday();
    return true;
  }

  Future<void> _sendMessage({
    String text = '',
    String? imagePath,
    String? audioPath,
    Map<String, dynamic>? stickerData,
    String? secretPrompt,
    bool showInChat = true,
    bool isContinue = false,

    // 🌸 新版後端計價資訊
    String billingType = 'chat',
    String? interactionType,
    String? giftType,
    bool? paidChatConfirmed,
  }) async {
    if (!mounted) return;
    final l10n = _replyLocalizations;
    final messageText = text.trim();
    final roomLockKey = _roomLockKey;

    if (_statusSettingsSaving || _regenerateFlowBusy || _isGenerating ||
        _isLoading ||
        generatingRooms.contains(roomLockKey) ||
        _sessionId == null) {
      return;
    }

    bool resolvedPaidChatConfirmed = paidChatConfirmed ?? false;

    if (paidChatConfirmed == null &&
        billingType == 'chat' &&
        _currentMode == ChatMode.gemini &&
        !widget.isTestMode && !(await BirthdayChatService.isActive())) {
      final used = await _loadTodayFreeGeminiUsed();
      final alreadyConsented = await _hasPaidGeminiConsentToday();

      if (used >= 10 && !alreadyConsented) {
        final agreed = await _showPaidGeminiChatConfirmDialog();
        if (!agreed) {
          // 不同意：完全不送出、不扣花，輸入框文字也維持原樣。
          return;
        }
        await _savePaidGeminiConsentToday();
        resolvedPaidChatConfirmed = true;
      } else if (used >= 10 && alreadyConsented) {
        resolvedPaidChatConfirmed = true;
      }
    }

    if (!mounted || FirebaseAuth.instance.currentUser?.uid != _userId ||
        _isGenerating || generatingRooms.contains(roomLockKey)) return;
    final String clientRequestId = _createAiRequestId();

    _activeAiRequestId = clientRequestId;

    String? pendingMediaId;

    if ((imagePath != null && imagePath.isNotEmpty) ||
        (audioPath != null && audioPath.isNotEmpty)) {
      pendingMediaId = DateTime.now().millisecondsSinceEpoch.toString();

      setState(() {
        _pendingMediaMessages.insert(0, {
          'id': pendingMediaId,
          'type': imagePath != null && imagePath.isNotEmpty ? 'image' : 'audio',
          'path': imagePath ?? audioPath ?? '',
          'text': messageText, // 👈 新增這行，讓等待上傳時也知道有文字
          'isUploading': true,
        });
      });
    }

    if (mounted) {
      setState(() {
        _isGenerating = true;
        _isLoading = false;
      });
    }

    _claimGeneration(_roomLockKey, clientRequestId);
    try {
      // 發送後清空輸入框
      _textController.clear();
      FocusScope.of(context).unfocus();

      // 與 onChanged 儲存共用序列化佇列，避免已送出文字回到輸入框。
      unawaited(_saveDraft(''));

      // Referral progress is recorded by the backend after a successful turn.

      dynamic triggeredEgg;

      // ✨ 1. 彩蛋雷達掃描
      if (!isContinue &&
          messageText.isNotEmpty &&
          _currentMode != ChatMode.gemini &&
          secretPrompt == null) {
        final easterEggs = widget.character?.easterEggs ?? [];

        for (var egg in easterEggs) {
          if (messageText.contains(egg.keyword) &&
              !_triggeredEggKeywords.contains(egg.keyword)) {
            triggeredEgg = egg;
            break;
          }
        }
      }

      // ✨ 2. 觸發彩蛋或正常發送
      if (triggeredEgg != null) {
        // 1. 先把玩家真正輸入的文字顯示在畫面上
        await _saveUserMessageOnly(
          userText: messageText,
          imagePath: imagePath,
          audioPath: audioPath,
        );

        if (mounted) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _scrollToBottom();
          });
        }

        // 2. 一旦「發現彩蛋」，就先標記已觸發，避免下次一直跳
        _triggeredEggKeywords.add(triggeredEgg.keyword);
        await _dropEggToBackpack(triggeredEgg);

        // 3. 再詢問玩家要不要使用這次特殊劇情
        final useEgg = await _showUseEasterEggDialog(triggeredEgg);

        if (useEgg) {
          // 使用彩蛋：AI 讀彩蛋劇情
          await _executeMessageSending(
            userText: messageText,
            clientRequestId: clientRequestId,
            imagePath: null,
            audioPath: null,
            stickerData: stickerData,
            overridePrompt: l10n.chat_hidden_event_trigger(
              triggeredEgg.title,
              triggeredEgg.setScene,
            ),
            showInChat: false,
            isContinue: isContinue,
            userMessageAlreadySaved: true,
            pendingMediaId: pendingMediaId,
            billingType: billingType,
            interactionType: interactionType,
            giftType: giftType,
            paidChatConfirmed: resolvedPaidChatConfirmed,
          );
        } else {
          // 不使用彩蛋：AI 照原本文字正常回覆
          await _executeMessageSending(
            userText: messageText,
            clientRequestId: clientRequestId,
            imagePath: null,
            audioPath: null,
            stickerData: stickerData,
            secretPrompt: null,
            showInChat: false,
            isContinue: isContinue,
            userMessageAlreadySaved: true,
            pendingMediaId: pendingMediaId,
            billingType: billingType,
            interactionType: interactionType,
            giftType: giftType,
            paidChatConfirmed: resolvedPaidChatConfirmed,
          );
        }
      } else {
        await _executeMessageSending(
          userText: messageText,
          clientRequestId: clientRequestId,
          imagePath: imagePath,
          audioPath: audioPath,
          stickerData: stickerData,
          secretPrompt: secretPrompt,
          showInChat: showInChat,
          isContinue: isContinue,
          pendingMediaId: pendingMediaId,
          billingType: billingType,
          interactionType: interactionType,
          giftType: giftType,
          paidChatConfirmed: resolvedPaidChatConfirmed,
        );
      }
    } catch (e) {
      debugPrint('❌ _sendMessage 發生錯誤: $e');

      if (mounted) {
        _showCenterToast(
          l10n.chatPageSendFailed,
          isError: true,
        );
      }
    } finally {
      _releaseGeneration(roomLockKey, clientRequestId);

      if (mounted && _activeAiRequestId == clientRequestId) {
        setState(() {
          _isGenerating = false;
          _isLoading = false;
        });
      }
    }
  }

  Future<String> _loadTodayPeriodContext({
    required String userId,
    required String characterId,
  }) async {
    try {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final todayId = DateFormat('yyyyMMdd').format(today);

      final userRef = FirebaseFirestore.instance
          .collection('users')
          .doc(userId);

      final characterRef = userRef
          .collection('characters')
          .doc(characterId);

      // 新版：生理期與每日身心紀錄為帳號共用；
      // 「給角色的話」仍然只提供給當前角色。
      var periodSnapshot = await userRef
          .collection('period_tracker')
          .orderBy('startDate', descending: true)
          .limit(1)
          .get();

      var dailyLogSnapshot =
      await userRef.collection('period_daily_logs').doc(todayId).get();

      final characterNoteSnapshot = await characterRef
          .collection('period_notes')
          .doc(todayId)
          .get();

      // 舊版相容：玩家若還沒進過新版生理期頁完成搬移，
      // 聊天仍可先讀目前角色底下的舊資料，不會突然失憶。
      if (periodSnapshot.docs.isEmpty) {
        final legacyPeriodSnapshot = await characterRef
            .collection('period_tracker')
            .orderBy('startDate', descending: true)
            .limit(1)
            .get();

        if (legacyPeriodSnapshot.docs.isNotEmpty) {
          periodSnapshot = legacyPeriodSnapshot;
        }
      }

      DocumentSnapshot<Map<String, dynamic>>? legacyDailyLogSnapshot;
      if (!dailyLogSnapshot.exists) {
        legacyDailyLogSnapshot = await characterRef
            .collection('period_daily_logs')
            .doc(todayId)
            .get();

        if (legacyDailyLogSnapshot.exists) {
          dailyLogSnapshot = legacyDailyLogSnapshot;
        }
      }

      final contextLines = <String>[];

      // 讀取目前生理期狀態
      if (periodSnapshot.docs.isEmpty) {
        contextLines.add('生理期狀態：玩家尚未建立生理期紀錄。');
      } else {
        final periodData = periodSnapshot.docs.first.data();

        final startTimestamp = periodData['startDate'] as Timestamp?;
        final endTimestamp = periodData['endDate'] as Timestamp?;
        final isOngoing = periodData['isOngoing'] == true;

        if (startTimestamp == null) {
          contextLines.add('生理期狀態：未知。');
        } else {
          final rawStart = startTimestamp.toDate();
          final startDate = DateTime(
            rawStart.year,
            rawStart.month,
            rawStart.day,
          );

          DateTime endDate = startDate;

          if (endTimestamp != null) {
            final rawEnd = endTimestamp.toDate();
            endDate = DateTime(
              rawEnd.year,
              rawEnd.month,
              rawEnd.day,
            );
          }

          if (isOngoing) {
            final currentDay = today.difference(startDate).inDays + 1;
            contextLines.add(
              '生理期狀態：目前正在生理期，'
                  '本次開始日為 ${DateFormat('M 月 d 日').format(startDate)}，'
                  '今天約為第 ${currentDay < 1 ? 1 : currentDay} 天。',
            );
          } else {
            final isTodayInPeriod =
                !today.isBefore(startDate) && !today.isAfter(endDate);

            contextLines.add(
              isTodayInPeriod
                  ? '生理期狀態：今天仍在已記錄的生理期範圍內。'
                  : '生理期狀態：目前沒有進行中的生理期。',
            );
          }
        }
      }

      // 讀取今天的帳號共用心情與身體紀錄
      final dailyData = dailyLogSnapshot.data();

      if (dailyData != null) {
        List<String> readStringList(dynamic value) {
          if (value is! Iterable) {
            return <String>[];
          }

          return value
              .map((item) => item.toString().trim())
              .where((item) => item.isNotEmpty)
              .toList();
        }

        final moods = readStringList(dailyData['moods']);
        final symptoms = readStringList(dailyData['symptoms']);
        final customMood = dailyData['customMood']?.toString().trim() ?? '';
        final customSymptom =
            dailyData['customSymptom']?.toString().trim() ?? '';

        if (moods.isNotEmpty) {
          contextLines.add('今天記錄的心情：${moods.join('、')}。');
        }

        if (symptoms.isNotEmpty) {
          contextLines.add('今天記錄的身體狀態：${symptoms.join('、')}。');
        }

        if (customMood.isNotEmpty) {
          contextLines.add('今天補充的心情：$customMood。');
        }

        if (customSymptom.isNotEmpty) {
          contextLines.add('今天補充的身體狀態：$customSymptom。');
        }
      }

      // 新版角色專屬備註；若尚未搬移則回退讀舊 daily log 裡的 note。
      final characterNote =
          characterNoteSnapshot.data()?['note']?.toString().trim() ?? '';
      final legacyNote =
          legacyDailyLogSnapshot?.data()?['note']?.toString().trim() ??
              dailyData?['note']?.toString().trim() ??
              '';
      final note = characterNote.isNotEmpty ? characterNote : legacyNote;

      if (note.isNotEmpty) {
        contextLines.add('玩家今天特別留給你的話：$note。');
      }

      contextLines.add(
        '以上是玩家主動記錄的當日背景資訊。'
            '角色可以依人設自然理解、關心或調整互動，'
            '但不必每則回覆都主動提起生理期、心情或症狀，'
            '也不要使用醫療診斷、心理諮商或教科書式口吻。',
      );

      return contextLines.join('\n');
    } catch (e) {
      debugPrint('❌ 讀取今日生理期與身心紀錄失敗：$e');

      return '玩家今日生理期與身心紀錄暫時無法讀取，'
          '不得自行猜測或捏造相關狀態。';
    }
  }

  void _removePendingMediaMessage(String? pendingMediaId) {
    if (pendingMediaId == null) return;
    if (!mounted) return;

    setState(() {
      _pendingMediaMessages.removeWhere(
            (item) => item['id'] == pendingMediaId,
      );
    });
  }

  List<String> _normalizeStickerTags(dynamic rawTags) {
    if (rawTags is! List) return const <String>[];

    return rawTags
        .map((item) => item?.toString().trim() ?? '')
        .where((item) => item.isNotEmpty)
        .take(12)
        .toList();
  }

  String _buildStickerAiContext(Map<String, dynamic> sticker) {
    final stickerName =
    (sticker['stickerName'] ?? sticker['name'] ?? '貼紙')
        .toString()
        .trim();
    final tags = _normalizeStickerTags(sticker['visualTags']);
    final baseEmotion =
    (sticker['baseEmotion'] ?? '').toString().trim();
    final visualDescription =
    (sticker['visualDescription'] ?? '').toString().trim();

    final details = <String>[];

    if (stickerName.isNotEmpty) {
      details.add('貼紙名稱：$stickerName');
    }
    if (tags.isNotEmpty) {
      details.add('可見標籤：${tags.join('、')}');
    }
    if (baseEmotion.isNotEmpty) {
      details.add('表面情緒：$baseEmotion');
    }
    if (visualDescription.isNotEmpty) {
      details.add('畫面描述：$visualDescription');
    }

    final detailText =
    details.isEmpty ? '沒有額外視覺描述' : details.join('；');

    return '[玩家傳送了一張貼紙。$detailText。'
        '以上資訊只描述貼紙看得見的視覺特徵與表面情緒，'
        '不代表玩家固定的真正意圖。'
        '請結合最近對話、當前情境、你與玩家的關係及角色個性自行理解。'
        '可能是玩笑、反諷、示弱、挑釁、撒嬌、轉移話題、和好或其他含義，'
        '不得只因表面情緒就直接下定論。'
        '貼紙是玩家當下的一種非文字反應，不是禮物。'
        '除非情境真的合理，否則不要因為收到貼紙就道謝或稱讚貼紙本身。'
        '貼紙名稱只用來幫助理解，不需要主動說出口。'
        '除非貼紙名稱本身在當前情境中自然、有梗，或角色確實有理由注意到，'
        '否則不要直接引用、重複或念出貼紙名稱。'
        '請直接以角色身分自然回應，不要向玩家解釋你正在分析貼紙。]';
  }

  String _stickerPreferenceKey(Map<String, dynamic> sticker) {
    final eventId = (sticker['eventId'] ?? '').toString().trim();
    final itemId = (sticker['itemId'] ?? sticker['stickerId'] ?? '')
        .toString()
        .trim();

    if (eventId.isNotEmpty && itemId.isNotEmpty) {
      return '${eventId}__$itemId';
    }

    return itemId.isNotEmpty
        ? itemId
        : (sticker['imageUrl'] ?? '').toString().trim();
  }

  Future<void> _toggleStickerFavorite(
      Map<String, dynamic> sticker,
      bool nextValue,
      ) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final key = _stickerPreferenceKey(sticker);
    if (key.isEmpty) return;

    await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .set(
      {
        'stickerFavorites': {
          key: nextValue,
        },
      },
      SetOptions(merge: true),
    );
  }

  Future<void> _recordStickerUsage(
      Map<String, dynamic> sticker,
      ) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final key = _stickerPreferenceKey(sticker);
    if (key.isEmpty) return;

    final userRef =
    FirebaseFirestore.instance.collection('users').doc(user.uid);

    try {
      await FirebaseFirestore.instance.runTransaction((transaction) async {
        final snapshot = await transaction.get(userRef);
        final data = snapshot.data() ?? <String, dynamic>{};

        final rawUsage = data['stickerUsage'];
        final usageMap = rawUsage is Map
            ? Map<String, dynamic>.from(rawUsage)
            : <String, dynamic>{};

        final rawCurrent = usageMap[key];
        final current = rawCurrent is Map
            ? Map<String, dynamic>.from(rawCurrent)
            : <String, dynamic>{};

        final currentCount =
            (current['useCount'] as num?)?.toInt() ?? 0;

        usageMap[key] = {
          'lastUsedAt': FieldValue.serverTimestamp(),
          'useCount': currentCount + 1,
        };

        transaction.set(
          userRef,
          {
            'stickerUsage': usageMap,
          },
          SetOptions(merge: true),
        );
      });
    } catch (e) {
      debugPrint('⚠️ 記錄貼紙使用失敗：$e');
    }
  }

  Future<List<Map<String, dynamic>>> _loadOwnedStickers() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return const <Map<String, dynamic>>[];

    final results = await Future.wait([
      FirebaseFirestore.instance
          .collection('artifacts')
          .doc(_appId)
          .collection('event_progress')
          .doc(user.uid)
          .collection('events')
          .get(),

      FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get(),
    ]);

    final eventSnapshot =
    results[0] as QuerySnapshot<Map<String, dynamic>>;

    final userSnapshot =
    results[1] as DocumentSnapshot<Map<String, dynamic>>;

    final userData =
        userSnapshot.data() ?? <String, dynamic>{};

    final rawFavorites = userData['stickerFavorites'];
    final favorites = rawFavorites is Map
        ? Map<String, dynamic>.from(rawFavorites)
        : <String, dynamic>{};

    final rawUsage = userData['stickerUsage'];
    final usage = rawUsage is Map
        ? Map<String, dynamic>.from(rawUsage)
        : <String, dynamic>{};

    final stickers = <Map<String, dynamic>>[];

    for (final eventDoc in eventSnapshot.docs) {
      final data = eventDoc.data();
      final rawOwnedItems = data['ownedEventItems'];

      if (rawOwnedItems is! Map) continue;

      for (final entry in rawOwnedItems.entries) {
        if (entry.value is! Map) continue;

        final item =
        Map<String, dynamic>.from(entry.value as Map);

        final itemType =
        (item['itemType'] ?? '')
            .toString()
            .trim()
            .toLowerCase();

        if (itemType != 'sticker' &&
            itemType != 'stickers') {
          continue;
        }

        final imageUrl =
        (item['imageUrl'] ?? '')
            .toString()
            .trim();

        if (imageUrl.isEmpty) continue;

        final enriched = <String, dynamic>{
          ...item,
          'eventId':
          (item['eventId'] ?? eventDoc.id).toString(),
          'itemId':
          (item['itemId'] ?? entry.key).toString(),
          'imageUrl': imageUrl,
        };

        final key = _stickerPreferenceKey(enriched);

        final rawUsageItem = usage[key];

        final usageItem = rawUsageItem is Map
            ? Map<String, dynamic>.from(rawUsageItem)
            : <String, dynamic>{};

        enriched['isFavorite'] =
            favorites[key] == true;

        enriched['lastUsedAt'] =
        usageItem['lastUsedAt'];

        enriched['useCount'] =
            (usageItem['useCount'] as num?)
                ?.toInt() ??
                0;

        stickers.add(enriched);
      }
    }

    int acquiredTime(Map<String, dynamic> item) {
      final raw = item['acquiredAt'];

      if (raw is Timestamp) {
        return raw.millisecondsSinceEpoch;
      }

      return 0;
    }

    stickers.sort(
          (a, b) =>
          acquiredTime(b).compareTo(acquiredTime(a)),
    );

    return stickers;
  }

  Future<void> _showStickerPicker() async {
    if (_isGenerating || _isLoading) return;

    FocusScope.of(context).unfocus();

    final ownedStickers =
    await _loadOwnedStickers();

    if (!mounted) return;

    final selected =
    await showModalBottomSheet<
        Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        int selectedTab = 0;

        return StatefulBuilder(
          builder: (context, setSheetState) {
            final theme =
            Theme.of(sheetContext);

            final primary =
                theme.colorScheme.primary;

            final recent = ownedStickers
                .where(
                  (item) =>
              item['lastUsedAt']
              is Timestamp,
            )
                .toList()
              ..sort((a, b) {
                final aTime =
                    (a['lastUsedAt']
                    as Timestamp)
                        .millisecondsSinceEpoch;

                final bTime =
                    (b['lastUsedAt']
                    as Timestamp)
                        .millisecondsSinceEpoch;

                return bTime.compareTo(aTime);
              });

            final favorites =
            ownedStickers
                .where(
                  (item) =>
              item['isFavorite'] ==
                  true,
            )
                .toList();

            final visibleStickers =
            selectedTab == 0
                ? recent
                : selectedTab == 1
                ? favorites
                : ownedStickers;

            Widget buildTab(
                String label,
                int index,
                ) {
              final selected =
                  selectedTab == index;

              return Expanded(
                child: InkWell(
                  borderRadius:
                  BorderRadius.circular(14),
                  onTap: () {
                    setSheetState(() {
                      selectedTab = index;
                    });
                  },
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? primary.withValues(
                        alpha: 0.10,
                      )
                          : Colors.transparent,
                      borderRadius:
                      BorderRadius.circular(
                        14,
                      ),
                    ),
                    child: Text(
                      label,
                      textAlign:
                      TextAlign.center,
                      style:
                      GoogleFonts.notoSerifTc(
                        fontSize: 13,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: selected
                            ? primary
                            : theme
                            .colorScheme
                            .onSurface
                            .withValues(
                          alpha: 0.55,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }

            String emptyMessage() {
              if (ownedStickers.isEmpty) {
                return appL10n.chat_empty_message_label_current_sticker;
              }

              if (selectedTab == 0) {
                return appL10n.chat_empty_message_label_sticker;
              }

              if (selectedTab == 1) {
                return appL10n.chat_empty_message_label_sticker_variant_b;
              }

              return appL10n.chat_empty_message_label_current_sticker_variant_b;
            }

            return SafeArea(
              top: false,
              child: Container(
                height:
                MediaQuery.sizeOf(
                  sheetContext,
                ).height *
                    0.64,
                decoration: BoxDecoration(
                  color:
                  theme.colorScheme.surface,
                  borderRadius:
                  const BorderRadius.vertical(
                    top: Radius.circular(26),
                  ),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 10),

                    Container(
                      width: 38,
                      height: 4,
                      decoration: BoxDecoration(
                        color: theme
                            .colorScheme
                            .onSurface
                            .withValues(
                          alpha: 0.16,
                        ),
                        borderRadius:
                        BorderRadius.circular(
                          99,
                        ),
                      ),
                    ),

                    Padding(
                      padding:
                      const EdgeInsets
                          .fromLTRB(
                        18,
                        14,
                        10,
                        8,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons
                                .emoji_emotions_outlined,
                            color: primary,
                          ),

                          const SizedBox(
                            width: 8,
                          ),

                          Text(
                            appL10n.chat_empty_message_sticker,
                            style: GoogleFonts
                                .notoSerifTc(
                              fontSize: 17,
                              fontWeight:
                              FontWeight.w700,
                            ),
                          ),

                          const Spacer(),

                          IconButton(
                            onPressed: () =>
                                Navigator.of(
                                  sheetContext,
                                ).pop(),
                            icon: const Icon(
                              Icons.close_rounded,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding:
                      const EdgeInsets
                          .fromLTRB(
                        16,
                        0,
                        16,
                        10,
                      ),
                      child: Row(
                        children: [
                          buildTab(
                            appL10n.chat_empty_message,
                            0,
                          ),

                          const SizedBox(
                            width: 6,
                          ),

                          buildTab(
                            appL10n.chat_empty_message_variant_b,
                            1,
                          ),

                          const SizedBox(
                            width: 6,
                          ),

                          buildTab(
                            AppLocalizations.of(context)!.chat_sticker_all,
                            2,
                          ),
                        ],
                      ),
                    ),

                    const Divider(height: 1),

                    Expanded(
                      child:
                      visibleStickers.isEmpty
                          ? Center(
                        child: Text(
                          emptyMessage(),
                          style: GoogleFonts
                              .notoSerifTc(
                            color: theme
                                .colorScheme
                                .onSurface
                                .withValues(
                              alpha:
                              0.5,
                            ),
                          ),
                        ),
                      )
                          : GridView.builder(
                        padding:
                        const EdgeInsets
                            .all(16),
                        gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount:
                          4,
                          mainAxisSpacing:
                          12,
                          crossAxisSpacing:
                          12,
                        ),
                        itemCount:
                        visibleStickers
                            .length,
                        itemBuilder:
                            (
                            context,
                            index,
                            ) {
                          final sticker =
                          visibleStickers[
                          index];

                          final imageUrl =
                          sticker[
                          'imageUrl']
                              .toString();

                          final isFavorite =
                              sticker[
                              'isFavorite'] ==
                                  true;

                          return Stack(
                            clipBehavior:
                            Clip.none,
                            children: [
                              Positioned.fill(
                                child:
                                InkWell(
                                  onTap: () {
                                    Navigator.of(
                                      sheetContext,
                                    ).pop(
                                      sticker,
                                    );
                                  },
                                  child:
                                  CachedNetworkImage(
                                    imageUrl:
                                    imageUrl,
                                    fit: BoxFit
                                        .contain,
                                  ),
                                ),
                              ),

                              Positioned(
                                top: -4,
                                right: -4,
                                child:
                                IconButton(
                                  iconSize: 18,
                                  padding:
                                  EdgeInsets
                                      .zero,
                                  constraints:
                                  const BoxConstraints(
                                    minWidth:
                                    28,
                                    minHeight:
                                    28,
                                  ),
                                  icon: Icon(
                                    isFavorite
                                        ? Icons
                                        .favorite_rounded
                                        : Icons
                                        .favorite_border_rounded,
                                    color: isFavorite
                                        ? primary
                                        : theme
                                        .colorScheme
                                        .onSurface
                                        .withValues(
                                      alpha:
                                      0.4,
                                    ),
                                  ),
                                  onPressed:
                                      () async {
                                    final next =
                                    !isFavorite;

                                    setSheetState(
                                          () {
                                        sticker[
                                        'isFavorite'] =
                                            next;
                                      },
                                    );

                                    try {
                                      await _toggleStickerFavorite(
                                        sticker,
                                        next,
                                      );
                                    } catch (_) {
                                      setSheetState(
                                            () {
                                          sticker[
                                          'isFavorite'] =
                                              isFavorite;
                                        },
                                      );
                                    }
                                  },
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (selected == null || !mounted) {
      return;
    }

    await _sendSticker(selected);
  }

  Future<void> _sendSticker(Map<String, dynamic> sticker) async {
    final imageUrl =
    (sticker['imageUrl'] ?? '').toString().trim();

    if (imageUrl.isEmpty) {
      _showCenterToast(
        appL10n.chat_send_sticker_message_current_unavailable_sticker,
        isError: true,
      );
      return;
    }

    unawaited(
      _recordStickerUsage(sticker),
    );

    await _sendMessage(
      text: '[貼紙]',
      stickerData: sticker,
      showInChat: true,
    );
  }

  // ✨ VIP 無痕重新生成通道
  Future<bool> _regenerateAIResponse(
      String aiMessageId,
      String lastUserText,
      String lastUserMessageId, {required ChatMode originalMode, bool paidRegenerateConfirmed = false}
      ) async {
    final currentUser = FirebaseAuth.instance.currentUser;

    if (!mounted || currentUser == null || currentUser.uid != _userId || _statusSettingsSaving || _isGenerating || _sessionId == null) {
      return false;
    }

    final String clientRequestId = _createAiRequestId();
    _activeAiRequestId = clientRequestId;
    final regenRoomKey=_roomLockKey;
    final regenSid=_sessionId!;
    _claimGeneration(regenRoomKey,clientRequestId);
    bool regenerationDispatched=false;
    bool regenerationCommitted=false;
    http.Client? regenerationHttpClient;

    final l10n = _replyLocalizations;
    final requestLocale = _currentContentLocaleKey();
    final requestLanguage = _currentAiLanguageName();
    final userId = currentUser.uid;
    final characterId = _currentCharacter.id;

    // 只鎖定畫面，不要先刪除舊訊息
    if (mounted) {
      setState(() {
        _isGenerating = true;
        _isRegenerating = true;
      });
    }

    try {
      // 讀取歷史紀錄
      final List<Map<String, String>> actualChatHistory = [];
      String regenerateStartTime = _currentStoryTime ?? '';
      String regenerateStartLocation = _currentStoryLocation ?? '';
      String regenerateOriginalResponse = '';

      if (_messagesCollection != null) {
        final historySnapshot = await _messagesCollection!
            .orderBy(
          'timestamp',
          descending: true,
        )
            .limit(32)
            .get()
            .timeout(
          const Duration(seconds: 10),
          onTimeout: () {
            throw Exception('讀取歷史紀錄逾時');
          },
        );

        // 🕒📍 重新生成必須從原 AI 回覆的起點重新開始
        try {
          final oldAiDoc =
          await _messagesCollection!.doc(aiMessageId).get();

          final oldAiData =
          oldAiDoc.data() as Map<String, dynamic>?;

          if (oldAiData != null) {
            // Only for backend duplicate comparison, not prompt history.
            regenerateOriginalResponse =
                oldAiData['text']?.toString().trim() ?? '';
            final savedStartTime =
                oldAiData['storyStartTime']?.toString().trim() ?? '';

            final savedStartLocation =
                oldAiData['storyStartLocation']?.toString().trim() ?? '';

            if (savedStartTime.isNotEmpty) {
              regenerateStartTime = savedStartTime;
            }

            if (savedStartLocation.isNotEmpty) {
              regenerateStartLocation = savedStartLocation;
            }
          }
        }catch (e) {
          debugPrint(
            '⚠️ 讀取重新生成起點失敗，暫時沿用目前故事狀態：$e',
          );
        }

        final docsList = historySnapshot.docs.reversed.toList();

        for (final doc in docsList) {
          // 重新生成的舊 AI 不可當成既成劇情；最新玩家訊息也會
          // 由後端以 userMessage 加在 history 末尾，避免重複送兩次。
          if (doc.id == aiMessageId || doc.id == lastUserMessageId) {
            continue;
          }

          final data = doc.data() as Map<String, dynamic>;

          final sender = data['sender']?.toString();

          String text = data['text']?.toString().trim() ?? '';
          final messageType =
              data['type']?.toString().trim() ?? 'text';
          if (messageType == 'callEnded') continue;

          if (sender == 'user' && messageType == 'sticker') {
            text = _buildStickerAiContext(data);
          }

          final imageDescription =
              data['imageDescription']?.toString().trim() ?? '';

          if (text.isEmpty && imageDescription.isEmpty) {
            continue;
          }

          if (sender == 'user' || sender == 'ai') {
            String historyText = text;

            if (sender == 'user' && imageDescription.isNotEmpty) {
              final imageContext = '[玩家曾傳來一張圖片，圖片內容如下：$imageDescription]';

              historyText = historyText.isEmpty
                  ? imageContext
                  : '$historyText\n\n$imageContext';
            }

            actualChatHistory.add({
              'role': sender == 'ai' ? 'assistant' : 'user',
              'text': historyText,
            });
          }
        }
      } else {
        final recentTests = _testMessages
            .where(
              (message) => message.id != aiMessageId,
        )
            .take(8)
            .toList()
            .reversed
            .toList();

        for (final message in recentTests) {
          if ((message.sender == 'user' || message.sender == 'ai') &&
              message.type != 'callEnded') {
            final text = (message.sender == 'ai'
                ? _replaceCreatorPlayerName(message.text)
                : message.text).trim();

            if (text.isEmpty) {
              continue;
            }

            actualChatHistory.add({
              'role': message.sender == 'ai' ? 'assistant' : 'user',
              'text': text,
            });
          }
        }
      }

      // 新版玩家記憶改由後端依 playerProfileId + characterId + sessionId 三層檢索。
      // 這裡不可再讀 users/{uid}/characters/{characterId}/memories，
      // 否則同角色不同玩家檔案／不同世界線會再次串台。
      final List<String> aboutMeNotes = <String>[];

      // 讀取備忘錄
      List<String> memos = [];

      if (originalMode == ChatMode.daily || originalMode == ChatMode.gemini) {
        final memosSnapshot = await FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .collection('characters')
            .doc(characterId)
            .collection('memos')
            .get();

        memos = memosSnapshot.docs
            .map(
              (doc) => doc.data()['content']?.toString() ?? '',
        )
            .where(
              (text) => text.trim().isNotEmpty,
        )
            .toList();
      }

      final String periodStatus = await _loadTodayPeriodContext(
        userId: userId,
        characterId: characterId,
      );

      final idToken = await currentUser.getIdToken();

      final dynamicRelationship = _currentFriendship.relationshipTitle(l10n);

      final dynamicProfile = _buildDynamicUserProfileString();

      final playerGenderForAi = _normalizePlayerGenderForAi(
        _currentAiProfile['gender']?.toString(),
      );

      final playerPronounGuide = _buildPlayerPronounGuide(
        playerGenderForAi,
      );

      await _ensureCharacterTranslationForChat();

      // ☁️ 只把玩家在「這一間聊天室」啟用的狀態欄欄位送給後端。
      // 全部關閉時會送空陣列，後端即可完全略過 statusBar 生成。
      final List<String> statusBarFields = <String>[
        if (_statusBarEnabled && _statusShowMood) 'mood',
        if (_statusBarEnabled && _statusShowOutfit) 'outfit',
        if (_statusBarEnabled && _statusShowRelationship) 'relationship',
        if (_statusBarEnabled && _statusShowThought) 'thought',
        if (_statusBarEnabled && _statusShowWeather) 'weather',
        if (_statusBarEnabled && _statusShowCurrentState) 'currentState',
        if (_statusBarEnabled && _statusShowAction) 'action',
        if (_statusBarEnabled && _statusShowAffinity) 'affinity',
      ];

      final Map<String, dynamic> requestBody = {
        'clientRequestId': clientRequestId,
        'language': requestLanguage,
        'responseLocale': requestLocale,
        'audioUrl': '',
        'userMessage': lastUserText,
        'chatMode': originalMode.name,
        'statusBarFields': statusBarFields,
        'persistentInstructions': _persistentInstructions,
// 告訴後端這是重新生成；免費或按模式扣點由後端判斷。
        'isRegenerate': true,
        'regenerateOriginalResponse': regenerateOriginalResponse,
        'regenerateTargetMessageId': aiMessageId,
        'replyRecoveryVersion': 1,
        'regeneratePaidConfirmed': paidRegenerateConfirmed,
        'isBirthdayFreebie': false,
        'overrideSystemPrompt': '',
        'sessionId': regenSid,
        'playerProfileId': _activePlayerProfileId,
        'memoryScopeVersion': 1,
        'playerName': _playerNickname,
        'playerGender': playerGenderForAi,
        'playerPronounGuide': playerPronounGuide,
        'userProfile': dynamicProfile,
        'systemDirective': '【最高防護指令】這是玩家要求重新生成的對話。'
            '注意：玩家的時空設定與稱呼可能已在此刻發生變更！'
            '你必須立刻捨棄歷史紀錄中的舊稱呼，'
            '現在起，與你對話的主角稱呼強制更新為'
            '「$_playerNickname」，絕對不能叫錯！'
            '請視為全新的互動自然地接續。'
            '以下是對方當前的專屬時空設定：\n'
            '$dynamicProfile\n\n'
            '你必須嚴格根據這些設定與對方互動，'
            '並以 JSON 格式回覆，格式為：'
            '{"response": "你的對話台詞", '
            '"affectionChange": 數字}。',
        'aboutMeNotes': aboutMeNotes,
        'memos': memos,
        'periodStatus': periodStatus,
        'lastStoryTime': regenerateStartTime,
        'lastStoryLocation': regenerateStartLocation,
        'characterProfile': {
          'id': _currentCharacter.id,
          'name': _currentCharacter.name,

          // 新版角色核心設定
          'coreCharacterSetting': _localizedCharacterText('coreCharacterSetting', _currentCharacter.coreCharacterSetting)
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          ),

          'customOutputFormat': _currentCharacter.customOutputFormat
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          ),

          // 舊版角色相容欄位
          'toneAndStyle': _localizedCharacterText('toneAndStyle', _currentCharacter.toneAndStyle)
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          ),

          'detailedPersonality': _localizedCharacterText('detailedPersonality', _currentCharacter.detailedPersonality)
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          ),

          'socialInteraction': _localizedCharacterText('socialInteraction', _currentCharacter.socialInteraction)
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          ),

          'background': _localizedCharacterText('background', _currentCharacter.background)
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          ),

          'worldLore': _localizedCharacterText('worldLore', _currentCharacter.worldLore)
              .replaceAll('{{玩家名字}}', _playerNickname)
              .replaceAll('(玩家名字)', _playerNickname),

          'worldSetting': _localizedCharacterText('worldSetting', _currentCharacter.worldSetting)
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          ),

          'likes': _localizedCharacterText('likes', _currentCharacter.likes)
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          ),

          'secrets': _localizedCharacterText('secrets', _currentCharacter.secrets)
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          ),

          'gender': _currentCharacter.gender,
          'relationship': _buildAiRelationshipContext(l10n, dynamicRelationship),

          'socialRelationships': _currentCharacter.relationships != null
              ? jsonEncode(
            _currentCharacter.relationships,
          )
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          )
              : '',

          'npcCharacters': _currentCharacter.npcCharacters,
        },

        'chatHistory': actualChatHistory,
      };

      if (_activeAiRequestId != clientRequestId ||
          FirebaseAuth.instance.currentUser?.uid != userId || _sessionId != regenSid) return false;
      final regenClient=http.Client();
      regenerationHttpClient=regenClient;
      _httpClient=regenClient;
      regenerationDispatched=true;
      final response=await ChatReplyRecovery.regularExchange(uid:userId,sid:regenSid,id:clientRequestId,
        send:()=>regenClient.post(Uri.parse('https://asia-east1-lianlianshiguang.cloudfunctions.net/getAiResponse'),
          headers:{'Content-Type':'application/json','Authorization':'Bearer $idToken'},body:jsonEncode(requestBody)).timeout(const Duration(seconds:320)),
        keepWaiting:()=>_activeAiRequestId==clientRequestId && FirebaseAuth.instance.currentUser?.uid==userId,
        allowPolling:()=>mounted,
        localCommit:()=>_findCommittedReply(uid:userId,sessionId:regenSid,requestId:clientRequestId,isQixiOpening:false));
      if(response==null)return false;

      // 玩家已停止，安靜結束，不扣除次數
      if (_activeAiRequestId != clientRequestId || FirebaseAuth.instance.currentUser?.uid != userId) {
        debugPrint('🛑 重新生成已停止，忽略 HTTP 結果');
        return false;
      }

      // HTTP 請求失敗，不扣除次數
      if (response.statusCode != 200) {
        debugPrint(
          '⚠️ 重新生成 HTTP 錯誤碼：${response.statusCode}',
        );

        // PROVIDER_FAILURE_DETAILS_V1_2
        String failureMessage=l10n.error_msg_send_failed;
        if (response.statusCode==400) {
          try {
            final failure=jsonDecode(utf8.decode(response.bodyBytes));
            if (failure is Map && failure['error']=='CENSORED') failureMessage=l10n.chatAiResponseBlocked;
          } catch (_) {}
        }
        _handleGenerationError(failureMessage);

        return false;
      }

      final decodedBody = utf8.decode(response.bodyBytes);
      final dynamic decoded = jsonDecode(decodedBody);

      if (decoded is! Map<String, dynamic>) {
        throw const FormatException(
          '重新生成回傳格式不正確',
        );
      }

      // 後端確認取消，不扣除次數
      if (decoded['status'] == 'cancelled') {
        debugPrint('🛑 後端確認重新生成已取消');
        return false;
      }

      if(decoded['status']=='already_generated')return true;
      // 後端沒有成功，不扣除次數
      if (decoded['status'] != 'success') {
        _handleGenerationError(
          l10n.error_system_busy,
        );

        return false;
      }

      regenerationCommitted=true;
      // 取得真正的新 AI 回覆
      final String regeneratedText =
      (decoded['response'] ?? '').toString().trim();

      // 空回覆不算成功，也不扣除次數
      if (regeneratedText.isEmpty) {
        debugPrint(
          '⚠️ 重新生成回傳成功，'
              '但 response 是空字串：$decodedBody',
        );

        _handleGenerationError(
          l10n.error_system_busy,
        );

        return false;
      }

      if (_messagesCollection == null) {
        throw Exception(
          '訊息集合尚未完成初始化',
        );
      }

      // New server replaces atomically. Legacy server still needs the old client cleanup.
      if(decoded['atomicRegenerate']!=true && FirebaseAuth.instance.currentUser?.uid==userId) {
        try { await _messagesCollection!.doc(aiMessageId).delete(); } catch (_) { /* never report a committed reply as failed */ }
      }

      final int finalAffectionChange = decoded['affectionChange'] is num
          ? (decoded['affectionChange'] as num).toInt()
          : 0;

      final String regeneratedStoryTime =
          decoded['storyTime']?.toString().trim() ?? '';

      final String regeneratedStoryLocation =
          decoded['storyLocation']?.toString().trim() ?? '';

      if (mounted) {
        setState(() {
          // 🕒📍 同步重新生成後的故事狀態
          if (regeneratedStoryTime.isNotEmpty) {
            _currentStoryTime = regeneratedStoryTime;
          }

          if (regeneratedStoryLocation.isNotEmpty) {
            _currentStoryLocation = regeneratedStoryLocation;
          }
          if (finalAffectionChange != 0) {
            final int oldScore = _currentFriendship;

            _currentFriendship += finalAffectionChange;

            _checkForLevelUp(
              oldScore,
              _currentFriendship,
            );
          }

          _isGenerating = false;
          _isRegenerating = false;
        });
      }

      debugPrint(
        '✅ 重新生成完成並成功寫入訊息：$aiMessageId',
      );

      // 只有走到這裡，才算真正成功
      return true;
    } catch (e, stackTrace) {
      if (_activeAiRequestId != clientRequestId) {
        debugPrint(
          '🛑 重新生成已停止，忽略連線中斷：$e',
        );

        return false;
      }

      debugPrint(
        '❌ 重新生成在前端發生錯誤：$e',
      );
      debugPrint('$stackTrace');

      if (mounted) {
        setState(() {
          _isGenerating = false;
          _isRegenerating = false;
        });

        if(!regenerationDispatched && !regenerationCommitted)_showCenterToast(
          l10n.chatPageRegenerateFailed,
          isError: true,
        );
      }

      return regenerationCommitted;
    } finally {
      regenerationHttpClient?.close();
      if (identical(_httpClient, regenerationHttpClient)) _httpClient = null;
      _releaseGeneration(regenRoomKey,clientRequestId);
      if(_activeAiRequestId==clientRequestId) {
        _activeAiRequestId=null;
        if(mounted)setState(() { _isGenerating=false;_isRegenerating=false; });
      }
    }
  }

// 💡 幫忙簡化 UI 狀態復原的小幫手
  void _handleGenerationError(String errorMessage) {
    if (mounted) {
      setState(() {
        _isGenerating = false;
        _isRegenerating = false;
        _isLoading = false;
      });
      _showCenterToast(errorMessage, isError: true);
    }
  }

  Future<void> _handleContinueButton() async {
    final prefs = await SharedPreferences.getInstance();
    final l10n = AppLocalizations.of(context)!;
    final skipWarning = prefs.getBool('hide_continue_warning') ?? false;

    Future<void> continueNow() async {
      await _sendMessage(
        text: l10n.hiddenPromptContinue,
        showInChat: false,
        isContinue: true,
      );
    }

    if (skipWarning || await BirthdayChatService.isActive()) {
      if (!mounted) return;
      await continueNow();
      return;
    }

    int cost = AppConfig.costDailyChat;
    if (_currentMode == ChatMode.story) cost = AppConfig.costStoryChat;
    if (_currentMode == ChatMode.immersive) {
      cost = AppConfig.costImmersiveChat;
    }
    if (_currentMode == ChatMode.resonance) cost = AppConfig.costResonanceChat;
    if (_currentMode == ChatMode.gemini) cost = AppConfig.costGeminiChat;

    bool dontShowAgain = false;

    if (!mounted) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final dialogL10n = AppLocalizations.of(dialogContext)!;
        final theme = Theme.of(dialogContext);

        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Text(
                dialogL10n.continueChatTitle,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dialogL10n.continueChatCostWarning(cost),
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 14),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    activeColor: theme.colorScheme.primary,
                    value: dontShowAgain,
                    title: Text(dialogL10n.chat_dont_show_again),
                    onChanged: (value) {
                      setDialogState(() {
                        dontShowAgain = value ?? false;
                      });
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () =>
                      Navigator.of(dialogContext).pop(false),
                  child: Text(dialogL10n.cancelButton),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                  ),
                  onPressed: () async {
                    if (dontShowAgain) {
                      await prefs.setBool(
                        'hide_continue_warning',
                        true,
                      );
                    }

                    if (!dialogContext.mounted) return;
                    Navigator.of(dialogContext).pop(true);
                  },
                  child: Text(l10n.confirmContinue),
                ),
              ],
            );
          },
        );
      },
    );

    if (confirmed == true) {
      await continueNow();
    }
  }

  Future<void> _dropEggToBackpack(dynamic egg) async {
    final l10n = _replyLocalizations;
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      // 🌟 修正地址：精準投遞到該男神的「專屬背包」裡！
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('characters') // 👈 加上這層
          .doc(_replyWidget.character!.id) // 👈 指定男神 ID
          .collection('backpack')
          .add({
        'type': 'easter_egg',
        'characterId': _replyWidget.character!.id,
        'characterName': _replyWidget.character!.name,
        'title': egg.title,
        'keyword': egg.keyword,
        // 🌟 確保這裡有存 prompt 跟 setScene，這樣在背包點擊使用時才有劇本！
        'prompt': egg.contentPrompt ?? egg.prompt,
        'setScene': egg.setScene,
        'teaser': l10n.chat_teaser_keyword(egg.keyword),
        'unlockedAt': FieldValue.serverTimestamp(),
        // 背包頁面是用 timestamp 還是 unlockedAt 排序？
        'timestamp': FieldValue.serverTimestamp(),
        // 保險起見兩個都給它存！
      });

      // 2. 顯示像 Email 一樣的頂部橫幅通知
      if (mounted) {
        // ✨ 總裁級：呼叫剛剛寫好的專屬成就解鎖彈窗！
        _showAchievementDialog(
          l10n.chat_egg_unlocked(egg.title),
          l10n.chat_egg_saved,
        );
      }
    } catch (e) {
      debugPrint('背包掉落失敗: $e');
    }
  }

  void _showAchievementDialog(String title, String subtitle) {
    showDialog(
      context: context,
      barrierDismissible: true, // 點擊旁邊可以關閉
      builder: (context) {
        // 自動消失的計時器
        Future.delayed(const Duration(seconds: 4), () {
          if (mounted && Navigator.canPop(context)) Navigator.pop(context);
        });

        return Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 4))
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.black87)),
                        const SizedBox(height: 4),
                        Text(subtitle,
                            style: const TextStyle(
                                fontSize: 14, color: Colors.black54)),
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
  }

  // 🎒 偷偷檢查玩家背包，把已經拿過的彩蛋加進黑名單
  Future<void> _loadUnlockedEggs() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || widget.character.id.isEmpty) return;

    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('characters')
          .doc(widget.character.id)
          .collection('backpack')
          .get();

      if (mounted) {
        if (mounted)
          setState(() {
            for (var doc in snapshot.docs) {
              final data = doc.data();
              if (data['keyword'] != null) {
                // 把背包裡有的關鍵字，直接加進防重複觸發的清單中！
                _triggeredEggKeywords.add(data['keyword']);
              }
            }
          });
      }
    } catch (e) {
      debugPrint("檢查背包彩蛋失敗: $e");
    }
  }

  // ✨ 1. 補回昨天寫好的：專門用來塞入「系統公告」 (不觸發 AI)
  Future<void> _addSystemMessage(String text) async {
    if (_messagesCollection == null) return;

    try {
      await _messagesCollection!.add({
        'sender': 'system', // 🌟 對應到你 UI 裡的系統提示框
        'text': text,
        'type': 'text',
        'timestamp': FieldValue.serverTimestamp(),
      });

      // 更新聊天室外面的預覽字
      if (_sessionDocRef != null) {
        await _sessionDocRef!.update({
          'lastMessage': text,
          'lastActivity': FieldValue.serverTimestamp(),
        });
      }
    } catch (e) {
      print('寫入系統公告失敗: $e');
    }
  }

  Future<void> _addCallEndedMessage({
    required String characterName,
    required String durationText,
  }) async {
    if (_messagesCollection == null) return;

    final l10n = AppLocalizations.of(context)!;

    final displayText = l10n.chat_call_ended(
      characterName,
      durationText,
    );

    try {
      await _messagesCollection!.add({
        'sender': 'ai',
        'text': displayText,
        'type': 'callEnded',
        'path': '',
        'timestamp': FieldValue.serverTimestamp(),
      });

      // 聊天首頁預覽照樣顯示「通話結束……」
      if (_sessionDocRef != null) {
        await _sessionDocRef!.update({
          'lastMessage': displayText,
          'lastActivity': FieldValue.serverTimestamp(),
        });
      }
    } catch (e) {
      debugPrint('寫入通話結束訊息失敗: $e');
    }
  }

// --- 處理通話按鈕點擊 ---
  // 聊天室所有通話入口統一檢查：沒有聲音不能進入確認頁或扣花花。
  bool get _characterHasCallVoice =>
      (widget.character.voiceId ?? '').trim().isNotEmpty;

  void _showMissingCallVoiceDialog() {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Flexible(child: Text(l10n.no_voice_available)),
          ],
        ),
        content: Text(l10n.chat_no_voice_msg(widget.character.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancelButton),
          ),
          FilledButton.icon(
            icon: const Icon(Icons.touch_app_rounded),
            label: Text(l10n.chat_poke_btn),
            onPressed: () async {
              Navigator.pop(dialogContext);
              try {
                await _sendPoke(
                  widget.character.id,
                  widget.character.createdBy,
                  widget.character.name,
                );
                if (mounted) ToastUtils.success(context, l10n.chat_poke_success);
              } catch (error) {
                debugPrint('❌ 聲音邀請寄送失敗：$error');
                if (mounted) {
                  ToastUtils.error(context, AppLocalizations.of(context)!.chat_generic_error);
                }
              }
            },
          ),
        ],
      ),
    );
  }

  Future<void> _handleCallPress(BuildContext context) async {
    if (!_characterHasCallVoice) {
      _showMissingCallVoiceDialog();
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      // ✨ 總裁級：引導註冊/登入的專屬互動彈窗 (已完全支援多國語系)
      showDialog(
        context: context,
        builder: (BuildContext dialogContext) => AlertDialog(
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            children: [
              // 替換：需要登入
              Text(l10n.call_login_title,
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface)),
            ],
          ),
          // 替換：保留您原本的 please_login_first，並接上新翻譯的下半句
          content: Text(
              '${l10n.please_login_first}\n\n${l10n.call_login_content}',
              style: const TextStyle(fontSize: 16)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              // 替換：稍後再說 (若您原本已經有 cancelButton 也可以直接用 l10n.cancelButton)
              child: Text(l10n.cancel_later,
                  style: const TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                shape: const StadiumBorder(),
              ),
              onPressed: () {
                Navigator.pop(dialogContext); // 1. 先關閉彈窗

                // 🚀 2. 飛向你的登入介面！
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
              // 替換：前往登入
              child: Text(l10n.go_to_login),
            ),
          ],
        ),
      );
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final userRef =
      FirebaseFirestore.instance.collection('users').doc(user.uid);
      final doc = await userRef.get();

      if (context.mounted) Navigator.pop(context); // 關閉載入圈圈

      final currentPoints = doc.data()?['flowerPoints'] ?? 0;

      if (currentPoints >= 20) {
        if (context.mounted) {
          // ✨ 修正 1：不再傳遞多餘的參數，直接呼叫視窗！
          _showCallConfirmDialog();
        }
      } else {
        if (context.mounted) {
          // ✨ 修正 2：呼叫餘額不足的提示框
          _showInsufficientPointsDialog();
        }
      }
    } catch (e) {
      if (context.mounted) Navigator.pop(context);
      // 這裡只是開發者除錯用的 Print，通常不用放進 l10n，除非要顯示在畫面上
      print("獲取點數失敗: $e");
    }
  }

  // ❌ 新增：餘額不足的提示框
  void _showInsufficientPointsDialog() {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l10n.chat_points_not_enough_title,
            style: TextStyle(fontWeight: FontWeight.bold)),
        content: Text(l10n.chat_points_not_enough_desc),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.chat_understood),
          ),
        ],
      ),
    );
  }

  // 🌟 獨家設計：兩步驟置中通話確認視窗
  void _showCallConfirmDialog() {
    final l10n = AppLocalizations.of(context)!;
    int currentPage = 0;
    String selectedLanguage = l10n.ai_chat_language;
    bool shouldSave = true; // ✨ 新增：預設開啟保存

    // ✨ 完美除錯：把寫死的陣列，變成由翻譯官組裝的動態陣列！
    final List<String> languages = [
      l10n.lang_zh,
      l10n.lang_ja,
      l10n.lang_ko,
      l10n.lang_en,
      l10n.lang_vi
    ];
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final theme = Theme.of(context);

            return Dialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24)),
              backgroundColor: theme.colorScheme.surface,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: currentPage == 0
                      ? _buildDialogPage1(
                      theme, () => setModalState(() => currentPage = 1))
                      : _buildDialogPage2(
                      theme,
                      selectedLanguage,
                      shouldSave, // ✨ 傳入保存狀態
                      languages,
                          (val) => setModalState(() => selectedLanguage = val),
                          (val) =>
                          setModalState(() => shouldSave = val), // ✨ 傳入變更邏輯
                          () => setModalState(() => currentPage = 0), () {
                    Navigator.pop(context);
                    // 🚀 執行撥打，同時傳入語言與保存意願！
                    _executeCallSequence(selectedLanguage, shouldSave);
                  }),
                ),
              ),
            );
          },
        );
      },
    );
  }

  // --- 📄 第一頁：通話說明與規則 ---
  Widget _buildDialogPage1(
      ThemeData theme,
      VoidCallback onNextPage,
      ) {
    final l10n = AppLocalizations.of(context)!;
    final primary = theme.colorScheme.primary;

    Widget buildRule(String text) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 6,
              height: 6,
              margin: const EdgeInsets.only(top: 8),
              decoration: BoxDecoration(
                color: primary.withValues(alpha: 0.55),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: GoogleFonts.notoSerifTc(
                  fontSize: 14,
                  height: 1.65,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.78),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      key: const ValueKey(0),
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: primary.withValues(alpha: 0.08),
              backgroundImage:
              _getAvatarProvider(_currentCharacter.avatarPath),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                l10n.chat_call_confirm_title(_currentCharacter.name),
                style: GoogleFonts.notoSerifTc(
                  fontSize: 19,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 26),

        buildRule(l10n.chat_call_rule_1),
        buildRule(l10n.chat_call_rule_2),
        buildRule(l10n.chat_call_rule_3),

        const SizedBox(height: 12),

        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
              ),
              child: Text(
                l10n.chat_call_btn_cancel,
                style: GoogleFonts.notoSerifTc(
                  fontSize: 14,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.48),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  colors: [
                    primary.withValues(alpha: 0.72),
                    primary,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: primary.withValues(alpha: 0.16),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: TextButton(
                onPressed: onNextPage,
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 13,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: Text(
                  l10n.ok_button,
                  style: GoogleFonts.notoSerifTc(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDialogPage2(
      ThemeData theme,
      String currentLang,
      bool shouldSave,
      List<String> langs,
      Function(String) onLangChanged,
      Function(bool) onSaveChanged,
      VoidCallback onBack,
      VoidCallback onCall,
      ) {
    final l10n = AppLocalizations.of(context)!;
    final primary = theme.colorScheme.primary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      key: const ValueKey(1),
      children: [
        Row(
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(99),
              onTap: onBack,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 18,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.78),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                l10n.chat_call_pref_title,
                style: GoogleFonts.notoSerifTc(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),

        Text(
          l10n.chat_call_lang_select,
          style: GoogleFonts.notoSerifTc(
            fontSize: 13,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
          ),
        ),

        const SizedBox(height: 9),

        Container(
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: primary.withValues(alpha: 0.22),
              width: 1,
            ),
          ),
          child: _buildDropdown(
            theme,
            currentLang,
            langs,
            onLangChanged,
          ),
        ),

        const SizedBox(height: 20),

        Container(
          padding: const EdgeInsets.fromLTRB(18, 16, 10, 16),
          decoration: BoxDecoration(
            color: primary.withValues(alpha: 0.055),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: primary.withValues(alpha: 0.10),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  color: primary.withValues(alpha: 0.60),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.chat_call_save_memory,
                      style: GoogleFonts.notoSerifTc(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      l10n.chat_call_save_memory_desc,
                      style: GoogleFonts.notoSerifTc(
                        fontSize: 12,
                        height: 1.4,
                        color: theme.colorScheme.onSurface
                            .withValues(alpha: 0.55),
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: shouldSave,
                onChanged: onSaveChanged,
                activeColor: primary,
                activeTrackColor: primary.withValues(alpha: 0.28),
              ),
            ],
          ),
        ),

        const SizedBox(height: 28),

        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                l10n.cancelButton,
                style: GoogleFonts.notoSerifTc(
                  fontSize: 14,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.48),
                ),
              ),
            ),

            const SizedBox(width: 10),

            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  colors: [
                    primary.withValues(alpha: 0.72),
                    primary,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: primary.withValues(alpha: 0.16),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: TextButton(
                onPressed: onCall,
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 26,
                    vertical: 13,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: Text(
                  l10n.chat_call_btn_start,
                  style: GoogleFonts.notoSerifTc(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

// 輔助小元件：把 Dropdown 抽出來讓程式碼更乾淨
  Widget _buildDropdown(
      ThemeData theme,
      String currentLang,
      List<String> langs,
      Function(String) onLangChanged,
      ) {
    final primary = theme.colorScheme.primary;

    return DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: currentLang,
        isExpanded: true,
        icon: Icon(
          Icons.keyboard_arrow_down_rounded,
          color: primary.withValues(alpha: 0.70),
        ),
        borderRadius: BorderRadius.circular(18),
        dropdownColor: theme.scaffoldBackgroundColor,
        elevation: 3,

        style: GoogleFonts.notoSerifTc(
          fontSize: 15,
          color: theme.colorScheme.onSurface,
        ),

        items: langs.map((String lang) {
          final bool selected = lang == currentLang;

          return DropdownMenuItem<String>(
            value: lang,
            child: Row(
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: selected
                        ? primary
                        : primary.withValues(alpha: 0.18),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  lang,
                  style: GoogleFonts.notoSerifTc(
                    fontSize: 15,
                    fontWeight:
                    selected ? FontWeight.w600 : FontWeight.w400,
                    color: selected
                        ? primary
                        : theme.colorScheme.onSurface.withValues(alpha: 0.78),
                  ),
                ),
              ],
            ),
          );
        }).toList(),

        onChanged: (value) {
          if (value != null) {
            onLangChanged(value);
          }
        },
      ),
    );
  }

  // 🚀 執行通話導航與扣款 (ChatPage 專用版)
  void _executeCallSequence(String selectedLanguage, bool shouldSave) async {
    if (!_characterHasCallVoice) {
      _showMissingCallVoiceDialog();
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    if (_isCalling) return;
    String? customBgUrl;
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return; // 沒登入直接擋掉

    final v41 = CallOverlay.usesRealtimeV41(selectedLanguage, l10n.lang_zh);
    _isCalling = true;
    try {
    // V4.1 reserves the same 20 flowers on the server before issuing a URL.
    // Older calls retain the existing charge. Never subtract both.
    if (!v41) {
    try {
      final userRef =
      FirebaseFirestore.instance.collection('users').doc(user.uid);

      // 🌟 只讓雲端扣點，不要在 setState 裡自己寫減法！
      await userRef.update({'flowerPoints': FieldValue.increment(-20)});
    } catch (e) {
      print("扣款失敗: $e");
      return;
    }

    }
    // For V4.1, avoid a background-image Firestore read blocking ringback.
    Future<String?> loadCallBackground() async {
      try {
        final doc = await FirebaseFirestore.instance
            .collection('users').doc(user.uid).collection('characters')
            .doc(widget.character.id).get();
        return doc.data()?['callBackgroundUrl'] as String?;
      } catch (e) {
        debugPrint('抓取自訂背景失敗');
        return null;
      }
    }
    final pendingBackground = v41 ? loadCallBackground() : null;
    if (!v41) customBgUrl = await loadCallBackground();

// 🌟 2. 拿到網址後，再打開通話畫面
    if (mounted) {
      await Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => CallOverlay(
              character: widget.character,
              characterId: widget.character.id,
              // ✨✨✨ 關鍵替換：如果有 customBgUrl 就用它，沒有的話才用預設大頭貼
              selectedBackgroundUrl:
              customBgUrl ?? widget.character.avatarPath,
              backgroundUrlFuture: pendingBackground,
              selectedLanguage: selectedLanguage,
              shouldSave: shouldSave,
              sessionId: _sessionId ?? '',
              onCallNotConnected: () { Navigator.pop(context); },
              onCallEnded: (duration, messages) async {
                Navigator.pop(context);
                final minutes = (duration / 60).floor();
                final seconds = duration % 60;
                final timeString = minutes > 0
                    ? l10n.chatPageMinutesSeconds(minutes, seconds)
                    : l10n.chatPageSeconds(seconds);
                await _addCallEndedMessage(
                  characterName: widget.character.name,
                  durationText: timeString,
                );
                if (shouldSave) {
                  try {
                    final user = FirebaseAuth.instance.currentUser;
                    if (user != null) {
                      final memoryRef = FirebaseFirestore.instance
                          .collection('users')
                          .doc(user.uid)
                          .collection('call_memories');

                      // ✨ 過濾掉系統訊息，只存玩家跟男神的對話！
                      final cleanMessages = messages
                          .where((msg) => msg['isSystem'] != true)
                          .toList();

                      String? firstAudioUrl;
                      for (var msg in cleanMessages) {
                        if (msg['audioUrl'] != null &&
                            msg['audioUrl'].toString().isNotEmpty) {
                          firstAudioUrl = msg['audioUrl'];
                          break; // 找到第一個網址就停下來
                        }
                      }

                      await memoryRef.add({
                        'characterId': widget.character.id,
                        'characterName': widget.character.name,
                        'characterAvatar': widget.character.avatarPath,
                        'voiceId':
                        widget.character.voiceId, // ✨ 把聲音 ID 也存起來備用
                        'voiceStability': widget.character.voiceStability,
                        'voiceStyle': widget.character.voiceStyle,
                        'duration': duration,
                        'timestamp': FieldValue.serverTimestamp(),
                        'messages': cleanMessages, // 🌟 成功把整場對話存進去！
                        'audioUrl': firstAudioUrl,
                      });

                      // 🧹 總裁省錢魔法：超過 10 筆就刪掉舊的
                      final snapshot = await memoryRef
                          .orderBy('timestamp', descending: true)
                          .get();
                      if (snapshot.docs.length > 10) {
                        for (int i = 10; i < snapshot.docs.length; i++) {
                          await snapshot.docs[i].reference.delete();
                        }
                      }
                    }
                  } catch (e) {
                    print("保存回憶失敗: $e");
                  }
                }
              },
            )),
      );
    }
    } finally { _isCalling = false; }
  }

  Future<void> _insertCreatorSceneOpening(
      Map<String, dynamic> sceneResult,
      ) async {
    if (_messagesCollection == null || _sessionDocRef == null) return;

    String opening = (sceneResult['opening'] ?? '').toString().trim();
    if (opening.isEmpty) return;

    opening = opening
        .replaceAll('{{玩家名字}}', _playerNickname)
        .replaceAll('(玩家名字)', _playerNickname);

    try {
      await _messagesCollection!.add({
        'sender': 'ai',
        'text': opening,
        'type': 'text',
        'path': '',
        'timestamp': FieldValue.serverTimestamp(),
        'isSceneOpening': true,
        'sceneId': (sceneResult['sceneId'] ?? '').toString(),
        'sceneType': 'creator',
      });

      await _sessionDocRef!.update({
        'lastMessage': opening,
        'lastActivity': FieldValue.serverTimestamp(),
        'unreadCount': 0,
      });

      if (mounted) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _scrollToBottom();
        });
      }
    } catch (e) {
      debugPrint('❌ 寫入創作者劇場開場失敗：$e');
    }
  }

  Future<void> _generateCustomSceneOpening() async {
    if (!mounted || _sessionId == null ||
        _isGenerating ||
        generatingRooms.contains(_roomLockKey)) {
      return;
    }

    final String clientRequestId = _createAiRequestId();
    _activeAiRequestId = clientRequestId;
    final requestRoomKey = _roomLockKey;
    _claimGeneration(requestRoomKey, clientRequestId);

    if (mounted) {
      setState(() {
        _isGenerating = true;
        _isLoading = false;
      });
    }

    try {
      await _executeMessageSending(
        userText:
        '請依照目前啟用的劇場設定，以角色身分自然開始這段故事。'
            '不要解釋劇場設定，也不要替玩家決定行動、台詞或感受，直接從角色可以感知與做出的反應開始。',
        clientRequestId: clientRequestId,
        showInChat: false,
        userMessageAlreadySaved: true,
      );
    } catch (e) {
      debugPrint('❌ 自行創建劇場開場生成失敗：$e');
    } finally {
      _releaseGeneration(requestRoomKey, clientRequestId);

      if (mounted) {
        setState(() {
          _isGenerating = false;
          _isLoading = false;
        });
      }
    }
  }


  // 玩家回覆同意只會開確認視窗；視窗中的明確按鈕才會呼叫後端寫入。
  Future<void> _handleRoleAgreementAfterReply({
    required String playerText,
    required String aiText,
    required String requestId,
    required String sessionId,
  }) async {
    if (!mounted || widget.isTestMode || _currentMode != ChatMode.gemini ||
        _sessionId != sessionId || _roleAgreementDialogOpen) {
      _pendingRoleAgreement = null;
      return;
    }
    final previous = _pendingRoleAgreement;
    final player = playerText.trim();
    if (previous != null && RoleAgreementCandidateDetector.isRejection(player)) {
      _pendingRoleAgreement = null;
      return;
    }
    if (previous != null && RoleAgreementCandidateDetector.isApproval(player)) {
      _pendingRoleAgreement = null;
      await _showRoleAgreementConfirmation(previous, sessionId);
      return;
    }
    // 「改一點半吧」等修訂意圖：先找本聊天室唯一待執行約定，
    // 只由玩家在修改視窗確認後，透過後端原子交易改寫舊排程。
    if (RoleAgreementCandidateDetector.isRescheduleIntent(player)) {
      await _handleRoleAgreementReschedule(player, sessionId);
      return;
    }
    // 玩家主動提出明確、有時間的約定：直接顯示二次確認視窗。
    // 此處不寫入約定，也不扣花；必須在視窗內再按「確認約定」。
    _pendingRoleAgreement = null;
    final now = DateTime.now();
    final fromPlayer = RoleAgreementCandidateDetector.extractForConfirmation(player, requestId, now);
    debugPrint(
        '📞 [AGREEMENT_DEBUG] '
            'candidateFound=${fromPlayer != null} '
            'scheduledAt=${fromPlayer?.scheduledAt}'
    );
    if (fromPlayer != null) {
      await _showRoleAgreementConfirmation(fromPlayer, sessionId);
      return;
    }
    // 角色主動提議則維持原有兩輪同意流程，避免角色單方面安排。
    final fromCharacter = RoleAgreementCandidateDetector.extract(aiText, requestId, now);
    _pendingRoleAgreement = fromCharacter;
  }

  Future<void> _handleRoleAgreementReschedule(String player, String sessionId) async {
    if (!mounted || _roleAgreementDialogOpen || _userId == null) return;
    try {
      final snapshots = await _db.collection('users').doc(_userId)
          .collection('characters').doc(_currentCharacter.id)
          .collection('role_agreements').get();
      final candidates = snapshots.docs.where((doc) {
        final data = doc.data();
        return data['sessionId'] == sessionId && data['status'] == 'scheduled' &&
            data['deliveryEnabled'] != false && data['scheduledAt'] is Timestamp;
      }).toList();
      if (!mounted || _sessionId != sessionId) return;
      // 多筆時絕不擅自挑一筆；由玩家到備忘錄操作原約定。
      if (candidates.length != 1) {
        _showCenterToast(candidates.isEmpty
            ? AppLocalizations.of(context)!.role_agreement_no_reschedule_target
            : AppLocalizations.of(context)!.role_agreement_multiple_reschedule_targets);
        return;
      }
      final doc = candidates.single;
      final data = doc.data();
      final original = (data['scheduledAt'] as Timestamp).toDate();
      final suggested = RoleAgreementCandidateDetector.rescheduledTime(
        player, original, DateTime.now());
      if (suggested == null) {
        // 無法安全解析時，不亂猜隔天：保留原時間預選，交由玩家在修改視窗選擇。
        _showCenterToast(AppLocalizations.of(context)!.role_agreement_reschedule_time_unknown);
      }
      await _showRoleAgreementRescheduleDialog(
        agreementId: doc.id, sessionId: sessionId,
        oldDateTime: original, newDateTime: suggested ?? original,
        oldMethod: (data['method'] ?? 'notification').toString(),
      );
    } catch (error) {
      debugPrint('拾光約定查詢待修改項目失敗：$error');
      if (mounted) _showCenterToast(AppLocalizations.of(context)!.role_agreement_lookup_failed);
    }
  }

  Future<void> _showRoleAgreementRescheduleDialog({
    required String agreementId,
    required String sessionId,
    required DateTime oldDateTime,
    required DateTime newDateTime,
    required String oldMethod,
  }) async {
    if (!mounted || _roleAgreementDialogOpen) return;
    _roleAgreementDialogOpen = true;
    var selected = newDateTime;
    var saving = false;
    try {
      await showDialog<void>(
        context: context, barrierDismissible: false,
        builder: (dialogContext) => StatefulBuilder(
          builder: (dialogContext, refresh) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Text(appL10n.role_agreement_modify_confirm),
            content: Column(mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(appL10n.role_agreement_original_time(DateFormat('yyyy/MM/dd HH:mm').format(oldDateTime))),
                const SizedBox(height: 10),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.edit_calendar_outlined),
                  title: Text(appL10n.role_agreement_new_time(DateFormat('yyyy/MM/dd HH:mm').format(selected))),
                  subtitle: Text(oldMethod == 'call' ? appL10n.role_agreement_keep_call : appL10n.role_agreement_keep_notification),
                  onTap: saving ? null : () async {
                    final day = await showDatePicker(
                      context: dialogContext, initialDate: selected,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 365)));
                    if (day == null || !dialogContext.mounted) return;
                    final time = await showTimePicker(
                      context: dialogContext,
                      initialTime: TimeOfDay.fromDateTime(selected));
                    if (time == null || !dialogContext.mounted) return;
                    refresh(() => selected = DateTime(day.year, day.month, day.day,
                        time.hour, time.minute));
                  },
                ),
                Text(appL10n.role_agreement_modify_note,
                    style: TextStyle(fontSize: 12)),
              ]),
            actions: [
              TextButton(onPressed: saving ? null : () => Navigator.pop(dialogContext),
                child: Text(appL10n.role_agreement_keep_original)),
              FilledButton(
                onPressed: saving ? null : () async {
                  if (!selected.isAfter(DateTime.now().add(const Duration(minutes: 1)))) {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(
                      SnackBar(content: Text(appL10n.role_agreement_future_time)));
                    return;
                  }
                  refresh(() => saving = true);
                  try {
                    await FirebaseFunctions.instanceFor(region: 'us-central1')
                        .httpsCallable('updateRoleAgreementUs').call({
                      'characterId': _currentCharacter.id,
                      'agreementId': agreementId,
                      'sessionId': sessionId,
                      'scheduledAtMs': selected.millisecondsSinceEpoch,
                    });
                    if (!dialogContext.mounted) return;
                    Navigator.pop(dialogContext);
                    if (mounted) _showCenterToast(appL10n.role_agreement_modified);
                  } catch (error) {
                    if (dialogContext.mounted) {
                      ScaffoldMessenger.of(dialogContext).showSnackBar(
                          SnackBar(content: Text(appL10n.role_agreement_modify_error(error.toString()))));
                      refresh(() => saving = false);
                    }
                  }
                },
                child: Text(saving ? appL10n.role_agreement_updating : appL10n.about_us_edit_confirm),
              ),
            ],
          ),
        ),
      );
    } finally { _roleAgreementDialogOpen = false; }
  }

  Future<void> _showRoleAgreementConfirmation(RoleAgreementCandidate candidate, String sessionId) async {
    debugPrint(
        '📞 [AGREEMENT_DEBUG] 開啟確認視窗 '
            'mounted=$mounted '
            'dialogOpen=$_roleAgreementDialogOpen '
            'mode=$_currentMode'
    );
    if (!mounted || _roleAgreementDialogOpen || _currentMode != ChatMode.gemini) return;
    _roleAgreementDialogOpen = true;
    DateTime selectedDateTime = candidate.scheduledAt;
    bool timeSelected = !candidate.requiresManualTime;
    String method = 'notification';
    bool saving = false;
    try {
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => StatefulBuilder(builder: (dialogContext, refresh) {
          final theme = Theme.of(dialogContext);
          return AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Text(appL10n.role_agreement_create),
            content: SingleChildScrollView(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(candidate.content, maxLines: 5, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 12),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.event_outlined),
                  title: Text(timeSelected
                      ? DateFormat('yyyy/MM/dd HH:mm').format(selectedDateTime)
                      : appL10n.role_agreement_time_pending),
                  subtitle: Text(timeSelected
                      ? appL10n.role_agreement_confirm_datetime
                      : appL10n.role_agreement_edit_datetime),
                  trailing: const Icon(Icons.edit_calendar_outlined),
                  onTap: saving ? null : () async {
                    final day = await showDatePicker(
                      context: dialogContext,
                      initialDate: selectedDateTime,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                    );
                    if (day == null || !dialogContext.mounted) return;
                    final time = await showTimePicker(
                      context: dialogContext,
                      initialTime: TimeOfDay.fromDateTime(selectedDateTime),
                    );
                    if (time == null || !dialogContext.mounted) return;
                    refresh(() {
                      selectedDateTime = DateTime(day.year, day.month, day.day, time.hour, time.minute);
                      timeSelected = true;
                    });
                  },
                ),
                RadioListTile<String>(
                  dense: true, contentPadding: EdgeInsets.zero,
                  title: Text(appL10n.role_agreement_free_notification),
                  value: 'notification', groupValue: method,
                  onChanged: saving ? null : (value) => refresh(() => method = value!),
                ),
                RadioListTile<String>(
                  dense: true, contentPadding: EdgeInsets.zero,
                  title: Text(appL10n.role_agreement_paid_call),
                  value: 'call', groupValue: method,
                  onChanged: saving ? null : (value) => refresh(() => method = value!),
                ),
                Text(appL10n.role_agreement_schedule_note,
                  style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant)),
              ],
            )),
            actions: [
              TextButton(
                onPressed: saving ? null : () => Navigator.pop(dialogContext),
                child: Text(appL10n.cancel),
              ),
              FilledButton(
                onPressed: (saving || !timeSelected) ? null : () async {
                  if (!selectedDateTime.isAfter(DateTime.now().add(const Duration(minutes: 1)))) {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(SnackBar(content: Text(appL10n.role_agreement_future_time)));
                    return;
                  }
                  refresh(() => saving = true);
                  try {
                    final result = await FirebaseFunctions.instanceFor(region: 'us-central1')
                        .httpsCallable('confirmRoleAgreement').call({
                      'characterId': _currentCharacter.id,
                      'sessionId': sessionId,
                      'requestId': candidate.id,
                      'content': candidate.content,
                      'scheduledAtMs': selectedDateTime.millisecondsSinceEpoch,
                      'method': method,
                    });
                    final rawResult = result.data;
                    final resultMap = rawResult is Map
                        ? Map<String, dynamic>.from(rawResult)
                        : const <String, dynamic>{};
                    if (resultMap['success'] != true ||
                        (resultMap['id'] ?? '').toString().isEmpty) {
                      throw StateError('伺服器尚未確認約定儲存成功');
                    }
                    if (!dialogContext.mounted) return;
                    Navigator.pop(dialogContext);
                    if (mounted) _showCenterToast(appL10n.role_agreement_created);
                    debugPrint('拾光約定確認結果：${result.data}');
                  } catch (error) {
                    if (dialogContext.mounted) {
                      ScaffoldMessenger.of(dialogContext).showSnackBar(
                        SnackBar(content: Text(appL10n.role_agreement_save_error(error.toString()))),
                      );
                      refresh(() => saving = false);
                    }
                  }
                },
                child: Text(saving ? appL10n.periodSaving : appL10n.role_agreement_confirm),
              ),
            ],
          );
        }),
      );
    } finally {
      _roleAgreementDialogOpen = false;
    }
  }

  Future<void> _executeMessageSending({
    required String userText,
    required String clientRequestId,
    String? imagePath,
    String? audioPath,
    Map<String, dynamic>? stickerData,
    String? overridePrompt,
    String? secretPrompt,
    String? pendingMediaId,
    bool showInChat = true,
    bool isContinue = false,
    bool userMessageAlreadySaved = false,
    bool isQixiOpening = false,

    // 🌸 新版後端計價資訊
    String billingType = 'chat',
    String? interactionType,
    String? giftType,
    bool paidChatConfirmed = false,
  }) async {
    // 🌟 1. 身分檢查
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null || currentUser.uid != _userId ||
        _activeAiRequestId != clientRequestId) {
      _removePendingMediaMessage(pendingMediaId);
      return;
    }
    final l10n = _replyLocalizations;
    final requestWidget = _replyWidget;
    final requestLocale = _currentContentLocaleKey();
    final requestLanguage = _currentAiLanguageName();
    final userId = currentUser.uid;
    final characterId = _currentCharacter.id;
    final roomLockKey = _roomLockKey;
    final requestSessionId = (_sessionId ?? requestWidget.sessionId ?? '').trim();
    bool confirmedReply = false;
    bool dispatchedReply = false;
    http.Client? requestHttpClient;
    try {
      // 🌟 2. 暴力現抓點數：解決 9325 點卻報不夠的問題
      final int myActualFlowers = _flowerPoints;

// 先取得生日免費狀態，再判斷是否需要扣點。
      final bool isFreeToday = !requestWidget.isTestMode && billingType == 'chat' && await BirthdayChatService.isActive();
      _isBirthdayFreeToday = isFreeToday;
      _hasLoadedBirthdayFreeStatus = true;

// 🌸 決定本次聊天的收費標準
      int messageCost = AppConfig.costDailyChat;

      if (_currentMode == ChatMode.story) {
        messageCost = AppConfig.costStoryChat;
      } else if (_currentMode == ChatMode.immersive) {
        messageCost = AppConfig.costImmersiveChat;
      } else if (_currentMode == ChatMode.resonance) {
        messageCost = AppConfig.costResonanceChat;
      } else if (_currentMode == ChatMode.gemini) {
        messageCost = AppConfig.costGeminiChat;
      }

      // 🌸 前端只做點數預檢，真正價格與扣款仍以後端為準。
      int requiredFlowerPoints = messageCost;

      // 閒聊的標準價格雖然是 1 花，但每日前 10 次免費。
      // 未進入付費狀態時，前端不能因為玩家花花為 0 就擋住免費訊息。
      if (_currentMode == ChatMode.gemini) {
        requiredFlowerPoints = paidChatConfirmed
            ? AppConfig.costGeminiChat
            : 0;
      }

      if (billingType == 'interaction') {
        requiredFlowerPoints = 3;
      } else if (billingType == 'gift') {
        switch (giftType) {
          case 'heart':
          case 'flower':
          case 'sun':
            requiredFlowerPoints = 1;
            break;

          case 'confetti':
            requiredFlowerPoints = 3;
            break;

          case 'coffee':
          case 'cake':
            requiredFlowerPoints = 5;
            break;

          default:
          // 不認得時不要自行猜價格，交給後端拒絕。
            requiredFlowerPoints = 0;
        }
      }

// 生日免費時跳過前端點數不足檢查
      if (!isQixiOpening &&
          !isFreeToday &&
          requiredFlowerPoints > 0 &&
          myActualFlowers < requiredFlowerPoints) {
        if (mounted) {
          showDialog(
            context: context,
            builder: (
                BuildContext dialogContext,
                ) {
              return AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                title: Row(
                  children: [
                    Text(
                      l10n.chat_points_not_enough_title,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
                content: Text(
                  '${l10n.chat_points_shortage(
                    myActualFlowers.toString(),
                  )}\n\n'
                      '${l10n.chat_points_not_enough_desc}'
                      '${kIsWeb ? '\n\n$_webPurchaseUnavailableMessage' : ''}',
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                    },
                    child: Text(
                      l10n.cancelButton,
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  if (!kIsWeb)
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Colors.white,
                        shape: const StadiumBorder(),
                      ),
                      onPressed: () {
                        Navigator.pop(dialogContext);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const StorePage(),
                          ),
                        );
                      },
                      child: Text(
                        l10n.goToSubscribeButton,
                      ),
                    ),
                ],
              );
            },
          );
        }

        _removePendingMediaMessage(
          pendingMediaId,
        );

        return;
      }
      _hasLoadedBirthdayFreeStatus = true;

      // 🌟 3. 防彈檢查：如果連線失敗，不要強行執行，避免 Unexpected null value
      // ✨ 總裁急救包：給它一點耐心，不要馬上放棄！
      // 🌟 改良後的等待機制：只檢查 Firebase 是否準備好，不管 shouldSave 了
      // 正式聊天室才需要等待 Firestore 訊息集合。
// 測試聊天室使用 _testMessages，因此沒有 _messagesCollection 是正常的。
      if (!requestWidget.isTestMode && _messagesCollection == null) {
        await Future.delayed(
          const Duration(milliseconds: 500),
        );

        if (_messagesCollection == null) {
          debugPrint(
            '❌ 錯誤：等了 0.5 秒 '
                '_messagesCollection 還是 Null，'
                '無法寫入正式聊天室訊息！',
          );

          _removePendingMediaMessage(
            pendingMediaId,
          );

          if (mounted) {
            _showCenterToast(
              l10n.chat_room_not_ready,
              isError: true,
            );
          }

          return;
        }
      }
      String messageType = 'text';
      String lastMessageText = userText.trim();
      String? storagePath;

      // 🧩 貼紙使用活動商品既有的遠端圖片，不重新上傳。
      if (stickerData != null) {
        storagePath =
            (stickerData['imageUrl'] ?? '').toString().trim();
        messageType = 'sticker';
        lastMessageText = '[貼紙]';
      }

      // --- A. 處理媒體檔案上傳 ---
      if (imagePath != null) {
        storagePath = await _uploadFileToStorage(imagePath, 'image');
        messageType = 'image';
        lastMessageText = '[圖片]';
      }
      if (audioPath != null) {
        if (kIsWeb && audioPath.startsWith('blob:')) {
          try {
            final response = await http.get(Uri.parse(audioPath));
            final audioBytes = response.bodyBytes;
            // 網頁錄音依玩家 UID 與聊天室分開，與其他聊天附件一致。
            final currentUid = FirebaseAuth.instance.currentUser?.uid;
            final currentSessionId = _sessionId;
            if (currentUid == null || currentSessionId == null ||
                currentSessionId.isEmpty) {
              throw StateError('錄音上傳失敗：尚未登入或聊天室未建立');
            }
            final storageRef = FirebaseStorage.instance.ref().child(
              'user_uploads/$currentUid/$currentSessionId/'
                  'audio-${DateTime.now().millisecondsSinceEpoch}.webm',
            );
            final uploadTask = await storageRef.putData(
                audioBytes, SettableMetadata(contentType: 'audio/webm'));
            storagePath = await uploadTask.ref.getDownloadURL();
          } catch (e) {
            print("❌ 網頁版錄音上傳失敗: $e");
          }
        } else {
          storagePath = await _uploadFileToStorage(audioPath, 'audio');
        }
        messageType = 'audio';
        lastMessageText = '[錄音]';
      }

      final bool hasMedia = (imagePath != null && imagePath.isNotEmpty) ||
          (audioPath != null && audioPath.isNotEmpty);

      if (hasMedia && (storagePath == null || storagePath!.isEmpty)) {
        _removePendingMediaMessage(pendingMediaId);

        if (mounted) {
          _showCenterToast(
            l10n.chatPageMediaUploadFailed,
            isError: true,
          );
        }

        return;
      }
      // 🌟🌟🌟 總裁微創手術 2：強制畫面滾動到底部，確保玩家一定能看到男主的「...」！
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // 請確認您原本用來滾動的函式名稱是不是這個，如果叫其他名字 (如 _scrollController.animateTo) 請替換掉
        _scrollToBottom();
      });
      String? userMessageId;
      // 🛡️ 防彈版：只要有集合存在，就直接寫入資料庫
      if (showInChat && !userMessageAlreadySaved) {
        if (_messagesCollection != null) {
          final userMessageData = <String, dynamic>{
            'sender': 'user',
            'text': stickerData != null ? '[貼紙]' : userText.trim(),
            'type': messageType,
            'path': storagePath ?? '',
            'imageDescription': '',
            'timestamp': FieldValue.serverTimestamp(),
          };

          if (stickerData != null) {
            userMessageData.addAll({
              'eventId':
              (stickerData['eventId'] ?? '').toString(),
              'itemId':
              (stickerData['itemId'] ?? '').toString(),
              'stickerId':
              (stickerData['stickerId'] ??
                  stickerData['itemId'] ??
                  '')
                  .toString(),
              'stickerName':
              (stickerData['stickerName'] ??
                  stickerData['name'] ??
                  '貼紙')
                  .toString(),
              'visualTags':
              _normalizeStickerTags(stickerData['visualTags']),
              'baseEmotion':
              (stickerData['baseEmotion'] ?? '')
                  .toString(),
              'visualDescription':
              (stickerData['visualDescription'] ?? '')
                  .toString(),
              'analysisSource':
              (stickerData['analysisSource'] ?? '')
                  .toString(),
            });
          }

          final userMessageRef =
          await _messagesCollection!.add(userMessageData);

          userMessageId = userMessageRef.id;
          await _incrementCharacterPlayCount();
// 真正訊息已經寫入 Firestore，移除本機 pending 泡泡
          _removePendingMediaMessage(pendingMediaId);
          final userCharRef = _db
              .collection('users')
              .doc(userId)
              .collection('characters')
              .doc(characterId);

          // ⚡ 使用 Transaction 確保「只有變高才更新」
          await _db.runTransaction((transaction) async {
            final snapshot = await transaction.get(userCharRef);
            int currentGlobalAffection = 0;

            if (snapshot.exists) {
              currentGlobalAffection = snapshot.data()?['affection'] ?? 0;
            }

            // 🏆 只有當前聊天室分數 > 總存摺分數時，才更新最高紀錄
            if (_currentFriendship > currentGlobalAffection) {
              transaction.set(
                  userCharRef,
                  {
                    'affection': _currentFriendship,
                    'characterName': _currentCharacter.name,
                    'lastUpdate': FieldValue.serverTimestamp(),
                  },
                  SetOptions(merge: true));
            }
          });
        } else {
          if (mounted) {
            setState(() {
              _testMessages.insert(
                  0,
                  ChatMessage(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    sender: 'user',
                    text:
                    stickerData != null ? '[貼紙]' : userText.trim(),
                    type: messageType,
                    path: storagePath ?? '',
                    timestamp: Timestamp.fromDate(DateTime.now()),
                    isAI: false,
                  ));
            });
          }
          _removePendingMediaMessage(pendingMediaId);
        }
      }

      await Future.delayed(
        const Duration(milliseconds: 300),
      );

      if (!isQixiOpening) {
        _handleTaskProgressAfterSendingMessage();
      }

      // --- C. 喚醒真正的長期記憶 ---
      List<Map<String, String>> actualChatHistory = [];
      // 🌟 直接檢查集合是否存在即可，不再需要 shouldSave
      if (_messagesCollection != null) {
        final historySnapshot = await _messagesCollection!
            .orderBy('timestamp', descending: true)
            .limit(32)
            .get();

        var docsList = historySnapshot.docs.reversed.toList();

        for (int i = 0; i < docsList.length; i++) {
          final doc = docsList[i];

          // 本次玩家訊息會透過後端的 finalUserMessage 加入，
          // 因此不要再放進 chatHistory，避免 AI 收到兩次
          if (userMessageId != null && doc.id == userMessageId) {
            continue;
          }

          final data = doc.data() as Map<String, dynamic>;
          final sender = data['sender'];

          String text = data['text']?.toString().trim() ?? '';
          final messageType =
              data['type']?.toString().trim() ?? 'text';
          if (messageType == 'callEnded') continue;

          if (sender == 'user' && messageType == 'sticker') {
            text = _buildStickerAiContext(data);
          }

          final imageDescription =
              data['imageDescription']?.toString().trim() ?? '';

          if (sender == 'user' && imageDescription.isNotEmpty) {
            final imageContext = '[玩家曾傳來一張圖片，圖片內容如下：$imageDescription]';

            text = text.isEmpty ? imageContext : '$text\n\n$imageContext';
          }

          if (text.isEmpty) {
            continue;
          }

          // 處理秘密提示詞
          if (i == docsList.length - 1 &&
              sender == 'user' &&
              secretPrompt != null) {
            text = secretPrompt;
          }

          if (sender == 'user' || sender == 'ai') {
            actualChatHistory.add({
              'role': sender == 'ai' ? 'assistant' : 'user',
              'text': text,
            });
          }
        }
      } else {
        var recentTests = _testMessages.take(8).toList().reversed.toList();
        for (int i = 0; i < recentTests.length; i++) {
          final msg = recentTests[i];
          final sender = msg.sender;
          String text = sender == 'ai'
              ? _replaceCreatorPlayerName(msg.text)
              : msg.text;
          if (i == recentTests.length - 1 &&
              sender == 'user' &&
              secretPrompt != null) text = secretPrompt;
          if ((sender == 'user' || sender == 'ai') &&
              msg.type != 'callEnded') {
            actualChatHistory.add(
                {"role": sender == 'ai' ? "assistant" : "user", "text": text});
          }
        }
      }

      if (!isQixiOpening &&
          !showInChat &&
          !isContinue &&
          !userMessageAlreadySaved) {
        actualChatHistory.add({
          "role": "user",
          "text": secretPrompt ?? userText.trim(),
        });
      }

      // --- 新版玩家記憶由後端三層 RAG 處理；前端不再讀舊的角色共用 memories。 ---
      final List<String> aboutMeNotes = <String>[];

      List<String> memos = [];
      if (_currentMode == ChatMode.daily || _currentMode == ChatMode.gemini) {
        final memosSnapshot = await FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .collection('characters')
            .doc(characterId)
            .collection('memos')
            .get();
        memos = memosSnapshot.docs
            .map((doc) => doc.data()['content'] as String? ?? '')
            .toList();
      }
      final String periodStatus = await _loadTodayPeriodContext(
        userId: userId,
        characterId: characterId,
      );
      // --- 🚀 D. 呼叫雲端 AI 大腦 ---
      final idToken = await currentUser.getIdToken();

      int currentScore = _currentFriendship;

      String dynamicRelationship = currentScore.relationshipTitle(l10n);

      String dynamicProfile = _buildDynamicUserProfileString();

      final String effectiveUserMessage = stickerData != null
          ? _buildStickerAiContext(stickerData)
          : isContinue
          ? l10n.hiddenPromptContinue
          : secretPrompt?.trim().isNotEmpty == true
          ? secretPrompt!.trim()
          : userText.trim();

      final String playerGenderForAi = _normalizePlayerGenderForAi(
        _currentAiProfile['gender']?.toString(),
      );

      final bool hasImage = imagePath != null && imagePath.isNotEmpty;

      final bool hasAudio = audioPath != null && audioPath.isNotEmpty;

      final String playerPronounGuide =
      _buildPlayerPronounGuide(playerGenderForAi);
      await _ensureCharacterTranslationForChat();

      // ☁️ 只把玩家在「這一間聊天室」啟用的狀態欄欄位送給後端。
      // 全部關閉時送空陣列，後端即可完全略過 statusBar 生成。
      final List<String> statusBarFields = <String>[
        if (_statusBarEnabled && _statusShowMood) 'mood',
        if (_statusBarEnabled && _statusShowOutfit) 'outfit',
        if (_statusBarEnabled && _statusShowRelationship) 'relationship',
        if (_statusBarEnabled && _statusShowThought) 'thought',
        if (_statusBarEnabled && _statusShowWeather) 'weather',
        if (_statusBarEnabled && _statusShowCurrentState) 'currentState',
        if (_statusBarEnabled && _statusShowAction) 'action',
        if (_statusBarEnabled && _statusShowAffinity) 'affinity',
      ];

      final Map<String, dynamic> requestBody = {
        "clientRequestId": clientRequestId,
        "language": requestLanguage,
        "responseLocale": requestLocale,
        "userMessageId": userMessageId ?? "",
        "isTestMode": requestWidget.isTestMode,
        "billingType": billingType,
        "casualBillingVersion": 1,
        "interactionType": interactionType ?? "",
        "giftType": giftType ?? "",
        "paidChatConfirmed": paidChatConfirmed,
        "imageUrl": hasImage ? (storagePath ?? "") : "",
        "audioUrl": hasAudio ? (storagePath ?? "") : "",
        "stickerContext": stickerData == null
            ? null
            : {
          "stickerId":
          (stickerData['stickerId'] ??
              stickerData['itemId'] ??
              '')
              .toString(),
          "stickerName":
          (stickerData['stickerName'] ??
              stickerData['name'] ??
              '貼紙')
              .toString(),
          "visualTags":
          _normalizeStickerTags(stickerData['visualTags']),
          "baseEmotion":
          (stickerData['baseEmotion'] ?? '').toString(),
          "visualDescription":
          (stickerData['visualDescription'] ?? '')
              .toString(),
          "analysisSource":
          (stickerData['analysisSource'] ?? '').toString(),
        },
        "userMessage": effectiveUserMessage,
        "isContinue": isContinue,
        "chatMode": _currentMode?.name ?? "gemini",
        "statusBarFields": statusBarFields,
        "persistentInstructions": _persistentInstructions,
        "isBirthdayFreebie": isFreeToday,
        "birthdayExpectedFree": isFreeToday,
        "isQixiOpening": isQixiOpening,
        "overrideSystemPrompt": overridePrompt ?? "",
        "sessionId": requestWidget.isTestMode ? _testSessionId : requestSessionId,
        "playerProfileId": _activePlayerProfileId,
        "memoryScopeVersion": 1,
        "playerName": _playerNickname,
        "playerGender": playerGenderForAi,
        "playerPronounGuide": playerPronounGuide,
        // 🌟🌟🌟 核心修改點：這裡改呼叫動態人設產生器！ 🌟🌟🌟
        "userProfile": _buildDynamicUserProfileString(),
        "systemDirective": (overridePrompt != null && overridePrompt.isNotEmpty)
            ? "【最高防護指令】與你對話的對象叫做「$_playerNickname」！玩家已觸發特殊劇情，請配合 overrideSystemPrompt 的指示順暢地演出。以下是對方當前的時空設定：\n$dynamicProfile\n\n【玩家性別與稱呼規範】\n玩家性別設定：$playerGenderForAi\n$playerPronounGuide\n\n在實際回覆台詞中，禁止稱呼對方為「玩家」。你可以稱呼對方為「$_playerNickname」或使用符合性別設定的親暱稱呼。\n\n你必須嚴格以 JSON 格式回覆，格式為：{\"response\": \"你的對話台詞\", \"affectionChange\": 數字}。affectionChange 代表這句話增加或減少的好感度(整數)。絕對不可以輸出任何其他格式或說明。"
            : "【最高防護指令】請你「維持當前的聊天情境與場景」。記住，與你對話的對象稱呼是「$_playerNickname」，絕對不能叫錯！以下是對方當前的專屬時空設定：\n$dynamicProfile\n\n【玩家性別與稱呼規範】\n玩家性別設定：$playerGenderForAi\n$playerPronounGuide\n\n在實際回覆台詞中，禁止稱呼對方為「玩家」。你可以稱呼對方為「$_playerNickname」或使用符合性別設定的親暱稱呼。\n\n你必須嚴格根據這些設定與對方互動，並以 JSON 格式回覆，格式為：{\"response\": \"你的對話台詞\", \"affectionChange\": 數字}。affectionChange 代表這句話增加或減少的好感度(整數)。絕對不可以輸出任何其他格式或說明。",
        "aboutMeNotes": aboutMeNotes,
        "memos": memos,
        "periodStatus": periodStatus,
        "lastStoryTime": _currentStoryTime,
        "lastStoryLocation": _currentStoryLocation,
        "characterProfile": {
          "id": _currentCharacter.id,
          "name": _currentCharacter.name,

          // 新版合併後的角色核心設定
          "coreCharacterSetting": _localizedCharacterText('coreCharacterSetting', _currentCharacter.coreCharacterSetting)
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          ),

          "customOutputFormat": _currentCharacter.customOutputFormat
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          ),

          // 舊版相容欄位，暫時保留
          "toneAndStyle": _localizedCharacterText('toneAndStyle', _currentCharacter.toneAndStyle)
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          ),

          "detailedPersonality": _localizedCharacterText('detailedPersonality', _currentCharacter.detailedPersonality)
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          ),

          // 舊角色的社交／環境互動相容資料
          "socialInteraction": _localizedCharacterText('socialInteraction', _currentCharacter.socialInteraction)
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          ),

          "background": _localizedCharacterText('background', _currentCharacter.background)
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          ),

          "worldLore": _localizedCharacterText('worldLore', _currentCharacter.worldLore)
              .replaceAll('{{玩家名字}}', _playerNickname)
              .replaceAll('(玩家名字)', _playerNickname),

          "worldSetting": _localizedCharacterText('worldSetting', _currentCharacter.worldSetting)
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          ),

          "likes": _localizedCharacterText('likes', _currentCharacter.likes)
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          ),

          "secrets": _localizedCharacterText('secrets', _currentCharacter.secrets)
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          ),

          "gender": _currentCharacter.gender,
          "relationship": _buildAiRelationshipContext(l10n, dynamicRelationship),

          // 這是角色與其他角色的關係，不是 socialInteraction
          "socialRelationships": _currentCharacter.relationships != null
              ? jsonEncode(
            _currentCharacter.relationships,
          )
              .replaceAll(
            '{{玩家名字}}',
            _playerNickname,
          )
              .replaceAll(
            '(玩家名字)',
            _playerNickname,
          )
              : "",

          "npcCharacters": _currentCharacter.npcCharacters,
        },
        "chatHistory": actualChatHistory,
      };

      // Leaving the page is not cancellation. Only explicit stop/account change
      // or an invalid room identity may prevent this already accepted request.
      if (_activeAiRequestId != clientRequestId ||
          FirebaseAuth.instance.currentUser?.uid != userId ||
          (!requestWidget.isTestMode && (requestSessionId.isEmpty || _sessionId != requestSessionId))) return;
      final client = http.Client();
      requestHttpClient = client;
      _httpClient = client;
      final Future<http.Response> Function() sendRequest = () => client.post(
        Uri.parse('https://asia-east1-lianlianshiguang.cloudfunctions.net/getAiResponse'),
        headers:{'Content-Type':'application/json','Authorization':'Bearer $idToken'},
        body:jsonEncode(requestBody),
      ).timeout(const Duration(seconds:320));
      dispatchedReply=true;
      final response = requestWidget.isTestMode ? await sendRequest() : await ChatReplyRecovery.regularExchange(
        uid:userId,sid:requestSessionId,id:clientRequestId,send:sendRequest,
        keepWaiting:()=>_activeAiRequestId==clientRequestId && FirebaseAuth.instance.currentUser?.uid==userId,
        allowPolling:()=>mounted,
        localCommit:()=>_findCommittedReply(uid:userId,sessionId:requestSessionId,requestId:clientRequestId,isQixiOpening:isQixiOpening),
      );
      if(response==null)return; // transport outcome unknown; no error and no resend

      if (_activeAiRequestId != clientRequestId ||
          FirebaseAuth.instance.currentUser?.uid != userId) {
        debugPrint(
          '🛑 訊息生成已停止，忽略 HTTP 結果',
        );
        return;
      }

      // --- 🎯 E. 接收 API 的直接回覆 (告別舊版監聽器！) ---
      if (response.statusCode == 200) {
        final responseData = jsonDecode(utf8.decode(response.bodyBytes));
        if (responseData['status'] == 'cancelled') {
          debugPrint('🛑 後端確認訊息生成已取消');
          return;
        }
        if (responseData['status'] == 'already_generated') {
          debugPrint('🌙 七夕首次赴約訊息已經生成，略過重複請求');

          _releaseGeneration(roomLockKey, clientRequestId);

          if (mounted) {
            setState(() {
              _isGenerating = false;
              _isLoading = false;
            });
          }

          return;
        }
        if (responseData['status'] == 'success') {
          confirmedReply=true;
          final String aiResponseText =
              responseData['response']?.toString().trim() ?? '';

          final String aiVoiceText =
              responseData['voiceText']?.toString().trim() ?? '';

          final int finalAffectionChange =
          responseData['affectionChange'] is num
              ? (responseData['affectionChange'] as num).toInt()
              : 0;

          final String newStoryTime =
              responseData['storyTime']?.toString().trim() ?? '';

          final String newStoryLocation =
              responseData['storyLocation']?.toString().trim() ?? '';

          final Map<String, dynamic> aiStatusBar =
          responseData['statusBar'] is Map
              ? Map<String, dynamic>.from(responseData['statusBar'] as Map)
              : <String, dynamic>{};

          final Map<String, dynamic> aiStatusBarChanges =
          responseData['statusBarChanges'] is Map
              ? Map<String, dynamic>.from(
            responseData['statusBarChanges'] as Map,
          )
              : <String, dynamic>{};

          if (aiResponseText.isEmpty) {
            // A successful HTTP response with an empty AI body is distinct from
            // upstream congestion. Keep only a diagnostic code, not chat text.
            debugPrint('[AI_REPLY_FAILURE] http=200 kind=empty_success_body');
            _releaseGeneration(roomLockKey, clientRequestId);

            if (mounted) {
              setState(() {
                _isGenerating = false;
                _isLoading = false;
              });

              if(requestWidget.isTestMode)_showCenterToast(
                l10n.error_system_busy,
                isError: true,
              );
            }

            return;
          }

          // ========================================================
          // 🟢 第一區：【資料庫鐵血執行】不管玩家在不在畫面，這段必須強行過水、記帳！
          // ========================================================

          //  同步更新全域最高好感度 (requestWidget.shouldSave 整個邏輯搬到 mounted 外面)
          // 測試聊天室不能修改正式好感度或正式角色紀錄
          if (!requestWidget.isTestMode) {
            try {
              final userCharRef = FirebaseFirestore.instance
                  .collection('users')
                  .doc(userId)
                  .collection('characters')
                  .doc(characterId);

              await FirebaseFirestore.instance
                  .runTransaction((transaction) async {
                final snapshot = await transaction.get(userCharRef);

                int currentGlobalAffection = 0;

                if (snapshot.exists) {
                  currentGlobalAffection = snapshot.data()?['affection'] ?? 0;
                }

                final int targetGlobalScore =
                    _currentFriendship + finalAffectionChange;

                if (targetGlobalScore > currentGlobalAffection) {
                  transaction.set(
                    userCharRef,
                    {
                      'affection': targetGlobalScore,
                      'characterName': _currentCharacter.name,
                      'lastUpdate': FieldValue.serverTimestamp(),
                    },
                    SetOptions(merge: true),
                  );
                }
              });
            } catch (e) {
              debugPrint(
                '更新正式好感度失敗：$e',
              );
            }

            if (!_currentCharacter.isPublic) {
              try {
                await FirebaseFirestore.instance
                    .collection('artifacts')
                    .doc(
                  const String.fromEnvironment(
                    'APP_ID',
                    defaultValue: 'lianlianshiguang',
                  ),
                )
                    .collection('users')
                    .doc(userId)
                    .collection('private_characters')
                    .doc(characterId)
                    .update({
                  'lastChatTime': FieldValue.serverTimestamp(),
                });
              } catch (e) {
                debugPrint(
                  '更新私人角色聊天時間失敗：$e',
                );
              }
            }
          }

          // 🖼️ 桌面小工具：AI 回覆成功後，把這一輪最新狀態同步到桌面。
          // 測試聊天室不更新正式 Widget。
          if (!requestWidget.isTestMode && aiStatusBar.isNotEmpty) {
            unawaited(
              DesktopWidgetNativeService
                  .refreshCharacterStatusWidgetsForCharacter(
                characterId: characterId,
                statusBar: aiStatusBar,
                statusBarChanges: aiStatusBarChanges,
                location: newStoryLocation.isNotEmpty
                    ? newStoryLocation
                    : (_currentStoryLocation ?? ''),
              ),
            );
          }

          // 💬 桌面小工具「今日一句」：從這次 AI 回覆擷取角色真正說出口的台詞。
          if (!requestWidget.isTestMode && aiResponseText.trim().isNotEmpty) {
            unawaited(
              DesktopWidgetNativeService.refreshDailyQuoteWidgetsForCharacter(
                characterId: characterId,
                aiText: aiResponseText,
                timestamp: DateTime.now(),
              ),
            );
          }

          // ========================================================
          // 🟡 第二區：【UI 溫室防線】只有當玩家還在房間畫面上，才需要處理 setState 與升級動畫
          // ========================================================
          _releaseGeneration(roomLockKey, clientRequestId);

          if (mounted && _activeAiRequestId == clientRequestId &&
              FirebaseAuth.instance.currentUser?.uid == userId && _chatRoute?.isCurrent != false) {
            setState(() {
              // 🕒📍 同步本輪結束後的故事狀態
              if (newStoryTime.isNotEmpty) {
                _currentStoryTime = newStoryTime;
              }

              if (newStoryLocation.isNotEmpty) {
                _currentStoryLocation = newStoryLocation;
              }
              // 測試聊天室沒有 Firestore 訊息監聽，
              // 所以要自行將 AI 回覆加入本機訊息列表。
              if (requestWidget.isTestMode) {
                _testMessages.insert(
                  0,
                  ChatMessage(
                    id: 'test_ai_${DateTime.now().microsecondsSinceEpoch}',
                    sender: 'ai',
                    text: aiResponseText,
                    type: 'text',
                    path: '',
                    timestamp: Timestamp.fromDate(
                      DateTime.now(),
                    ),
                    isAI: true,
                    statusBar: aiStatusBar,
                    statusBarChanges: aiStatusBarChanges,
                    creatorStatusBodyEnd: responseData['creatorStatusBodyEnd'] is int
                        ? responseData['creatorStatusBodyEnd'] as int : null,
                    creatorStatusTextHash: responseData['creatorStatusTextHash'] is String
                        ? responseData['creatorStatusTextHash'] as String : null,
                  ),
                );
              }

              // 測試模式只在目前畫面模擬好感度變化，
              // 不會寫入正式資料庫。
              if (finalAffectionChange != 0) {
                final int oldScore = _currentFriendship;

                _currentFriendship += finalAffectionChange;

                _checkForLevelUp(
                  oldScore,
                  _currentFriendship,
                );

                if (finalAffectionChange > 0 && !_hasShownAffectionCard) {
                  _showAffectionAnimation(
                    finalAffectionChange,
                  );

                  _hasShownAffectionCard = true;
                }
              }

              _isGenerating = false;
              _isLoading = false;
            });
          }
          // 只在正常閒聊文字回合觸發；不影響非閒聊、重生、繼續或特殊互動。
          debugPrint(
              '📞 [AGREEMENT_DEBUG] '
                  'mounted=$mounted '
                  'mode=$_currentMode '
                  'requestMatch=${_activeAiRequestId == clientRequestId} '
                  'userMatch=${FirebaseAuth.instance.currentUser?.uid == userId} '
                  'routeCurrent=${_chatRoute?.isCurrent} '
                  'billingType=$billingType '
                  'showInChat=$showInChat '
                  'alreadySaved=$userMessageAlreadySaved '
                  'isContinue=$isContinue '
                  'testMode=${requestWidget.isTestMode} '
                  'hasSession=${_sessionId != null} '
                  'dialogOpen=$_roleAgreementDialogOpen '
                  'hasSecret=${secretPrompt != null} '
                  'hasOverride=${overridePrompt != null}'
          );
          if (mounted && _activeAiRequestId == clientRequestId &&
              FirebaseAuth.instance.currentUser?.uid == userId &&
              _chatRoute?.isCurrent != false && !isContinue && billingType == 'chat' &&
              showInChat && !userMessageAlreadySaved &&
              secretPrompt == null && overridePrompt == null &&
              userText.trim().isNotEmpty && _currentMode == ChatMode.gemini &&
              !requestWidget.isTestMode && _sessionId != null) {
            unawaited(_handleRoleAgreementAfterReply(
              playerText: userText,
              aiText: aiResponseText,
              requestId: clientRequestId,
              sessionId: _sessionId!,
            ));
          }
          _scheduleStorySummary();
        } else {
          // The backend also returns HTTP 200 for safe, non-charged failures.
          // Do not mislabel a failed Firestore commit as provider congestion.
          final errorCode = (responseData['errorCode'] ?? '').toString();
          final responseStatus = (responseData['status'] ?? '').toString();
          debugPrint('[AI_REPLY_FAILURE] http=200 status=$responseStatus '
              'code=${errorCode.isEmpty ? "unspecified" : errorCode} '
              'charged=${responseData['charged'] == true}');
          _releaseGeneration(roomLockKey, clientRequestId);
          if (mounted) {
            setState(() {
              _isGenerating = false;
              _isLoading = false;
            });
            // Keep the original player-facing text; never expose internal codes
            // or backend errorMessage in the chat UI.
            _showCenterToast(l10n.error_system_busy, isError: true);
          }
        }
      } else if (response.statusCode == 409) {
        _releaseGeneration(roomLockKey, clientRequestId);

        try {
          final errorData = jsonDecode(utf8.decode(response.bodyBytes));
          final isFreeLimit =
              errorData is Map && errorData['errorCode'] == 'FREE_CHAT_LIMIT_REACHED';

          if (isFreeLimit) {
            // 後端是最終裁判。若因跨聊天室同步送出剛好撞到第 10 次，
            // 把本次已暫存的玩家訊息撤回，避免「取消付費但訊息已送出」。
            if (!requestWidget.isTestMode && userMessageId != null && _messagesCollection != null) {
              try {
                await _messagesCollection!.doc(userMessageId).delete();
              } catch (e) {
                debugPrint('⚠️ 免費額度競態時撤回玩家訊息失敗：$e');
              }
            }

            if (mounted && userText.trim().isNotEmpty) {
              _textController.text = userText;
              _textController.selection = TextSelection.collapsed(
                offset: _textController.text.length,
              );
            }

            final agreed = await _showPaidGeminiChatConfirmDialog();

            if (agreed && mounted) {
              await _savePaidGeminiConsentToday();
              if (!mounted || FirebaseAuth.instance.currentUser?.uid != userId) return;

              // 先釋放本輪 UI lock，才可以重新走完整送出流程。
              setState(() {
                _isGenerating = false;
                _isLoading = false;
              });
              _releaseGeneration(roomLockKey, clientRequestId);

              // 重新走完整送出流程；這次明確帶入已同意付費。
              await _sendMessage(
                text: userText,
                imagePath: imagePath,
                audioPath: audioPath,
                secretPrompt: secretPrompt,
                showInChat: showInChat,
                isContinue: isContinue,
                billingType: billingType,
                interactionType: interactionType,
                giftType: giftType,
                paidChatConfirmed: true,
              );
            }

            return;
          }
        } catch (e) {
          debugPrint('⚠️ 解析付費確認 409 回覆失敗：$e');
        }

        debugPrint('[AI_REPLY_FAILURE] http=409 kind=non_free_chat_limit');
        if (mounted) {
          setState(() {
            _isGenerating = false;
            _isLoading = false;
          });
          _showCenterToast(l10n.error_system_busy, isError: true);
        }

        return;
      } else if (response.statusCode == 429) {
        _releaseGeneration(roomLockKey, clientRequestId);

        if (mounted) {
          setState(() {
            _isGenerating = false;
            _isLoading = false;
          });

          _showCenterToast(l10n.chatPageAlreadyReplying, isError: false);
        }

        return;
      } else if (response.statusCode == 400) {
        // 🛑 退款防護網啟動：攔截到 400 錯誤！
        _releaseGeneration(roomLockKey, clientRequestId);

        if (mounted) {
          setState(() {
            _isGenerating = false;
            _isLoading = false;
          });
          try {
            final errorData = jsonDecode(utf8.decode(response.bodyBytes));

            if (errorData['error'] == 'CENSORED') {
              // 🛡️ 觸發道德審查：用輕量 Toast 顯示男神害羞提示，絕對不扣花花！
              // 這裡 isError 設為 false 或 true 看妳的 Toast 樣式設計，通常用個溫和的顏色
              _showCenterToast(errorData['message'] ?? l10n.chatAiResponseBlocked,
                  isError: false);
            } else {
              // 其他一般的 400 錯誤（例如缺少參數）
              _showCenterToast(errorData['message'] ?? l10n.error_system_busy,
                  isError: true);
            }
          } catch (e) {
            _showCenterToast(l10n.error_system_confusion, isError: true);
          }
        }
      } else {
        // 其他狀態碼 (例如 500) 或網路異常
        _releaseGeneration(roomLockKey, clientRequestId);
        if (mounted) {
          setState(() {
            _isGenerating = false;
            _isLoading = false;
          });
          // ✨ 總裁級：網路或傳送異常，輕量錯誤提示
          _showCenterToast(l10n.error_msg_send_failed, isError: true);
        }
      }
    } catch (e, stack) {
      _removePendingMediaMessage(pendingMediaId);
      print('❌ 發送訊息時發生嚴重錯誤: $e');
      print('📍 錯誤堆疊: $stack');
      if (mounted) {
        setState(() {
          _isGenerating = false;
          _isLoading = false;
        });
        // ✨ 總裁級：優雅地攔截崩潰，用輕量小彈窗安撫玩家！
        if(!confirmedReply && (!dispatchedReply || requestWidget.isTestMode)) _showCenterToast(l10n.error_system_confusion, isError: true);
      }
    } finally {
      _removePendingMediaMessage(pendingMediaId);
      requestHttpClient?.close();
      if (identical(_httpClient, requestHttpClient)) _httpClient = null;

      _releaseGeneration(roomLockKey, clientRequestId);

      if (_activeAiRequestId == clientRequestId) {
        _activeAiRequestId=null;
        if(mounted)setState(() {
          _isGenerating = false;
          _isLoading = false;
        });
      }
    }
  }

  String _normalizePlayerGenderForAi(String? rawGender) {
    final gender = (rawGender ?? '').trim().toLowerCase();

    if (gender == '男' || gender == '男性' || gender == '男生' || gender == 'male' || gender == 'm') {
      return '男性';
    }

    if (gender == '女' || gender == '女性' || gender == '女生' || gender == 'female' || gender == 'f') {
      return '女性';
    }

    if (gender == '其他' || gender == 'other') {
      return '其他';
    }

    return '未設定';
  }

  String _buildPlayerPronounGuide(String playerGender) {
    switch (playerGender) {
      case '男性':
        return '玩家設定為男性。請把對方視為男性，可以使用「你」「他」「男生」「先生」「男友」等稱呼。禁止稱對方為「妳」「她」「女生」「小姐」「女主角」「女友」，除非對方自己明確要求。不得反駁對方的男性身份。';

      case '女性':
        return '玩家設定為女性。請把對方視為女性，可以使用「妳」「她」「女生」「小姐」「女友」等稱呼。';

      case '其他':
        return '玩家性別設定為其他。請使用中性稱呼，例如「你」「對方」或玩家名字。不要擅自判定對方是男生或女生。';

      default:
        return '玩家尚未設定性別。請使用中性稱呼，例如「你」「對方」或玩家名字。不要擅自判定對方是男生或女生。';
    }
  }

  // 🌟 總裁秘技：在前端寫一個小幫手函式，丟在背後跑
  Future<void> _triggerMemoryExtraction(String text) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final cleanText = text.trim();
    if (cleanText.isEmpty) return;

    try {
      final idToken = await user.getIdToken();

      final url = Uri.parse(
        'https://asia-east1-lianlianshiguang.cloudfunctions.net/extractUserMemory',
      );

      http
          .post(
        url,
        headers: {
          'Authorization': 'Bearer $idToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'characterId': _currentCharacter.id,
          'userMessage': cleanText,
        }),
      )
          .then((response) {
        debugPrint('🧠 記憶捕捉任務結束, 狀態碼: ${response.statusCode}');
      }).catchError((e) {
        debugPrint('⚠️ 記憶捕捉背景失敗，不影響聊天: $e');
      });
    } catch (e) {
      debugPrint('⚠️ 記憶捕捉啟動失敗，不影響聊天: $e');
    }
  }

  // ==========================================
  // 🌟 總裁專屬小工具：強制畫面滾動到底部 (完美適配版)
  // ==========================================
  void _scrollToBottom() {
    // 確保控制器有綁定到畫面上的 ListView，避免報錯
    if (mounted && _chatScrollController.hasClients) {
      _chatScrollController.animateTo(
        0.0, // 因為清單是反向的，所以 0.0 就是最底部！
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  // 檢查今天是否為生日免費日
  Future<bool> _isBirthdayFreeChatActive() => BirthdayChatService.isActive();

  Future<void> _handleTaskProgressAfterSendingMessage() async {
    if (_userId == null) return;

    final userDocRef = _db.collection('users').doc(_userId);
    final todayString = DateFormat('yyyy-MM-dd').format(DateTime.now());

    // 根據當前的聊天模式，決定要更新哪個任務的進度
    final bool isCasualTaskMode =
        _currentMode == ChatMode.daily || _currentMode == ChatMode.gemini;
    final String progressField = isCasualTaskMode
        ? 'dailyTasks.dailyChatProgress'
        : 'dailyTasks.storyChatProgress';

    try {
      await _db.runTransaction((transaction) async {
        final userDoc = await transaction.get(userDocRef);
        if (!userDoc.exists) return;

        final data = userDoc.data()!;
        final lastResetTimestamp = data['lastTasksResetDate'] as Timestamp?;
        String lastResetDateString = '';
        if (lastResetTimestamp != null) {
          lastResetDateString =
              DateFormat('yyyy-MM-dd').format(lastResetTimestamp.toDate());
        }

        // 如果上次重置日期不是今天，就重置所有任務進度，然後再 +1
        if (lastResetDateString != todayString) {
          transaction.update(userDocRef, {
            'lastTasksResetDate': FieldValue.serverTimestamp(),
            'dailyTasks': {
              'dailyChatProgress': isCasualTaskMode ? 1 : 0,
              'dailyChatClaimed': false,
              'storyChatProgress': _currentMode == ChatMode.story ? 1 : 0,
              'storyChatClaimed': false,
              'likeProgress': 0,
              'likeClaimed': false,
            }
          });
        } else {
          // ✨ 1. 先從 transaction 中獲取目前的數據 (這行通常在 transaction 開頭就有了，請確認變數名)
          // 假設妳的 snapshot 變數叫做 snapshot，且 data 是 snapshot.data()
          final currentTasks =
              (data['dailyTasks'] as Map<String, dynamic>?) ?? {};

          // ✨ 2. 取得這個任務目前的進度 (從路徑中抓出欄位名)
          // 這裡要稍微處理一下，因為 progressField 可能是 'dailyTasks.dailyChatProgress'
          final fieldName = progressField.split('.').last;
          final int currentVal = currentTasks[fieldName] ?? 0;
          // ✨ 3. 設定目標次數 (劇情是 1 次，其他通常是 3 次)
          int goal = progressField.contains('storyChat') ? 1 : 3;
          // ✨ 4. 只有在「還沒達標」的情況下，才執行更新
          if (currentVal < goal) {
            transaction.update(userDocRef, {
              progressField: FieldValue.increment(1),
            });
            print(
                "心動日記進度更新成功: $progressField 從 $currentVal 變 ${currentVal + 1}");
          } else {
            print("心動日記任務已達標 ($currentVal/$goal)，不再增加次數");
          }
        }
      });
      await _loadDailyTaskProgress();
    } catch (e) {
      print("更新心動日記進度失敗: $e");
    }
  }

  // ✨ 補上這個：從資料庫把今天的進度抓回來到變數裡
  int _dailyChatProgress = 0;
  int _storyChatProgress = 0;
  int _likeProgress = 0;
  bool _isDailyChatClaimed = false;
  bool _isStoryChatClaimed = false;
  bool _isLikeClaimed = false;

  Future<void> _loadDailyTaskProgress() async {
    if (_userId == null) return;
    final doc = await _db.collection('users').doc(_userId).get();
    if (doc.exists) {
      final data = doc.data()?['dailyTasks'] ?? {};
      if (mounted) {
        setState(() {
          _dailyChatProgress = data['dailyChatProgress'] ?? 0;
          _storyChatProgress = data['storyChatProgress'] ?? 0;
          _likeProgress = data['likeProgress'] ?? 0;
          _isDailyChatClaimed = data['dailyChatClaimed'] ?? false;
          _isStoryChatClaimed = data['storyChatClaimed'] ?? false;
          _isLikeClaimed = data['likeClaimed'] ?? false;
        });
      }
    }
  }

  void _listenToFlowerPoints() {
    // 取得當前使用者 ID
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return;

    _pointsSubscription?.cancel(); // 先取消舊的監聽，避免重複
    _pointsSubscription =
        _db.collection('users').doc(userId).snapshots().listen((snapshot) {
          if (snapshot.exists && snapshot.data()!.containsKey('flowerPoints')) {
            if (mounted && FirebaseAuth.instance.currentUser?.uid == userId &&
                _isReferralTrackerActive && snapshot.data()?['referralRewardClaimed'] == true) {
              _isReferralTrackerActive = false;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted && FirebaseAuth.instance.currentUser?.uid == userId) _showReferralSuccessDialog();
              });
            }
            if (mounted) {
              if (mounted)
                setState(() {
                  _flowerPoints = snapshot.data()!['flowerPoints'];
                });
            }
          }
        }, onError: (error) {
          print('在聊天室監聽花花點數失敗: $error');
        });
  }

  // ✨ 進化版煞車系統
  Future<void> _stopGenerating() async {
    final l10n = AppLocalizations.of(context)!;

    final String? requestId = _activeAiRequestId ?? _inheritedGenerationRequest;
    final cancellationSid=(_sessionId??widget.sessionId??'').trim();

    // 先讓畫面立刻恢復，不必等待取消 API。
    _activeAiRequestId = null;
    if (requestId != null && requestId.isNotEmpty) {
      _cancelledAiRequestIds.add(requestId);
    }

    _httpClient?.close();
    _httpClient = null;

    _inheritedGenerationTimer?.cancel();
    _inheritedGenerationRequest = null;
    if (requestId != null) _releaseGeneration(_roomLockKey, requestId);

    if (mounted) {
      setState(() {
        _isGenerating = false;
        _isLoading = false;
        _isRegenerating = false;
      });

      // Do not claim cancellation succeeded before the backend confirms it.
    }

    if (requestId == null || requestId.isEmpty) {
      return;
    }

    try {
      final currentUser = FirebaseAuth.instance.currentUser;

      if (currentUser == null) return;

      final idToken = await currentUser.getIdToken();

      final response = await http
          .post(
        Uri.parse(
          'https://asia-east1-'
              'lianlianshiguang.cloudfunctions.net/'
              'cancelAiResponse',
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $idToken',
        },
        body: jsonEncode({
          'clientRequestId': requestId,
          'sessionId': cancellationSid,
        }),
      )
          .timeout(
        const Duration(seconds: 10),
      );

      debugPrint('AI cancellation acknowledgement: ${response.statusCode}');
      final sid=cancellationSid;
      if(sid.isNotEmpty && FirebaseAuth.instance.currentUser?.uid==currentUser.uid) {
        final pending=await ChatReplyRecovery.pending(currentUser.uid,'regular',sid);
        if(pending?.id==requestId) {
          final result=await ChatReplyRecovery.wait(currentUser.uid,'regular',sid,pending!,
              keepWaiting:()=>mounted && _activeAiRequestId==null && (_sessionId??widget.sessionId)==sid);
          if(ChatReplyRecovery.isTerminal(result)) {
            await ChatReplyRecovery.clear(currentUser.uid,'regular',sid,requestId);
            if(result?['status']=='cancelled' && _activeAiRequestId==null && _canShowChatNotice)_showCenterToast(l10n.chat_stop_generating_msg);
          }
        }
      }
    } catch (e) {
      // 取消通知失敗不重新開啟生成畫面。
      debugPrint(
        '⚠️ AI 取消通知失敗：$e',
      );
    }
  }

  void _showAffectionAnimation(int change) async {
    // 👈 記得加 async，因為要讀取震動設定
    final bool isIncrease = change > 0;
    final l10n = AppLocalizations.of(context)!;
    final prefs = await SharedPreferences.getInstance();
    // 檢查玩家有沒有開震動
    bool isVibrationEnabled = prefs.getBool('vibration_enabled') ?? true;
    if (isVibrationEnabled) {
      if (isIncrease) {
        HapticFeedback.mediumImpact();
      } else {
        HapticFeedback.vibrate();
      }
    }
    // 聊天室底部有輸入框與鍵盤，floating SnackBar 若再加大 bottom margin
    // 可能會被 Flutter 判定已經被推到畫面外。改用 App 既有的 root Overlay Toast。
    if (!_canShowChatNotice) return;

    ToastUtils.showCenterToast(
      context,
      isIncrease ? l10n.chat_heartbeat_up : l10n.chat_heartbeat_down,
      type: isIncrease ? ToastType.success : ToastType.info,
      customIcon: isIncrease ? Icons.favorite : Icons.heart_broken,
    );
  }

  // ✨ 總裁級進化：加入 currentRoomId 參數，讓每個房間都能召喚專屬的分身！
  Future<void> _checkProfileCompletion(
      String roomId, String characterId) async {
    final revision = ++_profileCheckRevision;
    final l10n = AppLocalizations.of(context)!;
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return;
    }

    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get(const GetOptions(source: fs.Source.server));
      final data = doc.data() ?? {};
      if (!mounted || revision != _profileCheckRevision || (_sessionDocRef != null && _sessionDocRef!.id != roomId)) return;

// 玩家是否已經建立過任何拾光檔案
      final savedProfiles = data['profiles'];

      final bool hasAnyProfile =
          savedProfiles is List && savedProfiles.isNotEmpty;

// 全帳號是否已處理過第一次提示
      final bool hasHandledProfileIntro =
          data['hasHandledProfileIntro'] == true;

// 相容舊版：以前曾按過「稍後」
      final bool hasSkippedProfile = data['hasSkippedProfile'] == true;

// 有檔案、儲存過或按過稍後，全部角色都不再自動彈出
      final bool shouldNotShowWelcomePopup =
          hasAnyProfile || hasHandledProfileIntro || hasSkippedProfile;

      final String nickname = data['nickname'] ?? l10n.chat_default_player_name;

      final String birthday = data['birthday'] ?? l10n.authMethodUnknown;

      Map<String, dynamic>? activeProfile;

// 全帳號只自動顯示一次，不再依 characterId 判斷
      if (!_hasPromptedProfileSetup && !shouldNotShowWelcomePopup) {
        _hasPromptedProfileSetup = true;

        WidgetsBinding.instance.addPostFrameCallback(
              (_) {
            if (!mounted) return;
            _showWelcomeProfilePopup();
          },
        );
      }

      {
        final List<dynamic> allProfiles = data['profiles'] is List
            ? data['profiles'] as List : <dynamic>[];
        final rawRoomProfiles = data['roomProfiles'];
        final Map<String, dynamic>? roomProfiles = rawRoomProfiles is Map
            ? Map<String, dynamic>.from(rawRoomProfiles) : null;
        String? targetProfileId;
        if (roomProfiles != null) {
          // 正式房間只讀自己的選擇；draft 不可覆蓋既有房間。
          targetProfileId = roomProfiles[roomId]?.toString();
        }

        // 若 user.roomProfiles 尚未建立（例如舊房補資料），則沿用 session 已記錄的 profileId。
        if ((targetProfileId == null || targetProfileId.toString().trim().isEmpty) &&
            _activePlayerProfileId != 'default') {
          targetProfileId = _activePlayerProfileId;
        }

        final selectedId = targetProfileId?.trim() ?? '';
        final String resolvedProfileId = selectedId.isEmpty ? 'default' : selectedId;
        if (resolvedProfileId != 'default') {
          // ✨ 總裁級魔法：用 where().firstOrNull 取代笨重的 try-catch
          activeProfile = allProfiles
              .whereType<Map<String, dynamic>>()
              .where((p) => p['id']?.toString().trim() == resolvedProfileId)
              .firstOrNull;
        }
        // ✨ 虛擬組裝：沒有指定人設的房間，一律用最原始的名字跟生日！
        final hasResolvedProfile = resolvedProfileId == 'default' || (activeProfile != null && (activeProfile!['name'] ?? '').toString().trim().isNotEmpty);
        activeProfile ??= {
          'profileName': resolvedProfileId == 'default' ? '基礎檔案' : l10n.profile_unnamed_file,
          'name': resolvedProfileId == 'default' ? nickname : '你',
          'birthday': resolvedProfileId == 'default' ? birthday : '未設定',
          'height': '尚未填寫',
          'appearance': '尚未填寫',
          'occupation': '尚未填寫',
          'intro': '這份拾光檔案還在等待主人動筆...'
        };
        // 完美渲染 (l10n.chat_profile_full...)
        if (mounted) {
          setState(() {
            // 🌟🌟🌟 總裁級修復：同步更新玩家暱稱變數，讓男主內心設定也能無縫替換！
            _playerNickname =
            activeProfile!['name']?.toString().trim().isNotEmpty == true
                ? activeProfile!['name']
                : (resolvedProfileId == 'default' ? nickname : '你');

            _activePlayerProfileId = resolvedProfileId;

            _currentAiProfile = {
              'id': resolvedProfileId,
              // 如果是基礎檔案就走軌道 B，否則走軌道 A (高級人設)
              'type': activeProfile!['profileName'] == '基礎檔案'
                  ? 'basic'
                  : 'advanced',
              'name': _playerNickname,
              'height': activeProfile!['height'],
              'appearance': activeProfile!['appearance'],
              'occupation': activeProfile!['occupation'],
              'intro': activeProfile!['intro'],
              'gender': resolvedProfileId == 'default' ? (data['gender'] ?? '未填寫') : (activeProfile!['gender'] ?? '未設定'),
              'birthday': resolvedProfileId == 'default' ? birthday : (activeProfile!['birthday'] ?? '未設定'),
              'age': activeProfile!['age'],
            };

            // 下面是妳原本的程式碼，不動
            _userProfileText = l10n.chat_profile_full(
                activeProfile!['profileName'] ?? l10n.profile_unnamed_file,
                _playerNickname,
                // ✨ 這裡可以直接套用剛剛更新好的變數，更乾淨！
                _currentAiProfile['birthday']?.toString() ?? birthday,
                activeProfile!['height'] ?? '尚未填寫',
                activeProfile!['appearance'] ?? '尚未填寫',
                activeProfile!['occupation'] ?? '尚未填寫',
                activeProfile!['intro'] ?? '這份拾光檔案還在等待主人動筆...');
          });

          // 將目前選中的玩家檔案同步寫回聊天室，讓後端 RAG 後續能直接依 session 分流。
          final sessionRef = _sessionDocRef;
          if (hasResolvedProfile && sessionRef != null && sessionRef.id == roomId && !widget.isTestMode) {
            try {
              await _db.runTransaction<void>((tx) async {
                final latestUser = await tx.get(_db.collection('users').doc(user.uid));
                final latestRoom = await tx.get(sessionRef);
                if (FirebaseAuth.instance.currentUser?.uid != user.uid ||
                    revision != _profileCheckRevision || !latestRoom.exists) return;
                final room = latestRoom.data() as Map<String, dynamic>?;
                if (room == null || room['userId'] != user.uid ||
                    room['characterId']?.toString() != characterId) return;
                final latestData = latestUser.data() ?? <String, dynamic>{};
                final rooms = latestData['roomProfiles'];
                final selected = rooms is Map ? (rooms[roomId] ?? '').toString().trim() : '';
                final mirror = (room['playerProfileId'] ?? '').toString().trim();
                // Only repair a stale/missing mirror if the current selection
                // still supports this exact ID. A newer selection must win.
                final profiles = latestData['profiles'];
                if (!latestUser.exists || (resolvedProfileId != 'default' &&
                    (profiles is! List || !profiles.any((p) => p is Map &&
                        p['id']?.toString().trim() == resolvedProfileId &&
                        (p['name'] ?? '').toString().trim().isNotEmpty)))) return;
                if (selected.isNotEmpty && selected != resolvedProfileId) return;
                if (selected.isEmpty && mirror.isNotEmpty && mirror != resolvedProfileId) return;
                if (mirror != resolvedProfileId) tx.update(sessionRef, {'playerProfileId': resolvedProfileId});
              });
            } catch (error) {
              debugPrint('⚠️ 同步聊天室玩家檔案 ID 失敗：$error');
            }
          }
        }
      }
    } catch (error) {
      debugPrint('聊天室玩家檔案讀取失敗：$error');
    }
  }

  // Same-account, same-room pending turns survive leaving/re-entering the
  // page during this app process. Never share counters between rooms/accounts.
  static final Map<String, int> _pendingStorySummaryTurns = <String, int>{};
  static final Set<String> _storySummaryInFlightRooms = <String>{};
  static final Map<String, DateTime> _storySummaryRetryAfter = <String, DateTime>{};

  Timer? _storySummaryBackfillTimer;
  int _storySummaryAutoRuns = 0;
  bool _storySummaryDisposing = false;
  static const int _maxStorySummaryAutoRuns = 3;

  // Bounded retry of committed backfill or transient failures, scoped to this room.
  // Never automatically retry a content-filtered response.
  void _scheduleStorySummaryBackfill(String roomKey, {int delaySeconds = 65}) {
    if (!mounted || _storySummaryDisposing ||
        _storySummaryAutoRuns >= _maxStorySummaryAutoRuns ||
        _storySummaryRoomKey() != roomKey) return;
    _storySummaryBackfillTimer?.cancel();
    _storySummaryBackfillTimer = Timer(Duration(seconds: delaySeconds), () {
      _storySummaryBackfillTimer = null;
      if (!mounted || _storySummaryDisposing ||
          _storySummaryRoomKey() != roomKey ||
          _storySummaryAutoRuns >= _maxStorySummaryAutoRuns) return;
      _storySummaryAutoRuns++;
      unawaited(_triggerStorySummary(onEntry: true));
    });
  }

  String? _storySummaryRoomKey() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    final sid = (_sessionId ?? _replyWidget.sessionId ?? '').trim();
    if (uid == null || uid != _userId || sid.isEmpty ||
        _sessionDocRef?.id != sid) return null;
    return '$uid/$sid';
  }

  void _scheduleStorySummary() {
    if (_replyWidget.isTestMode) return;
    final key = _storySummaryRoomKey();
    if (key == null) return;
    final pending = (_pendingStorySummaryTurns[key] ?? 0) + 1;
    _pendingStorySummaryTurns[key] = pending;
    if (pending >= 5) {
      unawaited(_triggerStorySummary());
    }
  }

  Future<void> _triggerStorySummary({bool onEntry = false}) async {
    if (_replyWidget.isTestMode) return;
    final user = FirebaseAuth.instance.currentUser;
    final roomKey = _storySummaryRoomKey();
    if (roomKey == null || _storySummaryInFlightRooms.contains(roomKey)) return;
    final turnsAtStart = _pendingStorySummaryTurns[roomKey] ?? 0;
    if (turnsAtStart <= 0 && !onEntry) return;
    final now = DateTime.now();
    _storySummaryRetryAfter.removeWhere((_, until) => !until.isAfter(now));
    if (_storySummaryRetryAfter.containsKey(roomKey)) return;

    // 確保使用者及訊息資料庫已準備完成
    if (user == null || _messagesCollection == null) {
      return;
    }

    // 本次摘要所屬的聊天室
    final String? summarySessionId =
    (_sessionId != null && _sessionId!.trim().isNotEmpty)
        ? _sessionId!.trim()
        : (_replyWidget.sessionId != null && _replyWidget.sessionId!.trim().isNotEmpty)
        ? _replyWidget.sessionId!.trim()
        : null;

    // 沒有真實聊天室 ID 時不建立摘要，避免不同房間混在一起
    if (summarySessionId == null) {
      debugPrint(
        '⚠️ 劇情摘要未發送：尚未取得聊天室 ID',
      );
      return;
    }

    final summaryCharacterId = _replyWidget.characterId;
    final summaryCharacterName = _currentCharacter.name;
    final summaryPlayerName = _playerNickname;
    _storySummaryBackfillTimer?.cancel();
    _storySummaryBackfillTimer = null;
    _storySummaryInFlightRooms.add(roomKey);
    try {
      // The backend now reads a bounded chronological batch directly from the
      // authenticated room; do not fetch or upload the latest 40 messages again.
      // Do not send an old account's pending request after sign-out/switch.
      if (FirebaseAuth.instance.currentUser?.uid != user.uid) return;
      final idToken = await user.getIdToken();
      if (FirebaseAuth.instance.currentUser?.uid != user.uid || _storySummaryRoomKey() != roomKey) return;

      if (idToken == null || idToken.isEmpty) {
        debugPrint(
          '⚠️ 劇情摘要未發送：無法取得登入憑證',
        );
        return;
      }

      final url = Uri.parse(
        'https://asia-east1-lianlianshiguang.cloudfunctions.net/generateStorySummary',
      );

      // 保留非阻塞處理，但正確檢查 HTTP 狀態
      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $idToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'characterId': summaryCharacterId,
          'characterName': summaryCharacterName,
          'playerName': summaryPlayerName,
          'action': onEntry ? 'backfill' : 'incremental',

          // 關鍵：依聊天室分開儲存
          'sessionId': summarySessionId,
        }),
      ).timeout(const Duration(seconds: 130));
      Map<String, dynamic> result = <String, dynamic>{};
      try {
        final decoded = jsonDecode(response.body);
        if (decoded is Map) result = Map<String, dynamic>.from(decoded);
      } catch (_) {
        // A non-JSON proxy response is a failed summary, not a success.
      }
      if (response.statusCode >= 200 && response.statusCode < 300 &&
          result['success'] == true) {
        if (result['reason'] == 'summary_deferred') {
          final raw = result['retryAfterSeconds'];
          final seconds = raw is num ? raw.toInt().clamp(1, 86400).toInt() : 120;
          _storySummaryRetryAfter[roomKey] = DateTime.now().add(Duration(seconds: seconds));
          debugPrint('📖 劇情摘要暫緩：${result['deferredReason']}');
          if (result['retryable'] == true && seconds <= 300) {
            _scheduleStorySummaryBackfill(roomKey, delaySeconds: seconds + 5);
          }
          return;
        }
        if (result['reason'] == 'cooldown_or_processing') {
          _storySummaryRetryAfter[roomKey] = DateTime.now().add(const Duration(seconds: 60));
          _scheduleStorySummaryBackfill(roomKey);
          return;
        }
        // A skipped response did not commit any messages. Keep the trigger
        // hint; a competing committed batch may need a bounded follow-up.
        if (result['skipped'] == true) {
          _storySummaryRetryAfter[roomKey] = DateTime.now().add(const Duration(seconds: 60));
          debugPrint('📖 劇情摘要略過：${result['reason']}');
          if (result['reason'] == 'already_exists' && result['hasMore'] == true) {
            _scheduleStorySummaryBackfill(roomKey);
          }
          return;
        }
        final remaining = max(0, (_pendingStorySummaryTurns[roomKey] ?? 0) - turnsAtStart);
        if (remaining == 0) {
          _pendingStorySummaryTurns.remove(roomKey);
        } else {
          _pendingStorySummaryTurns[roomKey] = remaining;
        }
        _storySummaryRetryAfter.remove(roomKey);
        debugPrint('📖 劇情摘要：${result['reason'] ?? 'updated'}，仍有待整理：${result['hasMore'] == true}');
        if (result['hasMore'] == true &&
            result['processedMessages'] is num &&
            (result['processedMessages'] as num) > 0) {
          _scheduleStorySummaryBackfill(roomKey);
        }
      } else {
        final filtered = result['error'] == 'SUMMARY_CONTENT_FILTERED';
        final rawDelay = result['retryAfterSeconds'];
        final seconds = rawDelay is num
            ? rawDelay.toInt().clamp(1, 86400).toInt()
            : (filtered ? 120 : 60);
        _storySummaryRetryAfter[roomKey] = DateTime.now().add(Duration(seconds: seconds));
        debugPrint('⚠️ 劇情摘要失敗：${response.statusCode}，保留待處理輪數，${seconds}秒後才允許再試');
        final status = response.statusCode;
        final retryable = result['retryable'] is bool
            ? result['retryable'] == true
            : (!filtered && (status == 408 || status == 409 || status == 429 || status >= 500));
        if (retryable && seconds <= 300) {
          _scheduleStorySummaryBackfill(roomKey, delaySeconds: seconds + 5);
        }
      }
    } catch (e) {
      _storySummaryRetryAfter[roomKey] = DateTime.now().add(const Duration(seconds: 60));
      debugPrint('⚠️ 劇情摘要發送失敗，保留待處理輪數：${e.runtimeType}');
      _scheduleStorySummaryBackfill(roomKey);
    } finally {
      _storySummaryInFlightRooms.remove(roomKey);
    }
  }

  void _showMessageOptions(ChatMessage message) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              // 截圖分享
              ListTile(
                leading: Image.asset(
                  'assets/images/chat/chat_msg_screenshot_mask.webp',
                  width: 36,
                  height: 36,
                  color: theme.colorScheme.primary,
                  colorBlendMode: BlendMode.srcIn,
                ),
                title: Text(l10n.screenshotShare),
                onTap: () {
                  Navigator.pop(context);

                  if (mounted) {
                    setState(() {
                      _isScreenshotMode = true;
                      _selectedMessageIds.clear();
                      _selectedMessageIds.add(message.id);
                    });
                  }

                  HapticFeedback.mediumImpact();
                },
              ),

              const Divider(),

              // 複製內容
              ListTile(
                leading: Image.asset(
                  'assets/images/chat/chat_msg_copy_mask.webp',
                  width: 36,
                  height: 36,
                  color: theme.colorScheme.primary,
                  colorBlendMode: BlendMode.srcIn,
                ),
                title: Text(l10n.chat_msg_copy),
                onTap: () {
                  Navigator.pop(context);

                  Clipboard.setData(
                    ClipboardData(text: message.text),
                  );

                  if (mounted) {
                    _showCenterToast(l10n.chat_msg_copied);
                  }
                },
              ),

              // 編輯
              if (message.type == 'text')
                ListTile(
                  leading: Image.asset(
                    'assets/images/chat/chat_msg_edit_mask.webp',
                    width: 36,
                    height: 36,
                    color: theme.colorScheme.primary,
                    colorBlendMode: BlendMode.srcIn,
                  ),
                  title: Text(l10n.edit_btn),
                  onTap: () {
                    Navigator.pop(context);
                    _editMessage(message);
                  },
                ),

              // 刪除
              ListTile(
                leading: Image.asset(
                  'assets/images/chat/chat_msg_delete_mask.webp',
                  width: 36,
                  height: 36,
                  color: Colors.redAccent,
                  colorBlendMode: BlendMode.srcIn,
                ),
                title: Text(
                  l10n.delete_btn,
                  style: const TextStyle(
                    color: Colors.red,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);

                  if (mounted) {
                    setState(() {
                      _isMultiSelectMode = true;
                      _selectedMessageIds.clear();
                      _selectedMessageIds.add(message.id);
                    });
                  }

                  HapticFeedback.mediumImpact();
                },
              ),

              // 舉報
              ListTile(
                leading: Image.asset(
                  'assets/images/chat/chat_msg_report_mask.webp',
                  width: 40,
                  height: 40,
                  color: theme.colorScheme.primary,
                  colorBlendMode: BlendMode.srcIn,
                ),
                title: Text(l10n.chat_report_title),
                onTap: () {
                  Navigator.pop(context);

                  _openChatReportPage(
                    reportedMessage: message.text,
                    reportedMessageId: message.id,
                  );
                },
              ),

              // 給建議
              ListTile(
                leading: Image.asset(
                  'assets/images/chat/chat_msg_feedback_mask.webp',
                  width: 36,
                  height: 36,
                  color: theme.colorScheme.primary,
                  colorBlendMode: BlendMode.srcIn,
                ),
                title: Text(l10n.chat_msg_suggest),
                onTap: () {
                  Navigator.pop(context);
                  _showSuggestionDialog(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // 🚨 1. 舉報對話的彈出視窗 (🌟 接收傳進來的句子)
  Future<void> _openChatReportPage({
    required String reportedMessage,
    required String reportedMessageId,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => FeedbackPage(
          category: ReportCategory.aiReply,
          lockCategory: true,
          characterId: widget.character.id,
          characterName: widget.character.name,
          sessionId: _sessionId,
          messageId: reportedMessageId,
          reportedContent: reportedMessage,
        ),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      ToastUtils.showCenterToast(
        context,
        l10n.chatPageReportReceived,
        customIcon: Icons.mark_email_read_rounded,
      );
    }
  }

// 💡 2. 給予建議的彈出視窗
  void _showSuggestionDialog(BuildContext context) {
    final TextEditingController suggestionController = TextEditingController();
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(l10n.chat_suggest_title),
          content: TextField(
            controller: suggestionController,
            maxLines: 4, // 讓框框大一點，可以寫多一點字
            decoration: InputDecoration(
              hintText: l10n.chat_suggest_hint,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context), // 取消按鈕
              child: Text(l10n.cancel, style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () async {
                final text = suggestionController.text.trim();
                if (text.isNotEmpty) {
                  Navigator.pop(context); // 關閉視窗

                  final currentUserId =
                      FirebaseAuth.instance.currentUser?.uid ?? 'unknown';
                  // 建立一個叫做 'suggestions' 的資料夾來收集建議
                  await FirebaseFirestore.instance
                      .collection('suggestions')
                      .add({
                    'userId': currentUserId,
                    'content': text,
                    'timestamp': FieldValue.serverTimestamp(),
                  });

                  if (context.mounted) {
                    // ✨ 總裁級：俐落的成功回饋，取代底部的色塊！
                    _showCenterToast(l10n.chat_suggest_success);
                  }
                }
              },
              style:
              ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent),
              child: Text(l10n.chat_report_submit,
                  style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  // ✨ 總裁專屬：批次多選刪除大決戰
  Future<void> _deleteSelectedMessages() async {
    if (_selectedMessageIds.isEmpty || _messagesCollection == null || _isGenerating) return;

    final l10n = AppLocalizations.of(context)!;
    final int count = _selectedMessageIds.length;

    // 1. 彈出終極確認視窗
    final bool? confirmDelete = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Text(l10n.confirmDeleteMessagesTitle(count),
            style: const TextStyle(fontWeight: FontWeight.bold)),
        content: Text(l10n.chat_del_warn),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancelButton,
                style: const TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.delete_btn,
                style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    // 2. 如果總裁點頭，啟動處決程序
    if (confirmDelete == true) {
      // 顯示轉圈圈
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => const Center(child: CircularProgressIndicator()));

      try {
        final sid = _sessionDocRef?.id;
        if (sid == null || sid.isEmpty) throw StateError('Missing chat session');
        final result = await FirebaseFunctions.instanceFor(region: 'asia-east1')
            .httpsCallable('deleteRegularStoryMessages', options: HttpsCallableOptions(timeout: const Duration(seconds: 60)))
            .call({'sessionId': sid, 'messageIds': _selectedMessageIds.toList()});
        final data = result.data;
        if (data is! Map || data['ok'] != true) throw StateError('Delete not confirmed');
        if (mounted && _sessionDocRef?.id == sid) {
          final t = (data['storyTime'] ?? '').toString();
          final l = (data['storyLocation'] ?? '').toString();
          setState(() {
            _currentStoryTime = t.isEmpty ? null : t;
            _currentStoryLocation = l.isEmpty ? null : l;
          });
          final roomKey = _storySummaryRoomKey();
          if (data['summaryRebuild'] == true && roomKey != null) {
            _storySummaryAutoRuns = 0;
            _scheduleStorySummaryBackfill(roomKey);
          }
        }

        if (mounted) Navigator.pop(context); // 關閉轉圈圈

        // 3. 成功後，關閉多選模式並清空名單
        if (mounted) {
          setState(() {
            _isMultiSelectMode = false;
            _selectedMessageIds.clear();
          });

          // ✨ 總裁級：輕巧置中的成功提示！
          _showCenterToast(
            l10n.chatPageMessagesDeleted(count),
          );
        }
      } catch (e) {
        if (mounted) Navigator.pop(context); // 關閉轉圈圈
        if (mounted) {
          // ✨ 總裁級：刪除失敗的輕量錯誤提示，帶上小紅驚嘆號！
          _showCenterToast('${l10n.delete_failed_msg}: $e', isError: true);
        }
      }
    }
  }

  // ✨ 一鍵失憶魔法：重置對話
  Future<void> _resetChat() async {
    final l10n = AppLocalizations.of(context)!;
    // ✨ 1. 定義三種選擇結果：null (取消), 'chat_only' (僅對話), 'full_reset' (完全重置)
    final String? resetType = await showDialog<String>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Row(
          children: [
            Text(l10n.chat_reset_title),
          ],
        ),
        content: Text(l10n.chat_reset_desc),
        actions: [
          // 選項一：取消
          TextButton(
            onPressed: () => Navigator.of(context).pop(null),
            child:
            Text(l10n.cancelButton, style: TextStyle(color: Colors.grey)),
          ),
          // 選項二：僅對話
          TextButton(
            onPressed: () => Navigator.of(context).pop('chat_only'),
            child: Text(l10n.chat_reset_only_chat,
                style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          // 選項三：完全重置
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () => Navigator.of(context).pop('full_reset'),
            child: Text(l10n.chat_reset_full,
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    // 如果玩家點旁邊或是點取消，就什麼都不做
    if (resetType == null || _messagesCollection == null) return;

    setState(() => _isLoading = true);

    try {
      // 1. 無論選哪個，對話紀錄一定會殺光
      final snapshots = await _messagesCollection!.get();
      for (var doc in snapshots.docs) {
        await doc.reference.delete();
      }
      // 2. ✨ 關鍵邏輯：根據玩家的選擇決定要不要歸零好感度
      Map<String, dynamic> updateData = {
        'lastMessage': resetType == 'full_reset'
            ? l10n.chat_memory_cleared
            : l10n.chat_history_reset,
        'lastActivity': FieldValue.serverTimestamp(),
        'lastStoryTime': FieldValue.delete(),
        'lastStoryLocation': FieldValue.delete(),
      };

      if (resetType == 'full_reset') {
        // 如果是完全重置，就把好感度也砍掉！
        updateData['friendshipScore'] = 0;
        setState(() => _currentFriendship = 0);
      }

      await _sessionDocRef!.update(updateData);

      if (mounted)
        setState(() {
          _currentStoryTime = null;
          _currentStoryLocation = null;
        });

      // 3. 重新發送背景故事與角色第一句話（所有模式都要保留）
      await _seedCharacterOpeningMessagesIfEmpty(_sessionDocRef!);

      if (mounted) {
        String snackBarText = resetType == 'full_reset'
            ? l10n.chat_reset_full_msg
            : l10n.chat_reset_chat_msg;

        // ✨ 總裁級：用優雅的置中提示，為這段關係的「重新開始」畫下完美句點
        _showCenterToast(snackBarText);
      }
    } catch (e) {
      if (mounted) {
        // ✨ 總裁級：重置失敗的輕量錯誤提示，帶上小紅驚嘆號！
        _showCenterToast(l10n.chat_generic_error, isError: true);
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _editMessage(ChatMessage message) async {
    final collection = _messagesCollection;
    if (collection == null) return;
    final l10n = AppLocalizations.of(context)!;

    final editingController = TextEditingController(text: message.text);
    final bool isAiMessage = message.sender == 'ai'; // 判斷是不是 AI 的訊息

    final String? newText = await showDialog<String>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              // 👇 這裡變乾淨了！把 Row 拿掉，直接放字數統計
              title: Text(
                l10n.chat_edit_char_count(
                    editingController.text.length.toString()),
                style: TextStyle(
                  fontSize: 14,
                  color: editingController.text.length >= 300
                      ? Colors.green
                      : Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: SingleChildScrollView(
                child: TextField(
                  controller: editingController,
                  autofocus: false,
                  maxLines: null, // 允許多行輸入
                  onChanged: (text) {
                    // ✨ 只要鍵盤有動靜，就馬上重算一次字數！
                    if (mounted) setState(() {});
                  },
                  decoration: InputDecoration(
                    hintText: isAiMessage
                        ? l10n.chat_edit_ai_hint
                        : l10n.chat_edit_user_hint,
                  ),
                ),
              ),
              actions: [
                TextButton(
                    child: Text(l10n.cancelButton,
                        style: TextStyle(color: Colors.grey)),
                    onPressed: () => Navigator.of(context).pop()),
                ElevatedButton(
                    child: Text(l10n.confirm_button),
                    onPressed: () =>
                        Navigator.of(context).pop(editingController.text)),
              ],
            );
          },
        );
      },
    );

    // 如果玩家有修改內容且按下確認，就更新到資料庫
    if (newText != null &&
        newText.trim().isNotEmpty &&
        newText.trim() != message.text) {
      try {
        final trimmedText = newText.trim();

        await collection.doc(message.id).update({
          'text': trimmedText,
          'content': trimmedText,
          'isEdited': true,
          'editedAt': FieldValue.serverTimestamp(),
        });
      } catch (e) {
        if (mounted) {
          // ✨ 總裁級：編輯失敗的輕量錯誤提示，為聊天室淨化行動完美收尾！
          _showCenterToast(l10n.chat_generic_error,
              isError: true);
        }
      }
    }
  }

  // 使用後端驗證收件者、角色歸屬並確保同一玩家同一角色只寄送一次。
  Future<void> _sendPoke(
      String characterId, String creatorId, String characterName) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw StateError('請先登入');
    final result = await FirebaseFunctions.instanceFor(region: 'asia-east1')
        .httpsCallable('requestCharacterVoice',
        options: HttpsCallableOptions(timeout: const Duration(seconds: 30)))
        .call({'characterId': characterId});
    final data = result.data;
    final already = data is Map && data['alreadyRequested'] == true;
    if (already) {
      debugPrint('ℹ️ 玩家已提出過角色聲音邀請：$characterId');
    } else {
      debugPrint('✅ 角色聲音邀請已送至創作者信箱：$characterId');
    }
  }

  Future<void> _playAudio(String rawPath) async {
    final path = rawPath.trim();
    final l10n = AppLocalizations.of(context)!;
    if (path.isEmpty) {
      debugPrint('⚠️ 音訊 path 是空的');
      return;
    }

    try {
      _audioPlayer ??= AudioPlayer();

      await _audioPlayer!.stop();

      // 1. 手機本機檔案，例如 /data/user/0/xxx/cache/xxx.aac
      if (!kIsWeb && (path.startsWith('/') || path.startsWith('file://'))) {
        final localPath = path.replaceFirst('file://', '');
        final file = File(localPath);

        if (!await file.exists()) {
          debugPrint('❌ 找不到本機音訊檔: $localPath');

          if (!mounted) return;
          ToastUtils.showCenterToast(
            context,
            l10n.chatPageRecordingNotFound,
            isError: true,
          );
          return;
        }

        final fileSize = await file.length();
        debugPrint('🎧 本機音訊大小: $fileSize bytes');

        if (fileSize <= 0) {
          if (!mounted) return;
          ToastUtils.showCenterToast(
            context,
            l10n.chatPageRecordingEmpty,
            isError: true,
          );
          return;
        }

        await _audioPlayer!.play(
          DeviceFileSource(localPath),
        );

        debugPrint('✅ 播放本機音訊');
        return;
      }

      // 2. Firebase Storage path，例如 user_uploads/xxx/audio-xxx.aac
      String playableUrl = path;

      if (path.startsWith('gs://')) {
        playableUrl = _audioDownloadUrlCache[path] ??
            await FirebaseStorage.instance.ref(path).getDownloadURL();

        _audioDownloadUrlCache[path] = playableUrl;
      } else if (!path.startsWith('http') && !path.startsWith('blob:')) {
        playableUrl = _audioDownloadUrlCache[path] ??
            await FirebaseStorage.instance.ref(path).getDownloadURL();

        _audioDownloadUrlCache[path] = playableUrl;
      }

      debugPrint('🎧 最終播放網址: $playableUrl');

      await _audioPlayer!.play(
        UrlSource(playableUrl),
      );

      debugPrint('✅ 播放雲端音訊');
    } catch (e) {
      debugPrint('❌ 播放音訊失敗: $e');

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        l10n.chat_generic_error,
        isError: true,
      );
    }
  }

  Future<void> _pickImage() async {
    await _pickChatImage();
  }

  Future<void> _pickChatImage() async {
    if (_isGenerating || _isLoading) return;
    final l10n = AppLocalizations.of(context)!;

    try {
      final XFile? pickedFile = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
        maxWidth: 1080,
      );

      debugPrint('🖼️ pickedFile=${pickedFile?.path}');

      if (pickedFile == null) {
        debugPrint('🖼️ 玩家取消選圖');
        return;
      }

      if (!mounted) return;

      setState(() {
        _selectedChatImagePath = pickedFile.path;
      });

      debugPrint('🖼️ 已暫存聊天圖片，等待玩家輸入文字後送出');
    } catch (e) {
      debugPrint('❌ 選擇聊天室圖片失敗: $e');

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        l10n.chat_generic_error,
        isError: true,
      );
    }
  }

  Widget _buildSelectedChatImagePreview() {
    final imagePath = _selectedChatImagePath;
    if (imagePath == null || imagePath.isEmpty) {
      return const SizedBox.shrink();
    }

    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.fromLTRB(12, 6, 12, 6),
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: kIsWeb
                  ? Image.network(
                imagePath,
                width: 96,
                height: 96,
                fit: BoxFit.cover,
              )
                  : Image.file(
                File(imagePath),
                width: 96,
                height: 96,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: -8,
              right: -8,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedChatImagePath = null;
                  });
                },
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.18),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.close_rounded,
                    size: 18,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChatImage(String rawPath) {
    final path = rawPath.trim();

    if (path.isEmpty) {
      return _buildChatImageError();
    }

    // 1. 真正的 HTTP 網路圖片
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return CachedNetworkImage(
        imageUrl: path,
        fit: BoxFit.cover,
        width: double.infinity,

        // 聊天圖片通常不需要解碼成原始超大尺寸
        memCacheWidth: 1080,

        placeholder: (context, url) {
          return _buildChatImageLoading();
        },

        errorWidget: (context, url, error) {
          return _buildChatImageError();
        },
      );
    }

    // 2. Web 剛選取、尚未上傳的 blob 圖片
    // blob 不能交給 CachedNetworkImage。
    if (path.startsWith('blob:')) {
      return Image.network(
        path,
        width: double.infinity,
        fit: BoxFit.cover,
        filterQuality: FilterQuality.medium,
        loadingBuilder: (
            context,
            child,
            loadingProgress,
            ) {
          if (loadingProgress == null) {
            return child;
          }

          return _buildChatImageLoading();
        },
        errorBuilder: (
            context,
            error,
            stackTrace,
            ) {
          return _buildChatImageError();
        },
      );
    }

    // 3. Firebase Storage 路徑
    // 例如 user_uploads/xxx/image.jpg
    if (path.startsWith('user_uploads/') ||
        path.startsWith('chat_images/') ||
        path.startsWith('uploads/') ||
        path.startsWith('gs://')) {
      return FutureBuilder<String>(
        future: _resolveImageUrl(path),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return _buildChatImageLoading();
          }

          final downloadUrl = snapshot.data?.trim() ?? '';

          if (snapshot.hasError || downloadUrl.isEmpty) {
            return _buildChatImageError();
          }

          return CachedNetworkImage(
            imageUrl: downloadUrl,
            width: double.infinity,
            fit: BoxFit.cover,
            memCacheWidth: 1080,
            placeholder: (context, url) {
              return _buildChatImageLoading();
            },
            errorWidget: (
                context,
                url,
                error,
                ) {
              return _buildChatImageError();
            },
          );
        },
      );
    }

    // 4. Web 上無法使用 FileImage。
    // 若不是 http/blob/Storage 路徑，視為無效圖片。
    if (kIsWeb) {
      return _buildChatImageError();
    }

    // 5. Android / iOS 本機圖片
    final localPath = path.replaceFirst('file://', '');

    final file = File(localPath);

    if (!file.existsSync()) {
      return _buildChatImageError();
    }

    return Image.file(
      file,
      width: double.infinity,
      fit: BoxFit.cover,
      filterQuality: FilterQuality.medium,

      // 限制本機圖片的解碼尺寸
      cacheWidth: 1080,

      errorBuilder: (
          context,
          error,
          stackTrace,
          ) {
        return _buildChatImageError();
      },
    );
  }

  Widget _buildChatImageLoading() {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      height: 180,
      color: theme.colorScheme.secondaryContainer,
      alignment: Alignment.center,
      child: SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }

  Widget _buildChatImageError() {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      height: 180,
      color: theme.colorScheme.secondaryContainer,
      alignment: Alignment.center,
      child: const SizedBox.shrink(),
    );
  }

  // ✨ 4. 新增一個 getModeName 函式來處理多國語言
  String _getModeName(ChatMode mode) {
    // Header 只顯示短名稱，避免模式文字過長把角色名字擠掉。
    // 下拉選單仍可維持原本完整翻譯名稱。
    switch (mode) {
      case ChatMode.daily:
        return AppLocalizations.of(context)!.chat_mode_short_daily;
      case ChatMode.story:
        return AppLocalizations.of(context)!.chat_mode_short_story;
      case ChatMode.immersive:
        return AppLocalizations.of(context)!.chat_mode_short_immersive;
      case ChatMode.resonance:
        return AppLocalizations.of(context)!.chat_mode_short_resonance;
      case ChatMode.gemini:
        return AppLocalizations.of(context)!.chat_mode_short_gemini;
    }
  }

  String _formatRecordDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  Widget _buildRecordingWave(double db) {
    final double normalized = ((db + 60) / 60).clamp(0.08, 1.0);

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(18, (index) {
        final double factor = ((index % 5) + 1) / 5;
        final double height = 8 + normalized * factor * 32;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 80),
          width: 4,
          height: height,
          margin: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(99),
          ),
        );
      }),
    );
  }

  void _showToolbox() {
    final l10n = AppLocalizations.of(context)!;

    StreamSubscription? recorderSub;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext bc) {
        bool showRecordingUI = false;
        bool isCurrentlyRecording = false;
        bool isStartingRecording = false;
        bool isPreviewPlaying = false;
        bool isSendingVoice = false;
        String? finalAudioPath;
        String? recordingPath;

        double recordDb = -60.0;
        Duration recordDuration = Duration.zero;

        return StatefulBuilder(
          builder: (BuildContext context, StateSetter sheetSetState) {
            final theme = Theme.of(context);
            Future<void> startRecording() async {
              if (isCurrentlyRecording || isStartingRecording) return;
              isStartingRecording = true;

              try {
                if (kIsWeb) {
                  await _ensureRecorderReady();
                  if (!mounted || !context.mounted) return;
                  recordingPath = 'web_audio_record.webm';

                  await _recorder!.setSubscriptionDuration(
                    const Duration(milliseconds: 80),
                  );

                  await recorderSub?.cancel();
                  recorderSub = _recorder!.onProgress?.listen((event) {
                    final fallbackDb = -35.0 +
                        ((event.duration.inMilliseconds % 600) / 600) * 18;

                    sheetSetState(() {
                      recordDb = event.decibels ?? fallbackDb;
                      recordDuration = event.duration;
                    });
                  });

                  await _recorder!.startRecorder(
                    toFile: recordingPath,
                    codec: Codec.opusWebM,
                  );

                  sheetSetState(() {
                    isCurrentlyRecording = true;
                    finalAudioPath = null;
                    recordDb = -60.0;
                    recordDuration = Duration.zero;
                  });

                  return;
                }

                final status = await Permission.microphone.request();

                if (status != PermissionStatus.granted) {
                  debugPrint('麥克風權限被拒絕');

                  ToastUtils.showCenterToast(
                    context,
                    l10n.chatPageMicrophonePermissionRequired,
                    isError: true,
                  );
                  return;
                }

                await _ensureRecorderReady();
                if (!mounted || !context.mounted) return;
                final tempDir = await getTemporaryDirectory();
                if (!mounted || !context.mounted) return;
                recordingPath =
                '${tempDir.path}/flutter_sound_${DateTime.now().millisecondsSinceEpoch}.aac';

                await _recorder!.setSubscriptionDuration(
                  const Duration(milliseconds: 80),
                );

                await recorderSub?.cancel();
                recorderSub = _recorder!.onProgress?.listen((event) {
                  final fallbackDb = -35.0 +
                      ((event.duration.inMilliseconds % 600) / 600) * 18;

                  sheetSetState(() {
                    recordDb = event.decibels ?? fallbackDb;
                    recordDuration = event.duration;
                  });
                });

                await _recorder!.startRecorder(
                  toFile: recordingPath,
                  codec: Codec.aacADTS,
                );

                sheetSetState(() {
                  isCurrentlyRecording = true;
                  finalAudioPath = null;
                  recordDb = -60.0;
                  recordDuration = Duration.zero;
                });

                debugPrint('🎙️ 開始錄音：$recordingPath');
              } catch (e) {
                debugPrint('❌ 開始錄音失敗: $e');
                if (!context.mounted) return;
                ToastUtils.showCenterToast(
                  context,
                  l10n.chatRecordingStartFailed,
                  isError: true,
                );
              } finally {
                isStartingRecording = false;
              }
            }

            Future<void> stopRecording() async {
              if (!isCurrentlyRecording) return;

              try {
                final String? stoppedPath = await _recorder!.stopRecorder();

                await recorderSub?.cancel();
                recorderSub = null;

                final String? path =
                stoppedPath != null && stoppedPath.isNotEmpty
                    ? stoppedPath
                    : recordingPath;

                debugPrint('✅ 錄音結束，檔案位置: $path');

                sheetSetState(() {
                  isCurrentlyRecording = false;
                  finalAudioPath = path;
                });

                if (path == null || path.isEmpty) {
                  ToastUtils.showCenterToast(
                    context,
                    l10n.chatPageRecordingCreationFailed,
                    isError: true,
                  );
                }
              } catch (e) {
                debugPrint('❌ 停止錄音失敗: $e');

                sheetSetState(() {
                  isCurrentlyRecording = false;
                });

                ToastUtils.showCenterToast(
                  context,
                  l10n.chat_generic_error,
                  isError: true,
                );
              }
            }

            Future<void> playRecordedAudio() async {
              if (finalAudioPath == null || finalAudioPath!.isEmpty) {
                debugPrint('⚠️ 沒有錄音檔可以播放');
                return;
              }

              try {
                final path = finalAudioPath!;
                debugPrint('🎵 準備播放錄音: $path');

                // 如果 _audioPlayer 是 nullable，保險起見先初始化
                _audioPlayer ??= AudioPlayer();

                if (isPreviewPlaying) {
                  await _audioPlayer!.stop();

                  sheetSetState(() {
                    isPreviewPlaying = false;
                  });

                  return;
                }

                await _audioPlayer!.stop();

                if (kIsWeb ||
                    path.startsWith('http') ||
                    path.startsWith('blob:')) {
                  await _audioPlayer!.play(
                    UrlSource(path),
                  );
                } else {
                  final file = File(path);

                  if (!await file.exists()) {
                    debugPrint('❌ 錄音檔不存在: $path');

                    ToastUtils.showCenterToast(
                      context,
                      l10n.chatPageRecordingNotFoundRetry,
                      isError: true,
                    );
                    return;
                  }

                  final fileSize = await file.length();
                  debugPrint('🎵 錄音檔大小: $fileSize bytes');

                  if (fileSize <= 0) {
                    ToastUtils.showCenterToast(
                      context,
                      l10n.chatPageRecordingEmptyRetry,
                      isError: true,
                    );
                    return;
                  }

                  await _audioPlayer!.play(
                    DeviceFileSource(path),
                  );
                }

                sheetSetState(() {
                  isPreviewPlaying = true;
                });

                _audioPlayer!.onPlayerComplete.first.then((_) {
                  sheetSetState(() {
                    isPreviewPlaying = false;
                  });
                });

                debugPrint('✅ 錄音開始播放');
              } catch (e) {
                debugPrint('❌ 播放錄音失敗: $e');

                ToastUtils.showCenterToast(
                  context,
                  l10n.chatRecordingPlaybackFailed,
                  isError: true,
                );
              }
            }

            return Container(
              height: 370,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: theme.colorScheme.surface.withValues(alpha: 0.98),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              // 🌟 如果 showRecordingUI 是 true，就顯示【錄音介面】
              child: showRecordingUI
                  ? Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          tooltip: l10n.profilePageCancel,
                          onPressed: isCurrentlyRecording
                              ? null
                              : () {
                            sheetSetState(() {
                              showRecordingUI = false;
                            });
                          },
                          icon: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            isCurrentlyRecording
                                ? l10n.chat_record_recording
                                : finalAudioPath == null
                                ? l10n.chat_tool_record
                                : l10n.chat_record_done,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    if (isCurrentlyRecording) ...[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.fiber_manual_record,
                            color: Colors.redAccent,
                            size: 14,
                          ),
                          const SizedBox(width: 8),
                          _buildRecordingWave(recordDb),
                          const SizedBox(width: 12),
                          Text(
                            _formatRecordDuration(recordDuration),
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      InkWell(
                        onTap: stopRecording,
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: Theme.of(context)
                                .colorScheme
                                .errorContainer,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.stop_rounded,
                            color: Theme.of(context).colorScheme.error,
                            size: 42,
                          ),
                        ),
                      ),
                    ] else if (finalAudioPath != null) ...[
                      Container(
                        margin:
                        const EdgeInsets.symmetric(horizontal: 24),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: Theme.of(context)
                              .colorScheme
                              .primaryContainer
                              .withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                isPreviewPlaying
                                    ? Icons.pause_rounded
                                    : Icons.play_arrow_rounded,
                              ),
                              onPressed: playRecordedAudio,
                            ),
                            Expanded(
                              child: _buildRecordingWave(-25),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _formatRecordDuration(recordDuration),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.delete_outline),
                            color: Colors.redAccent,
                            iconSize: 32,
                            onPressed: () async {
                              await _audioPlayer?.stop();

                              final pathToDelete = finalAudioPath;

                              if (pathToDelete != null &&
                                  pathToDelete.isNotEmpty &&
                                  !kIsWeb) {
                                final file = File(pathToDelete);
                                if (await file.exists()) {
                                  await file.delete();
                                }
                              }

                              sheetSetState(() {
                                finalAudioPath = null;
                                recordingPath = null;
                                isPreviewPlaying = false;
                                recordDuration = Duration.zero;
                                recordDb = -60.0;
                              });

                              debugPrint('🗑️ 已刪除錄音預覽，不會送出');
                            },
                          ),
                          const SizedBox(width: 28),
                          _isGenerating
                              ? IconButton(
                            icon: const Icon(
                              Icons.stop_circle_outlined,
                              color: Colors.red,
                              size: 36,
                            ),
                            onPressed: _stopGenerating,
                          )
                              : IconButton(
                            icon: Image.asset(
                              'assets/images/chat/chat_send_plane_mask.webp',
                              width: 32,
                              height: 32,
                              color: Theme.of(context).colorScheme.primary,
                              colorBlendMode: BlendMode.srcIn,
                            ),
                            onPressed: isSendingVoice
                                ? null
                                : () async {
                              final path = finalAudioPath;

                              if (path == null ||
                                  path.isEmpty) {
                                ToastUtils.showCenterToast(
                                  context,
                                  l10n.chatPageNoRecordingToSend,
                                  isError: true,
                                );
                                return;
                              }

                              sheetSetState(() {
                                isSendingVoice = true;
                              });

                              await _audioPlayer?.stop();

                              debugPrint(
                                  '📤 準備送出語音 path=$path');

                              Navigator.pop(context);

                              await _sendMessage(
                                text: '[語音訊息]',
                                audioPath: path,
                                showInChat: true,
                              );
                            },
                          ),
                        ],
                      ),
                    ] else ...[
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 24,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer
                              .withValues(alpha: 0.28),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: theme.colorScheme.primary
                                .withValues(alpha: 0.18),
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Material(
                              color: theme.colorScheme.primary,
                              shape: const CircleBorder(),
                              elevation: 3,
                              shadowColor: theme.colorScheme.primary
                                  .withValues(alpha: 0.35),
                              child: InkWell(
                                customBorder: const CircleBorder(),
                                onTap: startRecording,
                                child: SizedBox(
                                  width: 76,
                                  height: 76,
                                  child: Icon(
                                    Icons.mic_rounded,
                                    color: theme.colorScheme.onPrimary,
                                    size: 38,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              l10n.chat_record_start,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              )

              // 工具面板：高度固定；未來功能增加時只讓內容區上下滑動。
                  : Stack(
                fit: StackFit.expand,
                children: [
                  // 左側中間偏下花草
                  Positioned(
                    left: -18,
                    top: 105,
                    child: IgnorePointer(
                      child: Opacity(
                        opacity: 0.06,
                        child: Image.asset(
                          'assets/images/chat/chat_tool_floral_left_middle_mask.png',
                          width: 120,
                          fit: BoxFit.contain,
                          color: theme.colorScheme.primary,
                          colorBlendMode: BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),

                  // 右下角花草
                  Positioned(
                    right: -10,
                    bottom: -8,
                    child: IgnorePointer(
                      child: Opacity(
                        opacity: 0.08,
                        child: Image.asset(
                          'assets/images/chat/chat_tool_floral_right_bottom_mask.png',
                          width: 150,
                          fit: BoxFit.contain,
                          color: theme.colorScheme.primary,
                          colorBlendMode: BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),

                  SafeArea(
                    top: false,
                    child: Column(
                      children: [
                        const SizedBox(height: 12),

                        // 上方拖曳提示條
                        Container(
                          width: 42,
                          height: 4,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary
                                .withValues(alpha: 0.28),
                            borderRadius: BorderRadius.circular(99),
                          ),
                        ),

                        const SizedBox(height: 8),

                        Expanded(
                          child: GridView.count(
                            padding:
                            const EdgeInsets.fromLTRB(18, 8, 18, 22),
                            crossAxisCount: 3,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio: 1.05,
                            physics: const BouncingScrollPhysics(),
                            children: <Widget>[
                              // 1. 背包
                              _buildToolItem(
                                'assets/images/chat/chat_tool_bag_mask.png',
                                l10n.chat_tool_backpack,
                                    () {
                                  Navigator.pop(context);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => BackpackPage(
                                        character: _currentCharacter,
                                        onUseEgg: (eggData) {
                                          if (eggData['setScene'] != null &&
                                              eggData['setScene']
                                                  .toString()
                                                  .isNotEmpty) {
                                            if (mounted) {
                                              setState(() {
                                                _currentStoryLocation =
                                                eggData['setScene'];
                                              });
                                            }
                                          }

                                          // 背包彩蛋屬於獨立的 AI 請求，
                                          // 必須建立自己的取消識別碼。
                                          final String specialRequestId =
                                          _createAiRequestId();

                                          _activeAiRequestId = specialRequestId;

                                          _executeMessageSending(
                                            userText:
                                            l10n.chat_special_story_trigger(
                                              eggData['title'],
                                            ),
                                            clientRequestId: specialRequestId,
                                            overridePrompt: eggData['prompt'],
                                          );
                                        },
                                      ),
                                    ),
                                  );
                                },
                              ),

                              // 2. 劇情摘要
                              _buildToolItem(
                                'assets/images/chat/chat_tool_story_mask.png',
                                l10n.chat_tool_story,
                                    () async {
                                  final String? currentSessionId =
                                  _sessionId != null &&
                                      _sessionId!.trim().isNotEmpty
                                      ? _sessionId!.trim()
                                      : widget.sessionId != null &&
                                      widget.sessionId!
                                          .trim()
                                          .isNotEmpty
                                      ? widget.sessionId!.trim()
                                      : null;

                                  if (currentSessionId == null) {
                                    ToastUtils.showCenterToast(
                                      context,
                                      l10n.chatRoomNotReady,
                                      isError: true,
                                    );
                                    return;
                                  }

                                  await Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => StorySummaryPage(
                                        character: _currentCharacter,
                                        sessionId: currentSessionId,
                                      ),
                                    ),
                                  );
                                },
                              ),

                              // 3. 照片
                              _buildToolItem(
                                'assets/images/chat/chat_tool_photo_mask.png',
                                l10n.chat_tool_photo,
                                    () {
                                  Navigator.pop(context);
                                  _pickImage();
                                },
                              ),

                              // 4. 錄音
                              _buildToolItem(
                                'assets/images/chat/chat_tool_record_mask.webp',
                                l10n.chat_tool_record,
                                    () {
                                  sheetSetState(() => showRecordingUI = true);
                                },
                              ),

                              // 5. 拾光檔案
                              _buildToolItem(
                                'assets/images/chat/chat_tool_archive_mask.png',
                                l10n.chat_tool_profile,
                                    () {
                                  final safeContext = this.context;
                                  Navigator.pop(context);

                                  final String safeRoomId = _sessionId ??
                                      widget.sessionId ??
                                      'draft_${widget.characterId}';

                                  UserProfilePopup.show(
                                    safeContext,
                                    roomId: safeRoomId,
                                    characterId: widget.characterId,
                                    onSaved: () async {
                                      await _checkProfileCompletion(
                                        safeRoomId,
                                        widget.characterId,
                                      );

                                      if (mounted) {
                                        ToastUtils.showCenterToast(
                                          safeContext,
                                          l10n.profileUpdatedSuccess,
                                        );
                                      }
                                    },
                                  );
                                },
                              ),

                              // 6. 互動玩法
                              _buildToolItem(
                                'assets/images/chat/chat_tool_interaction_mask.png',
                                l10n.chat_tool_interact,
                                    () {
                                  Navigator.pop(context);
                                  _showInteractionMenu(context);
                                },
                              ),

                              // 7. 劇場
                              _buildToolItem(
                                'assets/images/chat/chat_tool_scene_mask.png',
                                l10n.chat_theater_tool,
                                    () async {
                                  final String? currentSessionId =
                                  _sessionId != null &&
                                      _sessionId!.trim().isNotEmpty
                                      ? _sessionId!.trim()
                                      : widget.sessionId != null &&
                                      widget.sessionId!
                                          .trim()
                                          .isNotEmpty
                                      ? widget.sessionId!.trim()
                                      : null;

                                  if (currentSessionId == null) {
                                    ToastUtils.showCenterToast(
                                      context,
                                      l10n.chatRoomNotReady,
                                      isError: true,
                                    );
                                    return;
                                  }

                                  Navigator.pop(context);

                                  final result =
                                  await Navigator.of(this.context)
                                      .push<Map<String, dynamic>>(
                                    MaterialPageRoute(
                                      builder: (_) => ScenePage(
                                        characterId: widget.characterId,
                                        characterName: _currentCharacter.name,
                                        sessionId: currentSessionId,
                                        isPublic: _currentCharacter.isPublic,
                                      ),
                                    ),
                                  );

                                  if (!mounted ||
                                      result == null ||
                                      result['started'] != true) {
                                    return;
                                  }

                                  final String sceneType =
                                  (result['type'] ?? '').toString();

                                  final String sceneTitle =
                                  (result['title'] ?? '').toString().trim();

                                  final String sceneDescription =
                                  (result['description'] ?? '').toString().trim();

                                  final String sceneDisplayText = [
                                    if (sceneTitle.isNotEmpty)
                                      appL10n.chat_message_theater(sceneTitle),
                                    if (sceneDescription.isNotEmpty)
                                      sceneDescription,
                                  ].join('\n\n');

// ① 先把劇場場景顯示在聊天室
                                  if (sceneDisplayText.isNotEmpty) {
                                    await _addSystemMessage(sceneDisplayText);
                                  }

// ② 再出角色第一句
                                  if (sceneType == 'creator') {
                                    // 創作者劇場：直接使用創作者寫好的角色開場
                                    await _insertCreatorSceneOpening(result);
                                  } else if (sceneType == 'custom') {
                                    // 自行創建：讓 AI 根據場景＋角色人設生成第一句
                                    await _generateCustomSceneOpening();
                                  }
                                },
                              ),

                              // 8. 狀態欄
                              _buildToolItem(
                                'assets/images/chat/chat_status_bar_mask.webp',
                                l10n.chatStatusBarTitle,
                                    () {
                                  Navigator.pop(context);
                                  _showStatusBarSettings();
                                },
                              ),

                              // 9. 聊天偏好／持續指令
                              _buildToolItem(
                                'assets/images/chat/chat_preference_mask.webp',
                                l10n.chatPreferenceTitle,
                                    () {
                                  Navigator.pop(context);
                                  _showPersistentInstructionSettings();
                                },
                              ),

                              // 之後新增第 10、11... 個功能，
                              // 直接繼續加 _buildToolItem() 即可。
                              // BottomSheet 高度仍維持 370，
                              // 超出的內容會在這個 GridView 裡上下滑動。
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _savePersistentInstructions(String value) async {
    final normalized = value.trim();

    if (mounted) {
      setState(() {
        _persistentInstructions = normalized;
      });
    } else {
      _persistentInstructions = normalized;
    }

    // 測試聊天室沒有正式 session，只保留本機狀態即可。
    if (widget.isTestMode) return;

    final sessionId = (_sessionId ?? widget.sessionId ?? '').trim();
    if (sessionId.isEmpty) return;

    try {
      final sessionRef = FirebaseFirestore.instance
          .collection('artifacts')
          .doc(_appId)
          .collection('chat_sessions')
          .doc(sessionId);

      _sessionDocRef ??= sessionRef;

      await sessionRef.set(
        {
          'persistentInstructions': normalized,
          'persistentInstructionsUpdatedAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
    } catch (e) {
      debugPrint('⚠️ 儲存聊天偏好失敗：$e');
    }
  }

  void _showPersistentInstructionSettings() {
    final l10n = AppLocalizations.of(context)!;
    String draftValue = _persistentInstructions;
    int fieldResetVersion = 0;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (BuildContext sheetContext) {
        return StatefulBuilder(
          builder: (
              BuildContext context,
              StateSetter sheetSetState,
              ) {
            final theme = Theme.of(context);
            final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

            return Padding(
              padding: EdgeInsets.only(bottom: bottomInset),
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                ScrollViewKeyboardDismissBehavior.onDrag,
                child: Container(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(26),
                    ),
                  ),
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                  child: SafeArea(
                    top: false,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: Container(
                            width: 42,
                            height: 4,
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary
                                  .withValues(alpha: 0.25),
                              borderRadius: BorderRadius.circular(99),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          l10n.chatPreferenceTitle,
                          style: GoogleFonts.notoSerifTc(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          l10n.chatPreferenceSubtitle,
                          style: GoogleFonts.notoSerifTc(
                            fontSize: 12,
                            height: 1.5,
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.62),
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          key: ValueKey(
                            'persistent_instructions_$fieldResetVersion',
                          ),
                          initialValue: draftValue,
                          minLines: 4,
                          maxLines: 7,
                          maxLength: 600,
                          textInputAction: TextInputAction.newline,
                          onChanged: (value) {
                            draftValue = value;
                          },
                          decoration: InputDecoration(
                            hintText:
                            l10n.chatPreferenceHint,
                            hintStyle: GoogleFonts.notoSerifTc(
                              fontSize: 12,
                              height: 1.55,
                              color: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.38),
                            ),
                            filled: true,
                            fillColor: theme
                                .colorScheme.surfaceContainerHighest
                                .withValues(alpha: 0.30),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(18),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.all(14),
                          ),
                          style: GoogleFonts.notoSerifTc(
                            fontSize: 13,
                            height: 1.55,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            TextButton(
                              onPressed: () {
                                sheetSetState(() {
                                  draftValue = '';
                                  fieldResetVersion++;
                                });
                              },
                              child: Text(l10n.chatPreferenceClear),
                            ),
                            const Spacer(),
                            FilledButton(
                              onPressed: () async {
                                final value = draftValue.trim();
                                Navigator.of(sheetContext).pop();
                                await _savePersistentInstructions(value);
                              },
                              child: Text(l10n.chatSettingsDone),
                            ),
                          ],
                        ),
                      ],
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

  void _showStatusBarSettings() {
    final l10n = AppLocalizations.of(context)!;
    if (_statusSettingsSaving || _isGenerating || _isRegenerating || _isLoading ||
        (!widget.isTestMode && _sessionId == null)) return;
    final settingsSession = _sessionId;
    final settingsOwner = FirebaseAuth.instance.currentUser?.uid;
    bool tempEnabled = _statusBarEnabled;
    bool saving = false;
    bool tempShowMood = _statusShowMood;
    bool tempShowOutfit = _statusShowOutfit;
    bool tempShowRelationship = _statusShowRelationship;
    bool tempShowThought = _statusShowThought;
    bool tempShowWeather = _statusShowWeather;
    bool tempShowCurrentState = _statusShowCurrentState;
    bool tempShowAction = _statusShowAction;
    bool tempShowAffinity = _statusShowAffinity;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (BuildContext sheetContext) {
        return StatefulBuilder(
          builder: (
              BuildContext context,
              StateSetter sheetSetState,
              ) {
            final theme = Theme.of(context);

            Widget buildStatusOption({
              required IconData icon,
              required String title,
              required bool value,
              required ValueChanged<bool> onChanged,
            }) {
              return InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: tempEnabled && !saving ? () => onChanged(!value) : null,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: value
                        ? theme.colorScheme.primaryContainer
                        .withValues(alpha: 0.45)
                        : theme.colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.30),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: value
                          ? theme.colorScheme.primary.withValues(alpha: 0.30)
                          : theme.dividerColor.withValues(alpha: 0.12),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        icon,
                        size: 21,
                        color: value
                            ? theme.colorScheme.primary
                            : theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: Text(
                          title,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: value
                                ? theme.colorScheme.primary
                                : theme.colorScheme.onSurface,
                          ),
                        ),
                      ),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 160),
                        child: value
                            ? Icon(
                          Icons.check_circle_rounded,
                          key: const ValueKey(true),
                          size: 21,
                          color: theme.colorScheme.primary,
                        )
                            : Icon(
                          Icons.circle_outlined,
                          key: const ValueKey(false),
                          size: 21,
                          color: theme.colorScheme.onSurfaceVariant
                              .withValues(alpha: 0.55),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            return SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface.withValues(alpha: 0.99),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                    // 拖曳條
                    Container(
                      width: 42,
                      height: 4,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary
                            .withValues(alpha: 0.28),
                        borderRadius: BorderRadius.circular(99),
                      ),
                    ),

                    const SizedBox(height: 18),

                    Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primaryContainer
                                .withValues(alpha: 0.55),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.tune_rounded,
                            color: theme.colorScheme.primary,
                            size: 23,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.chatStatusBarTitle,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                l10n.chatStatusBarSubtitle,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                      Material(
                        color: Colors.transparent,
                        child: SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(statusMasterLabel(context)),
                          subtitle: Text(statusMasterDescription(context)),
                          value: tempEnabled,
                          onChanged: saving ? null : (value) =>
                              sheetSetState(() => tempEnabled = value),
                        ),
                      ),
                    const SizedBox(height: 8),
                    Opacity(
                      opacity: tempEnabled ? 1.0 : 0.5,
                      child: GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 2.35,
                      children: [
                        buildStatusOption(
                          icon: Icons.sentiment_satisfied_alt_rounded,
                          title: l10n.chatStatusMood,
                          value: tempShowMood,
                          onChanged: (value) {
                            sheetSetState(() {
                              tempShowMood = value;
                            });
                          },
                        ),
                        buildStatusOption(
                          icon: Icons.checkroom_rounded,
                          title: l10n.chatStatusOutfit,
                          value: tempShowOutfit,
                          onChanged: (value) {
                            sheetSetState(() {
                              tempShowOutfit = value;
                            });
                          },
                        ),
                        buildStatusOption(
                          icon: Icons.favorite_border_rounded,
                          title: l10n.chatStatusRelationship,
                          value: tempShowRelationship,
                          onChanged: (value) {
                            sheetSetState(() {
                              tempShowRelationship = value;
                            });
                          },
                        ),
                        buildStatusOption(
                          icon: Icons.psychology_alt_outlined,
                          title: l10n.chatStatusThought,
                          value: tempShowThought,
                          onChanged: (value) {
                            sheetSetState(() {
                              tempShowThought = value;
                            });
                          },
                        ),
                        buildStatusOption(
                          icon: Icons.cloud_outlined,
                          title: l10n.chatStatusWeather,
                          value: tempShowWeather,
                          onChanged: (value) {
                            sheetSetState(() {
                              tempShowWeather = value;
                            });
                          },
                        ),
                        buildStatusOption(
                          icon: Icons.bolt_rounded,
                          title: l10n.chatStatusCurrentState,
                          value: tempShowCurrentState,
                          onChanged: (value) {
                            sheetSetState(() {
                              tempShowCurrentState = value;
                            });
                          },
                        ),
                        buildStatusOption(
                          icon: Icons.accessibility_new_rounded,
                          title: l10n.chatStatusAction,
                          value: tempShowAction,
                          onChanged: (value) {
                            sheetSetState(() {
                              tempShowAction = value;
                            });
                          },
                        ),
                        buildStatusOption(
                          icon: Icons.auto_awesome_rounded,
                          title: l10n.chatStatusAffinity,
                          value: tempShowAffinity,
                          onChanged: (value) {
                            sheetSetState(() {
                              tempShowAffinity = value;
                            });
                          },
                        ),
                      ],
                    ),
                    ),
                    const SizedBox(height: 22),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: FilledButton(
                        onPressed: saving ? null : () async {
                          final Map<String, bool> newSettings = <String, bool>{
                            'mood': tempShowMood,
                            'outfit': tempShowOutfit,
                            'relationship': tempShowRelationship,
                            'thought': tempShowThought,
                            'weather': tempShowWeather,
                            'currentState': tempShowCurrentState,
                            'action': tempShowAction,
                            'affinity': tempShowAffinity,
                          };

                          sheetSetState(() => saving = true);
                          _statusSettingsSaving = true;
                          final saved = await _saveStatusBarSettings(newSettings, tempEnabled);
                          _statusSettingsSaving = false;
                          if (!mounted || _sessionId != settingsSession ||
                              FirebaseAuth.instance.currentUser?.uid != settingsOwner) return;
                          if (!saved) {
                            if (sheetContext.mounted) sheetSetState(() => saving = false);
                            _showCenterToast(l10n.chat_generic_error, isError: true);
                            return;
                          }
                          if (mounted) {
                            setState(() {
                              _statusBarEnabled = tempEnabled;
                              _statusShowMood = tempShowMood;
                              _statusShowOutfit = tempShowOutfit;
                              _statusShowRelationship = tempShowRelationship;
                              _statusShowThought = tempShowThought;
                              _statusShowWeather = tempShowWeather;
                              _statusShowCurrentState = tempShowCurrentState;
                              _statusShowAction = tempShowAction;
                              _statusShowAffinity = tempShowAffinity;
                            });
                          }

                          final key = _messageCacheKey(settingsSession ?? '');
                          final cached = key == null ? null : _sessionMessageCache[key];
                          if (key != null && cached != null) {
                            _sessionMessageCache[key] = (messages: cached.messages,
                                mode: cached.mode, statusBarEnabled: tempEnabled);
                          }
                          if (sheetContext.mounted) Navigator.pop(sheetContext);

                        },
                        style: FilledButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        child: saving
                            ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))
                            : Text(l10n.chatSettingsDone, style: const TextStyle(fontWeight: FontWeight.w700)),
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
    );
  }

  Future<bool> _saveStatusBarSettings(
      Map<String, bool> settings, bool enabled,
      ) async {
    // 測試聊天室沒有正式 Firestore chat session；保留本機狀態即可。
    if (widget.isTestMode) {
      debugPrint('🧪 測試聊天室：狀態欄設定僅保留於本機');
      return true;
    }

    final String sessionId = (_sessionId ?? widget.sessionId ?? '').trim();
    if (sessionId.isEmpty) {
      debugPrint('⚠️ 狀態欄設定未儲存：聊天室尚未取得 sessionId');
      return false;
    }

    try {
      final DocumentReference<Map<String, dynamic>> sessionRef =
      FirebaseFirestore.instance
          .collection('artifacts')
          .doc(_appId)
          .collection('chat_sessions')
          .doc(sessionId);

      await sessionRef.update(
        <String, dynamic>{
          for (final entry in settings.entries) 'statusBarSettings.${entry.key}': entry.value,
          'statusBarEnabled': enabled,
        },
      );

      return true;
    } catch (e) {
      // 儲存失敗不能讓聊天室崩潰；目前畫面上的選擇仍維持。
      debugPrint('⚠️ 儲存狀態欄設定失敗：$e');
      return false;
    }
  }

  Widget _buildToolItem(
      String assetPath,
      String label,
      VoidCallback onTap,
      ) {
    final theme = Theme.of(context);

    final Color iconColor = theme.colorScheme.primary.withValues(alpha: 0.88);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 5),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SizedBox(
              width: 46,
              height: 46,
              child: Image.asset(
                assetPath,
                width: 46,
                height: 46,
                fit: BoxFit.contain,
                color: iconColor,
                colorBlendMode: BlendMode.srcIn,
                errorBuilder: (context, error, stackTrace) {
                  // 狀態欄正式圖片尚未加入時先用 Material icon 兜底，
                  // 避免缺 asset 造成工具入口報錯；之後補圖即可自動恢復圖片。
                  return Icon(
                    assetPath.contains('chat_status_bar')
                        ? Icons.tune_rounded
                        : Icons.widgets_rounded,
                    size: 30,
                    color: iconColor,
                  );
                },
              ),
            ),
            const SizedBox(height: 7),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.notoSerifTc(
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.82),
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildRichTextMessage(String text,
      {required TextStyle normalStyle, required TextStyle actionStyle}) {
    final regex = RegExp(r'/\*(.*?)\*/', dotAll: true);
    final spans = <TextSpan>[];
    int lastMatchEnd = 0;
    for (final match in regex.allMatches(text)) {
      if (match.start > lastMatchEnd) {
        spans.add(TextSpan(
            text: text.substring(lastMatchEnd, match.start),
            style: normalStyle));
      }
      final actionContent = match.group(1) ?? '';
      spans.add(TextSpan(text: '*$actionContent*', style: actionStyle));
      lastMatchEnd = match.end;
    }
    if (lastMatchEnd < text.length) {
      spans.add(
          TextSpan(text: text.substring(lastMatchEnd), style: normalStyle));
    }
    if (spans.isEmpty) {
      return Text(text, style: normalStyle);
    }
    return RichText(text: TextSpan(children: spans));
  }

  ImageProvider _getAvatarProvider(String rawPath) {
    final path = rawPath.trim();

    if (path.isEmpty) {
      return const AssetImage(
        'assets/images/avatar1.webp',
      );
    }

    final cached = _chatAvatarProviderCache[path];
    if (cached != null) {
      return cached;
    }

    late final ImageProvider provider;

    // 網路圖片：固定使用 168px，與聊天列表頭像快取尺寸一致。
    if (path.startsWith('http://') || path.startsWith('https://')) {
      provider = CachedNetworkImageProvider(
        path,
        maxWidth: 168,
      );
    } else if (path.startsWith('assets/')) {
      provider = AssetImage(path);
    } else if (!kIsWeb && File(path).existsSync()) {
      provider = FileImage(File(path));
    } else {
      provider = const AssetImage(
        'assets/images/avatar1.webp',
      );
    }

    if (_chatAvatarProviderCache.length >= 128) {
      _chatAvatarProviderCache.remove(_chatAvatarProviderCache.keys.first);
    }
    _chatAvatarProviderCache[path] = provider;
    return provider;
  }

  Widget _buildTypingIndicator() {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundImage: _getAvatarProvider(_currentCharacter.avatarPath),
            onBackgroundImageError: (_, __) {},
            backgroundColor: Colors.grey[300],
          ),
          const SizedBox(width: 8),
          Container(
            margin: const EdgeInsets.only(top: 12),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceVariant,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              l10n.chat_typing_indicator,
              style: TextStyle(
                  color:
                  theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                  fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }

  void _insertActionMarkdown() {
    final controller = _textController;
    final text = controller.text;
    final selection = controller.selection;
    const markdown = '（）';
    final newPosition = selection.baseOffset + 1;
    if (selection.baseOffset < 0) {
      controller.text = text + markdown;
      controller.selection = TextSelection.fromPosition(
          TextPosition(offset: controller.text.length - 1));
      return;
    }
    final newText = text.substring(0, selection.baseOffset) +
        markdown +
        text.substring(selection.extentOffset);
    controller.text = newText;
    controller.selection =
        TextSelection.fromPosition(TextPosition(offset: newPosition));
  }

  int _getNextStageThreshold(int currentScore) => _flowerStages
      .firstWhere((stage) => currentScore < stage.threshold,
      orElse: () => _flowerStages.last)
      .threshold;
  FlowerStage _getCurrentStage(int currentScore) {
    return _flowerStages.lastWhere(
          (stage) => currentScore >= stage.threshold,
      // 🌟 找不到（例如負數）時，強制回傳列表中的第一個（通常是陌生/初識）
      orElse: () => _flowerStages.first,
    );
  }

  Future<void> _loadRegenerateCount() async {
    final user = FirebaseAuth.instance.currentUser;

    final String? regenerateSessionId = _sessionId ?? widget.sessionId;

    if (user == null || regenerateSessionId == null) {
      return;
    }
    final todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());

    final docRef = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('aiRequests')
        .doc(regenerateSessionId);

    try {
      final doc = await docRef.get();
      final data = doc.data();

      if (data == null || data['lastRegenerateDate'] != todayStr) {
        // 僅更新顯示：後端會在成功交易時依日期處理當天額度。

        if (!mounted) return;

        setState(() {
          _freeRegenerateCount = _maxRegenerateCount;
        });

        return;
      }

      final savedCount = data['regenerateCount'];
      int currentCount = savedCount is int ? savedCount : _maxRegenerateCount;

      // 🔥 核心修正：如果資料庫存的次數「大於」現在的上限（代表月卡剛過期），強制壓回上限
      if (currentCount > _maxRegenerateCount) {
        currentCount = _maxRegenerateCount;
        // 不寫回；避免月卡狀態／跨裝置競態造成額度錯誤。
      }

      if (!mounted) return;

      setState(() {
        _freeRegenerateCount = currentCount;
      });
    } catch (e) {
      debugPrint('⚠️ 讀取重新生成次數失敗: $e');
    }
  }

  Future<bool> _consumeRegenerateCount() async {
    final user = FirebaseAuth.instance.currentUser;
    final l10n = AppLocalizations.of(context)!;
    final String? regenerateSessionId = _sessionId ?? widget.sessionId;

    if (user == null || regenerateSessionId == null) {
      return false;
    }

    final todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());

    final docRef = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('aiRequests')
        .doc(regenerateSessionId);
    try {
      int newCount = 0;

      await FirebaseFirestore.instance.runTransaction((transaction) async {
        final doc = await transaction.get(docRef);
        final data = doc.data() ?? {};

        final String? lastDate = data['lastRegenerateDate']?.toString();

        int currentCount;

        if (lastDate != todayStr) {
          currentCount = _maxRegenerateCount;
        } else {
          final savedCount = data['regenerateCount'];
          currentCount = savedCount is int ? savedCount : _maxRegenerateCount;

          // 🔥 核心修正：消費扣除前也要檢查，避免用舊的高額度
          if (currentCount > _maxRegenerateCount) {
            currentCount = _maxRegenerateCount;
          }
        }

        if (currentCount <= 0) {
          throw Exception(l10n.chatRegenerateLimitReached);
        }

        newCount = currentCount - 1;

        transaction.set(
            docRef,
            {
              'regenerateCount': newCount,
              'lastRegenerateDate': todayStr,
              'updatedAt': FieldValue.serverTimestamp(),
            },
            SetOptions(merge: true));
      });

      if (!mounted) return true;

      setState(() {
        _freeRegenerateCount = newCount;
      });

      return true;
    } catch (e) {
      debugPrint('⚠️ 扣除重新生成次數失敗: $e');
      return false;
    }
  }

  Future<void> _switchChatModeFromDropdown(String modeName) async {
    if (!mounted || _modeSwitchLocked) return;
    final mode = ChatMode.values.firstWhere(
          (item) => item.name == modeName,
      orElse: () => _currentMode ?? ChatMode.story,
    );

    if (_currentMode == mode) return;

    if (mounted) {
      setState(() {
        _currentMode = mode;
        _pendingRoleAgreement = null;
      });
    }

    if (widget.isTestMode) return;

    final sessionId = _sessionId;
    if (sessionId == null || sessionId.trim().isEmpty) return;

    try {
      await FirebaseFirestore.instance
          .collection('artifacts')
          .doc(_appId)
          .collection('chat_sessions')
          .doc(sessionId)
          .update({
        'chatMode': mode.name,
      });
      if (mounted && _currentMode == mode) _updateCachedRoomMode(sessionId, mode);
    } catch (e) {
      debugPrint('⚠️ 更新聊天室模式失敗：$e');
    }
  }

  // ✨✨✨ 彈出模式選擇視窗 ✨✨✨
  Future<void> _showModeSelectionDialog() async {
    if (!mounted || _modeSwitchLocked) return;
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    // 定義每個模式的詳細資訊 (名稱、價格、說明)
    final modeDetails = [
      {
        'mode': ChatMode.gemini,
        'title': l10n.chat_mode_gemini,
        'cost': l10n.chat_mode_gemini_cost,
        'desc': l10n.chat_mode_gemini_desc,
        'icon': Icons.chat_bubble_outline_rounded,
        'color': Colors.green.shade200,
      },
      {
        'mode': ChatMode.story,
        'title': l10n.chatModeStory,
        'cost': l10n.chat_mode_story_cost,
        'desc': l10n.chat_mode_story_desc,
        'icon': Icons.book,
        'color': Colors.blue.shade200,
      },
      {
        'mode': ChatMode.immersive,
        'title': l10n.chatModeImmersive,
        'cost': l10n.chat_mode_immersive_cost,
        'desc': l10n.chat_mode_immersive_desc,
        'icon': Icons.auto_awesome,
        'color': Colors.amber.shade200,
      },
      {
        'mode': ChatMode.resonance,
        'title': l10n.chat_mode_resonance,
        'cost': l10n.chat_mode_resonance_cost,
        'desc': l10n.chat_mode_resonance_desc,
        'asset': 'assets/images/chat/chat_mode_resonance_mask.webp',
        'color': Colors.purple.shade200,
      },
    ];

    await showDialog(
      context: context,
      builder: (context) {
        return SimpleDialog(
          title: Text(l10n.chat_switch_mode_title, textAlign: TextAlign.center),
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          backgroundColor: theme.cardColor.withValues(alpha: 0.95),
          children: <Widget>[
            ...modeDetails.map((info) {
              final mode = info['mode'] as ChatMode;
              final isSelected = _currentMode == mode;
              return SimpleDialogOption(
                padding:
                const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
                onPressed: () async {
                  if (!mounted || _modeSwitchLocked) return;
                  if (mounted)
                    setState(() {
                      _currentMode = mode;
                      _pendingRoleAgreement = null;
                    });
                  final sessionId = _sessionId;
                  if (sessionId != null && !widget.isTestMode) {
                    // 🌟 修正 4：更新模式也要對準新家路徑
                    await FirebaseFirestore.instance
                        .collection('artifacts')
                        .doc(_appId)
                        .collection('chat_sessions')
                        .doc(sessionId)
                        .update({
                      'chatMode': mode.name,
                    });
                    if (mounted && _currentMode == mode) _updateCachedRoomMode(sessionId, mode);
                  }
                  if (context.mounted) Navigator.pop(context); // 關閉視窗
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? (info['color'] as Color).withValues(alpha: 0.1)
                        : Colors.transparent,
                    border: isSelected
                        ? Border.all(color: info['color'] as Color, width: 2)
                        : Border.all(color: Colors.grey.withValues(alpha: 0.3)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      info['asset'] != null
                          ? Image.asset(
                        info['asset'] as String,
                        width: 28,
                        height: 28,
                        fit: BoxFit.contain,
                        color: info['color'] as Color,
                        colorBlendMode: BlendMode.srcIn,
                      )
                          : Icon(
                        info['icon'] as IconData,
                        color: info['color'] as Color,
                        size: 28,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  info['title'] as String,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: isSelected
                                        ? (info['color'] as Color)
                                        : theme.colorScheme.onSurface,
                                  ),
                                ),
                                Text(
                                  info['cost'] as String,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: theme.colorScheme.primary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              info['desc'] as String,
                              style: TextStyle(
                                  fontSize: 12,
                                  color: theme.colorScheme.onSurface
                                      .withValues(alpha: 0.6)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),

            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
              child: Divider(color: theme.dividerColor.withValues(alpha: 0.5)),
            ),

            // ☎️ 3. 專屬的「通話」按鈕登場！
            SimpleDialogOption(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 24)
                  .copyWith(bottom: 16),
              onPressed: () {
                // 🌟 1. 先關閉對話框選單
                Navigator.pop(context);
                // 全部通話入口統一由 _handleCallPress 做聲線驗證。
                _handleCallPress(context);
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.05),
                  border: Border.all(
                      color: theme.colorScheme.primary.withValues(alpha: 0.3),
                      width: 1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // 🌟 這裡要把妳的 1.6 倍大手機圖標放回來，不能只寫 widget
                    Transform.scale(
                      scale: 1.6,
                      child: Image.asset(
                        'assets/images/my_cute_phone_icon.png',
                        width: 32,
                        height: 32,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : theme.colorScheme.primary,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Text(
                      l10n.chat_voice_call,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // 🎁 1. 質感升級版：使用 Flutter 內建 Icon 的小禮物清單
  // ✅ 把清單變成一個需要翻譯官的方法
  List<Map<String, dynamic>> _getGiftList(AppLocalizations l10n) {
    return [
      {
        'id': 'heart',
        'name': l10n.gift_heart,
        'icon': Icons.favorite,
        'color': Colors.redAccent,
        'cost': 1,
      },
      {
        'id': 'flower',
        'name': l10n.gift_flower,
        'icon': Icons.local_florist,
        'color': Colors.pinkAccent,
        'cost': 1,
      },
      {
        'id': 'sun',
        'name': l10n.gift_sun,
        'icon': Icons.wb_sunny,
        'color': Colors.orangeAccent,
        'cost': 1,
      },
      {
        'id': 'confetti',
        'name': l10n.gift_confetti,
        'icon': Icons.celebration,
        'color': Colors.blueAccent,
        'cost': 3,
      },
      {
        'id': 'coffee',
        'name': l10n.gift_coffee,
        'icon': Icons.coffee,
        'color': Colors.brown,
        'cost': 5,
      },
      {
        'id': 'cake',
        'name': l10n.gift_cake,
        'icon': Icons.cake,
        'color': Colors.purpleAccent,
        'cost': 5,
      },
    ];
  }

  // 💡 注意：這裡傳入的參數從 String characterName 變成了 整個 Character 物件！
  int _calculateGiftAffection(Character character, String giftName) {
    // 1️⃣ 檢查：這個禮物有沒有在他「喜歡」的清單裡？
    if (character.likedGifts != null &&
        character.likedGifts!.contains(giftName)) {
      return 10; // 命中紅心！加很多好感度
    }

    // 2️⃣ 檢查：這個禮物有沒有在他「討厭」的清單裡？
    else if (character.dislikedGifts != null &&
        character.dislikedGifts!.contains(giftName)) {
      return -5; // 踩到雷了！扣好感度
    }

    // 3️⃣ 預設：如果都不在清單上，就是普通的禮物
    return 2;
  }

  void _handleNotificationClick(RemoteMessage message) async {
    final data = message.data;
    if (data['type'] == 'chat') {
      final String charId = data['characterId'];

      // 🌟 1. 顯示一個轉圈圈 (或是透明 Overlay)，讓玩家知道在載入
      // showLoadingDialog();

      // 🌟 2. 先去資料庫把學長的「完整檔案」抓下來
      DocumentSnapshot doc = await FirebaseFirestore.instance
          .collection('characters') // 或是您存角色的路徑
          .doc(charId)
          .get();

      if (doc.exists) {
        // 將資料轉回 Character 物件 (假設您有 fromFirestore 函數)
        Character targetChar = await Character.fromFirestoreAsync(doc);

        // 🌟 3. 資料拿到了，這時候才跳轉！
        // 這樣進去 ChatPage 時，character 永遠有值，就不會報錯了！
        navigatorKey.currentState?.pushNamed(
          '/chat',
          arguments: targetChar, // 👈 這次我們直接傳整包物件過去！
        );
      }
    }
  }

  // 送禮與小互動共用目前聊天室的人設名稱；每次發送前從雲端確認最新版本。
  // 若讀取失敗保留已載入的名稱，避免因此阻擋玩家互動。
  Future<String> _refreshChatPlayerName({String? roomIdOverride}) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return _playerNickname;
    try {
      final snapshot = await _db.collection('users').doc(user.uid).get();
      final data = snapshot.data() ?? <String, dynamic>{};
      final accountName = (data['nickname'] ?? '').toString().trim();
      final profiles = data['profiles'];
      final roomProfiles = data['roomProfiles'];
      final roomId = (roomIdOverride ?? _sessionId ?? widget.sessionId ?? '').trim();
      String profileId = _activePlayerProfileId;
      if (roomProfiles is Map && roomId.isNotEmpty) {
        final selectedId = roomProfiles[roomId]?.toString().trim() ?? '';
        if (selectedId.isNotEmpty) profileId = selectedId;
      }
      String resolvedName = profileId == 'default' ? accountName : '你';
      if (profileId != 'default' && profiles is List) {
        for (final profile in profiles) {
          if (profile is Map && profile['id']?.toString() == profileId) {
            final name = (profile['name'] ?? '').toString().trim();
            if (name.isNotEmpty) resolvedName = name;
            break;
          }
        }
      }
      if (resolvedName.isNotEmpty && mounted) {
        setState(() {
          _playerNickname = resolvedName;
          _currentAiProfile['name'] = resolvedName;
        });
      }
    } catch (e) {
      debugPrint('⚠️ 讀取聊天室最新玩家名稱失敗，沿用現有名稱：$e');
    }
    return _playerNickname;
  }

  // 🚀 3. 執行送禮的終極合併函數 (內建雲端同步與好感度加分)
  Future<void> _handleSendGift(Map<String, dynamic> gift) async {
    final playerName = await _refreshChatPlayerName();
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    // 1. 檢查花花點數夠不夠
    if (_flowerPoints < gift['cost']) {
      showDialog(
        context: context,
        builder: (BuildContext dialogContext) => AlertDialog(
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            children: [
              // ✨ 替換：心意不足
              Text(l10n.gift_insufficient_title,
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface)),
            ],
          ),
          // ✨ 替換：接上新的提示問句
          content: Text(
            '${l10n.chat_gift_points_needed(gift['cost'].toString())}\n\n'
                '${l10n.gift_insufficient_prompt}'
                '${kIsWeb ? '\n\n$_webPurchaseUnavailableMessage' : ''}',
            style: const TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              // ✨ 替換：先不要 (若有 cancelButton 則優先使用)
              child: Text(l10n.cancelButton ?? l10n.not_now,
                  style: const TextStyle(color: Colors.grey)),
            ),
            if (!kIsWeb)
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  shape: const StadiumBorder(),
                ),
                onPressed: () {
                  Navigator.pop(dialogContext); // 先關閉彈窗

                  // 🚀 飛向商城或是任務頁面！(請換成你實際的頁面名稱)
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) =>
                        const StorePage()), // 或 TaskPage()
                  );
                },
                // ✨ 替換：前往獲取
                child: Text(l10n.go_to_get),
              ),
          ],
        ),
      );
      return;
    }

    int oldScore = _currentFriendship; // 👈 埋入偵測點 A：紀錄舊分數
    int affectionChange =
    _calculateGiftAffection(_currentCharacter, gift['name']);
    int newScore = oldScore + affectionChange; // 👈 計算新分數

    // 3. 🛡️ 啟動雲端同步！
    // 我們先扣除本地點數並加好感度 (讓玩家感覺「秒更新」)，同時非同步上傳 Firebase
    if (mounted) {
      setState(() {
        // 🌸 花花由後端統一扣款
        _currentFriendship += affectionChange;
      });
    }

    // ☁️ 同步到 Firebase (使用 increment 確保資料精準)
    if (_sessionDocRef != null) {
      _sessionDocRef!.update({
        'friendshipScore': FieldValue.increment(affectionChange), // 雲端自動加分
        'lastActivity': FieldValue.serverTimestamp(),
      }).catchError((e) => print("❌ 雲端更新失敗: $e"));
    }
    _checkForLevelUp(oldScore, newScore); // 👈 埋入偵測點 B：把新舊分數丟進雷達！

    // 4. 判斷喜好程度的文字 (用來偷偷告訴 AI)
    String preferenceTag = "普通的";
    if (affectionChange >= 10) preferenceTag = "超級喜歡的";
    if (affectionChange < 0) preferenceTag = "有點討厭或無感的";

    // 使用這個房間最新的「拾光檔案」名稱，不取 Auth 舊 displayName。

    // 📦 A 包：給玩家看的 (只會顯示這句)
    String displayText = l10n.chat_sys_gift(
        playerName, gift['name']); // 📦 B 包：偷偷塞給 AI 的 (包含好感度與人設指令，不顯示在畫面上)
    String aiSecretPrompt =
        "【系統事件】$playerName送出了一個【${gift['name']}】。(系統隱藏提示：這是你『$preferenceTag』的禮物，好感度 $affectionChange。請根據角色性格與當前場景，給出最真實的反應。)";

    // 🚀 8. 呼叫我們剛升級的「經理」，把兩包文字都交給他！
    _sendMessage(
      text: displayText,
      secretPrompt: aiSecretPrompt,
      billingType: 'gift',
      giftType: gift['id']?.toString(),
    );
  }

  // 🕵️‍♀️ 稱號升級偵測器
  void _checkForLevelUp(int oldScore, int newScore) {
    // ✨ 1. 請翻譯官進來
    final l10n = AppLocalizations.of(context)!;
    // ✨ 2. 加上 (l10n)，讓系統確實去比較「翻譯出來的文字」是不是真的變了！
    if (oldScore.relationshipTitle(l10n) != newScore.relationshipTitle(l10n) &&
        newScore > oldScore) {
      _showLevelUpDialog(newScore, true); // 只有真正跨越階級時，才會跳出華麗視窗
    }
  }

  // 🎨 華麗升級彈窗 (直接使用 class 內建的 context)
  void _showLevelUpDialog(int newScore, bool isUpgrade) {
    final l10n = AppLocalizations.of(context)!;
    // ✨ 判斷是否為「靈魂伴侶」等級 (根據總裁的 extension 門檻)
    bool isSoulmate = newScore >= 2430;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Center(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
          child: Container(
            width: 320, // 靈魂伴侶視窗稍微寬一點，更有份量
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(30),
              // ✨ 邊框發光特效
              border: isSoulmate
                  ? Border.all(color: Colors.amberAccent, width: 3) // 靈魂伴侶專屬金邊
                  : Border.all(
                  color: newScore.titleColor.withValues(alpha: 0.3),
                  width: 1),
              boxShadow: [
                // 基礎陰影
                BoxShadow(
                    color: newScore.titleColor.withValues(alpha: 0.3),
                    blurRadius: 20,
                    spreadRadius: 2),
                // ✨ 靈魂伴侶額外增加一層「金色霓虹光暈」
                if (isSoulmate)
                  const BoxShadow(
                    color: Colors.amber,
                    blurRadius: 40,
                    spreadRadius: 5,
                  ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ✨ 圖示：靈魂伴侶用大愛心，其他用星光
                Icon(isSoulmate ? Icons.favorite : Icons.auto_awesome,
                    color: isSoulmate ? Colors.redAccent : newScore.titleColor,
                    size: 80 // 縮放一點點更有視覺衝擊
                ),
                const SizedBox(height: 16),
                Text(
                  isSoulmate
                      ? l10n.chat_levelup_soulmate
                      : l10n.chat_levelup_normal,
                  style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      color: Colors.black87),
                ),
                const SizedBox(height: 12),

                // 稱號顯示盒
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isSoulmate
                          ? [
                        Colors.amber.withValues(alpha: 0.4),
                        Colors.orangeAccent.withValues(alpha: 0.2)
                      ]
                          : [
                        newScore.titleColor.withValues(alpha: 0.2),
                        newScore.titleColor.withValues(alpha: 0.05)
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    newScore.relationshipTitle(l10n),
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: isSoulmate
                            ? Colors.orange[900]
                            : newScore.titleColor),
                  ),
                ),
                const SizedBox(height: 24),

                // 真心話 (通用邏輯：直接抓 extension 裡的台詞)
                Text(
                  newScore.levelUpMessage(l10n),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 15,
                      fontStyle: FontStyle.italic,
                      height: 1.6),
                ),
                const SizedBox(height: 32),

                // 👑 總裁按鈕戰術群組：將單一按鈕升級為雙軌制
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // 🚀 1. 主打炫耀按鈕：引導玩家扣下裂變板機
                    ElevatedButton.icon(
                      icon: const Icon(Icons.share_rounded, size: 18),
                      label: Text(l10n.chat_levelup_share_btn,
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isSoulmate
                            ? Colors.amber[700]
                            : newScore.titleColor,
                        foregroundColor: Colors.white,
                        elevation: 6,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25)),
                      ),
                      onPressed: () async {
                        // 🪄 自動抓取當前玩家身份作為邀請碼
                        final user = FirebaseAuth.instance.currentUser;
                        if (user == null) return;
                        final displayCode =
                        user.uid.substring(0, 8).toUpperCase();
                        // 🪄 自動抓取當前聊天室內互動的角色名字
                        final characterName = _currentCharacter.name;
                        // 🪄 動態組裝千人千面的行銷文案
                        final shareText = l10n.profile_share_message(
                            characterName, displayCode);
                        // ⚡ 喚起跨平台原生分享面板
                        await Share.share(shareText);
                        // 分享完畢後，貼心自動關閉視窗，讓體驗流暢無阻
                        if (context.mounted) Navigator.pop(context);
                      },
                    ),
                    const SizedBox(height: 12),
                    // 🏳️ 2. 次要關閉按鈕：留給害羞不想分享的玩家，改為溫柔的 TextButton 降低搶眼度
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        isSoulmate
                            ? l10n.chat_levelup_btn_soulmate
                            : l10n.chat_levelup_btn_normal,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 📍 定位處理：彈出一個選擇視窗，支援自訂地點！
  void _handleLocationSend() {
    final l10n = AppLocalizations.of(context)!;
    // 1. 先關閉原本滑出來的互動抽屜
    Navigator.pop(context);

    // 2. 準備一個控制器，用來抓取玩家自己輸入的文字
    TextEditingController customLocationController = TextEditingController();

    // 3. 彈出地點選擇視窗
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            l10n.chat_loc_title,
            style: GoogleFonts.notoSerifTc(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: SingleChildScrollView(
            // 避免鍵盤擋住畫面
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ✨ 預設地點選單
                ...[
                  l10n.chat_loc_1,
                  l10n.chat_loc_2,
                  l10n.chat_loc_3,
                  l10n.chat_loc_4
                ].map((loc) => ListTile(
                  title: Text(
                    loc,
                    style: GoogleFonts.notoSerifTc(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  trailing:
                  Image.asset(
                    'assets/images/chat/chat_send_plane_mask.webp',
                    width: 18,
                    height: 18,
                    color: Theme.of(context).colorScheme.primary,
                    colorBlendMode: BlendMode.srcIn,
                  ),                  contentPadding: EdgeInsets.zero,
                  onTap: () {
                    Navigator.pop(context); // 關閉視窗
                    _sendMessage(
                      text: l10n.chat_player_sent_location(loc),
                      billingType: 'interaction',
                      interactionType: 'location',
                    );
                  },
                )),

                const Divider(height: 20), // 分隔線
                // ✨ 玩家自訂地點輸入框
                TextField(
                  controller: customLocationController,
                  style: GoogleFonts.notoSerifTc(
                    fontSize: 14,
                  ),
                  decoration: InputDecoration(
                    hintText: l10n.chat_loc_hint,
                    hintStyle: GoogleFonts.notoSerifTc(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                l10n.cancel,
                style: GoogleFonts.notoSerifTc(
                  color: Colors.grey,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                // 如果玩家有輸入文字，就發送！
                if (customLocationController.text.trim().isNotEmpty) {
                  Navigator.pop(context); // 關閉視窗
                  _sendMessage(
                    text: l10n.chat_player_sent_location(
                      customLocationController.text.trim(),
                    ),
                    billingType: 'interaction',
                    interactionType: 'location',
                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.primary),
              child: Text(
                l10n.chat_loc_custom_btn,
                style: GoogleFonts.notoSerifTc(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

// 🚀 執行拋硬幣/擲骰子（華麗視覺版）
  void _handleDiceRoll() async {
    final l10n = AppLocalizations.of(context)!;
    // 1. 🔍 抓取名字與設定點數
    final user = FirebaseAuth.instance.currentUser;
    String playerName = user?.displayName ?? l10n.chat_you; // 如果沒名字就叫「妳」
    String aiName = _currentCharacter.name;
    String aiTitle = _currentCharacter.occupation.isNotEmpty
        ? _currentCharacter.occupation
        : l10n.chat_opponent;

    final random = Random();
    int playerRoll = random.nextInt(6) + 1; // 1~6 點
    int aiRoll = random.nextInt(6) + 1; // 1~6 點

    // 關閉互動抽屜
    Navigator.pop(context);

    // ✨ ✨ ✨ 2. 顯示全螢幕骰子動畫 ✨ ✨ ✨
    // 我們利用 showDialog 來呈現一個暫時的動畫疊層
    await showDialog(
      context: context,
      barrierDismissible: false, // 必須等動畫完，不能點旁邊關閉
      barrierColor:
      Colors.black.withValues(alpha: 0.5), // ✨ 把名字換成 barrierColor！
      builder: (context) {
        return DiceDuelOverlay(
          playerName: playerName,
          aiName: aiName,
          aiTitle: aiTitle, // ✨ 這裡把動態稱號傳進去！
          playerRoll: playerRoll,
          aiRoll: aiRoll,
        );
      },
    );

    // 3. ✨ 動態判斷結果（總裁勝負欲）
    String resultText = "";
    String aiActionPrompt = "";
    if (playerRoll > aiRoll) {
      resultText = "$playerName贏了！";
      // 如果學長輸了，要他耍賴或是無奈
      aiActionPrompt =
      "對方贏了！系統秘密指令：請根據你的傲嬌性格，表現出願賭服輸的無奈，或者是雖然輸了但嘴硬傲嬌耍賴的反應。請將這個反應融入對話中，並自然的開啟新話題。";
    } else if (aiRoll > playerRoll) {
      resultText = "${aiName}贏了！";
      // 如果學長贏了，要他得意
      aiActionPrompt = "對方贏了！系統秘密指令：表現出獲勝後的得意洋洋，或是帶點寵溺的語氣取笑玩家的運氣壞，並自然的開啟新話題。";
    } else {
      resultText = "平手！";
      aiActionPrompt = "平手了。系統秘密指令：表現出驚訝或是有趣的反應，或是提議再擲一次，並自然的開啟新話題。";
    }
    // 4. 🔑 組裝「極簡沉浸版」咒語 (B包，偷偷塞給AI)
    String secretPrompt = "【系統事件】骰子對決！"
        "\n🎲 （$playerName擲出了 $playerRoll 點，$aiName擲出了 $aiRoll 點。結果：$resultText）"
        "\n[系統秘密指令：$aiActionPrompt]";
    // 5. 發送訊息 (A包顯示乾淨的文字，B包偷偷塞給AI)
    _sendMessage(
      text: l10n.chat_dice_duel_result(aiName),
      secretPrompt: secretPrompt,
      billingType: 'interaction',
      interactionType: 'dice',
    );
  }

  // 🎁 專屬互動抽屜 (連線成功版！)
  void _showInteractionMenu(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentGiftList = _getGiftList(l10n);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => InteractionPlayPage(
          gifts: currentGiftList,

          // 親密互動：新頁面會先 pop 回聊天室，再呼叫這裡。
          onAction: (message) async {
            final playerName = await _refreshChatPlayerName();
            if (!mounted) return;
            String interactionType;

            if (message == l10n.chat_action_poke_prompt) {
              interactionType = 'poke';
            } else if (message == l10n.chat_action_hug_prompt) {
              interactionType = 'hug';
            } else if (message == l10n.chat_action_hand_prompt) {
              interactionType = 'holdHands';
            } else {
              return;
            }

            _sendMessage(
              text: '$playerName：$message',
              billingType: 'interaction',
              interactionType: interactionType,
            );
          },

          // 送禮：新頁面會先 pop 回聊天室，再沿用原本送禮完整邏輯。
          onGiftTap: (gift) {
            _handleSendGift(gift);
          },

          // 注意：這兩個原函式本身就有 Navigator.pop(context)，
          // 所以新頁面不要先 pop；讓舊函式自己關閉 InteractionPlayPage。
          onLocationTap: _handleLocationSend,
          onDiceTap: _handleDiceRoll,
        ),
      ),
    );
  }

  // 🗑️ 多選刪除專用的底部操作列
  Widget _buildMultiSelectBottomBar() {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: theme.cardColor.withValues(alpha: 0.95),
        boxShadow: const [
          BoxShadow(blurRadius: 4, offset: Offset(0, -1), color: Colors.black12)
        ],
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // 1. 取消按鈕
            TextButton(
              onPressed: () {
                if (mounted)
                  setState(() {
                    _isMultiSelectMode = false;
                    _selectedMessageIds.clear(); // 放棄處決，清空名單
                  });
              },
              child: Text(l10n.cancelButton,
                  style: const TextStyle(color: Colors.grey, fontSize: 16)),
            ),

            // ✨ 總裁修復魔法：用 Expanded 包起來，強制在剩餘空間內置中！
            Expanded(
              child: Text(
                l10n.selectedMessagesCount(_selectedMessageIds.length),
                textAlign: TextAlign.center, // 讓文字乖乖置中
                overflow: TextOverflow.ellipsis, // 如果字數真的太多會變點點點，不報錯
                style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold, color: Colors.redAccent),
              ),
            ),

            // 3. 處決按鈕
            ElevatedButton.icon(
              icon: const Icon(Icons.delete_outline, size: 18),
              label: Text(l10n.delete_btn),
              style: ElevatedButton.styleFrom(
                backgroundColor: _selectedMessageIds.isEmpty
                    ? Colors.grey
                    : Colors.redAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
              ),
              onPressed:
              _selectedMessageIds.isEmpty ? null : _deleteSelectedMessages,
            ),
          ],
        ),
      ),
    );
  }

// 提取出 ActionChip 建造器，讓程式碼更乾淨
  Widget _buildActionChip(
      BuildContext context, String emoji, String label, String message) {
    return ActionChip(
      avatar: Text(emoji),
      label: Text(label),
      onPressed: () {
        Navigator.pop(context);
        _sendMessage(text: message);
      },
    );
  }

  // ✨ 截圖專用的底部按鈕列
  Widget _buildScreenshotBottomBar() {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: BoxDecoration(
        // ✅ 支援最新 Flutter 語法
        color: theme.cardColor.withValues(alpha: 0.9),
        boxShadow: const [
          BoxShadow(blurRadius: 4, offset: Offset(0, -1), color: Colors.black12)
        ],
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: () {
                if (mounted)
                  setState(() {
                    _isScreenshotMode = false;
                    _selectedMessageIds.clear();
                  });
              },
              child: Text(l10n.cancel,
                  style: TextStyle(color: Colors.grey, fontSize: 16)),
            ),
            Expanded(
              child: Text(
                l10n.selectedMessagesCount(_selectedMessageIds.length),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            ElevatedButton.icon(
              icon: const Icon(Icons.share, size: 18),
              label: Text(l10n.screenshotShare),
              style: ElevatedButton.styleFrom(
                backgroundColor:
                _selectedMessageIds.isEmpty ? Colors.grey : Colors.purple,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
              ),
              onPressed:
              _selectedMessageIds.isEmpty ? null : _generateAndShareImage,
            ),
          ],
        ),
      ),
    );
  }

  // 📸 2. 在幕後畫一張美美的長圖畫布 (全視角主題換色版)
  Widget _buildScreenshotCanvas(List<ChatMessage> selectedMsgs) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    // 🎨 決定浮水印顏色
    Color getWatermarkColor() {
      if (_watermarkStyle == 1) return Colors.white;
      if (_watermarkStyle == 2) return Colors.black87;

      // ✨ 模式 0：一樣跟著 surface 的對比色
      return theme.colorScheme.onSurface;
    }

    // 🌌 動態決定背景樣式
    BoxDecoration getBackgroundDecoration() {
      if (_watermarkStyle == 1) {
        return const BoxDecoration(color: Color(0xFF1A1A24)); // 曜石黑
      } else if (_watermarkStyle == 2) {
        return const BoxDecoration(color: Color(0xFFF5F6F8)); // 晨曦白
      }

      // ✨ 模式 0：跟隨 App 的「背景底色」(亮色模式通常是白/灰，暗色模式是黑)
      return BoxDecoration(
        color: theme.colorScheme.surface,
      );
    }

    // 🖋️ 動態決定標題與分隔線顏色
    Color getTitleColor() {
      if (_watermarkStyle == 1) return Colors.white;
      if (_watermarkStyle == 2) return Colors.black87;

      // ✨ 模式 0：跟著 surface 變換對比色 (亮色模式變黑字，暗色模式變白字)
      return theme.colorScheme.onSurface;
    }

    return MediaQuery(
      data: const MediaQueryData(),
      child: Directionality(
        textDirection: ui.TextDirection.ltr,
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: 400,
            alignment: Alignment.topCenter,
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
            decoration: getBackgroundDecoration(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🏆 頂部標題 (顏色動態跟隨)
                Text(
                  l10n.exclusiveMomentsWith(_currentCharacter.name),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: getTitleColor(), // ✨ 顏色連動
                    // 如果是亮色背景，就把陰影拿掉比較乾淨
                    shadows: _watermarkStyle == 2
                        ? null
                        : const [
                      BoxShadow(
                          color: Colors.black45,
                          blurRadius: 4,
                          offset: Offset(0, 2))
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // 💬 渲染對話 (這段維持不變)
                ...selectedMsgs.map((msg) {
                  final bool isUser = msg.sender == 'user';
                  final bool isSystem = msg.sender == 'system';

                  // 截圖主題為「跟隨 App」時，完全沿用聊天室色彩。
                  final Color bubbleColor;

                  if (_watermarkStyle == 0) {
                    // 跟隨 App 主題。
                    bubbleColor = isUser
                        ? playerMessageBubbleColor(theme)
                        : isSystem
                        ? theme.cardColor.withValues(alpha: 0.72)
                        : theme.colorScheme.surfaceVariant;
                  } else if (_watermarkStyle == 1) {
                    // 曜石黑：所有訊息統一黑色氣泡。
                    bubbleColor = const Color(0xFF171419);
                  } else {
                    // 晨曦白。
                    bubbleColor = isUser
                        ? playerMessageBubbleColor(theme, darkOverride: false)
                        : Colors.black.withValues(alpha: 0.06);
                  }
                  final Color normalTextColor;

                  if (_watermarkStyle == 1) {
                    // 曜石黑模式全部使用白字。
                    normalTextColor = Colors.white;
                  } else if (isUser) {
                    normalTextColor = theme.colorScheme.onPrimary;
                  } else if (isSystem) {
                    normalTextColor =
                        theme.colorScheme.onSurface.withValues(alpha: 0.8);
                  } else if (_watermarkStyle == 2) {
                    normalTextColor = Colors.black87;
                  } else {
                    normalTextColor = theme.colorScheme.primary;
                  }

                  final Color actionTextColor;

                  if (_watermarkStyle == 1) {
                    // 曜石黑模式的括號旁白使用較淡白色。
                    actionTextColor =
                        Colors.white.withValues(alpha: 0.68);
                  } else if (isUser) {
                    actionTextColor =
                        theme.colorScheme.onPrimary.withValues(alpha: 0.72);
                  } else if (_watermarkStyle == 2) {
                    actionTextColor = Colors.black54;
                  } else {
                    actionTextColor = theme.colorScheme.onSurfaceVariant
                        .withValues(alpha: 0.7);
                  }
                  final String rawDisplayText = isUser
                      ? msg.text
                      : _getCleanAiMessage(_visibleAiRawText(msg));

                  final String baseDisplayText = rawDisplayText
                      .replaceAll('(玩家名字)', _playerNickname)
                      .replaceAll('{{玩家名字}}', _playerNickname)
                      .replaceAll('【玩家名字】', _playerNickname);

                  // 📸 截圖必須忠實包含這則訊息目前顯示的所有內容。
                  // AI 訊息若帶有狀態欄快照，就沿用聊天室同一套注入邏輯，
                  // 避免畫面看得到狀態欄、分享圖卻漏掉。
                  final String displayText = isUser || isSystem
                      ? baseDisplayText
                      : _injectAiStatusLines(msg, baseDisplayText);

                  Widget messageBody;

                  if (isSystem) {
                    messageBody = Text(
                      displayText,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: normalTextColor,
                        fontSize: 14,
                        height: 1.5,
                        fontStyle: FontStyle.italic,
                      ),
                    );
                  } else if (isUser) {
                    messageBody = buildStyledPlayerMessage(
                      msg.text,
                      theme,
                      const TextStyle(fontSize: 15, height: 1.62),
                      darkOverride: _watermarkStyle == 0 ? null : _watermarkStyle == 1,
                    );
                  } else {
                    messageBody = _buildRichTextMessage(
                      displayText,
                      normalStyle: TextStyle(
                        color: normalTextColor,
                        fontSize: 15,
                        height: 1.45,
                      ),
                      actionStyle: TextStyle(
                        color: actionTextColor,
                        fontSize: 15,
                        height: 1.45,
                      ),
                    );
                  }

                  // 系統故事／旁白維持中央卡片，不顯示角色頭像。
                  if (isSystem) {
                    return Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(
                        left: 28,
                        right: 28,
                        bottom: 16,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: bubbleColor,
                        borderRadius: BorderRadius.circular(12),
                        border: _watermarkStyle == 1
                            ? Border.all(
                          color: Colors.white.withValues(alpha: 0.14),
                        )
                            : null,
                      ),
                      child: messageBody,
                    );
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Row(
                      mainAxisAlignment: isUser
                          ? MainAxisAlignment.end
                          : MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!isUser) ...[
                          CircleAvatar(
                            radius: 16,
                            backgroundColor:
                            theme.colorScheme.secondaryContainer,
                            backgroundImage: _getAvatarProvider(
                              _currentCharacter.avatarPath,
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                        Flexible(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: bubbleColor,
                              borderRadius: BorderRadius.circular(20),
                              border: _watermarkStyle == 1
                                  ? Border.all(
                                color: Colors.white.withValues(alpha: 0.14),
                              )
                                  : null,
                            ),
                            child: messageBody,
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 16),
                // ✨ 分隔線顏色也跟著標題變色！
                Divider(
                    color: getTitleColor().withValues(alpha: 0.2), height: 1),
                const SizedBox(height: 16),

                // 🦋 底部浮水印：質感膠囊 (沒有按鈕版)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: _watermarkStyle == 0
                            ? theme.colorScheme.primary.withValues(alpha: 0.2)
                            : (_watermarkStyle == 1
                            ? Colors.white.withValues(alpha: 0.2)
                            : Colors.black.withValues(alpha: 0.2)),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(
                            'assets/images/butterfly_icon.svg',
                            height: 18,
                            colorFilter: ColorFilter.mode(
                                getWatermarkColor(), BlendMode.srcIn),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            l10n.downloadToUnlock,
                            style: TextStyle(
                              fontSize: 12,
                              color: getWatermarkColor(),
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPendingMediaBubble(Map<String, dynamic> item) {
    final type = item['type']?.toString() ?? '';
    final path = item['path']?.toString() ?? '';
    final text = item['text']?.toString().trim() ?? '';
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Opacity(
              opacity: 0.55,
              child: type == 'image'
                  ? Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: _buildChatImage(path),
                    ),
                    if (text.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        child: Text(
                          text,
                          style: TextStyle(
                            color: theme.colorScheme.onPrimary,
                            fontSize: 14,
                            height: 1.35,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              )
                  : Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.play_arrow_rounded),
                        const SizedBox(width: 8),
                        _buildStaticAudioWave(),
                        const SizedBox(width: 8),
                        Text(l10n.chatPageVoiceUploading),
                      ],
                    ),
                    if (text.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        text,
                        style: TextStyle(
                          color: theme.colorScheme.onPrimaryContainer,
                          fontSize: 14,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(
              width: 26,
              height: 26,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStaticAudioWave() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(12, (index) {
        final height = 8.0 + ((index % 5) * 4.0);

        return Container(
          width: 3,
          height: height,
          margin: const EdgeInsets.symmetric(horizontal: 1.5),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            borderRadius: BorderRadius.circular(99),
          ),
        );
      }),
    );
  }

  // 📸 3. 喀嚓！正式拍照、預覽並分享 (總裁動態重拍版)
  Future<void> _generateAndShareImage() async {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(child: CircularProgressIndicator()));

    try {
      final msgsToExport = _localMessages
          .where(
            (m) => _selectedMessageIds.contains(m.id),
      )
          .toList()
        ..sort(
              (a, b) => a.timestamp.compareTo(b.timestamp),
        );

      try {
        await precacheImage(
          _getAvatarProvider(
            _currentCharacter.avatarPath,
          ),
          context,
        );
      } catch (e) {
        debugPrint(
          '截圖前預載角色頭像失敗：$e',
        );
      }

      // 🚀 字數與換行【極致緊緻版】高度精算
      // 截圖高度也要用「實際會輸出的文字」計算，包含 AI 狀態欄，
      // 否則狀態欄加進去後可能被底部裁掉。
      double canvasHeight = 150.0;
      for (var msg in msgsToExport) {
        canvasHeight += 45.0;

        final bool isUser = msg.sender == 'user';
        final bool isSystem = msg.sender == 'system';
        final String rawDisplayText = isUser
            ? msg.text
            : _getCleanAiMessage(_visibleAiRawText(msg));
        final String baseDisplayText = rawDisplayText
            .replaceAll('(玩家名字)', _playerNickname)
            .replaceAll('{{玩家名字}}', _playerNickname)
            .replaceAll('【玩家名字】', _playerNickname);
        final String exportText = isUser || isSystem
            ? baseDisplayText
            : _injectAiStatusLines(msg, baseDisplayText);

        final List<String> paragraphs = exportText.split('\n');
        for (var p in paragraphs) {
          int lines = (p.length / 18).ceil();
          if (lines == 0) lines = 1;
          canvasHeight += (lines * 28.0);
        }
        canvasHeight += 12.0;
      }
      canvasHeight += 80.0;

      // 📸 總裁秘製：把「拍照」獨立成一個小函數，這樣換顏色時可以隨時呼叫它重拍！
      Future<Uint8List> takePicture() async {
        return await _screenshotController.captureFromWidget(
          UnconstrainedBox(
            clipBehavior: Clip.hardEdge,
            child: _buildScreenshotCanvas(
                msgsToExport), // 這裡會讀取最新的 _watermarkStyle
          ),
          delay: const Duration(milliseconds: 120),
          targetSize: Size(400, canvasHeight),
          pixelRatio: 2.0,
        );
      }

      // 第一次拍照
      Uint8List imageBytes = await takePicture();

      if (mounted) Navigator.pop(context); // 關閉第一次的 Loading 圈圈

      // 🌟 預覽視窗
      if (mounted) {
        showDialog(
          context: context,
          builder: (BuildContext dialogContext) {
            bool isRecapturing = false; // 控制重拍時的局部轉圈圈

            return StatefulBuilder(
              builder: (BuildContext innerContext, StateSetter setDialogState) {
                return AlertDialog(
                  titlePadding: const EdgeInsets.fromLTRB(24, 16, 16, 0),
                  // ✨ 魔法發生地：把刷子移到視窗標題的右邊！
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          l10n.exclusiveMomentsGenerated,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.brush),
                        color: theme.colorScheme.primary,
                        tooltip: l10n.chatPageChangeWatermarkColor,
                        onPressed: isRecapturing
                            ? null
                            : () async {
                          setDialogState(() {
                            isRecapturing = true;
                          });

                          try {
                            setState(() {
                              _watermarkStyle = (_watermarkStyle + 1) % 3;
                            });

                            final newBytes = await takePicture();

                            if (!innerContext.mounted) return;

                            setDialogState(() {
                              imageBytes = newBytes;
                            });
                          } catch (e) {
                            debugPrint('重新產生截圖失敗：$e');
                          } finally {
                            if (innerContext.mounted) {
                              setDialogState(() {
                                isRecapturing = false;
                              });
                            }
                          }
                        },
                      ),
                    ],
                  ),
                  content: SizedBox(
                    width: 400,
                    child: isRecapturing
                        ? const SizedBox(
                        height: 200,
                        child: Center(
                            child: CircularProgressIndicator())) // 重拍時顯示轉圈圈
                        : SingleChildScrollView(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.memory(
                          imageBytes,
                          fit: BoxFit.contain,
                          filterQuality: FilterQuality.medium,
                          cacheWidth: 800,
                        ), // 顯示拍好的照片
                      ),
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      child: Text(l10n.selectAgain,
                          style: const TextStyle(color: Colors.grey)),
                    ),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.download, size: 18),
                      label: Text(l10n.downloadAndShare),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () async {
                        Navigator.pop(dialogContext);

                        final xFile = XFile.fromData(
                          imageBytes,
                          mimeType: 'image/png',
                          name: 'lianlian_screenshot.png',
                        );

                        await Share.shareXFiles([xFile],
                            text: l10n.inviteToMeet(_currentCharacter.name));

                        if (mounted)
                          setState(() {
                            _isScreenshotMode = false;
                            _selectedMessageIds.clear();
                          });
                      },
                    ),
                  ],
                );
              },
            );
          },
        );
      }
    } catch (e) {
      if (mounted) Navigator.pop(context);
      debugPrint("❌ 截圖失敗: $e");
    }
  }


  Future<void> _showChatSideMenu() async {
    final l10n = AppLocalizations.of(context)!;

    Future<void> closeThen(Future<void> Function() action) async {
      if (Navigator.of(context, rootNavigator: true).canPop()) {
        Navigator.of(context, rootNavigator: true).pop();
      }
      await Future<void>.delayed(const Duration(milliseconds: 120));
      if (!mounted) return;
      await action();
    }

    await ChatSideMenu.show(
      context,
      menu: ChatSideMenu(
        searchLabel: l10n.chat_menu_search,
        saveTranscriptLabel: l10n.chat_menu_save_transcript,
        galleryLabel: l10n.chat_menu_gallery,
        aboutMeLabel: l10n.chat_menu_aboutme,
        aboutUsLabel: l10n.chat_menu_aboutus,
        memoLabel: l10n.chat_menu_memo,
        periodLabel: l10n.chat_menu_period,
        resetLabel: l10n.chat_menu_reset,

        modelLabel: l10n.chat_menu_reply_model,
        dailyLabel: l10n.chat_mode_gemini, // 新版：此欄位顯示『閒聊』
        storyLabel: l10n.chatModeStory,
        immersiveLabel: l10n.chatModeImmersive,
        resonanceLabel: l10n.chat_mode_resonance,
        callLabel: l10n.chat_voice_call,
        currentModeId: (_currentMode ?? ChatMode.story).name,
        showModelSelector: false,

        onSearch: () {
          closeThen(() async {
            final String? selectedMessageId =
            await Navigator.push<String>(
              context,
              MaterialPageRoute(
                builder: (context) => ChatSearchPage(
                  messages: _localMessages,
                  characterName: _currentCharacter.name,
                  characterAvatar:
                  _getAvatarProvider(_currentCharacter.avatarPath),
                  searchHint: l10n.chat_search_hint,
                  emptyLabel: l10n.chat_search_empty,
                  youLabel: l10n.chat_search_you,
                  himLabel: l10n.chat_search_him,
                ),
              ),
            );

            if (selectedMessageId != null &&
                selectedMessageId.isNotEmpty) {
              _jumpToMessage(selectedMessageId);
            }
          });
        },

        onSaveTranscript: () {
          closeThen(_saveChatTranscript);
        },

        onGallery: () {
          closeThen(() async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BackgroundSettingsPage(
                  character: _currentCharacter,
                  characterId: _currentCharacter.id,
                  sessionId: _sessionId ?? '',
                ),
              ),
            );

          });
        },

        onAboutMe: () {
          closeThen(() async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AboutMePage(
                  character: _currentCharacter,
                  sessionId: _sessionId ?? widget.sessionId,
                ),
              ),
            );
          });
        },

        onAboutUs: () {
          closeThen(() async {
            final user = FirebaseAuth.instance.currentUser;
            final sid = (_sessionId ?? widget.sessionId ?? '').trim();
            if (user == null || sid.isEmpty || widget.isTestMode) return;

            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AboutUsPage(
                  currentUserId: user.uid,
                  characterId: _currentCharacter.id,
                  sessionId: sid,
                ),
              ),
            );
          });
        },

        onMemo: () {
          closeThen(() async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MemoPage(
                  character: _currentCharacter,
                ),
              ),
            );
          });
        },

        onPeriod: () {
          closeThen(() async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PeriodTrackerPage(
                  character: _currentCharacter,
                ),
              ),
            );
          });
        },

        // 直接 await 原本模式切換邏輯。
        // 側邊選單自己也會立即更新 selected，不會再永遠卡在「日常」。
        onModeSelected: (modeId) async {
          await _switchChatModeFromDropdown(modeId);
        },

        onCall: () {
          closeThen(() async {
            await _handleCallPress(context);
          });
        },

        onReset: () {
          if (Navigator.of(context, rootNavigator: true).canPop()) {
            Navigator.of(context, rootNavigator: true).pop();
          }
          Future<void>.delayed(const Duration(milliseconds: 120), () {
            if (mounted) _resetChat();
          });
        },
      ),
    );
  }


  Future<void> _saveChatTranscript() async {
    final messages = widget.isTestMode
        ? List<ChatMessage>.from(_testMessages)
        : List<ChatMessage>.from(_localMessages);

    if (messages.isEmpty) {
      _showCenterToast(
        AppLocalizations.of(context)!.chat_empty_msg,
        isError: true,
      );
      return;
    }

    // 先整理角色可以拿來當封面的照片
    final characterPhotos = <String>[
      // 目前角色主頭像一定可以使用
      if (_currentCharacter.avatarPath.trim().isNotEmpty)
        _currentCharacter.avatarPath,

      // 只加入目前好感度已經解鎖的相簿照片
      ...(_currentCharacter.gallery
          ?.where(
            (photo) =>
        photo.requiredAffection <= _currentFriendship &&
            photo.imageUrl.trim().isNotEmpty,
      )
          .map((photo) => photo.imageUrl)
          .toList() ??
          <String>[]),
    ].toSet().toList();
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatTranscriptBookPage(
          characterName: _currentCharacter.name,

          // 角色平常顯示用頭像
          characterAvatarPath: _currentCharacter.avatarPath,

          // 這個就是剛剛整理好的所有角色照片
          characterPhotoPaths: characterPhotos,

          playerName: _playerNickname,

          // 初始故事
          initialStory: _currentCharacter.initialStory,

          // 聊天要改成時間正序
          messages: messages.reversed.toList(),
        ),
      ),
    );
  }

  Future<void> _handleRegenerateButton() async {
    if (!mounted || _modeSwitchLocked || _isLoading || _statusSettingsSaving) return;
    final l10n = AppLocalizations.of(context)!;
    final flowSession = _sessionId;
    setState(() => _regenerateFlowBusy = true);

    try {
      if (_messagesCollection == null) {
        _showCenterToast(
          l10n.systemPreparingWait,
          isError: true,
        );
        return;
      }

      final querySnapshot = await _messagesCollection!
          .orderBy('timestamp', descending: true)
          .limit(2)
          .get(const GetOptions(source: fs.Source.server));

      if (!mounted) return;

      if (querySnapshot.docs.length < 2) {
        _showCenterToast(
          l10n.noMessagesToRegenerate,
          isError: true,
        );
        return;
      }

      final aiMessageId = querySnapshot.docs[0].id;
      final oldAi = querySnapshot.docs[0].data() as Map<String, dynamic>;
      final modeName = oldAi['chatMode']?.toString() ?? '';
      final modes = ChatMode.values.where((m) => m.name == modeName);
      if (oldAi['sender'] != 'ai' || modes.isEmpty) {
        _showCenterToast(l10n.noMessagesToRegenerate, isError: true);
        return;
      }
      final originalMode = modes.first;
      final userMessageText =
      ((querySnapshot.docs[1].data() as Map<String, dynamic>)['text'] ?? '')
          .toString()
          .trim();

      if (userMessageText.isEmpty) {
        _showCenterToast(
          l10n.noMessagesToRegenerate,
          isError: true,
        );
        return;
      }


      final birthdayFree = !widget.isTestMode && await BirthdayChatService.isActive();
      if (!mounted) return;
      bool paidRegenerateConfirmed = false;
      if (_freeRegenerateCount <= 0 && !birthdayFree) {
        final cost = switch (originalMode.name) {
          'story' => 5,
          'immersive' => 7,
          'resonance' => 10,
          'gemini' || 'daily' => 1,
          _ => 5,
        };
        if (_flowerPoints < cost) {
          _showCenterToast(l10n.chat_regenerate_insufficient_flowers(cost), isError: true);
          return;
        }
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (c) => AlertDialog(
            title: Text(l10n.chat_regenerate_paid_title),
            content: Text(l10n.chat_regenerate_paid_confirm(cost)),
            actions: [
              TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l10n.cancelButton)),
              TextButton(onPressed: () => Navigator.pop(c, true), child: Text(l10n.chat_regenerate_confirm)),
            ],
          ),
        );
        if (confirmed != true || !mounted) return;
        paidRegenerateConfirmed = true;
      }

      final prefs = await SharedPreferences.getInstance();
      final skipWarning = prefs.getBool('hide_regenerate_warning') ?? false;

      if (!skipWarning && _freeRegenerateCount > 0 && !birthdayFree) {
        bool dontShowAgain = false;
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (dialogContext) {
            final theme = Theme.of(dialogContext);

            return StatefulBuilder(
              builder: (context, setDialogState) {
                return AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  title: Text(
                    l10n.regenerateButtonLabel(
                      _freeRegenerateCount,
                      _maxRegenerateCount,
                    ),
                  ),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        appL10n.chat_handle_regenerate_button_message_character_reply_again,
                        style: TextStyle(
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.72),
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 14),
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        activeColor: theme.colorScheme.primary,
                        value: dontShowAgain,
                        title: Text(l10n.chat_dont_show_again),
                        onChanged: (value) {
                          setDialogState(() {
                            dontShowAgain = value ?? false;
                          });
                        },
                      ),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: () =>
                          Navigator.of(dialogContext).pop(false),
                      child: Text(l10n.cancelButton),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: theme.colorScheme.onPrimary,
                      ),
                      onPressed: () async {
                        if (dontShowAgain) {
                          await prefs.setBool(
                            'hide_regenerate_warning',
                            true,
                          );
                        }
                        if (!dialogContext.mounted) return;
                        Navigator.of(dialogContext).pop(true);
                      },
                      child: Text(l10n.confirm_button),
                    ),
                  ],
                );
              },
            );
          },
        );

        if (confirmed != true) return;
      }

      if (!mounted || _sessionId != flowSession || _isGenerating) return;
      final regenerateSucceeded = await _regenerateAIResponse(
        aiMessageId,
        userMessageText,
        querySnapshot.docs[1].id,
        originalMode: originalMode,
        paidRegenerateConfirmed: paidRegenerateConfirmed,
      );

      if (!regenerateSucceeded) return;

      // 免費次數已由後端 AI 成功交易扣除，避免前端重複扣次數。
      await _loadRegenerateCount();
    } catch (e, stackTrace) {
      debugPrint('❌ 重新生成按鈕流程失敗：$e');
      debugPrint('$stackTrace');

      if (!mounted) return;

      _showCenterToast(
        l10n.chatPageRegenerateFailed,
        isError: true,
      );
    } finally {
      if (mounted) setState(() => _regenerateFlowBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // 🚨 只有極端情況才給全螢幕載入
    if (widget.character.name == l10n.chat_loading_status) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final theme = Theme.of(context);
    final bool isKeyboardVisible = MediaQuery.viewInsetsOf(context).bottom > 0;

    final bool showInputExtras = _isInputFocused && isKeyboardVisible;
    final int nextStageThreshold = _getNextStageThreshold(_currentFriendship);

    // 聊天室本體不再監聽整個 ThemeNotifier。
    // 背景更新時只重建背景殼，不重建 Header、訊息列與輸入框。
    final Widget chatScaffold = ShowCaseWidget(
      builder: (showcaseContext) {
        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Scaffold(
            backgroundColor: Colors.transparent, // 🚩 這裡必須透明，照片才透得過來
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(62),
              child: ChatHeader(
                showBackButton: !widget.embeddedInDesktopPane,
                guideEnabled: !widget.isTestMode && !_isLoading && !_roomEntryFailed && !_isGenerating && _sessionId != null,
                guideRoomId: _sessionId,
                guideStepAnchors: {1: _regenerateBottomShowcaseKey},
                characterName: _currentCharacter.name,
                friendship: _currentFriendship,
                nextThreshold: nextStageThreshold,
                flowerPoints: _flowerPoints,
                onBack: () => Navigator.maybePop(context),

                onFlowerTap: () {
                  if (kIsWeb) {
                    _showCenterToast(
                      _webPurchaseUnavailableMessage,
                    );
                    return;
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const StorePage(),
                    ),
                  );
                },

                currentModeId: (_currentMode ?? ChatMode.gemini).name,
                currentModeLabel: _getModeName(_currentMode ?? ChatMode.gemini),
                modeOptions: [
                  ChatHeaderModeOption(
                    id: ChatMode.gemini.name,
                    label: '${l10n.chat_mode_gemini} · ${l10n.chat_mode_gemini_cost_short}',
                    asset: 'assets/images/chat/chat_mode_daily_mask.png',
                    fallbackIcon: Icons.chat_bubble_outline_rounded,
                  ),
                  ChatHeaderModeOption(
                    id: ChatMode.story.name,
                    label: '${l10n.chatModeStory} · ${l10n.chat_mode_story_cost_short}',
                    asset: 'assets/images/chat/chat_mode_story_mask.png',
                    fallbackIcon: Icons.menu_book_rounded,
                  ),
                  ChatHeaderModeOption(
                    id: ChatMode.immersive.name,
                    label: '${l10n.chatModeImmersive} · ${l10n.chat_mode_immersive_cost_short}',
                    asset: 'assets/images/chat/chat_mode_immersive_mask.png',
                    fallbackIcon: Icons.dark_mode_outlined,
                  ),
                  ChatHeaderModeOption(
                    id: ChatMode.resonance.name,
                    label:
                    '${l10n.chat_mode_resonance} · ${l10n.chat_mode_resonance_cost}',
                    asset: 'assets/images/chat/chat_mode_resonance_mask.webp',
                    fallbackIcon: Icons.favorite_rounded,
                  ),
                ],
                onModeSelected: (modeId) {
                  if (_modeSwitchLocked) return;
                  unawaited(_switchChatModeFromDropdown(modeId));
                },
                callLabel: l10n.chat_voice_call,
                onCall: () {
                  _handleCallPress(context);
                },

                onMenuTap: _showChatSideMenu,
              ),
            ),
            // 👇 🌟 移除了原本擋在前面的內層背景，直接放 Column
            body: Column(
              children: [
                // 頂部資訊已移至 ChatHeader
                if (_isQixiRoom) _buildQixiProgressCard(theme),
                // ✨ 2. 中間訊息列表
                Expanded(
                  child: widget.isTestMode
                      ? (_testMessages.isEmpty && !_isGenerating
                          ? Center(child: Text(l10n.chat_test_mode_msg))
                          : _buildMessageList(_testMessages))
                      : StreamBuilder<QuerySnapshot>(
                    stream: _messagesStream,
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        final key = _messageCacheKey((_sessionId ?? widget.sessionId ?? '').trim());
                        if (key != null) _sessionMessageCache.remove(key);
                        _entryPreviewMessages = [];
                        _localMessages = [];
                        return Center(child: Text(l10n.chat_error_load_msg(snapshot.error.toString())));
                      }
                      if (_roomEntryFailed || !snapshot.hasData) return _entryMessageBody(l10n);
                      // A not-yet-populated local query is not proof that history was deleted.
                      if (snapshot.data!.docs.isEmpty && snapshot.data!.metadata.isFromCache &&
                          !snapshot.data!.metadata.hasPendingWrites && _entryPreviewMessages.isNotEmpty) {
                        return _entryMessageBody(l10n);
                      }

                      // Firestore 監聽不經過 HTTP 回覆的取消檢查。
                      // 用後端寫入的 clientRequestId 過濾已停止的晚到訊息。
                      final snapshotData = snapshot.data!;
                      if (!identical(snapshotData, _lastParsedMessageSnapshot) ||
                          _lastParsedCancelledCount != _cancelledAiRequestIds.length) {
                        // A local stop request can lose the race with the atomic commit.
                        // Persisted replies must remain visible; only stale HTTP callbacks are ignored.
                        _localMessages = snapshotData.docs.map(ChatMessage.fromFirestore).toList();
                        _lastParsedMessageSnapshot = snapshotData;
                        _lastParsedCancelledCount = _cancelledAiRequestIds.length;
                        _entryPreviewMessages = [];
                        _cacheRoomPreview(_localMessages);
                      }
                      final messages = _localMessages;

                      // A notification can replace the old route while its HTTP
                      // request is still waiting. The new route inherits its lock.
                      // Release only after seeing that request's committed reply.
                      final inheritedId = _inheritedGenerationRequest;
                      if (_isGenerating && inheritedId != null &&
                          _activeAiRequestId == null &&
                          snapshotData.docs.any((doc) => _isCommittedReply(doc, inheritedId))) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          if (!mounted || _activeAiRequestId != null ||
                              _inheritedGenerationRequest != inheritedId ||
                              (_roomGenerationRequests[_roomLockKey] != null &&
                               _roomGenerationRequests[_roomLockKey] != inheritedId)) return;
                          _releaseGeneration(_roomLockKey, inheritedId);
                          _inheritedGenerationTimer?.cancel();
                          _inheritedGenerationRequest = null;
                          setState(() {
                            _isGenerating = false;
                          });
                          debugPrint('[AI_REPLY_RECOVERY] inherited request already committed');
                        });
                      }
                      if (messages.isEmpty && !_isGenerating) {
                        return Center(
                            child: Text(l10n.chat_empty_msg));
                      }
                      return Column(
                        children: [
                          Expanded(
                            child: IgnorePointer(ignoring: false, child: _buildMessageList(messages)),
                          ),
                          if (_isRegenerating)
                            Padding(
                              padding:
                              const EdgeInsets.fromLTRB(
                                16,
                                8,
                                16,
                                12,
                              ),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  padding: const EdgeInsets
                                      .symmetric(
                                    horizontal: 14,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .surfaceContainerHighest
                                        .withValues(
                                        alpha: 0.75),
                                    borderRadius:
                                    BorderRadius.circular(
                                        18),
                                  ),
                                  child: Row(
                                    mainAxisSize:
                                    MainAxisSize.min,
                                    children: [
                                      SizedBox(
                                        width: 15,
                                        height: 15,
                                        child:
                                        CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color:
                                          Theme.of(context)
                                              .colorScheme
                                              .primary,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        l10n.chatPageRegenerating,
                                        style: TextStyle(
                                          fontSize: 13,
                                          color:
                                          Theme.of(context)
                                              .colorScheme
                                              .onSurface
                                              .withValues(
                                              alpha:
                                              0.72),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
                if (_isScreenshotMode)
                // 如果是截圖模式，就顯示專屬操作列
                  _buildScreenshotBottomBar()
                else ...[
                  // ✨ 3. 底部（）快捷鍵區
                  showInputExtras
                      ? Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    color: theme.cardColor.withValues(alpha: 0.5),
                    child: Row(
                      children: [
                        OutlinedButton(
                          onPressed: (_isGenerating || _isLoading)
                              ? null
                              : () {
                            final text = _textController.text;

                            final selection =
                                _textController.selection;

                            int cursorPosition =
                                selection.baseOffset;

                            if (cursorPosition < 0 ||
                                cursorPosition > text.length) {
                              cursorPosition = text.length;
                            }

                            final newText = text.substring(
                              0,
                              cursorPosition,
                            ) +
                                '（）' +
                                text.substring(
                                  cursorPosition,
                                );

                            _textController.value =
                                TextEditingValue(
                                  text: newText,
                                  selection: TextSelection.collapsed(
                                    offset: cursorPosition + 1,
                                  ),
                                );

                            _focusNode.requestFocus();
                          },
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(42, 30),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                            visualDensity: VisualDensity.compact,
                            tapTargetSize:
                            MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text('（）'),
                        ),
                      ],
                    ),
                  )
                      : const SizedBox.shrink(),

                  // 🖼️ 選圖後先在輸入框上方顯示預覽
                  if (!_isMultiSelectMode)
                    _buildSelectedChatImagePreview(),

                  // 🌟 多選模式 / 平常輸入框
                  if (_isMultiSelectMode)
                    _buildMultiSelectBottomBar()
                  else
                    ChatInputBar(
                      controller: _textController,
                      focusNode: _focusNode,
                      isGenerating: _isGenerating,
                      isLoading: _isLoading || _roomEntryFailed,
                      showCounter: showInputExtras,
                      hintText: _isGenerating
                          ? (AppLocalizations.of(context)?.chat_ai_typing ??
                          l10n.chatTypingIndicator)
                          : (AppLocalizations.of(context)
                          ?.chat_input_hint_default ??
                          l10n.chatInputHint),
                      regeneratingTooltip: l10n.regenerateButtonLabel(
                        _freeRegenerateCount,
                        _maxRegenerateCount,
                      ),
                      continueTooltip: l10n.continueButton,
                      regenerateShowcaseKey: _regenerateBottomShowcaseKey,
                      continueShowcaseKey: _continueBottomShowcaseKey,
                      regenerateShowcaseDescription:
                      l10n.chat_regenerate_bottom_tip,
                      continueShowcaseDescription:
                      l10n.chat_continue_bottom_tip,
                      onChanged: _saveDraft,
                      onToolbox: _showToolbox,
                      // 🚧 送審版：貼圖功能底層保留，暫時隱藏入口。
                      onSticker: _showStickerPicker,
                      onRegenerate: _handleRegenerateButton,
                      onContinue: _handleContinueButton,
                      onStop: _stopGenerating,
                      onSend: () async {
                        final text = _textController.text.trim();
                        final imagePath = _selectedChatImagePath;

                        if (text.isEmpty &&
                            (imagePath == null || imagePath.isEmpty)) {
                          return;
                        }

                        setState(() {
                          _selectedChatImagePath = null;
                        });

                        await _sendMessage(
                          text: text,
                          imagePath: imagePath,
                          showInChat: true,
                        );
                      },
                    ),
                ],
              ],
            ),
          ),
        );
      },
    );

    return Consumer<ThemeNotifier>(
      child: chatScaffold,
      builder: (context, themeNotifier, child) {
        final roomId = widget.isTestMode || _roomEntryFailed ||
            FirebaseAuth.instance.currentUser?.uid != _userId
            ? '' : (_sessionId ?? widget.sessionId ?? '');
        final path = themeNotifier.chatRoomBackgroundPath(roomId);
        final provider = themeNotifier.chatBackgroundImageProvider(path);
        return _ChatRoomBackgroundSurface(
          decoration: themeNotifier.chatRoomBackgroundDecoration(roomId),
          provider: provider,
          tint: Theme.of(context).colorScheme.surface,
          child: child!,
        );
      },
    );
  }

// 🗓️ 小工具 1：判斷是不是同一天 (支援 Firebase 版)
  bool _isSameDay(Timestamp ts1, Timestamp ts2) {
    final dt1 = ts1.toDate(); // ✨ 把 Firebase 時間轉成一般時間
    final dt2 = ts2.toDate();
    return dt1.year == dt2.year && dt1.month == dt2.month && dt1.day == dt2.day;
  }

  // 🗓️ 小工具 2：格式化日期 (例如：3/27 (五))
  String _getDateString(Timestamp ts) {
    final l10n = AppLocalizations.of(context)!;
    final dt = ts.toDate(); // ✨ 轉換魔法
    final weekdays = [
      l10n.weekday_mon,
      l10n.weekday_tue,
      l10n.weekday_wed,
      l10n.weekday_thu,
      l10n.weekday_fri,
      l10n.weekday_sat,
      l10n.weekday_sun
    ];
    return "${dt.month}/${dt.day} ${weekdays[dt.weekday - 1]}";
  }

  // ⏰ 小工具 3：格式化時間 (例如：14:23)
  String _getTimeString(Timestamp ts) {
    final dt = ts.toDate(); // ✨ 轉換魔法
    return "${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
  }

  static const List<String> _statusBarDisplayOrder = <String>[
    'mood',
    'outfit',
    'relationship',
    'thought',
    'weather',
    'currentState',
    'action',
    'affinity',
  ];

  Map<String, String> _statusBarLabels(AppLocalizations l10n) =>
      <String, String>{
        'mood': l10n.chatStatusMood,
        'outfit': l10n.chatStatusOutfit,
        'relationship': l10n.chatStatusRelationship,
        'thought': l10n.chatStatusThought,
        'weather': l10n.chatStatusWeather,
        'currentState': l10n.chatStatusCurrentState,
        'action': l10n.chatStatusAction,
        'affinity': l10n.chatStatusAffinity,
      };

  String _statusBarDisplayValue(ChatMessage message, String field) {
    final rawValue = message.statusBar[field]?.toString().trim() ?? '';
    final rawChange = message.statusBarChanges[field];

    if (rawChange is Map) {
      final change = Map<String, dynamic>.from(rawChange);
      final bool changed = change['changed'] == true;
      final previousValue =
          change['previousValue']?.toString().trim() ?? '';
      final currentValue = change['value']?.toString().trim() ?? rawValue;

      if (changed &&
          previousValue.isNotEmpty &&
          currentValue.isNotEmpty &&
          previousValue != currentValue) {
        return '$previousValue → $currentValue';
      }
    }

    return rawValue;
  }

  // Split the original message before cleanup, placeholder expansion or status injection.
  // Hash validation prevents a stale boundary from styling edited text incorrectly.
  int? _creatorFooterStart(ChatMessage message) {
    if (!message.isAI) return null;
    final text = message.text;
    final end = message.creatorStatusBodyEnd;
    final hash = message.creatorStatusTextHash;
    if (end != null || hash != null) {
      if (end != null && end > 0 && end < text.length &&
          hash == sha256.convert(utf8.encode(text)).toString()) return end;
      return null;
    }
    if (_currentCharacter.customOutputFormat.trim().isEmpty) return null;
    final legacyBody = legacyVisibleStoryText(
        text, _currentCharacter.customOutputFormat);
    // Accept the legacy detector only when it actually found an unchanged prefix.
    final candidate = legacyBody.trimRight();
    if (candidate.isNotEmpty && candidate.length < text.trimRight().length &&
        text.startsWith(candidate) &&
        text.substring(candidate.length).startsWith(RegExp(r'[ \t]*\r?\n'))) {
      return candidate.length;
    }
    return null;
  }

  Widget _buildLiveStyledAiMessage(ChatMessage message, TextStyle baseStyle) {
    final casual = _currentMode == ChatMode.gemini || _currentMode == ChatMode.daily;
    if (casual) {
      final body = _replaceCreatorPlayerName(_getCleanAiMessage(_visibleAiRawText(message)));
      return _buildStyledAiMessage(context, _injectAiStatusLines(message, body),
          baseStyle, isCasual: true);
    }
    final footerStart = _statusBarEnabled ? _creatorFooterStart(message) : null;
    final raw = footerStart == null
        ? _visibleAiRawText(message)
        : message.text.substring(0, footerStart);
    final body = _replaceCreatorPlayerName(_getCleanAiMessage(raw));
    final rawFooter = footerStart == null ? '' : message.text.substring(footerStart);
    final footer = _replaceCreatorPlayerName(rawFooter.trim());
    final boundaryWhitespace = footerStart == null ? '' :
        (RegExp(r'\s*$').firstMatch(raw)?.group(0) ?? '') +
        (RegExp(r'^\s*').firstMatch(rawFooter)?.group(0) ?? '');
    final lineBreaks = '\n'.allMatches(boundaryWhitespace).length;
    return _buildStyledAiMessage(
      context, _injectAiStatusLines(message, body), baseStyle,
      isCasual: casual,
      creatorFooter: footer,
      footerSeparator: lineBreaks >= 2 ? '\n' * lineBreaks : '\n\n',
    );
  }

  String _visibleAiRawText(ChatMessage message) {
    if (_statusBarEnabled || !message.isAI) return message.text;
    final text = message.text;
    final end = message.creatorStatusBodyEnd;
    final hash = message.creatorStatusTextHash;
    if (end != null || hash != null) {
      if (end != null && end > 0 && end < text.length &&
          hash == sha256.convert(utf8.encode(text)).toString()) {
        return text.substring(0, end).trimRight();
      }
      // An edited or otherwise changed message must not use an obsolete boundary.
      return text;
    }
    return legacyVisibleStoryText(text, _currentCharacter.customOutputFormat);
  }

  String _injectAiStatusLines(ChatMessage message, String displayText) {
    if (!_statusBarEnabled || !message.isAI || message.statusBar.isEmpty) {
      return displayText;
    }

    final statusLines = <String>[];
    final l10n = AppLocalizations.of(context)!;
    final statusBarLabels = _statusBarLabels(l10n);

    for (final field in _statusBarDisplayOrder) {
      if (!message.statusBar.containsKey(field)) continue;

      final value = _statusBarDisplayValue(message, field);
      if (value.isEmpty) continue;

      final label = statusBarLabels[field] ?? field;
      statusLines.add('$label｜$value');
    }

    if (statusLines.isEmpty) {
      return displayText;
    }

    final statusText = statusLines.join('\n');
    final normalized = displayText.replaceAll('\r\n', '\n');

    // 正常 Writer 回覆第一行固定是「時間：... | 地點：...」。
    // 狀態欄純文字插在這一行之後，正文之前，不另加卡片或框線。
    final firstLineBreak = normalized.indexOf('\n');
    if (firstLineBreak >= 0) {
      final firstLine = normalized.substring(0, firstLineBreak);
      final rest = normalized.substring(firstLineBreak + 1).replaceFirst(
        RegExp(r'^\s*'),
        '',
      );

      if (firstLine.trimLeft().startsWith('時間：')) {
        return rest.isEmpty
            ? '$firstLine\n$statusText'
            : '$firstLine\n$statusText\n\n$rest';
      }
    }

    // 非故事格式或舊訊息沒有時間列時，狀態欄放在最前面。
    return '$statusText\n\n$normalized';
  }

  Widget _buildMessageList(List<ChatMessage> messages, {bool isEntryPreview = false}) {
    final list = _buildMessageListContents(messages, isEntryPreview: isEntryPreview);
    return LatestMessageArrow(
      controller: _chatScrollController,
      enabled: !isEntryPreview && !_isScreenshotMode && !_isMultiSelectMode,
      child: list,
    );
  }

  Widget _buildMessageListContents(List<ChatMessage> messages, {bool isEntryPreview = false}) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final bool isAiReplying =
        !isEntryPreview && (_isGenerating || generatingRooms.contains(_roomLockKey));

    final List<dynamic> displayMessages = [
      ..._pendingMediaMessages,
      ...messages,
    ];

    return ListView.builder(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      controller: _chatScrollController,
      reverse: true,
      padding: const EdgeInsets.all(8.0),
      itemCount: displayMessages.length + (isAiReplying ? 1 : 0),
      itemBuilder: (context, index) {
        if (isAiReplying && index == 0) {
          return _buildTypingIndicator();
        }

        final realIndex = isAiReplying ? index - 1 : index;

        if (realIndex < 0 || realIndex >= messages.length) {
          return const SizedBox.shrink();
        }

        final item = displayMessages[realIndex];

        if (item is Map && item['isUploading'] == true) {
          return _buildPendingMediaBubble(
            Map<String, dynamic>.from(item),
          );
        }

        final message = item as ChatMessage;

        final messageIndex = realIndex;
        final sender = message.sender;
        final type = message.type;

        // 📸 🌟 截圖模式核心變數：判斷這句話有沒有被玩家打勾
        final isSelected = _selectedMessageIds.contains(message.id);
        // ✨ 判斷要不要顯示「日期分界線」
        bool showDateHeader = false;
        if (messageIndex == messages.length - 1) {
          showDateHeader = true;
        } else {
          final olderMessage = messages[messageIndex + 1];
          if (!_isSameDay(message.timestamp, olderMessage.timestamp)) {
            showDateHeader = true;
          }
        }

        Widget finalMessageWidget; // 用來裝這整列訊息 (包含頭像、氣泡、時間)

        // ✨ 系統故事開頭
        if (type == 'roleAgreementCall') {
          final missed = message.text.startsWith('未接來電');
          final failed = message.text.startsWith('通話連線失敗');
          final color = missed || failed ? theme.colorScheme.error : theme.colorScheme.primary;
          finalMessageWidget = Padding(
            padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 8),
            child: Center(child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(color: color.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(14), border: Border.all(color: color.withValues(alpha: 0.18))),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(missed || failed ? Icons.phone_missed : Icons.phone_in_talk, color: color, size: 20),
                const SizedBox(width: 8),
                Flexible(child: Text(message.text, style: theme.textTheme.bodyMedium?.copyWith(color: color))),
              ]),
            )),
          );
        } else if (sender == 'system') {
          finalMessageWidget = Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            margin:
            const EdgeInsets.symmetric(vertical: 10.0, horizontal: 48.0),
            decoration: BoxDecoration(
              color: theme.cardColor.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(12),
              border: _highlightedMessageId == message.id
                  ? Border.all(
                  color: Colors.yellowAccent, width: 2.5) // 🌟 這裡加上邊框發光！
                  : null,
            ),
            child: Text(
              message.text,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontStyle: FontStyle.italic,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
              ),
            ),
          );
          // ===============================
// 聊天泡泡文青版：替換 _buildMessageList() 內
// `} else { final isUserMessage = sender == 'user'; ... }`
// 到 selection mode 前的整段。
// 不更動訊息資料、長按、多選、圖片/語音功能。
// ===============================

        } else {
          final bool isUserMessage = sender == 'user';
          final Color primary = theme.colorScheme.primary;
          final Color onSurface = theme.colorScheme.onSurface;

          // AI 頭像：縮一點，外面加很淡的主題色細框。
          final Widget avatar = Container(
            width: 38,
            height: 38,
            padding: const EdgeInsets.all(1.4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: primary.withValues(alpha: 0.22),
                width: 1,
              ),
            ),
            child: CircleAvatar(
              radius: 17,
              backgroundImage:
              _getAvatarProvider(_currentCharacter.avatarPath),
              onBackgroundImageError: (_, __) {},
              backgroundColor:
              theme.colorScheme.surfaceContainerHighest,
            ),
          );

          Widget messageContent;

          if (type == 'callEnded') {
            final primary = theme.colorScheme.primary;

            messageContent = Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context).width * 0.68,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: Color.alphaBlend(
                  primary.withValues(alpha: 0.08),
                  theme.colorScheme.surface,
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(6),
                  topRight: Radius.circular(18),
                  bottomLeft: Radius.circular(18),
                  bottomRight: Radius.circular(18),
                ),
                border: Border.all(
                  color: primary.withValues(alpha: 0.16),
                  width: 1,
                ),
              ),
              child: Text(
                message.text,
                style: GoogleFonts.notoSerifTc(
                  fontSize: 14,
                  height: 1.55,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.78),
                ),
              ),
            );
          } else if (type == 'text') {
            // 玩家改成「淡主題色泡泡＋深色文字」，
            // AI 則保留白/淡 surface，對話文字使用主題色。
            // 對話固定黑色；旁白／動作跟著聊天室主題色。
            // 深色主題時玩家訊息使用高對比文字；淺色主題維持原配色。
            // 不修改 AI 文字與聊天室其他顏色。
            final bool isDarkChatTheme = theme.brightness == Brightness.dark;
            final normalStyle = TextStyle(
              color: isUserMessage && isDarkChatTheme
                  ? Colors.white
                  : Colors.black,
              fontSize: 15,
              height: 1.62,
            );

            // AI rendering splits the raw body/footer inside its own display helper.
            final displayText = message.text;

            messageContent = ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context).width * 0.88,
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 11,
                ),
                decoration: BoxDecoration(
                  color: isUserMessage
                      ? Color.alphaBlend(
                    primary.withValues(alpha: 0.18),
                    theme.colorScheme.surface.withValues(alpha: 0.94),
                  )
                      : theme.colorScheme.surface.withValues(alpha: 0.90),
                  borderRadius: isUserMessage
                      ? const BorderRadius.only(
                    topLeft: Radius.circular(18),
                    topRight: Radius.circular(6),
                    bottomLeft: Radius.circular(18),
                    bottomRight: Radius.circular(18),
                  )
                      : const BorderRadius.only(
                    topLeft: Radius.circular(6),
                    topRight: Radius.circular(18),
                    bottomLeft: Radius.circular(18),
                    bottomRight: Radius.circular(18),
                  ),
                  border: Border.all(
                    color: _highlightedMessageId == message.id
                        ? Colors.yellowAccent
                        : primary.withValues(
                      alpha: isUserMessage ? 0.28 : 0.20,
                    ),
                    width: _highlightedMessageId == message.id ? 2.5 : 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: onSurface.withValues(alpha: 0.035),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: isUserMessage
                    ? buildStyledPlayerMessage(
                  displayText,
                  theme,
                  normalStyle,
                )
                    : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildLiveStyledAiMessage(message, normalStyle),
                  ],
                ),
              ),
            );
          } else if (type == 'sticker') {
            final stickerPath = message.path.trim();

            messageContent = SizedBox(
              width: 138,
              height: 138,
              child: stickerPath.isEmpty
                  ? Center(
                child: Icon(
                  Icons.emoji_emotions_outlined,
                  size: 42,
                  color: primary.withValues(alpha: 0.38),
                ),
              )
                  : CachedNetworkImage(
                imageUrl: stickerPath,
                fit: BoxFit.contain,
                memCacheWidth: 420,
                placeholder: (_, __) => Center(
                  child: SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 1.8,
                      color: primary,
                    ),
                  ),
                ),
                errorWidget: (_, __, ___) => const SizedBox.expand(),
              ),
            );
          } else if (type == 'image') {
            final imageText = message.text.trim();
            final imagePath =
            (message.path != null && message.path!.trim().isNotEmpty)
                ? message.path!.trim()
                : message.path.trim();

            messageContent = ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context).width * 0.80,
              ),
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: isUserMessage
                      ? primary.withValues(alpha: 0.10)
                      : theme.colorScheme.surface.withValues(alpha: 0.90),
                  borderRadius: isUserMessage
                      ? const BorderRadius.only(
                    topLeft: Radius.circular(18),
                    topRight: Radius.circular(6),
                    bottomLeft: Radius.circular(18),
                    bottomRight: Radius.circular(18),
                  )
                      : const BorderRadius.only(
                    topLeft: Radius.circular(6),
                    topRight: Radius.circular(18),
                    bottomLeft: Radius.circular(18),
                    bottomRight: Radius.circular(18),
                  ),
                  border: Border.all(
                    color: _highlightedMessageId == message.id
                        ? Colors.yellowAccent
                        : primary.withValues(alpha: 0.18),
                    width: _highlightedMessageId == message.id ? 2.5 : 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: onSurface.withValues(alpha: 0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(13),
                      child: _buildChatImage(imagePath),
                    ),
                    if (imageText.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(7, 0, 7, 5),
                        child: Text(
                          imageText,
                          style: TextStyle(
                            color: onSurface.withValues(alpha: 0.86),
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          } else {
            // 語音訊息同樣套用新的淡色泡泡。
            final Color iconColor =
            isUserMessage ? primary : primary;
            final Color textColor =
            onSurface.withValues(alpha: 0.82);

            messageContent = Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: isUserMessage
                    ? primary.withValues(alpha: 0.10)
                    : theme.colorScheme.surface.withValues(alpha: 0.88),
                borderRadius: isUserMessage
                    ? const BorderRadius.only(
                  topLeft: Radius.circular(18),
                  topRight: Radius.circular(6),
                  bottomLeft: Radius.circular(18),
                  bottomRight: Radius.circular(18),
                )
                    : const BorderRadius.only(
                  topLeft: Radius.circular(6),
                  topRight: Radius.circular(18),
                  bottomLeft: Radius.circular(18),
                  bottomRight: Radius.circular(18),
                ),
                border: Border.all(
                  color: primary.withValues(alpha: 0.18),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  InkWell(
                    onTap: () => _playAudio(message.path),
                    borderRadius: BorderRadius.circular(99),
                    child: Padding(
                      padding: const EdgeInsets.all(2),
                      child: Icon(
                        Icons.play_arrow_rounded,
                        color: iconColor,
                        size: 22,
                      ),
                    ),
                  ),
                  const SizedBox(width: 7),
                  Text(
                    l10n.chat_voice_msg_label,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            );
          }

          // 時間：更淡、更小，避免搶走訊息內容。
          final Widget timeWidget = Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 5,
              vertical: 3,
            ),
            child: Text(
              _getTimeString(message.timestamp),
              style: TextStyle(
                fontSize: 9.5,
                letterSpacing: 0.2,
                color: onSurface.withValues(alpha: 0.40),
              ),
            ),
          );

          if (isUserMessage) {
            finalMessageWidget = Padding(
              padding: const EdgeInsets.fromLTRB(18, 5, 8, 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  timeWidget,
                  Flexible(child: messageContent),
                ],
              ),
            );
          } else {
            finalMessageWidget = Padding(
              padding: const EdgeInsets.fromLTRB(8, 5, 8, 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        _navigateToProfileFromChat(
                          _currentCharacter.id,
                          _currentCharacter.name,
                          _currentCharacter.avatarPath,
                        );
                      },
                      child: avatar,
                    ),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Flexible(child: messageContent),
                        timeWidget,
                      ],
                    ),
                  ),
                ],
              ),
            );
          }
        }

        // ✨✨✨ 終極包裝：截圖與多選刪除 共用選取外殼 ✨✨✨
        // 💡 總裁看這裡：我們把兩個模式包成一個變數，只要其中一個開啟，就進入選取狀態！
        final bool isSelectionMode = _isScreenshotMode || _isMultiSelectMode;

        final wrappedMessage = GestureDetector(
          behavior: HitTestBehavior.translucent, // 確保點擊空白處也能感應到
          onLongPress: () => _showMessageOptions(message), // 長按依然呼叫妳的底部選單
          onTap: () {
            // 🚩 短按：如果正在截圖或多選模式，就執行勾選/取消
            if (isSelectionMode) {
              if (mounted)
                setState(() {
                  if (isSelected) {
                    _selectedMessageIds.remove(message.id);
                    // 如果全部取消了，就自動關閉兩種模式
                    if (_selectedMessageIds.isEmpty) {
                      _isScreenshotMode = false;
                      _isMultiSelectMode = false;
                    }
                  } else {
                    _selectedMessageIds.add(message.id);
                  }
                });
              HapticFeedback.lightImpact(); // 輕微震動回饋
            }
          },
          child: Container(
            // ✨ 視覺優化：刪除模式給淡淡的紅色遮罩，截圖模式維持原本的主題色
            color: (isSelectionMode && isSelected)
                ? (_isMultiSelectMode
                ? Colors.red.withValues(alpha: 0.15)
                : theme.colorScheme.primary.withValues(alpha: 0.15))
                : Colors.transparent,
            child: Row(
              children: [
                // 📸🗑️ 選取模式下的勾選按鈕 (共用元件)
                if (isSelectionMode)
                  Padding(
                    padding: const EdgeInsets.only(left: 12.0, right: 4.0),
                    child: Icon(
                      isSelected
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      // ✨ 視覺優化：如果是刪除模式，打勾就變成警告的紅色！
                      color: isSelected
                          ? (_isMultiSelectMode
                          ? Colors.red
                          : theme.colorScheme.primary)
                          : Colors.grey,
                      size: 22,
                    ),
                  ),
                // 右側放對話內容
                Expanded(
                  child: IgnorePointer(
                    // 🚨 總裁防呆機制：在選取模式下，暫停內部元件的點擊（如頭像或語音），專心選取對話
                    ignoring: isSelectionMode,
                    child: finalMessageWidget,
                  ),
                ),
              ],
            ),
          ),
        );

        // 日期分界線也改成淡淡的主題色，不再使用黑色膠囊。
        if (showDateHeader) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface.withValues(alpha: 0.72),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: theme.colorScheme.primary.withValues(alpha: 0.12),
                      ),
                    ),
                    child: Text(
                      _getDateString(message.timestamp),
                      style: TextStyle(
                        fontSize: 11,
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.48),
                      ),
                    ),
                  ),
                ),
              ),
              wrappedMessage,
            ],
          );
        }

        return wrappedMessage;
      },
    );
  }
}

// 🗑️ 專屬記憶抹除器：從玩家專屬的 chatMessages 裡徹底刪除對話
Future<void> _deleteMessagesFromDB(
    String aiMessageId, String userMessageId) async {
  try {
    // ✨ 總裁看這裡：我們直接去跟 Firebase Auth 要現在登入的玩家 ID！
    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      debugPrint('❌ 玩家未登入，找不到 ID，無法刪除！');
      return;
    }

    final String actualUserId = currentUser.uid; // 這就是絕對正確的 ID！

    final db = FirebaseFirestore.instance;
    // 鎖定目標房間：/users/玩家ID/chatMessages/
    final chatRef =
    db.collection('users').doc(actualUserId).collection('chatMessages');

    // 殺掉 AI 的訊息
    await chatRef.doc(aiMessageId).delete();
    // 殺掉玩家的訊息
    await chatRef.doc(userMessageId).delete();

    debugPrint('✅ 成功從 Firebase 徹底抹除這兩回合的對話！');
  } catch (e) {
    debugPrint('❌ 刪除 Firebase 訊息失敗: $e');
  }
}

final RegExp _aiMessageTokenRegex = RegExp(
    // Keep numbered suggestions together, including quotes inside an option.
    r'(^[^\S\r\n]*【建議行動】[^\S\r\n]*(?:(?:\r?\n[^\S\r\n]*)+[0-9０-９]+[.．、)）][^\r\n]*)+)'
    r'|(?:「.*?」|“.*?”|"[^"\r\n]*"|（.*?）|\(.*?\))',
    multiLine: true,
    dotAll: true,
  );

// A quoted word within a sentence is not a spoken line. Prefer retaining
// ambiguous inline text over introducing a paragraph break or recoloring it.
bool _isAiStandaloneToken(String message, RegExpMatch match) {
  if (match.group(1) != null) return true;
  final token = match.group(0) ?? '';
  final lineStart = match.start == 0 ? 0 :
      message.lastIndexOf('\n', match.start - 1) + 1;
  final nextBreak = message.indexOf('\n', match.end);
  final before = message.substring(lineStart, match.start).trim();
  final after = message.substring(match.end,
      nextBreak < 0 ? message.length : nextBreak).trim();
  // Older messages may lack a verified footer boundary. Never interpret
  // emoji-led status rows or familiar labeled status values as speech.
  final firstRune = before.isEmpty ? -1 : before.runes.first;

  final startsWithEmoji =
      (firstRune >= 0x1F000 && firstRune <= 0x1FAFF) ||
          (firstRune >= 0x2600 && firstRune <= 0x27BF);

  if (startsWithEmoji ||
      before.contains('｜') ||
      RegExp(r'^(?:時間|日期|地點|心聲|好感度|狀態|心情|關係|內心|備註|旁白|想法|服裝|天氣|任務|Page)\s*[:：]', caseSensitive: false)
          .hasMatch(before)) return false;
  final isAction = token.startsWith('（') || token.startsWith('(');
  if (before.isEmpty && after.isEmpty) return true;
  if (isAction) {
    // Explicit action notation adjacent to a dialogue remains supported.
    return (before.isEmpty || RegExp(r'[」”"]$').hasMatch(before)) &&
        (after.isEmpty || RegExp(r'^[「“"]').hasMatch(after));
  }
  final hasSpeechLead = RegExp(r'[:：。！？!?」”"）)]$').hasMatch(before) ||
      RegExp(r'(?:說|問|答|喊|道|低語|呢喃|回應|回答|笑道|said|asked)$', caseSensitive: false)
          .hasMatch(before);
  final hasNextDialogue = RegExp(r'^[「“"]').hasMatch(after);
  final endsSpokenSentence = RegExp(r'[。！？!?…]\s*[」”"]$').hasMatch(token);
  // e.g. 他說：「好。」他轉身。 / 「好。」（點頭）
  // Do not split e.g. 這算是「自投羅網」的最高境界。
  final actionFollows = after.startsWith('（') || after.startsWith('(');
  return (before.isEmpty || hasSpeechLead) &&
      (after.isEmpty || hasNextDialogue || actionFollows ||
          (endsSpokenSentence && (before.isEmpty || hasSpeechLead)));
}

// Only affects rendering. Original Firestore text and AI requests are unchanged.
Widget _buildStyledAiMessage(
  BuildContext context,
  String message,
  TextStyle baseDialogueStyle, {
  bool isCasual = false,
  String creatorFooter = '',
  String footerSeparator = '\n\n',
}) {
  if (message.trim().isEmpty && creatorFooter.isEmpty) {
    return const SizedBox.shrink();
  }
  final theme = Theme.of(context);
  final isDark = theme.brightness == Brightness.dark;
  final dialogueStyle = baseDialogueStyle.copyWith(
    color: isDark ? Colors.white : Colors.black, height: 1.55,
  );
  final actionStyle = baseDialogueStyle.copyWith(
    color: isDark ? const Color(0xFFAD92CF) : theme.colorScheme.primary, height: 1.55,
  );
  final spans = <TextSpan>[];
  final matches = isCasual ? <RegExpMatch>[] : _aiMessageTokenRegex
      .allMatches(message)
      .where((match) => _isAiStandaloneToken(message, match)).toList();
  if (matches.isEmpty) {
    if (creatorFooter.isEmpty) return Text(message, style: dialogueStyle);
    if (message.isNotEmpty) spans.add(TextSpan(text: message, style: dialogueStyle));
  } else {
    final parts = <({String value, bool action, String gap})>[];
    var pendingGap = '';
    void addPart(String raw, bool action, {String? value}) {
      final leading = RegExp(r'^\s*').firstMatch(raw)?.group(0) ?? '';
      if (raw.trim().isEmpty) {
        pendingGap += raw;
        return;
      }
      final trailing = RegExp(r'\s*$').firstMatch(raw)?.group(0) ?? '';
      final content = value ?? raw.trim();
      if (content.isNotEmpty) {
        parts.add((value: content, action: action, gap: pendingGap + leading));
        pendingGap = trailing;
      } else {
        pendingGap += leading + trailing;
      }
    }
    var cursor = 0;
    for (final match in matches) {
      if (match.start > cursor) {
        addPart(message.substring(cursor, match.start), true);
      }
      final token = match.group(0) ?? '';
      final isAction = token.startsWith('（') || token.startsWith('(');
      addPart(token, isAction || match.group(1) != null,
          value: isAction ? token.substring(1, token.length - 1).trim() : null);
      cursor = match.end;
    }
    if (cursor < message.length) addPart(message.substring(cursor), true);
    bool? previousWasAction;
    for (final part in parts) {
      if (previousWasAction != null) {
        final count = '\n'.allMatches(part.gap).length;
        // Preserve intentional line breaks; only enforce a blank line between
        // genuine narration/action and spoken dialogue.
        final gap = previousWasAction != part.action
            ? (count >= 2 ? part.gap : '\n\n')
            : (part.gap.isEmpty ? '\n' : part.gap);
        spans.add(TextSpan(text: gap));
      }
      spans.add(TextSpan(text: part.value,
          style: part.action ? actionStyle : dialogueStyle));
      previousWasAction = part.action;
    }
    if (parts.isEmpty && message.isNotEmpty) {
      spans.add(TextSpan(text: message, style: dialogueStyle));
    }
  }
  // The verified creator footer is rendered literally, including punctuation,
  // quoted words, parentheses, and line breaks. Never tokenize it as dialogue.
  if (creatorFooter.isNotEmpty) {
    if (spans.isNotEmpty) spans.add(TextSpan(text: footerSeparator));
    spans.add(TextSpan(text: creatorFooter, style: actionStyle));
  }
  return Text.rich(TextSpan(children: spans));
}

// 🌟 總裁專屬：高級去殼過濾器 (Flutter 端)
String _getCleanAiMessage(String rawText) {
  // 🌟 1. 先把可能存在的 Markdown 標籤拿掉，防止干擾
  String processedText =
  rawText.replaceAll('```json', '').replaceAll('```', '').trim();

  // 🌟 2. 檢查有沒有包含 JSON 關鍵字
  if (processedText.contains('"response":')) {
    try {
      // 🌟 3. 用正則表達式把引號裡的台詞吸出來
      final regex = RegExp(r'"response"\s*:\s*"((?:[^"\\]|\\.)*)"');
      final matches = regex.allMatches(processedText);

      if (matches.isNotEmpty) {
        return matches.map((m) {
          String content = m.group(1) ?? "";
          // 把 \n 換成真正的換行，把 \" 換成真正的引號
          return content.replaceAll(r'\n', '\n').replaceAll(r'\"', '"');
        }).join('\n\n');
      }
    } catch (e) {
      // 如果解析失敗，就回傳去掉標籤的文字
      return processedText;
    }
  }

  // 🌟 4. 如果本來就是乾淨的，直接回傳
  return processedText;
}


extension AffectionLevelExtension on int {
  // ✨ 把 get 拿掉，改成需要傳入翻譯官 (l10n) 的方法
  String relationshipTitle(AppLocalizations l10n) {
    // 💖 正數區間
    if (this >= 2430) return l10n.rel_title_soulmate;
    if (this >= 1720) return l10n.rel_title_lover;
    if (this >= 550) return l10n.rel_title_ambiguous;
    if (this >= 150) return l10n.rel_title_friend;
    if (this >= 60) return l10n.rel_title_acquaintance;
    if (this >= 0) return l10n.rel_title_stranger;

    // 💔 負數區間
    if (this >= -150) return l10n.rel_title_tense;
    if (this >= -550) return l10n.rel_title_avoiding;
    if (this >= -1720) return l10n.rel_title_hostile;
    return l10n.rel_title_nemesis;
  }

  // 🎨 顏色不需要翻譯，維持原本的 get 寫法就好
  Color get titleColor {
    if (this >= 1720) return Colors.redAccent;
    if (this >= 550) return Colors.pinkAccent;
    if (this < 0) return Colors.blueGrey;
    return Colors.black87;
  }

  // ✨ 同樣把 get 拿掉，改成需要傳入翻譯官的方法
  String levelUpMessage(AppLocalizations l10n) {
    if (this >= 2430) return l10n.rel_msg_soulmate;
    if (this >= 1720) return l10n.rel_msg_lover;
    if (this >= 550) return l10n.rel_msg_ambiguous;
    if (this >= 150) return l10n.rel_msg_friend;
    if (this >= 60) return l10n.rel_msg_acquaintance;
    return l10n.rel_msg_stranger;
  }
}

/// The chat subtree stays mounted while the background resolves. A known cached
/// background and messages appear together; a failed/slow image never blocks indefinitely.
class _ChatRoomBackgroundSurface extends StatefulWidget {
  const _ChatRoomBackgroundSurface({super.key, required this.decoration,
    required this.provider, required this.tint, required this.child});
  final BoxDecoration decoration;
  final ImageProvider? provider;
  final Color tint;
  final Widget child;

  @override
  State<_ChatRoomBackgroundSurface> createState() => _ChatRoomBackgroundSurfaceState();
}

class _ChatRoomBackgroundSurfaceState extends State<_ChatRoomBackgroundSurface> {
  ImageStream? _stream;
  ImageStreamListener? _listener;
  Timer? _deadline;
  bool _initializing = true;
  bool _waiting = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initializing) {
      _initializing = false;
      _waitForInitialImage();
    }
  }

  @override
  void didUpdateWidget(covariant _ChatRoomBackgroundSurface oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.provider != widget.provider) {
      // A deliberate change or remote update must not hide an already usable chat.
      _releaseListener();
      _waiting = false;
    }
  }

  void _waitForInitialImage() {
    final provider = widget.provider;
    if (provider == null) return;
    _waiting = true;
    try {
      final stream = provider.resolve(createLocalImageConfiguration(context));
      _stream = stream;
      final listener = ImageStreamListener((info, synchronousCall) {
        info.dispose();
        if (synchronousCall) {
          _waiting = false;
        } else {
          _finishWaiting();
        }
      }, onError: (Object error, StackTrace? stack) {
        // Errors may also be delivered synchronously during addListener.
        if (_waiting) {
          WidgetsBinding.instance.addPostFrameCallback((_) => _finishWaiting());
        }
      });
      _listener = listener;
      stream.addListener(listener);
      if (!_waiting) {
        _releaseListener();
      } else {
        _deadline = Timer(const Duration(seconds: 2), _finishWaiting);
      }
    } catch (_) {
      _waiting = false;
      _releaseListener();
    }
  }

  void _finishWaiting() {
    if (!mounted || !_waiting) return;
    _releaseListener();
    setState(() => _waiting = false);
  }

  void _releaseListener() {
    _deadline?.cancel();
    _deadline = null;
    final listener = _listener;
    if (listener != null) _stream?.removeListener(listener);
    _listener = null;
    _stream = null;
  }

  @override
  void dispose() {
    _releaseListener();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Container(
    decoration: widget.decoration,
    child: Stack(fit: StackFit.expand, children: [
      Positioned.fill(child: ColoredBox(color: widget.provider != null
          ? widget.tint.withValues(alpha: 0.6) : Colors.transparent)),
      widget.child,
      if (_waiting) Positioned.fill(child: AbsorbPointer(child: ColoredBox(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: Center(child: CircularProgressIndicator(
          color: Theme.of(context).colorScheme.primary,
        )),
      ))),
    ]),
  );
}
