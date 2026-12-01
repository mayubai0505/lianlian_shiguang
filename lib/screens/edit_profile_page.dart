import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io';
import 'dart:math'; // ✨ 用來生成隨機亂數
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';      // 這一行是為了讓檔案認識 Provider
import '../services/theme_notifier.dart'; // 這一行是為了讓檔案認識你自訂的 ThemeNotifier
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart'; // ✅ 就是這行，讓程式認識 DateFormat
import 'package:image_cropper/image_cropper.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';
import 'package:firebase_storage/firebase_storage.dart'; // 雲端硬碟總管
import 'package:http/http.dart' as http;
import 'package:google_fonts/google_fonts.dart';

import '../services/toast_utils.dart';
import '../services/account_birthday.dart';
import '../services/app_constants.dart';
import '../utils/image_utils.dart';
import 'welcome_guide_page.dart';
import 'avatar_frame_picker_page.dart';
import 'package:lianlian_shiguang/l10n/app_l10n.dart';
//編輯個人檔案

class EditProfilePage extends StatefulWidget {
  // 這個 isCreating 參數非常重要，用來區分是「首次創建」還是「從個人主頁編輯」
  final bool isCreating;
  const EditProfilePage({super.key, this.isCreating = false});

  @override
  _EditProfilePageState createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  // --- Controllers ---
  final _nicknameController = TextEditingController();
  final _playerIDController = TextEditingController();
  final _bioController = TextEditingController();

  // --- 個人連結 ---
  final List<TextEditingController> _linkNameControllers = [];
  final List<TextEditingController> _linkUrlControllers = [];
  List<Map<String, String>> _originalProfileLinks = [];
  // ✨ 請確保您有在 class 的頂部加上這一行 ✨
  // --- 狀態變數 ---
  String _gender = '未選擇';
  DateTime? _birthDate;
  String _avatarPath = 'assets/images/avatar1.webp';
  bool _isAgeEditable = true;
  bool _hasChangedID = false;
  bool _isSaving = false;
  String _originalID = '';
  String _originalNickname = '';
  String _originalGender = '未選擇';
  String _originalAvatarPath = 'assets/images/avatar1.webp';
  DateTime? _originalBirthDate;
  String _originalBio = '';

  // --- 活動頭像框 ---
  String _equippedAvatarFrameName = '';
  String _equippedAvatarFrameImageUrl = '';
  String _equippedAvatarFrameEventId = '';
  String _equippedAvatarFrameItemId = '';
  bool _avatarFrameChanged = false;

  // --- Services ---
  final ImagePicker _picker = ImagePicker();
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  late Future<void> _loadProfileFuture;

  @override
  void initState() {
    super.initState();
    // ✨ 關鍵修復 1：不管是不是首次創建，都先去雲端查有沒有資料！
    // 避免本地資料被清空時，App 誤以為你是新玩家而解鎖生日。
    _loadProfileFuture = _loadProfileData().then((_) async {
      await _loadAvatarFrameCache();
      await _loadEquippedAvatarFrame();
    });
  }

  @override
  void dispose() {
    _nicknameController.dispose();
    _playerIDController.dispose();
    _bioController.dispose();
    for (final controller in _linkNameControllers) {
      controller.dispose();
    }
    for (final controller in _linkUrlControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  // --- 個人連結處理 ---
  void _setProfileLinks(dynamic rawLinks) {
    final l10n = AppLocalizations.of(context)!;
    for (final controller in _linkNameControllers) {
      controller.dispose();
    }
    for (final controller in _linkUrlControllers) {
      controller.dispose();
    }

    _linkNameControllers.clear();
    _linkUrlControllers.clear();

    final parsed = <Map<String, String>>[];

    if (rawLinks is List) {
      for (final item in rawLinks) {
        if (item is Map) {
          parsed.add({
            'name': (item['name'] ?? '').toString().trim(),
            'url': (item['url'] ?? '').toString().trim(),
          });
        }
      }
    }

    // 新功能第一次使用時，預設保留 3 格「我的連結」。
    while (parsed.length < 3) {
      parsed.add({
        'name': l10n.edit_profile_default_link_name(parsed.length + 1),
        'url': '',
      });
    }

    for (int i = 0; i < parsed.length; i++) {
      final item = parsed[i];
      _linkNameControllers.add(
        TextEditingController(
          text: item['name']!.isEmpty
              ? l10n.edit_profile_default_link_name(i + 1)
              : item['name'],        ),
      );
      _linkUrlControllers.add(
        TextEditingController(text: item['url'] ?? ''),
      );
    }

    _originalProfileLinks = _currentProfileLinks();
  }

  List<Map<String, String>> _currentProfileLinks() {
    final result = <Map<String, String>>[];

    for (int i = 0; i < _linkNameControllers.length; i++) {
      result.add({
        'name': _linkNameControllers[i].text.trim(),
        'url': _linkUrlControllers[i].text.trim(),
      });
    }

    return result;
  }

  bool _profileLinksChanged() {
    final current = _currentProfileLinks();

    if (current.length != _originalProfileLinks.length) {
      return true;
    }

    for (int i = 0; i < current.length; i++) {
      if (current[i]['name'] != _originalProfileLinks[i]['name'] ||
          current[i]['url'] != _originalProfileLinks[i]['url']) {
        return true;
      }
    }

    return false;
  }

  void _addProfileLink() {
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      final index = _linkNameControllers.length + 1;
      _linkNameControllers.add(
        TextEditingController(
          text: l10n.edit_profile_default_link_name(index),
        ),
      );
      _linkUrlControllers.add(TextEditingController());
    });
  }

  void _removeProfileLink(int index) {
    final l10n = AppLocalizations.of(context)!;
    if (index < 0 || index >= _linkNameControllers.length) return;

    setState(() {
      _linkNameControllers.removeAt(index).dispose();
      _linkUrlControllers.removeAt(index).dispose();

      // 至少保留 1 格，避免整個區塊變成空的。
      if (_linkNameControllers.isEmpty) {
        _linkNameControllers.add(
          TextEditingController(text: l10n.edit_profile_default_link_name(index)),
        );
        _linkUrlControllers.add(TextEditingController());
      }

      // 刪除後重新整理「系統預設名稱」的編號。
      // 例如刪掉「我的連結 2」後，
      // 原本的「我的連結 3」會自動變成「我的連結 2」。
      // 但玩家自行改過的名稱（例如 Instagram、作品集）不會被改掉。
      for (int i = 0; i < _linkNameControllers.length; i++) {
        final currentName = _linkNameControllers[i].text.trim();
        final isDefaultName = List.generate(
          _linkNameControllers.length + 1,
              (index) => l10n.edit_profile_default_link_name(index + 1),
        ).contains(currentName);
        if (isDefaultName) {
          _linkNameControllers[i].text =
              l10n.edit_profile_default_link_name(i + 1);
        }
      }
    });
  }
  // --- 資料處理邏輯 ---

