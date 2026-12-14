// SHARED_WORK_LINKS_V2
import 'package:lianlian_shiguang/l10n/app_l10n.dart';
import 'package:flutter/material.dart';
import 'package:lianlian_shiguang/screens/moment_detail_page.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:cloud_functions/cloud_functions.dart';
// ✨ 1. 導入 App Check 套件
import 'package:firebase_app_check/firebase_app_check.dart';
import 'services/purchase_service.dart';
import 'services/auth_service.dart';
import 'services/shared_work_links.dart';
import 'services/push_device_binding.dart';
import 'screens/onboarding_page.dart';
import 'screens/login_page.dart';
import 'screens/main_page.dart';
import 'screens/brand_startup_overlay.dart';
import 'screens/chat_page.dart';
import 'page/announcement_page.dart';
import 'services/theme_notifier.dart';
import 'services/account_preferences_sync.dart';
import 'firebase_options.dart';
import 'services/locale_notifier.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
// 🌟 修改這裡：只保留一個數據來源，並給它一個別名
import 'dart:async';
import 'screens/character_model.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'services/reminder_notification_service.dart';
import 'package:home_widget/home_widget.dart';
import 'screens/notification_list_page.dart';
import 'screens/world_chat_memos_page.dart';
import 'screens/world_chat_page.dart';
import 'screens/role_agreement_incoming_page.dart';
import 'services/role_agreement_native_calls.dart';

// 僅供本機 Web Debug 測試，正式版與一般 Debug 皆維持原本 Firebase 連線。
const bool _worldEmulatorRequested = bool.fromEnvironment(
  'WORLD_EMULATOR_TEST', defaultValue: false,
);
final bool _worldEmulatorEnabled = kIsWeb && kDebugMode && _worldEmulatorRequested;

String? globalActiveCharacterId;
RemoteMessage? _pendingRoleAgreementTap;
RemoteMessage? _pendingRegularChatTap;
String? _lastRoleAgreementTapId;
StreamSubscription<dynamic>? _earlyRoleAgreementSubscription;
final Map<String, Map<String, dynamic>> _pendingNativeAccepts = {};
final Set<String> _handledNativeAccepts = {};
bool _nativeAcceptOpening = false;
// A verified incoming call must not wait behind decorative startup animation.
VoidCallback? _dismissStartupForIncomingCall;
String? _nativeAcceptPageId;

// Native decline can arrive before Firebase/Auth initialization. Keep a bounded
// in-process queue; if the OS kills the process, server expiry is authoritative.
class _NativeDeclinePending {
  _NativeDeclinePending(this.extra, this.uid);
  final Map<String, dynamic> extra;
  String? uid;
  final DateTime receivedAt = DateTime.now();
  int attempts = 0;
}
final Map<String, _NativeDeclinePending> _pendingNativeDeclines = {};
bool _nativeDeclineFlushing = false;
Timer? _nativeDeclineRetry;

void _queueNativeDecline(Map<String, dynamic> extra) {
  final timeout = RoleAgreementNativeCalls.validTimeoutData(extra);
  if (!timeout && !RoleAgreementNativeCalls.validData(extra)) return;
  final id = timeout ? '${extra['nativeCallId']}' : '${extra['agreementId']}';
  if (timeout) {
    // Ignore stale timeout emitted after OS acceptance or confirmation navigation.
    final acceptedIds = <String>{..._pendingNativeAccepts.keys,
      ..._handledNativeAccepts, if (_nativeAcceptPageId != null) _nativeAcceptPageId!};
    if (acceptedIds.any((a) => RoleAgreementNativeCalls.callIdFor(a) == id)) return;
  } else {
    _pendingNativeAccepts.remove(id);
    _handledNativeAccepts.add(id);
  }
  if (_pendingNativeDeclines.length >= 32 && !_pendingNativeDeclines.containsKey(id)) {
    _pendingNativeDeclines.remove(_pendingNativeDeclines.keys.first);
  }
  _pendingNativeDeclines.putIfAbsent(id, () => _NativeDeclinePending(
      Map<String, dynamic>.from(extra), Firebase.apps.isEmpty
          ? null : FirebaseAuth.instance.currentUser?.uid));
  debugPrint('[RA] native decline queued');
  unawaited(_flushNativeDeclines());
}

Future<void> _flushNativeDeclines() async {
  if (_nativeDeclineFlushing || _pendingNativeDeclines.isEmpty || Firebase.apps.isEmpty) return;
  final uid = FirebaseAuth.instance.currentUser?.uid;
  if (uid == null) return;
  _nativeDeclineRetry?.cancel();
  _nativeDeclineRetry = null;
  _nativeDeclineFlushing = true;
  try {
    for (final entry in _pendingNativeDeclines.entries.toList()) {
      final pending = entry.value;
      if (pending.uid != null && pending.uid != uid ||
          DateTime.now().difference(pending.receivedAt) > const Duration(minutes: 2) ||
          pending.attempts >= 4) {
        _pendingNativeDeclines.remove(entry.key);
        continue;
      }
      if (FirebaseAuth.instance.currentUser?.uid != uid) break;
      pending.uid = uid;
      pending.attempts++;
      try {
        await RoleAgreementNativeCalls.reportDecline(pending.extra, expectedUid: uid);
        _pendingNativeDeclines.remove(entry.key);
        debugPrint('[RA] native decline confirmed');
      } on FirebaseFunctionsException catch (e) {
        // Push delivery may precede the ringing transaction. Retry that race,
        // but do not turn a rejected/accepted call into another operation.
        if (const {'not-found', 'permission-denied', 'invalid-argument'}.contains(e.code)) {
          _pendingNativeDeclines.remove(entry.key);
        }
        debugPrint('[RA] native decline deferred: ${e.code}');
      } catch (_) {
        debugPrint('[RA] native decline deferred');
      }
    }
  } finally {
    _nativeDeclineFlushing = false;
    _pendingNativeDeclines.removeWhere((_, p) => p.attempts >= 4 ||
        DateTime.now().difference(p.receivedAt) > const Duration(minutes: 2));
    if (_pendingNativeDeclines.isNotEmpty && FirebaseAuth.instance.currentUser != null) {
      _nativeDeclineRetry = Timer(const Duration(seconds: 2), () {
        unawaited(_flushNativeDeclines());
      });
    }
  }
}

void _queueNativeAccept(Map<String, dynamic> extra) {
  if (!RoleAgreementNativeCalls.validData(extra)) return;
  final id = '${extra['agreementId']}';
  if (_handledNativeAccepts.contains(id) || _nativeAcceptPageId == id) return;
  _pendingNativeDeclines.remove(RoleAgreementNativeCalls.callIdFor(id));
  if (_pendingNativeAccepts[id]?['nativeAcceptEvent'] == true &&
      extra['nativeAcceptEvent'] != true) return;
  _pendingNativeAccepts[id] = Map<String, dynamic>.from(extra);
  debugPrint('[RA] native accept queued');
  _flushNativeAccepts();
}

