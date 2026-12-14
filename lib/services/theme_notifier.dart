import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import 'dart:async';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:lianlian_shiguang/l10n/app_l10n.dart';
//主題切換

enum AppTheme {
  pinkGradient,
  light,
  dark,
  blueGradient,
  orangeGradient,
  yellowGradient,
  greenGradient,
  custom, // ✨ 自定義主題
}

enum AppFont {
  notoSerifTc,
  notoSansTc,
  system,
}

extension AppFontLabel on AppFont {
  String get label {
    switch (this) {
      case AppFont.notoSerifTc:
        return appL10n.theme_font_shiguang_serif;
      case AppFont.notoSansTc:
        return appL10n.theme_font_clean_sans;
      case AppFont.system:
        return appL10n.theme_font_system;
    }
  }

  String get description {
    switch (this) {
      case AppFont.notoSerifTc:
        return appL10n.theme_font_shiguang_serif_description;
      case AppFont.notoSansTc:
        return appL10n.theme_font_clean_sans_description;
      case AppFont.system:
        return appL10n.theme_font_system_description;
    }
  }
}


// 莫蘭迪主題：固定色與自訂色共用色階；背景與功能性前景分開。
const Color _literaryText = Color(0xFF302B31);
const Color _literarySecondaryText = Color(0xFF585158);
const Color _defaultPurpleSeed = Color(0xFF9B86B2);

Color _morandiCustomSeed(Color raw) {
  final hsl = HSLColor.fromColor(raw.withAlpha(255));
  // 保留色相及明暗順序，不改寫玩家儲存的原始色碼。
  // 灰階保持灰階，高飽和色柔化，已低飽和的色不再大幅降飽和。
  final saturation = hsl.saturation > 0.36
      ? 0.36 + (hsl.saturation - 0.36) * 0.10
      : hsl.saturation;
  return hsl.withSaturation(saturation)
      .withLightness(0.22 + hsl.lightness * 0.56).toColor();
}

Color _morandiTint(Color seed, double amount) =>
    Color.lerp(Colors.white, seed, amount)!;

Color _morandiBackground(Color seed) => _morandiTint(seed, 0.13);

// 低飽和不等於低對比。白字按鈕與有色文字使用較深的同色階。
double _contrastRatio(Color a, Color b) {
  final x = a.computeLuminance();
  final y = b.computeLuminance();
  return x >= y ? (x + 0.05) / (y + 0.05) : (y + 0.05) / (x + 0.05);
}

Color _readableMorandiAccent(Color seed, Color containerBackground) {
  var hsl = HSLColor.fromColor(seed);
  var color = hsl.toColor();
  while (_contrastRatio(color, Colors.white) < 4.6 ||
      _contrastRatio(color, containerBackground) < 4.6) {
    if (hsl.lightness <= 0.01) return Colors.black;
    hsl = hsl.withLightness((hsl.lightness - 0.01).clamp(0.0, 1.0).toDouble());
    color = hsl.toColor();
  }
  return color;
}