  Future<void> _loadProfileData() async {
    final user = FirebaseAuth.instance.currentUser;
    final prefs = await SharedPreferences.getInstance();
    final l10n = AppLocalizations.of(context)!;

    if (user != null) {
      try {
        final doc = await _db.collection('users').doc(user.uid).get(const GetOptions(source: Source.server));

        if (doc.exists) {
          final data = doc.data()!;

          // ✅ cloudPlayerID 要放在 data 出現之後
          final String cloudPlayerID =
          (data['playerID'] ?? '').toString().trim();

          if (mounted) {
            setState(() {
              _nicknameController.text = data['nickname'] ?? '';
              _gender = data['gender'] ?? l10n.genderNotSelected;
              _avatarPath = data['avatarPath'] ?? 'assets/images/avatar1.webp';
              _bioController.text =
                  data['bio']?.toString() ?? '';
              _setProfileLinks(data['profileLinks']);
              // Read the same civil date as birthday billing. A valid legacy
              // date is also locked, even if the old client omitted isAgeSet.
              final birthdayDay = AccountBirthday.fromAccount(data);
              _birthDate = birthdayDay == null ? null : DateTime.tryParse(birthdayDay);
              _isAgeEditable = data['isAgeSet'] != true && _birthDate == null;

              _originalID = cloudPlayerID.isNotEmpty
                  ? cloudPlayerID
                  : (widget.isCreating ? _generateRandomID() : '');

              _playerIDController.text = _originalID;

              _hasChangedID = data['hasChangedID'] ?? false;
              _originalNickname = _nicknameController.text.trim();
              _originalGender = _gender;
              _originalAvatarPath = _avatarPath;
              _originalBirthDate = _birthDate;
              _originalBio = _bioController.text.trim();
            });
          }

          return; // 雲端有資料就結束
        }
      } catch (e) {
        // 已登入玩家不可因 Web 雲端讀取失敗，退回另一裝置的本機暫存 ID。
        debugPrint('讀取雲端資料失敗（已停止個人檔案編輯）：$e');
        rethrow;
      }
      // 有登入但 users 文件尚不存在時，保留新用戶建立流程；
      // 一般編輯模式不使用舊 SharedPreferences ID 假裝是雲端資料。
      if (!widget.isCreating) {
        throw StateError('雲端找不到個人資料，已停止編輯以保護玩家 ID');
      }
    }

    // 🌟 如果是新玩家，或是雲端沒資料，就根據情況決定要不要讀暫存
    if (mounted) {
      setState(() {
        _nicknameController.text =
        widget.isCreating ? '' : (prefs.getString('nickname') ?? '');
        _bioController.text =
        widget.isCreating
            ? ''
            : (prefs.getString('bio') ?? '');

        if (widget.isCreating) {
          _setProfileLinks(null);
        } else {
          final rawLinksJson = prefs.getString('profileLinks');
          if (rawLinksJson != null && rawLinksJson.trim().isNotEmpty) {
            try {
              _setProfileLinks(jsonDecode(rawLinksJson));
            } catch (_) {
              _setProfileLinks(null);
            }
          } else {
            _setProfileLinks(null);
          }
        }
        _gender = widget.isCreating
            ? '未選擇'
            : (prefs.getString('gender') ?? l10n.genderNotSelected);

        _avatarPath = widget.isCreating
            ? 'assets/images/avatar1.webp'
            : (prefs.getString('avatarPath') ?? 'assets/images/avatar1.webp');

        if (widget.isCreating) {
          _birthDate = null;
          _isAgeEditable = true;

          // 新玩家自動給一組隨機 ID
          _originalID = _generateRandomID();
          _hasChangedID = false;
        } else {
          String? birthDateStr = prefs.getString('birthDate');
          _birthDate =
          birthDateStr != null ? DateTime.parse(birthDateStr) : null;

          _isAgeEditable = !(prefs.getBool('isAgeSet') ?? false);
          _originalID = prefs.getString('playerID') ?? '';
          _hasChangedID = prefs.getBool('hasChangedID') ?? false;
        }

        _playerIDController.text = _originalID;
        _originalNickname = _nicknameController.text.trim();
        _originalGender = _gender;
        _originalAvatarPath = _avatarPath;
        _originalBirthDate = _birthDate;
        _originalBio = _bioController.text.trim();
      });
    }
  }

  String _avatarFrameCacheKey(String uid, String field) =>
      'avatarFrame_${uid}_$field';

  Future<void> _loadAvatarFrameCache() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      final key = prefs.getString(
        _avatarFrameCacheKey(user.uid, 'key'),
      ) ??
          '';
      final imageUrl = prefs.getString(
        _avatarFrameCacheKey(user.uid, 'imageUrl'),
      ) ??
          '';
      final name = prefs.getString(
        _avatarFrameCacheKey(user.uid, 'name'),
      ) ??
          '';

      if (!mounted || key.isEmpty || imageUrl.isEmpty) return;
      final parts = key.split('::');
      if (parts.length != 2) return;