void _flushNativeAccepts() {
  if (_nativeAcceptOpening || _pendingNativeAccepts.isEmpty ||
      Firebase.apps.isEmpty) return;
  if (FirebaseAuth.instance.currentUser == null ||
      navigatorKey.currentState == null ||
      WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) return;
  _nativeAcceptOpening = true;
  WidgetsBinding.instance.addPostFrameCallback((_) async {
    try {
      final nav = navigatorKey.currentState;
      if (nav == null || FirebaseAuth.instance.currentUser == null ||
          WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed ||
          _pendingNativeAccepts.isEmpty) return;
      final entry = _pendingNativeAccepts.entries.first;
      _pendingNativeAccepts.remove(entry.key);
      if (_handledNativeAccepts.contains(entry.key)) return;
      final uid = FirebaseAuth.instance.currentUser!.uid;
      if (!_notificationRecipientMatches(entry.value, uid)) return;
      _nativeAcceptPageId = entry.key;
      final inApp = entry.value['inAppInvitation'] == true;
      final nativeEvent = entry.value['nativeAcceptEvent'] == true;
      final direct = !inApp && nativeEvent &&
          RoleAgreementNativeCalls.isPricedNativeAccept(entry.value);
      if (nativeEvent && !inApp) unawaited(_holdNativeAccept(entry.value, uid));
      _dismissStartupForIncomingCall?.call();
      debugPrint('[RA] opening incoming route; direct=$direct');
      await nav.push(MaterialPageRoute<void>(builder: (_) =>
          RoleAgreementIncomingPage(characterId: '${entry.value['characterId']}',
              agreementId: entry.key, inAppInvitation: inApp,
              nativeAcceptedWithPrice: direct, expectedUid: uid,
               previewName: '${entry.value['characterName'] ?? ''}',
               previewAvatarUrl: RoleAgreementNativeCalls.safeAvatarUrl(
                   entry.value['characterAvatarUrl'] ?? entry.value['characterAvatarPath']),
              onMissed: inApp ? (reason) => _queueNativeDecline(
                  {...entry.value, 'action': reason}) : null)));
      _handledNativeAccepts.add(entry.key);
    } catch (error) {
      debugPrint('[RA] native accept navigation failed: $error');
    } finally {
      _nativeAcceptPageId = null;
      _nativeAcceptOpening = false;
      if (_pendingNativeAccepts.isNotEmpty) _flushNativeAccepts();
    }
  });
  WidgetsBinding.instance.ensureVisualUpdate();
}

Future<void> _holdNativeAccept(Map<String, dynamic> extra, String uid) async {
  for (var i = 0; i < 3; i++) {
    if (FirebaseAuth.instance.currentUser?.uid != uid) return;
    try {
      await RoleAgreementNativeCalls.reportDecline(
          {...extra, 'action': 'nativeAccepted'}, expectedUid: uid);
      return;
    } on FirebaseFunctionsException catch (e) {
      if (const {'not-found','permission-denied','invalid-argument'}.contains(e.code)) return;
    } catch (_) {}
    await Future<void>.delayed(const Duration(seconds: 1));
  }
}

Future<void> _recoverNativeAccepts() async {
  await RoleAgreementNativeCalls.recoverAcceptedCalls(_queueNativeAccept);
  unawaited(_flushNativeDeclines());
  _flushNativeAccepts();
}


final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
// Pending world memo navigation is held until auth and Navigator are ready.
Map<String, String>? _pendingWorldMemo;
String? _lastWorldMemoTapKey;
bool _worldMemoOpening = false;
// Keep a notification tap until Firebase Auth and the Navigator are ready.
Map<String,String>? _pendingWorldChat;
String? _lastWorldChatTapKey;
bool _worldChatOpening = false;

void _queueWorldChatNotification(RemoteMessage message) {
  final worldId = (message.data['worldId'] ?? '').toString().trim();
  final sessionId = (message.data['sessionId'] ?? '').toString().trim();
  final validId = RegExp(r'^[A-Za-z0-9_-]{1,160}$');
  if (!validId.hasMatch(worldId) || !validId.hasMatch(sessionId)) {
    debugPrint('⚠️ 開放世界推播缺少有效的 worldId / sessionId');
    return;
  }
  final key = message.messageId ?? '${worldId}_${sessionId}_${message.sentTime?.millisecondsSinceEpoch ?? 0}';
  if (_lastWorldChatTapKey == key) return;
  _lastWorldChatTapKey = key;
  _pendingWorldChat = {'worldId': worldId, 'sessionId': sessionId,
    'recipientUid': (message.data['recipientUid'] ?? '').toString()};
  _tryOpenPendingWorldChat();
}

void _tryOpenPendingWorldChat() {
  if (_worldChatOpening || _pendingWorldChat == null) return;
  final user = FirebaseAuth.instance.currentUser;
  if (user == null || navigatorKey.currentState == null) return;
  _worldChatOpening = true;
  WidgetsBinding.instance.addPostFrameCallback((_) async {
    final nav = navigatorKey.currentState;
    final target = _pendingWorldChat;
    if (nav == null || target == null || FirebaseAuth.instance.currentUser == null) {
      _worldChatOpening = false;
      return;
    }
    _pendingWorldChat = null;
    try {
      // Open the exact room. WorldChatPage checks its sessionId against the
      // callable result; the server enforces room ownership before loading.
      // Do not issue an extra client Firestore room read (rules may deny it).
      if (FirebaseAuth.instance.currentUser?.uid != user.uid ||
          !_notificationRecipientMatches(target, user.uid)) return;
      nav.pushAndRemoveUntil(
        MaterialPageRoute<void>(builder: (_) => WorldChatPage(
          worldId: target['worldId']!, sessionId: target['sessionId']!,
        )),
        (route) => route.isFirst,
      );
    } catch (error) {
      debugPrint('⚠️ 開放世界推播跳轉失敗：$error');
    } finally {
      _worldChatOpening = false;
      if (_pendingWorldChat != null) _tryOpenPendingWorldChat();
    }
  });
}


void _queueWorldMemoNotification(RemoteMessage message) {
  final worldId = (message.data['worldId'] ?? '').toString().trim();
  final memoId = (message.data['memoId'] ?? '').toString().trim();
  if (!RegExp(r'^[A-Za-z0-9_-]{1,160}$').hasMatch(worldId) ||
      !RegExp(r'^[A-Za-z0-9]{1,100}$').hasMatch(memoId)) {
    debugPrint('⚠️ 世界備忘錄通知參數不正確');
    return;
  }
  final key = message.messageId ?? '${worldId}_${memoId}_${message.sentTime?.millisecondsSinceEpoch ?? 0}';
  if (_lastWorldMemoTapKey == key) return;
  _lastWorldMemoTapKey = key;
  _pendingWorldMemo = {'worldId': worldId, 'memoId': memoId,
    'recipientUid': (message.data['recipientUid'] ?? '').toString()};
  _tryOpenPendingWorldMemo();
}