ThemeData _buildLiteraryLightTheme({required Color seed}) {
  final background = _morandiBackground(seed);
  final cardSurface = _morandiTint(seed, 0.045);
  final softAccent = _morandiTint(seed, 0.24);
  final borderColor = _morandiTint(seed, 0.32);
  final accent = _readableMorandiAccent(seed, softAccent);

  final scheme = ColorScheme.light(
    primary: accent,
    onPrimary: Colors.white,
    primaryContainer: softAccent,
    onPrimaryContainer: _literaryText,
    secondary: accent,
    onSecondary: Colors.white,
    secondaryContainer: softAccent,
    onSecondaryContainer: _literaryText,
    surface: cardSurface,
    onSurface: _literaryText,
    onSurfaceVariant: _literarySecondaryText,
    tertiary: accent,
    onTertiary: Colors.white,
    tertiaryContainer: softAccent,
    onTertiaryContainer: _literaryText,
    surfaceContainerLowest: _morandiTint(seed, 0.025),
    surfaceContainerLow: _morandiTint(seed, 0.07),
    surfaceContainer: _morandiTint(seed, 0.13),
    surfaceContainerHigh: _morandiTint(seed, 0.18),
    surfaceContainerHighest: softAccent,
    outline: accent,
    outlineVariant: borderColor,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: accent,
    scaffoldBackgroundColor: background,
    cardColor: cardSurface,
    canvasColor: background,
    colorScheme: scheme,
    dividerColor: accent.withValues(alpha: 0.12),
    splashColor: accent.withValues(alpha: 0.09),
    highlightColor: accent.withValues(alpha: 0.04),
    disabledColor: _literarySecondaryText.withValues(alpha: 0.38),
    appBarTheme: AppBarTheme(
      backgroundColor: background,
      foregroundColor: _literaryText,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: background,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    ),
    cardTheme: CardThemeData(
      color: cardSurface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: borderColor, width: 0.8),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: cardSurface,
      labelStyle: const TextStyle(color: _literarySecondaryText),
      hintStyle: TextStyle(
        color: _literarySecondaryText,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: accent, width: 0.8),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: accent, width: 1.2),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: accent,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: accent,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: accent,
        side: BorderSide(color: accent.withValues(alpha: 0.72)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: accent),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: accent,
      foregroundColor: Colors.white,
      elevation: 1,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: background,
      selectedItemColor: accent,
      unselectedItemColor: _literarySecondaryText,
      elevation: 0,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: background,
      indicatorColor: softAccent,
      elevation: 0,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: cardSurface,
      surfaceTintColor: Colors.transparent,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: cardSurface,
      surfaceTintColor: Colors.transparent,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: _literaryText,
      contentTextStyle: const TextStyle(color: Colors.white),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    ),
    textTheme: ThemeData.light().textTheme.apply(
      bodyColor: _literaryText,
      displayColor: _literaryText,
    ),
  );
}

final ThemeData _lightTheme = _buildLiteraryLightTheme(seed: _defaultPurpleSeed);
final ThemeData _pinkGradientTheme = _buildLiteraryLightTheme(seed: const Color(0xFFBF8E9D));
final ThemeData _blueGradientTheme = _buildLiteraryLightTheme(seed: const Color(0xFF819DAF));
final ThemeData _orangeGradientTheme = _buildLiteraryLightTheme(seed: const Color(0xFFC6A087));
final ThemeData _yellowGradientTheme = _buildLiteraryLightTheme(seed: const Color(0xFFBEAE7F));
final ThemeData _greenGradientTheme = _buildLiteraryLightTheme(seed: const Color(0xFF8C9F89));

const Color _darkBackground = Color(0xFF1C1B21);
const Color _darkSurface = Color(0xFF25242B);
const Color _darkAccent = Color(0xFFB4B2BC);
const Color _darkText = Color(0xFFE8E6ED);
const Color _darkSecondaryText = Color(0xFFC4C0CC);