      setState(() {
        _equippedAvatarFrameEventId = parts[0];
        _equippedAvatarFrameItemId = parts[1];
        _equippedAvatarFrameImageUrl = imageUrl;
        _equippedAvatarFrameName = name;
      });
    } catch (e) {
      debugPrint('⚠️ 讀取頭像框本機快取失敗：$e');
    }
  }

  Future<void> _saveAvatarFrameCache({
    required String uid,
    required String eventId,
    required String itemId,
    required String imageUrl,
    required String name,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _avatarFrameCacheKey(uid, 'key'),
        '$eventId::$itemId',
      );
      await prefs.setString(
        _avatarFrameCacheKey(uid, 'imageUrl'),
        imageUrl,
      );
      await prefs.setString(_avatarFrameCacheKey(uid, 'name'), name);
    } catch (e) {
      debugPrint('⚠️ 儲存頭像框本機快取失敗：$e');
    }
  }

  Future<void> _clearAvatarFrameCache(String uid) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_avatarFrameCacheKey(uid, 'key'));
      await prefs.remove(_avatarFrameCacheKey(uid, 'imageUrl'));
      await prefs.remove(_avatarFrameCacheKey(uid, 'name'));
    } catch (e) {
      debugPrint('⚠️ 清除頭像框本機快取失敗：$e');
    }
  }

  Future<void> _loadEquippedAvatarFrame() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      final userDoc = await _db.collection('users').doc(user.uid).get();
      final rawEquipped = userDoc.data()?['equippedAvatarFrame'];
      final equipped = rawEquipped is Map
          ? Map<String, dynamic>.from(rawEquipped)
          : <String, dynamic>{};

      final eventId = (equipped['eventId'] ?? '').toString().trim();
      final itemId = (equipped['itemId'] ?? '').toString().trim();

      if (eventId.isEmpty || itemId.isEmpty) {
        await _clearAvatarFrameCache(user.uid);
        if (!mounted) return;
        setState(() {
          _equippedAvatarFrameName = '';
          _equippedAvatarFrameImageUrl = '';
          _equippedAvatarFrameEventId = '';
          _equippedAvatarFrameItemId = '';
        });
        return;
      }

      final progressDoc = await _db
          .collection('artifacts')
          .doc(AppConfig.appId)
          .collection('event_progress')
          .doc(user.uid)
          .collection('events')
          .doc(eventId)
          .get();

      final rawOwned = progressDoc.data()?['ownedEventItems'];
      Map<String, dynamic>? ownedItem;
      if (rawOwned is Map && rawOwned[itemId] is Map) {
        ownedItem = Map<String, dynamic>.from(rawOwned[itemId] as Map);
      }

      final valid = ownedItem != null &&
          (ownedItem['itemType'] ?? '').toString() == 'avatar_frame' &&
          (ownedItem['imageUrl'] ?? '').toString().trim().isNotEmpty;

      final resolvedName = valid
          ? (ownedItem!['name'] ?? '活動頭像框').toString()
          : '';
      final resolvedImageUrl = valid
          ? (ownedItem!['imageUrl'] ?? '').toString().trim()
          : '';

      if (!mounted) return;
      setState(() {
        if (valid) {
          _equippedAvatarFrameName = resolvedName;
          _equippedAvatarFrameImageUrl = resolvedImageUrl;
          _equippedAvatarFrameEventId = eventId;
          _equippedAvatarFrameItemId = itemId;
        } else {
          _equippedAvatarFrameName = '';
          _equippedAvatarFrameImageUrl = '';
          _equippedAvatarFrameEventId = '';
          _equippedAvatarFrameItemId = '';
        }
      });

      if (valid) {
        await _saveAvatarFrameCache(
          uid: user.uid,
          eventId: eventId,
          itemId: itemId,
          imageUrl: resolvedImageUrl,
          name: resolvedName,
        );
      } else {
        await _clearAvatarFrameCache(user.uid);
      }
    } catch (e) {
      debugPrint('⚠️ 讀取已裝備頭像框失敗：$e');
    }
  }

  Future<void> _openAvatarFramePicker() async {
    if (widget.isCreating) return;

    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => AvatarFramePickerPage(
          avatarPath: _avatarPath,
        ),
      ),
    );

    if (!mounted) return;
    await _loadEquippedAvatarFrame();
    if (result == true && mounted) {
      setState(() {
        _avatarFrameChanged = true;
      });
    }
  }

  // ✨ 自動生成 8 碼隨機專屬 ID (大寫英文+數字)
  String _generateRandomID() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final rnd = Random();
    return String.fromCharCodes(
        Iterable.generate(8, (_) => chars.codeUnitAt(rnd.nextInt(chars.length)))
    );
  }

  Future<String> _ensureValidPlayerIDForCurrentUser() async {
    final l10n = AppLocalizations.of(context)!;
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception(l10n.editProfileUserNotFound);
    }

    String currentID = _playerIDController.text.trim();

    // 如果畫面上完全沒有 ID，就自動產生一組沒有被使用過的 ID
    if (currentID.isEmpty) {
      for (int i = 0; i < 10; i++) {
        final candidateID = _generateRandomID();
        final idRef = _db.collection('playerIDs').doc(candidateID);
        final idDoc = await idRef.get();

        if (!idDoc.exists) {
          await idRef.set({
            'uid': user.uid,
            'createdAt': FieldValue.serverTimestamp(),
          });

          if (mounted) {
            setState(() {
              _playerIDController.text = candidateID;
              _originalID = candidateID;
            });
          }

          return candidateID;
        }
      }

      throw Exception(l10n.editProfileGenerateIdFailed);
    }

    // 如果玩家有填 ID，就檢查這個 ID 有沒有被別人用走
    final idRef = _db.collection('playerIDs').doc(currentID);
    final idDoc = await idRef.get();

    if (!idDoc.exists) {
      await idRef.set({
        'uid': user.uid,
        'createdAt': FieldValue.serverTimestamp(),
      });
      return currentID;
    }

    final data = idDoc.data();
    final ownerUid = data?['uid'];

    if (ownerUid != user.uid) {
      throw Exception(l10n.error_id_already_used);
    }

    return currentID;
  }

  bool _isSameDate(DateTime? a, DateTime? b) {
    if (a == null && b == null) return true;
    if (a == null || b == null) return false;

    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  bool _hasAnyProfileChanged() {
    final currentNickname =
    _nicknameController.text.trim();

    final currentID =
    _playerIDController.text.trim();

    final currentBio =
    _bioController.text.trim();

    return currentNickname != _originalNickname ||
        currentID != _originalID ||
        currentBio != _originalBio ||
        _gender != _originalGender ||
        _avatarPath != _originalAvatarPath ||
        !_isSameDate(
          _birthDate,
          _originalBirthDate,
        ) ||
        _profileLinksChanged() ||
        _avatarFrameChanged;
  }


  // --- 生日提醒：首次建立資料時按下「稍後編輯」 ---
  Future<void> _showBirthdayReminderDialog() async {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.editProfileBirthdayReminderTitle),
          content: Text(l10n.editProfileBirthdayReminderContent),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.editProfileGotIt),
            ),
          ],
        );
      },
    );
  }

  // --- 生日確認：首次建立資料且已選擇生日時 ---
  Future<bool> _showBirthdayConfirmDialog() async {
    if (!mounted) return false;
    final l10n = AppLocalizations.of(context)!;

    final bool? confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.editProfileBirthdayConfirmTitle),
          content: Text(l10n.editProfileBirthdayConfirmContent),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.editProfileReturnToEdit),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.editProfileConfirmSetting),
            ),
          ],
        );
      },
    );

    return confirmed ?? false;
  }

  Future<void> _saveProfile() async {
    final l10n = AppLocalizations.of(context)!;

    if (_isSaving) return;

    FocusScope.of(context).unfocus();
    if (_birthDate != null && _isAgeEditable &&
        !_isSameDate(_birthDate, _originalBirthDate)) {
      if (!await _showBirthdayConfirmDialog() || !mounted) return;
    }

    // =========================
    // 首次建立：允許空白，系統自動補預設值
    // =========================
    if (widget.isCreating) {


      try {
        String nickname = _nicknameController.text.trim();

        if (nickname.isEmpty) {
          nickname = l10n.editProfileDefaultNickname;
          _nicknameController.text = nickname;
        }

        final String beforeID = _originalID;
        final String finalID = await _ensureValidPlayerIDForCurrentUser();

        // 如果玩家有手動把系統隨機 ID 改成別的，就視為使用過改 ID 機會
        final bool shouldLockID = beforeID.isNotEmpty && finalID != beforeID;

        await _saveProfileDataOnly(
          popOnSuccess: true,
          newID: finalID,
          hasChangedID: shouldLockID,
          targetIndexAfterSave: 0,
        );
      } catch (e) {
        if (mounted) {
          ToastUtils.showCenterToast(
            context,
            l10n.profile_save_failed(
              e.toString().replaceFirst("Exception: ", ""),
            ),
            isError: true,
          );
        }
      }

      return;
    }

    // =========================
    // 一般編輯：維持原本比較嚴格的規則
    // =========================
    final newNickname = _nicknameController.text.trim();
    final newID = _playerIDController.text.trim();

    if (newNickname.isEmpty) {
      ToastUtils.showCenterToast(
        context,
        l10n.error_nickname_empty,
        isError: true,
      );
      return;
    }

    if (!_hasAnyProfileChanged()) {
      ToastUtils.showCenterToast(
        context,
        l10n.editProfileNoChanges,

      );
      return;
    }

    final bool idChanged = newID.isNotEmpty && newID != _originalID;

    // ID 已鎖定時不能「表面儲存成功」卻悄悄忽略玩家改的 ID。
    if (idChanged && _hasChangedID) {
      ToastUtils.showCenterToast(context, l10n.msg_id_locked, isError: true);
      return;
    }

    // ID 有改，而且玩家還有改 ID 的權限，才走完整 ID 檢查流程
    if (idChanged && !_hasChangedID) {
      await _performFullSave();
      return;
    }

    // ID 沒改，或 ID 已經鎖定，就只儲存其他個人資料
    await _saveProfileDataOnly(
      popOnSuccess: true,
      newID: null,
      hasChangedID: null,
    );
  }

  // --- NEW: 這是只儲存非ID資料的函式 ---
  Future<void> _saveProfileDataOnly({
    bool popOnSuccess = true,
    String? newID,
    bool? hasChangedID,
    int targetIndexAfterSave = 3,
  }) async {
    if (_isSaving) return;

    if (mounted) {
      setState(() {
        _isSaving = true;
      });
    }

    Reference? newlyUploadedStorageRef;

    try {
      final user = FirebaseAuth.instance.currentUser;
      final prefs = await SharedPreferences.getInstance();

      if (!mounted) return;

      final l10n = AppLocalizations.of(context)!;

      // 儲存舊頭像網址。
      // 必須等新圖片上傳、Firestore 更新都成功後，才能刪除舊圖。
      final String oldAvatarUrl =
      (prefs.getString('avatarPath') ?? '').trim();

      // 預設沿用目前畫面上的頭像。
      String finalAvatarPath = _avatarPath.trim();
      bool uploadedNewAvatar = false;

      final bool isAssetAvatar =
      finalAvatarPath.startsWith('assets/');

      final bool isNetworkAvatar =
          finalAvatarPath.startsWith('http://') ||
              finalAvatarPath.startsWith('https://');

      // 不是 Asset、也不是既有網路網址，
      // 代表它是手機本地裁切圖或 Web blob 圖片。
      if (!isAssetAvatar && !isNetworkAvatar) {
        if (user == null) {
          throw Exception(l10n.editProfileSignedInUserNotFound);
        }

        final String fileName =
            '${user.uid}_${DateTime.now().millisecondsSinceEpoch}.jpg';

        final Reference storageRef = FirebaseStorage.instance
            .ref()
            .child('user_avatars')
            .child(fileName);

        newlyUploadedStorageRef = storageRef;

        late Uint8List bytes;

        if (kIsWeb) {
          final response = await http.get(
            Uri.parse(finalAvatarPath),
          );

          if (response.statusCode != 200) {
            throw Exception(
              l10n.editProfileAvatarReadFailed(response.statusCode),
            );
          }

          bytes = response.bodyBytes;
        } else {
          final file = File(finalAvatarPath);

          if (!await file.exists()) {
            throw Exception(
              l10n.editProfileAvatarFileNotFound(finalAvatarPath),
            );
          }

          bytes = await file.readAsBytes();
        }

        if (bytes.isEmpty) {
          throw Exception(l10n.editProfileAvatarEmpty);
        }

        await storageRef.putData(
          bytes,
          SettableMetadata(
            contentType: 'image/jpeg',

            // 每次檔名都有時間戳，所以相同網址的內容不會改變。
            // 適合設定一年長效快取。
            cacheControl:
            'public,max-age=31536000,immutable',
          ),
        );

        finalAvatarPath =
        await storageRef.getDownloadURL();

        uploadedNewAvatar = true;

        debugPrint(
          '☁️ 新頭像上傳成功：$finalAvatarPath',
        );
      }

      final String nickname =
      _nicknameController.text.trim();
      final String bio =
      _bioController.text.trim();
      // Only the initial birthday selection may write the birthday fields.
      final selectedBirthday = _birthDate;
      final settingBirthday = selectedBirthday != null && _isAgeEditable &&
          !_isSameDate(selectedBirthday, _originalBirthDate);

      // 先寫 Firestore。
      // 雲端成功後，再更新本機快取，避免本機與雲端不一致。
      if (user != null) {
        final Map<String, dynamic> cloudData = {
          'nickname': nickname,
          'bio': bio,
          'avatarPath': finalAvatarPath,
          'gender': _gender,
          'profileLinks': _currentProfileLinks(),
          'updatedAt': FieldValue.serverTimestamp(),
        };

        if (settingBirthday && selectedBirthday != null) {
          cloudData.addAll(AccountBirthday.writeFields(selectedBirthday));
          cloudData['isAgeSet'] = true;
        }

        if (newID != null) {
          cloudData['playerID'] = newID;
        }

        if (hasChangedID != null) {
          cloudData['hasChangedID'] = hasChangedID;
        }

        final userRef = FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid);

        if (FirebaseAuth.instance.currentUser?.uid != user.uid) {
          throw StateError(l10n.editProfileSignedInUserNotFound);
        }
        if (settingBirthday) {
          // Read the latest account in the transaction. Two devices cannot
          // both set a first birthday using stale editor state.
          await _db.runTransaction<void>((transaction) async {
            final latest = await transaction.get(userRef);
            final latestData = latest.data() ?? <String, dynamic>{};
            if (latestData['isAgeSet'] == true ||
                AccountBirthday.fromAccount(latestData) != null) {
              throw StateError(l10n.error_birthdate_locked);
            }
            if (FirebaseAuth.instance.currentUser?.uid != user.uid) {
              throw StateError(l10n.editProfileSignedInUserNotFound);
            }
            transaction.set(userRef, cloudData, SetOptions(merge: true));
          });
          _isAgeEditable = false;
        } else {
          await userRef.set(cloudData, SetOptions(merge: true));
        }

        debugPrint('✅ 個人檔案 Firestore 儲存成功');
      }

      // Firestore 儲存成功後，再同步本機資料。
      await prefs.setString(
        'nickname',
        nickname,
      );

      await prefs.setString(
        'bio',
        bio,
      );

      await prefs.setString(
        'avatarPath',
        finalAvatarPath,
      );

      await prefs.setString(
        'gender',
        _gender,
      );

      await prefs.setString(
        'profileLinks',
        jsonEncode(_currentProfileLinks()),
      );

      if (newID != null) {
        await prefs.setString(
          'playerID',
          newID,
        );
      }

      if (hasChangedID != null) {
        await prefs.setBool(
          'hasChangedID',
          hasChangedID,
        );
      }

      if (settingBirthday && selectedBirthday != null && user != null) {
        await prefs.setString(
          'birthDate',
          selectedBirthday.toIso8601String(),
        );

        await prefs.setBool(
          'isAgeSet',
          true,
        );
      }

      await prefs.setBool(
        'isProfileComplete',
        true,
      );

      // 新頭像與使用者資料都成功儲存後，
      // 最後才清除舊的 Firebase Storage 圖片。
      if (uploadedNewAvatar &&
          oldAvatarUrl.startsWith('http') &&
          oldAvatarUrl != finalAvatarPath) {
        try {
          final oldStorageRef =
          FirebaseStorage.instance.refFromURL(
            oldAvatarUrl,
          );

          await oldStorageRef.delete();

          debugPrint(
            '♻️ 舊頭像已清除：$oldAvatarUrl',
          );
        } catch (e) {
          // 舊圖清理失敗不影響新頭像使用。
          debugPrint(
            '⚠️ 舊頭像清理失敗：$e',
          );
        }
      }

      // 更新目前頁面的狀態，避免尚未跳頁時仍顯示本地暫存路徑。
      _avatarPath = finalAvatarPath;
      _originalAvatarPath = finalAvatarPath;
      _originalNickname = nickname;
      _originalBio = bio;
      _originalGender = _gender;
      _originalBirthDate = _birthDate;
      _originalProfileLinks = _currentProfileLinks();
      _avatarFrameChanged = false;

      if (newID != null) {
        _originalID = newID;
      }

      if (hasChangedID != null) {
        _hasChangedID = hasChangedID;
      }

      if (!mounted) return;

      if (popOnSuccess) {
        ToastUtils.showCenterToast(
          context,
          l10n.profile_saved_success,

        );

        await Future.delayed(
          const Duration(milliseconds: 300),
        );

        if (!mounted) return;

        if (widget.isCreating) {
          // 第一次建立完個人資料後，
          // 先進入歡迎導覽，再由導覽前往 MainPage。
          Navigator.of(
            context,
            rootNavigator: true,
          ).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => const WelcomeGuidePage(),
            ),
                (route) => false,
          );
        } else {
          // 一般修改個人資料，只返回原本的個人主頁。
          Navigator.of(context).pop(true);
        }
      } else {
        setState(() {});
      }
    } catch (e) {
      // 如果新圖片已經上傳，但後面的 Firestore 儲存失敗，
      // 嘗試刪掉這張沒有被正式採用的孤兒圖片。
      if (newlyUploadedStorageRef != null) {
        try {
          await newlyUploadedStorageRef.delete();

          debugPrint(
            '♻️ 已清理未完成儲存的新頭像',
          );
        } catch (cleanupError) {
          debugPrint(
            '⚠️ 未完成頭像清理失敗：$cleanupError',
          );
        }
      }

      debugPrint(
        '❌ 個人資料儲存失敗：$e',
      );

      if (!mounted) return;

      final l10n = AppLocalizations.of(context)!;

      ToastUtils.showCenterToast(
        context,
        l10n.profile_save_failed(
          e.toString().replaceFirst(
            'Exception: ',
            '',
          ),
        ),
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  // 修改玩家 ID：以 Firestore transaction 原子更新對照表與 users.playerID。
  // 無論 Web/手機，都以伺服器目前的 playerID 和 hasChangedID 作最終判斷。
  Future<void> _performFullSave() async {
    final l10n = AppLocalizations.of(context)!;
    final newID = _playerIDController.text.trim();
    if (newID.isEmpty || newID.length > 20) {
      ToastUtils.showCenterToast(context, l10n.error_id_too_long, isError: true);
      return;
    }
    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) throw Exception(l10n.editProfileUserNotFound);
      final userRef = _db.collection('users').doc(currentUser.uid);
      final newRef = _db.collection('playerIDs').doc(newID);

      await _db.runTransaction((transaction) async {
        final userSnapshot = await transaction.get(userRef);
        if (!userSnapshot.exists) {
          throw StateError('找不到雲端個人資料，請重新登入');
        }
        final userData = userSnapshot.data()!;
        final serverID = (userData['playerID'] ?? '').toString().trim();
        final locked = userData['hasChangedID'] == true;
        // 防止網頁、手機同時編輯：不能使用舊畫面狀態覆蓋新 ID。
        if (serverID != _originalID || locked) {
          throw StateError('玩家 ID 已在其他裝置變更或已鎖定，請重新開啟編輯頁');
        }
        final newSnapshot = await transaction.get(newRef);
        if (newSnapshot.exists && newSnapshot.data()?['uid'] != currentUser.uid) {
          throw Exception(l10n.error_id_already_used);
        }
        DocumentReference<Map<String, dynamic>>? oldRef;
        DocumentSnapshot<Map<String, dynamic>>? oldSnapshot;
        if (serverID.isNotEmpty && serverID != newID) {
          oldRef = _db.collection('playerIDs').doc(serverID);
          oldSnapshot = await transaction.get(oldRef);
        }
        if (!newSnapshot.exists) {
          transaction.set(newRef, {
            'uid': currentUser.uid,
            'createdAt': FieldValue.serverTimestamp(),
          });
        }
        if (oldRef != null && oldSnapshot != null && oldSnapshot.exists &&
            oldSnapshot.data()?['uid'] == currentUser.uid) {
          transaction.delete(oldRef);
        }
        transaction.update(userRef, {
          'playerID': newID,
          'hasChangedID': true,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      });

      // 交易已提交成功，後面的個人資料儲存不可把 ID 改回。
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('playerID', newID);
      await prefs.setBool('hasChangedID', true);
      _originalID = newID;
      _hasChangedID = true;
      await _saveProfileDataOnly(
        popOnSuccess: true,
        newID: null,
        hasChangedID: null,
      );
    } catch (e) {
      if (!mounted) return;
      ToastUtils.showCenterToast(
        context,
        l10n.profile_save_failed(e.toString().replaceFirst('Exception: ', '')),
        isError: true,
      );
    }
  }

  // --- ✨ 新增：稍後編輯按鈕的邏輯 ---
  Future<void> _skipEditing() async {
    final l10n = AppLocalizations.of(context)!;
    // 一般編輯模式：直接返回原本的個人主頁
    if (!widget.isCreating) {
      Navigator.of(context).pop(false);
      return;
    }

    // 以下保留首次建立資料的處理
    if (_isSaving) return;

    FocusScope.of(context).unfocus();

    // 只要這次會「第一次設定生日」，就跳確認
    final bool isSettingBirthdayNow =
        _birthDate != null &&
            _isAgeEditable &&
            !_isSameDate(_birthDate, _originalBirthDate);

    if (isSettingBirthdayNow) {
      final bool confirmed = await _showBirthdayConfirmDialog();

      if (!confirmed || !mounted) {
        return;
      }
    }

    // 首次建立資料按下「稍後編輯」時，先說明生日用途與限制。
    await _showBirthdayReminderDialog();

    if (!mounted) return;

    try {
      String nickname =
      _nicknameController.text.trim();

      if (nickname.isEmpty) {
        nickname = l10n.editProfileDefaultNickname;
        _nicknameController.text = nickname;
      }

      final String finalID =
      await _ensureValidPlayerIDForCurrentUser();

      await _saveProfileDataOnly(
        popOnSuccess: true,
        newID: finalID,
        hasChangedID: false,
        targetIndexAfterSave: 0,
      );
    } catch (e) {
      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        l10n.editProfileCreateFailed(
          e.toString().replaceFirst("Exception: ", ""),
        ),
        isError: true,
      );
    }
  }

  Future<void> _selectDate() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_isAgeEditable) {
      // ✨ 總裁級防護：生日鎖定攔截，堅定卻不失優雅的規則宣示！
      ToastUtils.showCenterToast(
        context,
        l10n.error_birthdate_locked,

        // 💡 總裁秘技：如果想更強調「日期」的概念，
        // 也可以換成 Icons.event_busy_rounded (行事曆打叉) 或是 Icons.edit_off_rounded (禁止編輯)！
      );
      return; // 煞車！絕對不准修改！
    }
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _birthDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      locale: Localizations.localeOf(context),
    );
    if (picked != null && picked != _birthDate && mounted) {
      setState(() {
        _birthDate = picked;
      });
    }
  }

  void _showAvatarSelectionDialog() {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) =>
          AlertDialog(
            title:Text(l10n.action_select_avatar),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ...List.generate(13, (i) {
                    final index = i + 1;
                    final path = 'assets/images/avatar$index.webp';// 先定義路徑
                    return ListTile(
                      leading: CircleAvatar(
                          backgroundImage: AssetImage(path)),
                      title: Text(l10n.editProfileAvatarNumber(index)),
                      onTap: () {
                        setState(() {
                          // ⚡ 存入妳在 Class 頂部定義的那個變數，警告就會消失！
                          _avatarPath = path;
                        });
                        Navigator.pop(context);
                      },
                    );
                  }),
                  ListTile(
                    leading: const Icon(Icons.photo_library),
                    title: Text(l10n.action_choose_from_gallery),
                    onTap: () async {
                      Navigator.pop(context);

                      try {
                        final XFile? image = await _picker.pickImage(
                          source: ImageSource.gallery,
                          maxWidth: 1024,
                          maxHeight: 1024,
                          imageQuality: 85,
                        );

                        if (image == null) return;

                        await _cropImage(image.path);
                      } catch (e) {
                        debugPrint("❌ 選擇相簿頭像失敗: $e");

                        if (!mounted) return;

                        ToastUtils.showCenterToast(
                          context,
                          l10n.editProfileImageSelectionFailed,
                          isError: true,
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
    );
  }

  Future<void> _cropImage(String filePath) async {
    if (!mounted) return;

    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    try {
      // ✅ 手機版先確認檔案真的存在
      if (!kIsWeb) {
        final file = File(filePath);
        if (!await file.exists()) {
          throw Exception("找不到圖片檔案：$filePath");
        }
      }

      final croppedFile = await ImageCropper().cropImage(
        sourcePath: filePath,
        maxWidth: 512,
        maxHeight: 512,
        aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
        compressQuality: 85,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: l10n.title_adjust_avatar,
            toolbarColor: theme.colorScheme.primary,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.square,
            lockAspectRatio: true,
            hideBottomControls: false,
          ),
          IOSUiSettings(
            title: l10n.title_adjust_avatar,
            cancelButtonTitle: l10n.editProfileCancel,
            doneButtonTitle: l10n.editProfileConfirm,
            aspectRatioLockEnabled: true,
            resetAspectRatioEnabled: false,
          ),
          if (kIsWeb)
            WebUiSettings(
              context: context,
              presentStyle: WebPresentStyle.page,
            ),
        ],
      );

      if (!mounted) return;

      if (croppedFile == null) {
        debugPrint("玩家取消裁切");
        return;
      }

      setState(() {
        _avatarPath = croppedFile.path;
      });

      ToastUtils.showCenterToast(
        context,
        l10n.avatar_updated_success,

      );
    } catch (e) {
      debugPrint("❌ 裁切頭像失敗: $e");

      if (!mounted) return;

      // ✅ 不要用原圖保底，避免超大圖造成閃退
      ToastUtils.showCenterToast(
        context,
        l10n.editProfileImageProcessingFailed,
        isError: true,
      );
    }
  }

  ImageProvider _getEditableAvatarProvider(String path) {
    final normalizedPath = path.trim();

    if (normalizedPath.isEmpty) {
      return const AssetImage(
        'assets/images/avatar1.webp',
      );
    }

    // 已上傳的網路圖片，交給共用快取函式
    if (normalizedPath.startsWith('http://') ||
        normalizedPath.startsWith('https://')) {
      return getAvatarImageProvider(normalizedPath);
    }

    // App 內建頭像
    if (normalizedPath.startsWith('assets/')) {
      return AssetImage(normalizedPath);
    }

    // Web 選圖／裁切後的 blob URL
    if (kIsWeb) {
      return NetworkImage(normalizedPath);
    }

    // 手機本地裁切圖片
    final file = File(normalizedPath);

    if (file.existsSync()) {
      return FileImage(file);
    }

    return const AssetImage(
      'assets/images/avatar1.webp',
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    final l10n = AppLocalizations.of(context)!;

    return Container(
      decoration: themeNotifier.currentBackground,
      child: FutureBuilder<void>(
        future: _loadProfileFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Text(
                l10n.editProfileLoadFailed(snapshot.error.toString()),
              ),
            );
          }
          return _buildPageContent();
        },
      ),
    );
  }

  Widget _buildPageContent() {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;
    final onSurface = theme.colorScheme.onSurface;
    final l10n = AppLocalizations.of(context)!;

    final media = MediaQuery.of(context);
    final screenWidth = media.size.width;
    final screenHeight = media.size.height;

    final double horizontalPadding =
    (screenWidth * 0.065).clamp(20.0, 46.0).toDouble();

    final double labelWidth =
    (screenWidth * 0.22).clamp(84.0, 126.0).toDouble();

    final double topRightFlowerWidth =
    (screenWidth * 0.34).clamp(130.0, 230.0).toDouble();
    final double bottomLeftFlowerWidth =
    (screenWidth * 0.42).clamp(150.0, 280.0).toDouble();

    final double topRightHorizontalOffset =
    -(screenWidth * 0.06).clamp(18.0, 44.0).toDouble();
    final double topRightVerticalOffset =
    -(screenHeight * 0.012).clamp(8.0, 20.0).toDouble();

    final double bottomLeftHorizontalOffset =
    -(screenWidth * 0.08).clamp(22.0, 52.0).toDouble();
    final double bottomLeftVerticalOffset =
    -(screenHeight * 0.012).clamp(8.0, 22.0).toDouble();

    final fieldTextStyle = GoogleFonts.notoSerifTc(
      color: onSurface,
      fontSize: 14,
      height: 1.5,
    );

    final labelStyle = GoogleFonts.notoSerifTc(
      color: onSurface,
      fontSize: 13,
      fontWeight: FontWeight.w500,
    );

    InputDecoration lineDecoration({
      String? hintText,
      int? maxLength,
    }) {
      return InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.notoSerifTc(
          color: onSurface.withValues(alpha: 0.64),
          fontSize: 12,
        ),
        counterStyle: GoogleFonts.notoSerifTc(
          color: onSurface.withValues(alpha: 0.72),
          fontSize: 10.5,
        ),
        isDense: true,
        contentPadding: const EdgeInsets.fromLTRB(0, 6, 0, 8),
        border: UnderlineInputBorder(
          borderSide: BorderSide(
            color: onSurface.withValues(alpha: 0.34),
          ),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: onSurface.withValues(alpha: 0.34),
          ),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: primaryColor.withValues(alpha: 0.65),
            width: 1.2,
          ),
        ),
      );
    }

    Widget labeledField({
      required String label,
      required Widget child,
      String? helperText,
    }) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: labelStyle,
          ),
          const SizedBox(height: 6),
          child,
          if (helperText != null && helperText.trim().isNotEmpty) ...[
            const SizedBox(height: 5),
            Text(
              helperText,
              style: GoogleFonts.notoSerifTc(
                color: onSurface.withValues(alpha: 0.78),
                fontSize: 10.5,
              ),
            ),
          ],
        ],
      );
    }

    Widget buildProfileLinkRow(int index) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: labelWidth + 54,
              child: TextField(
                controller: _linkNameControllers[index],
                style: GoogleFonts.notoSerifTc(
                  color: onSurface,
                  fontSize: 13,
                ),
                maxLines: 1,
                decoration: lineDecoration(
                  hintText: l10n.edit_profile_link_url_hint,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: _linkUrlControllers[index],
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.next,
                autocorrect: false,
                style: GoogleFonts.notoSerifTc(
                  color: onSurface,
                  fontSize: 12,
                ),
                decoration: lineDecoration(
                  hintText: l10n.edit_profile_link_url_hint,
                ),
              ),
            ),
            const SizedBox(width: 4),
            IconButton(
              tooltip: MaterialLocalizations.of(context).deleteButtonTooltip,
              visualDensity: VisualDensity.compact,
              onPressed: () => _removeProfileLink(index),
              icon: Icon(
                Icons.delete_outline_rounded,
                size: 19,
                color: primaryColor.withValues(alpha: 0.60),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      // 讓外層 ThemeNotifier.currentBackground 真正呈現；原本白色 Scaffold 會遮住主題背景。
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: onSurface,
        iconTheme: IconThemeData(color: onSurface),
        title: Text(
          widget.isCreating
              ? l10n.title_create_profile
              : l10n.title_edit_profile,
          style: GoogleFonts.notoSerifTc(
            fontSize: 21,
            fontWeight: FontWeight.w600,
            color: onSurface,
            letterSpacing: 1.1,
          ),
        ),
        actions: [
          if (!widget.isCreating)
            TextButton(
              onPressed: _isSaving ? null : _saveProfile,
              style: TextButton.styleFrom(
                foregroundColor: primaryColor,
                padding: const EdgeInsets.symmetric(horizontal: 18),
              ),
              child: _isSaving
                  ? SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: primaryColor,
                ),
              )
                  : Text(
                l10n.edit_profile_done,
                style: GoogleFonts.notoSerifTc(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
      body: Stack(
        children: [
          Positioned(
            top: topRightVerticalOffset,
            right: topRightHorizontalOffset,
            child: IgnorePointer(
              child: Opacity(
                opacity: 0.18,
                child: ColorFiltered(
                  colorFilter: ColorFilter.mode(
                    primaryColor.withValues(alpha: 0.80),
                    BlendMode.srcIn,
                  ),
                  child: Image.asset(
                    'assets/images/studio/studio_top_right.webp',
                    width: topRightFlowerWidth,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: bottomLeftHorizontalOffset,
            bottom: bottomLeftVerticalOffset,
            child: IgnorePointer(
              child: Opacity(
                opacity: 0.20,
                child: ColorFiltered(
                  colorFilter: ColorFilter.mode(
                    primaryColor.withValues(alpha: 0.80),
                    BlendMode.srcIn,
                  ),
                  child: Image.asset(
                    'assets/images/heartbeat_diary/botanical_left.webp',
                    width: bottomLeftFlowerWidth,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                18,
                horizontalPadding,
                42,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: theme.colorScheme.surface,
                            boxShadow: [
                              BoxShadow(
                                color: primaryColor.withValues(alpha: 0.10),
                                blurRadius: 20,
                                offset: const Offset(0, 7),
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: 60,
                            backgroundColor:
                            primaryColor.withValues(alpha: 0.08),
                            backgroundImage:
                            _getEditableAvatarProvider(_avatarPath),
                          ),
                        ),
                        if (_equippedAvatarFrameImageUrl.isNotEmpty)
                          Positioned(
                            left: -8,
                            right: -8,
                            top: -8,
                            bottom: -8,
                            child: IgnorePointer(
                              child: Transform.scale(
                                scale: _equippedAvatarFrameName.trim() == '秋日南瓜' ? 1.10 : 1.0,
                                child: Image(
                                  image: getAvatarImageProvider(
                                    _equippedAvatarFrameImageUrl,
                                  ),
                                  fit: BoxFit.contain,
                                  filterQuality: FilterQuality.high,
                                  errorBuilder: (_, __, ___) =>
                                  const SizedBox.shrink(),
                                ),
                              ),
                            ),
                          ),
                        Positioned(
                          right: -2,
                          bottom: -2,
                          child: GestureDetector(
                            onTap: _showAvatarSelectionDialog,
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: primaryColor,
                                border: Border.all(
                                  color: theme.colorScheme.surface,
                                  width: 2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color:
                                    primaryColor.withValues(alpha: 0.18),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.edit_rounded,
                                size: 20,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 34),

                  labeledField(
                    label: l10n.label_your_nickname,
                    child: TextField(
                      controller: _nicknameController,
                      maxLength: 20,
                      style: fieldTextStyle,
                      decoration: lineDecoration(),
                    ),
                  ),
                  const SizedBox(height: 18),

                  labeledField(
                    label: l10n.editProfileBioLabel,
                    child: TextField(
                      controller: _bioController,
                      minLines: 3,
                      maxLines: 8,
                      maxLength: 450,
                      textInputAction: TextInputAction.newline,
                      style: fieldTextStyle,
                      decoration: lineDecoration(
                        hintText: l10n.editProfileBioHint,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),

                  if (!widget.isCreating) ...[
                    Divider(
                      color: primaryColor.withValues(alpha: 0.16),
                      height: 1,
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Text(
                          appL10n.edit_profile_message,
                          style: GoogleFonts.notoSerifTc(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: primaryColor.withValues(alpha: 0.78),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: _openAvatarFramePicker,
                        borderRadius: BorderRadius.circular(14),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 8,
                          ),
                          child: Row(
                            children: [
                              SizedBox.square(
                                dimension: 60,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    CircleAvatar(
                                      radius: 23,
                                      backgroundImage:
                                      _getEditableAvatarProvider(_avatarPath),
                                    ),
                                    if (_equippedAvatarFrameImageUrl.isNotEmpty)
                                      Positioned.fill(
                                        child: IgnorePointer(
                                          child: Transform.scale(
                                            scale: 1.0,
                                            child: Image(
                                              image: getAvatarImageProvider(
                                                _equippedAvatarFrameImageUrl,
                                              ),
                                              fit: BoxFit.contain,
                                              errorBuilder: (_, __, ___) =>
                                              const SizedBox.shrink(),
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      l10n.avatar_frame_message,
                                      style: GoogleFonts.notoSerifTc(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w600,
                                        color: onSurface,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      _equippedAvatarFrameName.isEmpty
                                          ? appL10n.edit_profile_message_current
                                          : _equippedAvatarFrameName,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.notoSerifTc(
                                        fontSize: 11.5,
                                        color: onSurface.withValues(alpha: 0.5),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.chevron_right_rounded,
                                color: onSurface.withValues(alpha: 0.32),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                  ],

                  labeledField(
                    label: l10n.label_player_exclusive_id,
                    helperText: _hasChangedID
                        ? l10n.msg_id_locked
                        : l10n.msg_id_change_chance,
                    child: TextField(
                      controller: _playerIDController,
                      readOnly: _hasChangedID,
                      maxLength: 20,
                      style: fieldTextStyle,
                      decoration: lineDecoration(),
                    ),
                  ),
                  const SizedBox(height: 18),

                  labeledField(
                    label: l10n.charGenderLabel,
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 2,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Radio<String>(
                          value: '男',
                          groupValue: _gender,
                          activeColor: primaryColor,
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _gender = value);
                            }
                          },
                        ),
                        Text(
                          l10n.genderMale,
                          style: GoogleFonts.notoSerifTc(fontSize: 13, color: onSurface),
                        ),
                        Radio<String>(
                          value: l10n.genderFemale,
                          groupValue: _gender,
                          activeColor: primaryColor,
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _gender = value);
                            }
                          },
                        ),
                        Text(
                          l10n.genderFemale,
                          style: GoogleFonts.notoSerifTc(fontSize: 13, color: onSurface),
                        ),
                        Radio<String>(
                          value: l10n.genderNotSelected,
                          groupValue: _gender,
                          activeColor: primaryColor,
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _gender = value);
                            }
                          },
                        ),
                        Text(
                          l10n.genderNotSelected,
                          style: GoogleFonts.notoSerifTc(fontSize: 13, color: onSurface),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  labeledField(
                    label: l10n.action_select_birthdate,
                    child: InkWell(
                      onTap: _selectDate,
                      borderRadius: BorderRadius.circular(10),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                _birthDate == null
                                    ? l10n.action_select_birthdate
                                    : DateFormat('yyyy-MM-dd')
                                    .format(_birthDate!),
                                style: fieldTextStyle,
                              ),
                            ),
                            Icon(
                              _isAgeEditable
                                  ? Icons.edit_rounded
                                  : Icons.lock_outline_rounded,
                              size: 20,
                              color:
                              primaryColor.withValues(alpha: 0.65),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (!_isAgeEditable && !widget.isCreating)
                    Padding(
                      padding: EdgeInsets.only(
                        left: labelWidth + 12,
                        top: 4,
                      ),
                      child: Text(
                        l10n.msg_birthdate_immutable,
                        style: GoogleFonts.notoSerifTc(
                          color:
                          primaryColor.withValues(alpha: 0.56),
                          fontSize: 11.5,
                        ),
                      ),
                    ),

                  const SizedBox(height: 22),
                  Divider(
                    color: primaryColor.withValues(alpha: 0.16),
                    height: 1,
                  ),
                  const SizedBox(height: 18),

                  Row(
                    children: [
                      Text(
                        l10n.edit_profile_social_links,
                        style: GoogleFonts.notoSerifTc(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color:
                          primaryColor.withValues(alpha: 0.78),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  ...List.generate(
                    _linkNameControllers.length,
                    buildProfileLinkRow,
                  ),

                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: OutlinedButton.icon(
                      onPressed: _addProfileLink,
                      icon: const Icon(Icons.add_rounded, size: 19),
                      label: Text(
                        l10n.edit_profile_add_link,
                        style: GoogleFonts.notoSerifTc(
                          fontSize: 14,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: primaryColor,
                        side: BorderSide(
                          color:
                          primaryColor.withValues(alpha: 0.40),
                        ),
                        shape: const StadiumBorder(),
                      ),
                    ),
                  ),

                  if (widget.isCreating) ...[
                    const SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: _isSaving ? null : _saveProfile,
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: primaryColor,
                          foregroundColor: theme.colorScheme.onPrimary,
                          shape: const StadiumBorder(),
                        ),
                        child: _isSaving
                            ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                            : Text(
                          l10n.action_start_journey,
                          style: GoogleFonts.notoSerifTc(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton(
                        onPressed: _skipEditing,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: primaryColor,
                          side: BorderSide(
                            color:
                            primaryColor.withValues(alpha: 0.55),
                          ),
                          shape: const StadiumBorder(),
                        ),
                        child: Text(
                          l10n.action_edit_later_short,
                          style:
                          GoogleFonts.notoSerifTc(fontSize: 14),
                        ),
                      ),
                    ),
                  ],

                  const SizedBox(height: 28),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}