void _tryOpenPendingWorldMemo() {
  if (_worldMemoOpening || _pendingWorldMemo == null) return;
  if (FirebaseAuth.instance.currentUser == null) return;
  if (navigatorKey.currentState == null) return;
  _worldMemoOpening = true;
  WidgetsBinding.instance.addPostFrameCallback((_) async {
    final nav = navigatorKey.currentState;
    final target = _pendingWorldMemo;
    _pendingWorldMemo = null;
    if (nav == null || target == null || FirebaseAuth.instance.currentUser == null) {
      _pendingWorldMemo ??= target;
      _worldMemoOpening = false;
      return;
    }
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null || !_notificationRecipientMatches(target, uid)) return;
      // The callable on this page checks the current player's world access.
      // Open the memo list only; keep the app's root page for Back navigation.
      // Remove intermediate chat/world routes if notification was tapped in-app.
      await nav.pushAndRemoveUntil(
        MaterialPageRoute<void>(builder: (_) => WorldChatMemosPage(
          worldId: target['worldId']!, worldName: '世界觀',
        )),
            (route) => route.isFirst,
      );
    } catch (error) {
      debugPrint('⚠️ 世界備忘錄跳轉失敗：$error');
    } finally {
      _worldMemoOpening = false;
      if (_pendingWorldMemo != null) _tryOpenPendingWorldMemo();
    }
  });
}


const AndroidNotificationChannel channel = AndroidNotificationChannel(
  'high_importance_channel',
  '聊天訊息通知',
  description: '用於接收角色的最新回覆與遊戲提醒。',
  importance: Importance.max,
);

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // ROLE_AGREEMENT_BACKGROUND_CALL_V1
  // OS-rendered notification payloads cannot be retracted here. This guard
  // protects app-handled data messages and prevents cross-account CallKit.
  if (message.data['type'] == 'role_agreement_call') {
    final user = FirebaseAuth.instance.currentUser ?? await FirebaseAuth.instance
        .authStateChanges().first.timeout(const Duration(seconds: 4), onTimeout: () => null);
    if (user == null || !await _verifyAgreementNotification(message.data, user.uid)) return;
  }
  final roleAgreementType = (message.data['type'] ?? '').toString();
  if (roleAgreementType == 'role_agreement_call' &&
      !kIsWeb &&
      defaultTargetPlatform == TargetPlatform.android) {
    try {
      await RoleAgreementNativeCalls.showFromRemoteMessage(message);
      debugPrint('Background role agreement call forwarded to CallKit');
    } catch (error, stackTrace) {
      debugPrint('Background role agreement call failed: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
    return;
  }
  print("👻 [背景小精靈] 成功攔截到背景通知: ${message.notification?.title}");
  if (RoleAgreementNativeCalls.validData(message.data)) {
    try { await RoleAgreementNativeCalls.showFromRemoteMessage(message); }
    catch (e) { debugPrint('原生來電顯示失敗：$e'); }
  }
}

// ==========================================
// 🚀 程式進入點
// ==========================================

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedWorkLinks.init();

  // Subscribe before Firebase initialization to reduce cold-start event loss.
  if (RoleAgreementNativeCalls.supported) {
    _earlyRoleAgreementSubscription = RoleAgreementNativeCalls.listen(
      onAccept: _queueNativeAccept,
      onDecline: _queueNativeDecline,
    );
  }

  FirebaseMessaging.onBackgroundMessage(
    _firebaseMessagingBackgroundHandler,
  );

  // Let Flutter paint the animated startup while Firebase initializes.
  runApp(const _BootstrapApp());
}

class _BootstrapApp extends StatefulWidget {
  const _BootstrapApp();

  @override
  State<_BootstrapApp> createState() => _BootstrapAppState();
}

class _BootstrapAppState extends State<_BootstrapApp> {
  late Future<void> _initializeFuture;
  Future<void>? _coreInFlight;
  bool _landingReady = false;
  bool _showStartup = true;
  int _startupAttempt = 0;

  @override
  void initState() {
    super.initState();
    _dismissStartupForIncomingCall = _finishStartup;
    _initializeFuture = _startCore();
  }

  // A timeout does not cancel Firebase initialization. A retry waits on the
  // same in-flight operation rather than launching competing initializations.
  Future<void> _startCore() {
    final operation = _coreInFlight ??= _initializeCore();
    unawaited(operation.then<void>((_) {
      if (identical(_coreInFlight, operation)) _coreInFlight = null;
    }, onError: (Object error, StackTrace stack) {
      if (identical(_coreInFlight, operation)) _coreInFlight = null;
    }));
    return operation.timeout(const Duration(seconds: 25));
  }

  void _markLandingReady() {
    if (!mounted || _landingReady) return;
    setState(() => _landingReady = true);
  }

  void _finishStartup() {
    if (!mounted || !_showStartup) return;
    setState(() => _showStartup = false);
  }

  @override
  void dispose() {
    _dismissStartupForIncomingCall = null;
    super.dispose();
  }

  Future<void> _initializeCore() async {
    final stopwatch = Stopwatch()..start();

    try {
      final normalOptions = DefaultFirebaseOptions.currentPlatform;
      // Firebase 專案 ID 與 Emulator CLI 的 --project 一致，避免誤打到正式專案。
      // APP_ID（Firestore artifacts 的文件 ID）保持原有值，不在此更動。
      final options = _worldEmulatorEnabled
          ? FirebaseOptions(
              apiKey: normalOptions.apiKey,
              appId: normalOptions.appId,
              messagingSenderId: normalOptions.messagingSenderId,
              projectId: 'lianlian-shiguang-test',
              authDomain: normalOptions.authDomain,
              storageBucket: normalOptions.storageBucket,
            )
          : normalOptions;
      await Firebase.initializeApp(options: options);
      if (_worldEmulatorEnabled) {
        await FirebaseAuth.instance.useAuthEmulator('127.0.0.1', 9099);
        FirebaseFirestore.instance.useFirestoreEmulator('127.0.0.1', 8080);
        FirebaseFunctions.instanceFor(region: 'asia-east1')
            .useFunctionsEmulator('127.0.0.1', 5001);
        await FirebaseStorage.instance.useStorageEmulator('127.0.0.1', 9199);
        debugPrint('🧪 WORLD_EMULATOR_TEST 啟用：Auth/Firestore/Functions/Storage 均使用本機 Emulator');
      }

      stopwatch.stop();
      debugPrint(
        '⚡ Firebase 核心初始化完成：${stopwatch.elapsedMilliseconds} ms',
      );
    } catch (e, stackTrace) {
      stopwatch.stop();
      debugPrint(
        '❌ Firebase 核心初始化失敗：$e '
            '(${stopwatch.elapsedMilliseconds} ms)',
      );
      debugPrintStack(stackTrace: stackTrace);
      rethrow;
    }
  }