final ThemeData _darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  primaryColor: _darkSurface,
  scaffoldBackgroundColor: _darkBackground,
  canvasColor: _darkBackground,
  cardColor: _darkSurface,
  colorScheme: const ColorScheme.dark(
    primary: _darkAccent,
    onPrimary: _darkBackground,
    primaryContainer: Color(0xFF45424D),
    onPrimaryContainer: _darkText,
    secondary: Color(0xFFC4BFCF),
    onSecondary: _darkBackground,
    secondaryContainer: Color(0xFF45424D),
    onSecondaryContainer: _darkText,
    tertiary: Color(0xFFC4BFCF),
    onTertiary: _darkBackground,
    tertiaryContainer: Color(0xFF45424D),
    onTertiaryContainer: _darkText,
    surface: _darkSurface,
    onSurface: _darkText,
    onSurfaceVariant: _darkSecondaryText,
    surfaceContainerLowest: _darkBackground,
    surfaceContainerLow: _darkSurface,
    surfaceContainer: Color(0xFF2B2931),
    surfaceContainerHigh: Color(0xFF34323B),
    surfaceContainerHighest: Color(0xFF45424D),
    outline: Color(0xFF8F8A99),
    outlineVariant: Color(0xFF45424D),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: _darkBackground,
    foregroundColor: _darkText,
    elevation: 0,
    scrolledUnderElevation: 0,
    surfaceTintColor: Colors.transparent,
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: _darkBackground,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  ),
  cardTheme: CardThemeData(
    color: _darkSurface,
    surfaceTintColor: Colors.transparent,
    elevation: 0,
    margin: EdgeInsets.zero,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
      side: const BorderSide(color: Color(0xFF45424D), width: 0.8),
    ),
  ),
  bottomSheetTheme: const BottomSheetThemeData(
    backgroundColor: _darkSurface,
    surfaceTintColor: Colors.transparent,
  ),
  dialogTheme: const DialogThemeData(
    backgroundColor: _darkSurface,
    surfaceTintColor: Colors.transparent,
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: _darkBackground,
    selectedItemColor: _darkAccent,
    unselectedItemColor: _darkSecondaryText,
    elevation: 0,
  ),
  navigationBarTheme: const NavigationBarThemeData(
    backgroundColor: _darkBackground,
    indicatorColor: Color(0xFF45424D),
    elevation: 0,
  ),
);

BoxDecoration _solidBackground(Color color) => BoxDecoration(color: color);


// --- ✨✨✨ 核心修正 #2: Class 內部現在只負責邏輯，不再定義樣式 ---
class ThemeNotifier extends ChangeNotifier {
  // 同一玩家在同一世界的所有聊天室共用背景；一般角色聊天仍以 sessionId 分開。
  static String worldBackgroundKey(String worldId) => 'world_${worldId.trim()}';

  // 載入 SharedPreferences 前先顯示拾光紫，避免啟動畫面短暫閃成藍色。
  AppTheme _currentThemeEnum = AppTheme.light;
  AppFont _currentFont = AppFont.notoSerifTc;
  double _fontScale = 1.0;
  Color _customColor = _defaultPurpleSeed;
  String? _backgroundImagePath; // 📸 私藏背景路徑
  String? _activeCharacterBackground;
  String? _activeRoomId;
  String? _activeRoomUid;
  SharedPreferences? _roomBackgroundPrefs;
  final Map<String, String> _roomBackgroundCache = <String, String>{};
  final Map<String, Object> _roomBackgroundMutations = <String, Object>{};
  int _roomBackgroundGeneration = 0;
  bool _roomBackgroundDisposed = false;
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _roomBackgroundSubscription;
  String? _remoteBackgroundUrl;
  String? get remoteBackgroundUrl => _remoteBackgroundUrl;

  AppTheme get currentThemeEnum => _currentThemeEnum;
  AppFont get currentFont => _currentFont;
  double get fontScale => _fontScale;
  Color get customColor => _customColor;
  String? get backgroundImagePath => _backgroundImagePath;
  String? get activeCharacterBackground =>
      _activeRoomUid == null || _activeRoomUid == FirebaseAuth.instance.currentUser?.uid
          ? _activeCharacterBackground : null;


  // 自訂色只在渲染時柔化；儲存與帳號同步仍使用原始 _customColor。
  ThemeData _buildCustomTheme(Color color) =>
      _buildLiteraryLightTheme(seed: _morandiCustomSeed(color));

  ThemeData _applySelectedFont(ThemeData baseTheme) {
    // 使用 pubspec.yaml 宣告的本機字型；不改動各主題的顏色與字級。
    // 系統字型保留 Flutter 原有的字型回退行為。
    final String? selectedFamily;
    switch (_currentFont) {
      case AppFont.notoSerifTc:
        selectedFamily = 'LianlianSerifTC';
        break;
      case AppFont.notoSansTc:
        selectedFamily = 'LianlianSansTC';
        break;
      case AppFont.system:
        selectedFamily = null;
        break;
    }

    if (selectedFamily == null) return baseTheme;

    return baseTheme.copyWith(
      textTheme: baseTheme.textTheme.apply(fontFamily: selectedFamily),
      primaryTextTheme:
      baseTheme.primaryTextTheme.apply(fontFamily: selectedFamily),
    );
  }

  ThemeData get _baseTheme {
    late final ThemeData baseTheme;

    switch (_currentThemeEnum) {
      case AppTheme.custom:
        baseTheme = _buildCustomTheme(_customColor);
        break;
      case AppTheme.light:
        baseTheme = _lightTheme;
        break;
      case AppTheme.dark:
        baseTheme = _darkTheme;
        break;
      case AppTheme.pinkGradient:
        baseTheme = _pinkGradientTheme;
        break;
      case AppTheme.blueGradient:
        baseTheme = _blueGradientTheme;
        break;
      case AppTheme.orangeGradient:
        baseTheme = _orangeGradientTheme;
        break;
      case AppTheme.yellowGradient:
        baseTheme = _yellowGradientTheme;
        break;
      case AppTheme.greenGradient:
        baseTheme = _greenGradientTheme;
        break;
    }

    return baseTheme;
  }

  ThemeData get currentThemeData => _applySelectedFont(_baseTheme);

  // 自訂照片以外的所有預設背景共用 ThemeData 的底色。
  Color get _themeBackgroundColor => _currentThemeEnum == AppTheme.custom
      ? _morandiBackground(_morandiCustomSeed(_customColor))
      : _baseTheme.scaffoldBackgroundColor;