  void _retryInitialization() {
    setState(() {
      _landingReady = false;
      _showStartup = true;
      _startupAttempt++;
      _initializeFuture = _startCore();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _initializeFuture,
      builder: (context, snapshot) {
        final coreReady = snapshot.connectionState == ConnectionState.done &&
            !snapshot.hasError;
        if (snapshot.connectionState == ConnectionState.done && snapshot.hasError) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
              Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
              Locale('en', ''),
              Locale('ja', ''), Locale('ko', ''), Locale('vi', ''),
              Locale('id', ''), Locale('th', ''), Locale('ar', ''),
              Locale('fr', ''), Locale('ms', ''), Locale('es', ''),
              Locale('hi', ''), Locale('pt', ''),
            ],
            home: _StartupErrorPage(
              onRetry: _retryInitialization,
            ),
          );
        }

        Widget app = const SizedBox.expand();
        if (coreReady) {
          // Providers and Navigator mount only after Firebase is safe to use.
        app = MultiProvider(
          providers: [
            ChangeNotifierProvider(
              create: (_) => ThemeNotifier(),
            ),
            ChangeNotifierProvider(
              create: (_) => LocaleNotifier(),
            ),
            ChangeNotifierProvider(
              lazy: false, // App 啟動即監聽，無需先進商店。
              create: (_) {
                final service = PurchaseService();
                if (!_worldEmulatorEnabled) service.initialize();
                return service;
              },
            ),
          ],
          child: MyApp(onStartupReady: _markLandingReady),
        );
        }

        // Keep the app mounted underneath the overlay; never replace its route
        // tree when the animation finishes or when theme/locale changes.
        return Stack(
          alignment: Alignment.center,
          fit: StackFit.expand,
          children: [
            ExcludeSemantics(
              excluding: _showStartup,
              child: ExcludeFocus(
                excluding: _showStartup,
                child: AbsorbPointer(absorbing: _showStartup, child: app),
              ),
            ),
            if (_showStartup)
              BrandStartupOverlay(
                key: ValueKey(_startupAttempt),
                coreReady: coreReady,
                landingReady: _landingReady,
                onFinished: _finishStartup,
              ),
          ],
        );
      },
    );
  }
}

class _StartupErrorPage extends StatelessWidget {
  final VoidCallback onRetry;

  const _StartupErrorPage({
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.cloud_off_rounded,
                  size: 48,
                  color: Color(0xFF8D7DB5),
                ),
                SizedBox(height: 18),
                Text(
                  AppLocalizations.of(context)!.recommendation_load_failed,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.6,
                    color: Color(0xFF5F596C),
                  ),
                ),
                SizedBox(height: 18),
                OutlinedButton(
                  onPressed: onRetry,
                  child: Text(
                    AppLocalizations.of(context)!.recommendation_reload,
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

Future<void> _initializeBackgroundServices() async {
  // Start App Check before unrelated notification initialization.
  final appCheck = _activateAppCheck();
  try {
    await ReminderNotificationService.initialize().timeout(
      const Duration(seconds: 10),
    );
  } on TimeoutException {
    debugPrint('⚠️ 通知服務初始化逾時');
  } catch (e, stackTrace) {
    debugPrint('❌ 通知服務初始化失敗：$e');
    debugPrintStack(stackTrace: stackTrace);
  }

  await appCheck;
}

Future<void> _activateAppCheck() async {
  if (kIsWeb && kDebugMode) {
    debugPrint('ℹ️ Web Debug 模式，略過 Firebase App Check');
    return;
  }

  try {
    await FirebaseAppCheck.instance.activate(
      providerWeb: ReCaptchaV3Provider(
        '6LfGqrYsAAAAAJfkhg30_VdjJmfDIWo40I9-izIO',
      ),
      providerAndroid: kReleaseMode
          ? AndroidPlayIntegrityProvider()
          : AndroidDebugProvider(),
      providerApple: kReleaseMode
          ? AppleDeviceCheckProvider()
          : AppleDebugProvider(),
    ).timeout(
      const Duration(seconds: 15),
    );
    debugPrint('✅ Firebase App Check 初始化成功');
  } on TimeoutException {
    debugPrint('⚠️ Firebase App Check 初始化逾時');
  } catch (e, stackTrace) {
    debugPrint('❌ Firebase App Check 初始化失敗：$e');
    debugPrintStack(stackTrace: stackTrace);
  }
}

// ==========================================
// 📱 MyApp 主架構
// ==========================================
class MyApp extends StatefulWidget {
  const MyApp({super.key, this.onStartupReady});

  final VoidCallback? onStartupReady;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  StreamSubscription<Uri?>? _homeWidgetClickSubscription;
  StreamSubscription<dynamic>? _roleAgreementNativeEventSubscription;
  String? _lastHomeWidgetLaunchUri;
  DateTime? _lastHomeWidgetLaunchAt;
  String? _lastSyncedNotificationLocale;
  AccountPreferencesSync? _accountSync;
  StreamSubscription<User?>? _accountAuthSubscription;
  bool _accountSyncInitialized = false;
  String? _lastReadyUid;

  void _onInteractiveLoginChanged() {
    if (!AuthService.interactiveLogin.value && mounted) {
      _onAccountAuthChanged(FirebaseAuth.instance.currentUser);
    }
  }

  void _onAccountAuthChanged(User? user) {
    if (AuthService.interactiveLogin.value) return;
    _accountSync?.bindAccount(user?.uid);
    if (user == null) {
      PushDeviceBinding.clearReadyAccount();
      _pendingRegularChatTap = null;
      _pendingRoleAgreementTap = null;
      _pendingWorldChat = null;
      _pendingWorldMemo = null;
      _pendingNativeAccepts.clear();
      _pendingNativeDeclines.clear();
      _lastReadyUid = null;
      _lastSyncedNotificationLocale = null;
      return;
    }
    if (_lastReadyUid == user.uid) return;
    _lastReadyUid = user.uid;
    _tryOpenPendingWorldMemo();
    _tryOpenPendingWorldChat();
    unawaited(RoleAgreementNativeCalls.registerIosVoipToken());
    _flushRoleAgreementTap();
    _flushRegularChatTap();
    unawaited(_recoverNativeAccepts());
    if (!_worldEmulatorEnabled) {
      _updateUserStatus(true);
      unawaited(_recordDailyAppActivity());
      unawaited(_syncNotificationLocale(context.read<LocaleNotifier>().locale));
      if (!kIsWeb) {
        unawaited(_syncReadyFcmToken(user.uid));
      }
    }
  }

  String _notificationLocaleCode(Locale locale) {
    if (locale.languageCode == 'zh') {
      if (locale.scriptCode?.toLowerCase() == 'hans' ||
          locale.countryCode == 'CN' ||
          locale.countryCode == 'SG') {
        return 'zh_Hans';
      }
      return 'zh_Hant';
    }
    return locale.languageCode;
  }

  Future<void> _syncNotificationLocale(Locale locale) async {
    if (AuthService.interactiveLogin.value) return;
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final code = _notificationLocaleCode(locale);
    if (_lastSyncedNotificationLocale == code) return;

    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .update({
        'notificationLocale': code,
        'notificationLocaleUpdatedAt': FieldValue.serverTimestamp(),
      });

      _lastSyncedNotificationLocale = code;
      debugPrint('✅ 通知語系已同步：$code');
    } catch (e) {
      debugPrint('⚠️ 通知語系同步失敗：$e');
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_accountSyncInitialized) return;
    _accountSyncInitialized = true;
    // Delay account sync until Navigator has mounted its initial route.
    // Remote theme/locale updates can otherwise rebuild MaterialApp during startup.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _accountSync != null) return;
      _accountSync = AccountPreferencesSync(
        context.read<ThemeNotifier>(),
        context.read<LocaleNotifier>(),
      );
      _accountAuthSubscription = FirebaseAuth.instance.authStateChanges().listen(_onAccountAuthChanged);
    });
  }