  // ✨ 核心合併邏輯：背景顯示順序
  BoxDecoration get currentBackground {
    // 1. 如果是自定義模式
    if (_currentThemeEnum == AppTheme.custom) {
      if (_backgroundImagePath != null) {
        return BoxDecoration(
          image: DecorationImage(
            image: _backgroundImagePath!.startsWith('http')
                ? CachedNetworkImageProvider(_backgroundImagePath!) as ImageProvider
                : FileImage(File(_backgroundImagePath!)) as ImageProvider,
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withValues(alpha:0.2),
              BlendMode.darken,
            ),
          ),
        );
      }
    }
    return _solidBackground(_themeBackgroundColor);
  }

  // 聊天室預設背景只跟隨主題色，不繼承全域自訂照片。
  BoxDecoration get chatDefaultBackground => _solidBackground(_themeBackgroundColor);

  // 依 UID + 房間隔離；空字串是明確的預設背景，不是 cache miss。
  String _chatRoomBackgroundKey(String uid, String id) => 'chat_bg_v2_${uid}_$id';

  String? _cachedRoomValue(String key) =>
      _roomBackgroundCache[key] ?? _roomBackgroundPrefs?.getString(key);

  void _rememberRoomValue(String key, String value) {
    _roomBackgroundCache.remove(key);
    _roomBackgroundCache[key] = value;
    while (_roomBackgroundCache.length > 96) {
      _roomBackgroundCache.remove(_roomBackgroundCache.keys.first);
    }
  }

  String? chatRoomBackgroundPath(String sessionId) {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    final id = sessionId.trim();
    if (uid == null || id.isEmpty) return null;
    final value = _cachedRoomValue(_chatRoomBackgroundKey(uid, id));
    return value == null || value.isEmpty ? null : value;
  }

  DocumentReference<Map<String, dynamic>> _roomBackgroundRef(String uid, String id) =>
      FirebaseFirestore.instance.collection('users').doc(uid)
          .collection('chatRoomBackgrounds').doc(id);

  bool _roomIsActive(String uid, String id, int generation) =>
      !_roomBackgroundDisposed && _roomBackgroundGeneration == generation &&
          _activeRoomUid == uid && _activeRoomId == id &&
          FirebaseAuth.instance.currentUser?.uid == uid;

  void _publishRoomValue(String uid, String id, String value) {
    final key = _chatRoomBackgroundKey(uid, id);
    final before = _cachedRoomValue(key);
    _rememberRoomValue(key, value);
    final active = _activeRoomUid == uid && _activeRoomId == id;
    final next = value.isEmpty ? null : value;
    final activeChanged = active && _activeCharacterBackground != next;
    if (active) _activeCharacterBackground = next;
    if (!_roomBackgroundDisposed && FirebaseAuth.instance.currentUser?.uid == uid &&
        (before != value || activeChanged)) notifyListeners();
  }

  ImageProvider? chatBackgroundImageProvider(String? rawPath) {
    final path = (rawPath ?? '').trim();
    if (path.isEmpty) return null;
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return CachedNetworkImageProvider(path);
    }
    if (path.startsWith('assets/')) return AssetImage(path);
    if (!kIsWeb) return FileImage(File(path.replaceFirst('file://', '')));
    return null;
  }

  Future<void> _warmSelectedBackground(BuildContext? context, String path) async {
    if (context == null || !context.mounted) return;
    final provider = chatBackgroundImageProvider(path);
    if (provider == null) return;
    try {
      await precacheImage(provider, context, onError: (Object e, StackTrace? st) {
        debugPrint('聊天室背景預載失敗：$e');
      }).timeout(const Duration(seconds: 2));
    } catch (_) {
      // 圖片預載不能阻擋儲存或返回聊天室。
    }
  }

  Future<void> setChatRoomBackground(String sessionId, String path,
      {BuildContext? imageContext}) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    final id = sessionId.trim();
    if (uid == null || id.isEmpty) return;
    final warming = _warmSelectedBackground(imageContext, path);
    await _writeRoomBackground(uid, id, path.trim());
    await warming;
  }

  Future<void> resetChatRoomBackground(String sessionId) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    final id = sessionId.trim();
    if (uid == null || id.isEmpty) return;
    await _writeRoomBackground(uid, id, '');
  }

  Future<void> _writeRoomBackground(String uid, String id, String value) async {
    final key = _chatRoomBackgroundKey(uid, id);
    final token = Object();
    _roomBackgroundMutations[key] = token;
    _publishRoomValue(uid, id, value);
    try {
      final prefs = _roomBackgroundPrefs ??= await SharedPreferences.getInstance();
      if (_roomBackgroundMutations[key] != token ||
          FirebaseAuth.instance.currentUser?.uid != uid) return;
      await prefs.setString(key, value);
      if (_roomBackgroundMutations[key] != token ||
          FirebaseAuth.instance.currentUser?.uid != uid) return;
      await _roomBackgroundRef(uid, id).set({
        'path': value, 'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      debugPrint('⚠️ 聊天室背景儲存失敗: $e');
    } finally {
      if (_roomBackgroundMutations[key] == token) _roomBackgroundMutations.remove(key);
    }
  }

  Future<void> loadChatRoomBackground(String sessionId,
      {bool allowLegacyLocal = false}) async {
    try {
      await _loadChatRoomBackground(sessionId, allowLegacyLocal: allowLegacyLocal);
    } catch (e) {
      // 本機偏好或監聽初始化失敗不應中斷聊天載入。
      debugPrint('⚠️ 聊天室背景初始化失敗: $e');
    }
  }

  Future<void> _loadChatRoomBackground(String sessionId,
      {required bool allowLegacyLocal}) async {
    final id = sessionId.trim();
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || id.isEmpty) {
      clearActiveChatRoomBackground();
      return;
    }
    if (_activeRoomId == id && _activeRoomUid == uid &&
        _roomBackgroundSubscription != null) return;
    final generation = ++_roomBackgroundGeneration;
    final oldSubscription = _roomBackgroundSubscription;
    _roomBackgroundSubscription = null;
    if (oldSubscription != null) unawaited(oldSubscription.cancel());
    _activeRoomId = id;
    _activeRoomUid = uid;
    final key = _chatRoomBackgroundKey(uid, id);
    final cached = _cachedRoomValue(key);
    final previous = _activeCharacterBackground;
    _activeCharacterBackground = cached == null || cached.isEmpty ? null : cached;
    if (previous != _activeCharacterBackground && !_roomBackgroundDisposed) notifyListeners();

    final prefs = _roomBackgroundPrefs ??= await SharedPreferences.getInstance();
    if (!_roomIsActive(uid, id, generation)) return;
    // 舊 key 沒有 UID。僅由已驗證擁有者的普通聊天室明確允許遷移；
    // 開放世界的共用 worldId 不能直接拿其他帳號的舊本機背景。
    final scoped = _cachedRoomValue(key);
    final legacy = scoped == null && allowLegacyLocal ? prefs.getString('chat_bg_$id') : null;
    if (scoped != null || legacy != null) {
      _publishRoomValue(uid, id, scoped ?? legacy!);
    }

    final ref = _roomBackgroundRef(uid, id);
    _roomBackgroundSubscription = ref.snapshots(includeMetadataChanges: true).listen((snap) {
      if (!_roomIsActive(uid, id, generation) || _roomBackgroundMutations.containsKey(key)) return;
      // 有本機設定時不讓較舊的 Firestore cache 覆蓋；等伺服器確認。
      if (snap.metadata.isFromCache && _cachedRoomValue(key) != null) return;
      if (!snap.exists) {
        if (snap.metadata.isFromCache) return;
        if (legacy != null && legacy.isNotEmpty && _cachedRoomValue(key) == legacy) {
          unawaited(() async {
            try {
              await FirebaseFirestore.instance.runTransaction((tx) async {
                final latest = await tx.get(ref);
                if (!latest.exists && _roomIsActive(uid, id, generation) &&
                    !_roomBackgroundMutations.containsKey(key) && _cachedRoomValue(key) == legacy) {
                  tx.set(ref, {'path': legacy, 'updatedAt': FieldValue.serverTimestamp()});
                }
              });
            } catch (e) {
              debugPrint('⚠️ 舊聊天室背景遷移失敗: $e');
            }
          }());
        }
        return;
      }
      final value = snap.data()?['path']?.toString().trim() ?? '';
      _publishRoomValue(uid, id, value);
      if (prefs.getString(key) != value) {
        unawaited(prefs.setString(key, value).then<void>((_) {}, onError: (Object e) {
          debugPrint('⚠️ 聊天室背景快取寫入失敗: $e');
        }));
      }
    }, onError: (Object e) => debugPrint('⚠️ 聊天室背景雲端監聽失敗: $e'));
  }

  // 僅清除舊版全域 active 狀態，不刪除任何房間快取。
  void clearActiveChatRoomBackground() {
    ++_roomBackgroundGeneration;
    final subscription = _roomBackgroundSubscription;
    _roomBackgroundSubscription = null;
    if (subscription != null) unawaited(subscription.cancel());
    final changed = _activeCharacterBackground != null;
    _activeRoomId = null;
    _activeRoomUid = null;
    _activeCharacterBackground = null;
    if (changed && !_roomBackgroundDisposed) notifyListeners();
  }

  // 舊 API 暫時保留，避免專案中其他尚未搬移的呼叫點編譯失敗。
  Future<void> setCharacterBackground(String characterName, String path) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('bg_$characterName', path);
    _activeCharacterBackground = path;
    notifyListeners();
  }

  Future<void> resetCharacterBackground(String characterName) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('bg_$characterName');
    _activeCharacterBackground = null;
    notifyListeners();
  }

  Future<void> loadCharacterBackground(String characterName) async {
    final prefs = await SharedPreferences.getInstance();
    _activeCharacterBackground = prefs.getString('bg_$characterName');
    notifyListeners();
  }

  // ✨ 4. 智慧背景產生器 (修正顯示邏輯)
  BoxDecoration get characterChatBackground => _chatBackgroundDecoration(activeCharacterBackground);

  BoxDecoration chatRoomBackgroundDecoration(String sessionId) =>
      _chatBackgroundDecoration(chatRoomBackgroundPath(sessionId));

  BoxDecoration _chatBackgroundDecoration(String? path) {
    final imageProvider = chatBackgroundImageProvider(path);
    if (imageProvider == null) return chatDefaultBackground;
    return BoxDecoration(
      color: chatDefaultBackground.color,
      image: DecorationImage(
        image: imageProvider,
        fit: BoxFit.cover,
        onError: (Object error, StackTrace? stack) {
          debugPrint('⚠️ 聊天室背景圖片讀取失敗: $error');
        },
        colorFilter: ColorFilter.mode(Colors.black.withValues(alpha: 0.1), BlendMode.darken),
      ),
    );
  }
  // 由帳號同步監聽套用雲端圖片，不觸發新一輪上傳。
  Future<void> applyRemoteBackgroundUrl(String? url) async {
    final normalized = url?.trim() ?? '';
    if (_remoteBackgroundUrl == normalized) return;
    _remoteBackgroundUrl = normalized;
    _backgroundImagePath = normalized.isEmpty ? null : normalized;
    final prefs = await SharedPreferences.getInstance();
    if (normalized.isEmpty) {
      await prefs.remove('background_image_path');
    } else {
      await prefs.setString('background_image_path', normalized);
    }
    notifyListeners();
  }

  // 📸 設定背景圖
  Future<void> setBackgroundImage(String path) async {
    _backgroundImagePath = path;
    _currentThemeEnum = AppTheme.custom;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('background_image_path', path);
    await prefs.setString('app_theme', AppTheme.custom.name);
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    try {
      String url = path.trim();
      if (!url.startsWith('https://') && !url.startsWith('http://')) {
        if (kIsWeb) return; // Web 需改走 Uint8List 上傳入口，不能使用 dart:io。
        final localFile = File(path);
        if (!await localFile.exists()) return;
        final storageRef = FirebaseStorage.instance.ref()
            .child('user_backgrounds/$uid/theme_background');
        final task = await storageRef.putFile(localFile);
        url = await task.ref.getDownloadURL();
      }
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'customBackgroundUrl': url,
      }, SetOptions(merge: true));
      _remoteBackgroundUrl = url;
    } catch (e) {
      debugPrint('⚠️ 自訂背景圖片雲端同步失敗: $e');
    }
  }

  // 🔍 【新增】讀取特定角色的專屬聊天背景
  Future<String?> getCharacterBackground(String characterId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('bg_$characterId'); // 拿他專屬的鑰匙去開置物櫃
  }

  // 🌈 設定自定義顏色
  void setCustomColor(Color color) async {
    _customColor = color;
    _currentThemeEnum = AppTheme.custom;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('custom_color_value', color.toARGB32());
    await prefs.setString('app_theme', AppTheme.custom.name);
  }

  // 🎭 設定預設主題
  void setTheme(AppTheme theme) {
    _currentThemeEnum = theme;
    // 如果切換回預設主題，通常會清空照片路徑的顯示(看個人設計)
    notifyListeners();
    _saveTheme(theme);
  }
  Future<void> setFont(AppFont font) async {
    if (_currentFont == font) return;

    _currentFont = font;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('app_font', font.name);
  }

  Future<void> setFontScale(double scale) async {
    final safeScale = scale.clamp(0.9, 1.35).toDouble();

    if ((_fontScale - safeScale).abs() < 0.001) return;

    _fontScale = safeScale;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('app_font_scale', safeScale);
  }

  late final Future<void> localReady;
  ThemeNotifier() {
    localReady = loadTheme();
  }

  Map<String, dynamic> get syncedAppearance => {
    'theme': _currentThemeEnum.name,
    'font': _currentFont.name,
    'fontScale': _fontScale,
    'customColor': _customColor.toARGB32(),
  };

  Future<void> applySyncedAppearance(Map<String, dynamic> data) async {
    final themeName = data['theme']?.toString();
    final fontName = data['font']?.toString();
    _currentThemeEnum = AppTheme.values.firstWhere(
            (v) => v.name == themeName, orElse: () => _currentThemeEnum);
    _currentFont = AppFont.values.firstWhere(
            (v) => v.name == fontName, orElse: () => _currentFont);
    if (data['fontScale'] is num) {
      _fontScale = (data['fontScale'] as num).toDouble().clamp(0.9, 1.35).toDouble();
    }
    if (data['customColor'] is num) {
      _customColor = Color((data['customColor'] as num).toInt());
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('app_theme', _currentThemeEnum.name);
    await prefs.setString('app_font', _currentFont.name);
    await prefs.setDouble('app_font_scale', _fontScale);
    await prefs.setInt('custom_color_value', _customColor.toARGB32());
    notifyListeners();
  }

  // 在 ThemeNotifier 類別裡新增：
  Future<void> resetToDefault() async {
    // 1. 恢復預設數值 (切換回我們剛剛強化的 light 主題)
    _currentThemeEnum = AppTheme.light;
    _currentFont = AppFont.notoSerifTc;
    _fontScale = 1.0;
    _backgroundImagePath = null;
    _customColor = _defaultPurpleSeed;

    // 2. 清除本地儲存紀錄
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('background_image_path');
    _remoteBackgroundUrl = '';
    final resetUid = FirebaseAuth.instance.currentUser?.uid;
    if (resetUid != null) {
      try {
        await FirebaseFirestore.instance.collection('users').doc(resetUid)
            .set({'customBackgroundUrl': ''}, SetOptions(merge: true));
      } catch (e) {
        debugPrint('⚠️ 清除雲端自訂背景失敗: $e');
      }
    }
    await prefs.remove('custom_color_value');
    await prefs.setString('app_theme', _currentThemeEnum.name);
    await prefs.setString('app_font', _currentFont.name);
    await prefs.setDouble('app_font_scale', _fontScale);

    // 3. ✨ 廣播通知全宇宙換衣服！
    notifyListeners();

    // 給一個成功的震動回饋
    HapticFeedback.vibrate();
  }

  Future<void> _saveTheme(AppTheme theme) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('app_theme', theme.name);
  }
  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    _roomBackgroundPrefs = prefs;
    // 載入照片
    _backgroundImagePath = prefs.getString('background_image_path');
    if ((_backgroundImagePath ?? '').startsWith('http')) {
      _remoteBackgroundUrl = _backgroundImagePath;
    }
    // 載入顏色
    final colorValue = prefs.getInt('custom_color_value');
    if (colorValue != null) _customColor = Color(colorValue);
    // 載入主題類型
    final themeName = prefs.getString('app_theme') ?? AppTheme.light.name;
    _currentThemeEnum = AppTheme.values.firstWhere(
            (e) => e.name == themeName,
        orElse: () => AppTheme.light
    );

    final fontName = prefs.getString('app_font') ?? AppFont.notoSerifTc.name;
    _currentFont = AppFont.values.firstWhere(
          (e) => e.name == fontName,
      orElse: () => AppFont.notoSerifTc,
    );

    _fontScale =
        (prefs.getDouble('app_font_scale') ?? 1.0).clamp(0.9, 1.35).toDouble();

    notifyListeners();
  }
  @override
  void dispose() {
    _roomBackgroundDisposed = true;
    ++_roomBackgroundGeneration;
    _roomBackgroundSubscription?.cancel();
    super.dispose();
  }

}