  @override
  void initState() {
    super.initState();


    WidgetsBinding.instance.addObserver(this);
    AuthService.interactiveLogin.addListener(_onInteractiveLoginChanged);
    _roleAgreementNativeEventSubscription = _earlyRoleAgreementSubscription;

    _homeWidgetClickSubscription =
        HomeWidget.widgetClicked.listen(_handleHomeWidgetLaunch);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      // 這些都不是顯示首頁的必要條件，全部留在第一幀之後背景處理。
      unawaited(_initializeAfterAppStarted());
      unawaited(RoleAgreementNativeCalls.registerIosVoipToken());
      unawaited(_checkInitialHomeWidgetLaunch());
      _tryOpenPendingWorldChat();
      _flushRoleAgreementTap();
      _flushRegularChatTap();
      unawaited(_recoverNativeAccepts());

      unawaited(
        _initializeBackgroundServices().catchError((e, stackTrace) {
          debugPrint('❌ 背景服務初始化失敗：$e');
          debugPrintStack(stackTrace: stackTrace);
        }),
      );
    });
  }

  @override
  void dispose() {
    AuthService.interactiveLogin.removeListener(_onInteractiveLoginChanged);
    _accountAuthSubscription?.cancel();
    _accountSync?.dispose();
    _homeWidgetClickSubscription?.cancel();
    _roleAgreementNativeEventSubscription?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _syncReadyFcmToken(String uid) async {
    await PushDeviceBinding.readyForAccount(uid);
  }

  Future<void> _checkInitialHomeWidgetLaunch() async {
    try {
      final uri =
      await HomeWidget.initiallyLaunchedFromHomeWidget();

      if (!mounted) return;
      _handleHomeWidgetLaunch(uri);
    } catch (error, stackTrace) {
      debugPrint('⚠️ 讀取桌面小工具啟動資訊失敗：$error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  void _handleHomeWidgetLaunch(Uri? uri) {
    if (!mounted || uri == null) return;

    if (uri.scheme != 'lianlian' ||
        uri.host != 'widget' ||
        uri.path != '/chat') {
      return;
    }

    final characterId =
        uri.queryParameters['characterId']?.trim() ?? '';

    if (characterId.isEmpty) {
      debugPrint('⚠️ 桌面小工具缺少 characterId');
      return;
    }

    final now = DateTime.now();
    final uriText = uri.toString();
    final isDuplicate =
        _lastHomeWidgetLaunchUri == uriText &&
            _lastHomeWidgetLaunchAt != null &&
            now.difference(_lastHomeWidgetLaunchAt!).inSeconds < 2;

    if (isDuplicate) return;

    _lastHomeWidgetLaunchUri = uriText;
    _lastHomeWidgetLaunchAt = now;

    if (FirebaseAuth.instance.currentUser == null) {
      debugPrint('⚠️ 玩家尚未登入，桌面小工具先停留在登入頁。');
      return;
    }

    unawaited(
      _openLatestCharacterChatFromWidget(characterId),
    );
  }

  Future<void> _openLatestCharacterChatFromWidget(
      String characterId,
      ) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || !mounted) return;

    String sessionId = '';

    try {
      final appId = const String.fromEnvironment(
        'APP_ID',
        defaultValue: 'lianlianshiguang',
      );

      final snapshot = await FirebaseFirestore.instance
          .collection('artifacts')
          .doc(appId)
          .collection('chat_sessions')
          .where(
        'userId',
        isEqualTo: user.uid,
      )
          .get();

      final matchingDocs = snapshot.docs.where((doc) {
        final data = doc.data();

        return data['characterId']
            ?.toString()
            .trim() ==
            characterId;
      }).toList();

      if (matchingDocs.isNotEmpty) {
        // 跟聊天室首頁同一套邏輯：
        // 同角色有多個聊天室時，以 lastActivity 最新者為準。
        matchingDocs.sort((a, b) {
          final aData = a.data();
          final bData = b.data();

          final Timestamp? aTime =
          aData['lastActivity'] as Timestamp?;
          final Timestamp? bTime =
          bData['lastActivity'] as Timestamp?;

          if (aTime == null && bTime == null) return 0;
          if (aTime == null) return 1;
          if (bTime == null) return -1;

          return bTime.compareTo(aTime);
        });

        sessionId = matchingDocs.first.id;
      }
    } catch (error, stackTrace) {
      debugPrint(
        '⚠️ 桌面小工具尋找角色最新聊天室失敗：$error',
      );
      debugPrintStack(stackTrace: stackTrace);
    }

    if (!mounted) return;

    // 如果這個角色真的還沒有聊天室，才交給既有 route
    // 使用 session_$characterId 建立／載入預設聊天室。
    navigatorKey.currentState?.pushNamedAndRemoveUntil(
      '/chat',
          (route) => route.isFirst,
      arguments: {
        'characterId': characterId,
        'sessionId': sessionId,
      },
    );
  }

  @override
  void didChangeAppLifecycleState(
      AppLifecycleState state,
      ) {
    if (AuthService.interactiveLogin.value) return;
    if (state ==
        AppLifecycleState.resumed) {
      _updateUserStatus(true);
      if (!_worldEmulatorEnabled) {
        final uid = FirebaseAuth.instance.currentUser?.uid;
        if (uid != null && uid == _lastReadyUid) {
          unawaited(PushDeviceBinding.refresh());
        }
      }
      _flushRoleAgreementTap();
      _flushRegularChatTap();
      _flushNativeAccepts();
      unawaited(_recoverNativeAccepts());
      // Native accept persistence may complete just after resume.
      unawaited(Future<void>.delayed(const Duration(milliseconds: 700), () async {
        if (mounted) await _recoverNativeAccepts();
      }));

      unawaited(
        _recordDailyAppActivity(),
      );
    } else {
      _updateUserStatus(false);
    }
  }

  void _updateUserStatus(bool isOnline) {
    if (AuthService.interactiveLogin.value) return;
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      FirebaseFirestore.instance.collection('users').doc(user.uid).update({
        'isOnline': isOnline,
      }).catchError((e) => print("更新在線狀態失敗: $e"));
    }
  }

  Future<void> _recordDailyAppActivity() async {
    if (AuthService.interactiveLogin.value) return;
    final user =
        FirebaseAuth.instance.currentUser;

    if (user == null) {
      return;
    }

    try {
      final functions =
      FirebaseFunctions.instanceFor(
        region: 'asia-east1',
      );

      final callable =
      functions.httpsCallable(
        'recordDailyAppActivity',
        options: HttpsCallableOptions(
          timeout:
          const Duration(seconds: 20),
        ),
      );

      await callable.call();

      debugPrint(
        '📈 今日玩家活躍已記錄',
      );
    } on FirebaseFunctionsException catch (
    error,
    stackTrace
    ) {
      // 統計失敗不能影響玩家正常使用 App
      debugPrint(
        '⚠️ 今日活躍埋點失敗：'
            '${error.code} '
            '${error.message}',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );
    } catch (error, stackTrace) {
      debugPrint(
        '⚠️ 今日活躍埋點異常：'
            '$error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> _initializeAfterAppStarted() async {
    // 本機測試時不啟動推播、線上活動統計與登入狀態更新。
    if (_worldEmulatorEnabled) return;
    // Auth listener handles authenticated activity/status once per account.
    // Push setup remains independent.

    unawaited(
      setupPushNotifications()
          .timeout(const Duration(seconds: 15))
          .catchError((e, stackTrace) {
        debugPrint('⚠️ 推播初始化失敗或逾時：$e');
        debugPrintStack(stackTrace: stackTrace);
      }),
    );

  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<ThemeNotifier, LocaleNotifier>(
      builder: (context, themeNotifier, localeNotifier, child) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            unawaited(
              _syncNotificationLocale(localeNotifier.locale),
            );
          }
        });

        return MaterialApp(
          navigatorKey: navigatorKey,
          title: '戀戀拾光',
          theme: themeNotifier.currentThemeData,
          builder: (context, child) {
            final mediaQuery = MediaQuery.of(context);

            return MediaQuery(
              data: mediaQuery.copyWith(
                // 桌面網頁加大字級；手機 / 平板保持原有玩家設定。
                textScaler: TextScaler.linear(themeNotifier.fontScale *
                    (kIsWeb && mediaQuery.size.width >= 900 ? 1.18 : 1.0)),
              ),
              child: child ?? const SizedBox.shrink(),
            );
          },
          locale: localeNotifier.locale,
          debugShowCheckedModeBanner: false,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
            Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
            Locale('en', ''),
            Locale('ja', ''), Locale('ko', ''), Locale('vi', ''),
            Locale('id', ''), Locale('th', ''), Locale('ar', ''),
            Locale('fr', ''), Locale('ms', ''), Locale('es', ''),
            Locale('hi', ''), Locale('pt', ''),
          ],

          routes: {
            '/login': (context) => const LoginPage(),
            '/main': (context) => const MainPage(),
          },

          onGenerateRoute: (settings) {
            if (settings.name == '/chat') {
              final Map<String, dynamic>? args = settings.arguments as Map<String, dynamic>?;
              final String charId = args?['characterId'] ?? "default_id";
              final String sessionId = args?['sessionId'] ?? "";
              final bool existingRoomOnly = args?['existingRoomOnly'] == true;

              return MaterialPageRoute(
                builder: (context) => ChatLoaderWrapper(
                  charId: charId,
                  sessionId: existingRoomOnly ? sessionId :
                      (sessionId.isNotEmpty ? sessionId : "session_$charId"),
                  existingRoomOnly: existingRoomOnly,
                ),
              );
            }
            return null;
          },


          // 🏠 把 FutureBuilder 換成這個完美放權版！
          // Keep the root route widget stable during theme/locale sync.
          home: _AuthLandingPage(onStartupReady: widget.onStartupReady),
        );
      },
    );
  }
}

// Keep one auth subscription and the same LoginPage mounted until the
// interactive login has completed account checks and legal consent.
class _AuthLandingPage extends StatefulWidget {
  const _AuthLandingPage({this.onStartupReady});

  final VoidCallback? onStartupReady;

  @override
  State<_AuthLandingPage> createState() => _AuthLandingPageState();
}

class _AuthLandingPageState extends State<_AuthLandingPage> {
  late final Stream<User?> _authStream;
  String? _approvedUid;
  bool _onboarding = false;
  bool _requiresInteractiveApproval = false;
  bool _startupReadyReported = false;

  void _reportStartupReady() {
    if (_startupReadyReported || !mounted) return;
    _startupReadyReported = true;
    widget.onStartupReady?.call();
  }

  Widget _reportAfterFrame(Widget page) {
    if (!_startupReadyReported) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _reportStartupReady();
      });
    }
    return page;
  }

  @override
  void initState() {
    super.initState();
    _authStream = FirebaseAuth.instance.authStateChanges();
    AuthService.interactiveLogin.addListener(_interactiveChanged);
    SharedWorkLinks.pending.addListener(_sharedWorkChanged);
  }

  void _sharedWorkChanged() {
    if (mounted) setState(() {});
  }

  void _interactiveChanged() {
    if (!mounted) return;
    setState(() {
      if (AuthService.interactiveLogin.value) {
        _requiresInteractiveApproval = true;
        _approvedUid = null;
        _onboarding = false;
      }
    });
  }

  void _completeLogin(bool isNewUser) {
    if (!mounted) return;
    setState(() {
      _approvedUid = FirebaseAuth.instance.currentUser?.uid;
      _onboarding = isNewUser;
    });
  }

  @override
  void dispose() {
    AuthService.interactiveLogin.removeListener(_interactiveChanged);
    SharedWorkLinks.pending.removeListener(_sharedWorkChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: _authStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting &&
            !AuthService.interactiveLogin.value && _approvedUid == null) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        final user = snapshot.data;
        final share = SharedWorkLinks.pending.value;
        if (user == null && !AuthService.interactiveLogin.value && share != null && !share.start) {
          return _reportAfterFrame(SharedWorkGuestPage(key: ValueKey('${share.type}:${share.id}'), target: share));
        }
        if (AuthService.interactiveLogin.value || user == null ||
            (_requiresInteractiveApproval && _approvedUid != user.uid)) {
          return _reportAfterFrame(LoginPage(onLoginComplete: _completeLogin));
        }
        if (_approvedUid == user.uid && _onboarding) {
          return _reportAfterFrame(const OnboardingPage());
        }
        return KeyedSubtree(key: ValueKey(user.uid),
          child: MainPage(onStartupReady: _reportStartupReady));
      },
    );
  }
}

// 🌟 總裁專屬：推播導航緩衝區 (保持原樣)
class ChatLoaderWrapper extends StatefulWidget {
  final String charId;
  final String sessionId;

  final bool existingRoomOnly;

  const ChatLoaderWrapper({super.key, required this.charId, required this.sessionId,
    this.existingRoomOnly = false});

  @override
  State<ChatLoaderWrapper> createState() => _ChatLoaderWrapperState();
}

class _ChatLoaderWrapperState extends State<ChatLoaderWrapper> {
  late Future<Character> _characterFuture;

  @override
  void initState() {
    super.initState();
    _characterFuture = _fetchCharacter();
  }

  Future<Character> _fetchCharacter() async {
    final firestore = FirebaseFirestore.instance;
    final appId = const String.fromEnvironment('APP_ID', defaultValue: 'lianlianshiguang');

    final root = firestore.collection('artifacts').doc(appId);
    final userId = FirebaseAuth.instance.currentUser?.uid;
    var characterId = widget.charId.trim();
    if (widget.existingRoomOnly) {
      final sessionId = widget.sessionId.trim();
      if (userId == null || sessionId.isEmpty || sessionId.contains('/')) {
        throw StateError('Notification has no authenticated room target');
      }
      final room = await root.collection('chat_sessions').doc(sessionId).get();
      if (!room.exists || room.data()?['userId'] != userId ||
          FirebaseAuth.instance.currentUser?.uid != userId) {
        throw StateError('Notification room unavailable for current account');
      }
      final actualCharacterId = (room.data()?['characterId'] ?? '').toString().trim();
      if (actualCharacterId.isEmpty || actualCharacterId.contains('/')) {
        throw StateError('Notification room has invalid character ID');
      }
      if (characterId != actualCharacterId) {
        debugPrint('⚠️ chat notification character mismatch; using verified room character');
      }
      characterId = actualCharacterId;
    }
    var doc = await root.collection('public_characters').doc(characterId).get();

    if (!doc.exists && userId != null) {
      doc = await root.collection('users').doc(userId)
          .collection('private_characters').doc(characterId).get();
    }

    if (!doc.exists) throw StateError('Chat character unavailable');
    final character = await Character.fromFirestoreAsync(doc);
    if (widget.existingRoomOnly && FirebaseAuth.instance.currentUser?.uid != userId) {
      throw StateError('Account changed while opening notification');
    }
    return character;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Character>(
      future: _characterFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return Scaffold(
            body: SafeArea(child: Center(child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(AppLocalizations.of(context)!.chat_loader_error(snapshot.error.toString())),
                IconButton(icon: const Icon(Icons.refresh), onPressed: () {
                  setState(() => _characterFuture = _fetchCharacter());
                }),
                BackButton(onPressed: () => Navigator.maybePop(context)),
              ],
            ))),
          );
        }

        return ChatPage(
          character: snapshot.data!,
          chatMode: "daily",
          sessionId: widget.sessionId,
          existingRoomOnly: widget.existingRoomOnly,
          selectedLanguage: AppLocalizations.of(context)!.ai_chat_language,
          // ✨ 最後的補給：從 snapshot.data 裡面把鑰匙拿出來！
          // 如果你的資料模型裡 ID 欄位叫 .id，這樣寫就對了：
          characterId: snapshot.data!.id,
        );
      },
    );
  }
}

// ==========================================
// 💌 推播處理函數 (保持原樣)
// ==========================================
void _flushRoleAgreementTap() {
  final message = _pendingRoleAgreementTap;
  if (message == null || navigatorKey.currentState == null ||
      FirebaseAuth.instance.currentUser == null || AuthService.interactiveLogin.value) return;
  _pendingRoleAgreementTap = null;
  _handleNotificationClick(message);
}

void _flushRegularChatTap() {
  final message = _pendingRegularChatTap;
  if (message == null || navigatorKey.currentState == null ||
      FirebaseAuth.instance.currentUser == null || AuthService.interactiveLogin.value) return;
  _pendingRegularChatTap = null;
  _handleNotificationClick(message);
}

bool _notificationRecipientMatches(Map<String, dynamic> data, String uid) {
  final recipient = (data['recipientUid'] ?? '').toString().trim();
  return recipient.isEmpty || recipient == uid;
}

Future<bool> _verifyAgreementNotification(Map<String, dynamic> data, String uid) async {
  if (!_notificationRecipientMatches(data, uid)) return false;
  final recipient = (data['recipientUid'] ?? '').toString().trim();
  if (recipient.isNotEmpty) return recipient == uid;
  // Older Android scheduler does not yet add recipientUid. Confirm its exact
  // agreement belongs to the current account before showing a native call.
  final characterId = (data['characterId'] ?? '').toString();
  final agreementId = (data['agreementId'] ?? '').toString();
  if (!RegExp(r'^[A-Za-z0-9_-]{1,160}$').hasMatch(characterId) ||
      !RegExp(r'^[a-f0-9]{64}$').hasMatch(agreementId)) return false;
  try {
    final snap = await FirebaseFirestore.instance.collection('role_agreements')
        .doc(uid).collection('characters').doc(characterId)
        .collection('items').doc(agreementId).get(const GetOptions(source: Source.server))
        .timeout(const Duration(seconds: 5));
    return snap.exists && FirebaseAuth.instance.currentUser?.uid == uid;
  } catch (_) { return false; }
}

Future<void> _openVerifiedChatNotification(String sessionId, String charId, String uid) async {
  try {
    final room = await FirebaseFirestore.instance.collection('artifacts')
        .doc('lianlianshiguang').collection('chat_sessions').doc(sessionId)
        .get(const GetOptions(source: Source.server)).timeout(const Duration(seconds: 8));
    if (!room.exists || room.data()?['userId'] != uid ||
        FirebaseAuth.instance.currentUser?.uid != uid || AuthService.interactiveLogin.value) return;
    final actualChar = (room.data()?['characterId'] ?? charId).toString();
    if (actualChar.isEmpty || actualChar.contains('/')) return;
    navigatorKey.currentState?.pushNamedAndRemoveUntil('/chat', (route) => route.isFirst,
        arguments: {'characterId': actualChar, 'sessionId': sessionId, 'existingRoomOnly': true});
  } catch (_) { debugPrint('[Push] chat notification room unavailable for current account'); }
}

Future<void> _handleNotificationClick(RemoteMessage message) async {
  final data = message.data;
  final type = (data['type'] ?? '').toString().trim();
  final uid = FirebaseAuth.instance.currentUser?.uid;
  if (uid != null && !_notificationRecipientMatches(data, uid)) {
    debugPrint('[Push] ignored notification for another account');
    return;
  }
  // Do not open private non-chat notifications on the signed-out screen.
  if (uid == null && !const {'chat','world_chat','world_memo_reminder',
      'role_agreement_call','role_agreement_reminder','global_announcement'}.contains(type)) return;
  // 相容較早版本的貼文通知欄位；以實際保存的 postId 為優先。
  final postId = [
    data['postId'],
    data['momentId'],
    data['targetPostId'],
  ].map((value) => value?.toString().trim() ?? '')
      .firstWhere((value) => value.isNotEmpty, orElse: () => '');
  debugPrint('🚨 收到推播點擊：type=$type, postId=$postId');

  if (type == 'world_chat') {
    _queueWorldChatNotification(message);
    return;
  }

  if (type == 'world_memo_reminder') {
    _queueWorldMemoNotification(message);
    return;
  }

  // 拾光約定：來電邀請需要明確點擊接聽，絕不可在推播抵達時扣款。
  if (type == 'role_agreement_call' || type == 'role_agreement_reminder') {
    if (navigatorKey.currentState == null || FirebaseAuth.instance.currentUser == null ||
        AuthService.interactiveLogin.value) {
      _pendingRoleAgreementTap = message;
      return;
    }
    final currentUid = FirebaseAuth.instance.currentUser?.uid;
    if (currentUid == null || AuthService.interactiveLogin.value ||
        !await _verifyAgreementNotification(data, currentUid) ||
        FirebaseAuth.instance.currentUser?.uid != currentUid) return;
    final dedupeKey = message.messageId ?? '${data['agreementId']}_${data['type']}';
    if (_lastRoleAgreementTapId == dedupeKey) return;
    _lastRoleAgreementTapId = dedupeKey;
    final characterId = (data['characterId'] ?? '').toString().trim();
    final agreementId = (data['agreementId'] ?? '').toString().trim();
    if (!RegExp(r'^[A-Za-z0-9_-]{1,160}$').hasMatch(characterId) ||
        !RegExp(r'^[a-f0-9]{64}$').hasMatch(agreementId)) return;
    if (type == 'role_agreement_call') {
      _queueNativeAccept({...data, 'nativeAcceptedWithPrice': false, 'nativeAcceptEvent': false, 'inAppInvitation': true});
    } else {
      final sessionId = (data['sessionId'] ?? '').toString();
      if (sessionId.isNotEmpty && !sessionId.contains('/')) {
        await _openVerifiedChatNotification(sessionId, characterId, currentUid);
      }
    }
    return;
  }

  // 聊天推播保留原本聊天室跳轉。
  if (type == 'chat') {
    final charId = (data['characterId'] ?? '').toString().trim();
    final sessionId = (data['sessionId'] ?? '').toString().trim();
    if (sessionId.isEmpty || sessionId.contains('/')) {
      debugPrint('❌ chat notification missing valid sessionId');
      return;
    }
    if (navigatorKey.currentState == null || FirebaseAuth.instance.currentUser == null ||
        AuthService.interactiveLogin.value) {
      _pendingRegularChatTap = message;
      return;
    }
    final currentUid = FirebaseAuth.instance.currentUser?.uid;
    if (currentUid != null) await _openVerifiedChatNotification(sessionId, charId, currentUid);
    return;
  }

  // 官方公告仍前往公告清單，不誤導至信箱。
  if (type == 'global_announcement') {
    navigatorKey.currentState?.push(
      MaterialPageRoute(
        builder: (context) => const AnnouncementListPage(),
      ),
    );
    return;
  }

  // 按讚、留言、追蹤創作者／角色的貼文通知：
  // 後端 sendMailboxNotification 已帶 postId，直接進入對應貼文。
  const postTypes = <String>{
    'like', 'comment', 'new_post', 'creator_moment',
    'character_moment', 'character_auto_like', 'character_auto_reply',
  };
  if (postId.isNotEmpty && postTypes.contains(type)) {
    debugPrint('📝 社交通知直接開啟貼文：$postId');
    navigatorKey.currentState?.push(
      MaterialPageRoute(
        builder: (context) => MomentDetailPage(postId: postId),
      ),
    );
    return;
  }

  // 郵件、客服、關注等非貼文通知，統一開啟新版通知列表。
  // 舊的通知若沒有 postId，也回信箱而不是打開空白貼文。
  debugPrint('📫 非貼文通知或缺少 postId，開啟新版信箱：$type');
  navigatorKey.currentState?.push(
    MaterialPageRoute(builder: (context) => const NotificationListPage()),
  );
}

Future<void> setupPushNotifications() async {
  if (kIsWeb) {
    debugPrint("🌐 網頁版：暫不初始化推播（避免 Service Worker 錯誤）");
    return;
  }

  try {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: false,
      badge: false,
      sound: false,
    );

    await messaging.requestPermission(alert: true, badge: false, sound: true);
    // ROLE_AGREEMENT_ANDROID_PERMISSION_V1
    await RoleAgreementNativeCalls.prepareAndroidIncomingPermissions();

    // Token refresh is serialized with account binding and logout. Do not
    // register the event's possibly stale token for a newly signed-in account.
    FirebaseMessaging.instance.onTokenRefresh.listen((_) {
      unawaited(PushDeviceBinding.refresh());
    });
    unawaited(PushDeviceBinding.refresh());

    FirebaseMessaging.instance.getInitialMessage().then((msg) {
      if (msg != null) _handleNotificationClick(msg);
    });
    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationClick);

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      // Foreground FCM notification display is disabled above. Show an in-app
      // invitation instead of silently swallowing scheduled calls/reminders.
      final type=(message.data['type']??'').toString();
      if (type!='role_agreement_call' && type!='role_agreement_reminder') return;
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null || AuthService.interactiveLogin.value ||
          !await _verifyAgreementNotification(message.data, uid) ||
          FirebaseAuth.instance.currentUser?.uid != uid) return;
      if (type == 'role_agreement_call' && RoleAgreementNativeCalls.supported) {
        if (WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed &&
            navigatorKey.currentState != null && FirebaseAuth.instance.currentUser != null) {
          if (!RoleAgreementNativeCalls.validData(message.data)) return;
          // Do not interrupt an existing paid call or stack invitations.
          if (globalActiveCharacterId != null || _nativeAcceptOpening ||
              _pendingNativeAccepts.isNotEmpty) return;
          _queueNativeAccept({...message.data, 'inAppInvitation': true, 'nativeAcceptedWithPrice': false, 'nativeAcceptEvent': false});
          return;
        }
        if (defaultTargetPlatform == TargetPlatform.android) {
          unawaited(RoleAgreementNativeCalls.showFromRemoteMessage(message));
          return;
        }
      }
      final context=navigatorKey.currentContext;
      if (context==null) return;
      final title=type=='role_agreement_call'?appL10n.role_agreement_notice_call:appL10n.role_agreement_notice_reminder;
      showDialog<void>(context:context,builder:(dialogContext)=>AlertDialog(
        title:Text(title),
        content:Text(message.notification?.body??appL10n.role_agreement_notice_due),
        actions:[
          TextButton(onPressed:()=>Navigator.pop(dialogContext),child:Text(appL10n.later)),
          FilledButton(onPressed:(){
            Navigator.pop(dialogContext);
            _handleNotificationClick(message);
          },child:Text(type=='role_agreement_call'?appL10n.role_agreement_notice_view_call:appL10n.role_agreement_notice_view_reminder)),
        ],
      ));
    });
  } catch (e) {
    debugPrint("❌ 推播初始化發生錯誤: $e");
  }
}