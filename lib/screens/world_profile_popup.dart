import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';

import '../services/toast_utils.dart';
// 世界觀拾光檔案：沿用一般聊天室 UI 與全帳號檔案清單；每個世界獨立選擇。
class WorldProfilePopup {
  /// 世界觀專用入口；不修改一般聊天室的 UserProfilePopup。
  static Future<void> show(
      BuildContext context, {
        required String worldId,
        String? sessionId,
        required VoidCallback onSaved,
      }) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => _WorldProfilePage(
          worldId: worldId, sessionId: sessionId,
          onSaved: onSaved,
        ),
      ),
    );
  }
}

class _WorldProfilePage extends StatefulWidget {
  const _WorldProfilePage({
    required this.worldId, this.sessionId,
    required this.onSaved,
  });

  final String worldId;
  final String? sessionId;
  final VoidCallback onSaved;

  @override
  State<_WorldProfilePage> createState() => _WorldProfilePageState();
}

class _WorldProfilePageState extends State<_WorldProfilePage> {
  final TextEditingController _profileNameController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _appearanceController = TextEditingController();
  final TextEditingController _occupationController = TextEditingController();
  final TextEditingController _personalityController = TextEditingController();

  // null = legacy profile without a gender field; do not migrate silently.
  String? _profileGender = 'unset';

  bool _isSaving = false;
  bool _isLoading = true;
  bool _isEditingView = false;

  List<Map<String, dynamic>> _profiles = [];
  String? _currentRoomProfileId;
  String? _editingProfileId;
  String? _pendingCreateProfileId;

  // 帳號檔案與世界聊天室綁定在同一個後端交易完成。
  Future<Map<String, dynamic>> _syncWorldProfile(
    Map<String, dynamic>? profile, {
    required String operation,
  }) async {
    final response = await FirebaseFunctions.instanceFor(region: 'asia-east1')
        .httpsCallable('worldPrivateTest',
        options: HttpsCallableOptions(timeout: const Duration(seconds: 60)))
        .call({
      'worldId': widget.worldId,
      if (widget.sessionId != null) 'sessionId': widget.sessionId,
      'action': 'saveProfileAtomic',
      'profileMutation': {
        'operation': operation,
        if (profile != null) 'profileId': profile['id']?.toString(),
        if (operation == 'create' || operation == 'edit') 'profile': profile,
      },
    });
    final result = Map<String, dynamic>.from(response.data as Map);
    if (result['ok'] != true || result['profileMutationApplied'] != true) {
      throw StateError('World profile transaction not confirmed');
    }
    return result;
  }

  // Do not expose callable exceptions or stack traces in a player toast.
  String _profileError(AppLocalizations l10n, Object error) {
    debugPrint('World profile operation failed: ${error is FirebaseFunctionsException ? error.code : error.runtimeType}');
    return l10n.common_operation_failed_retry;
  }

  @override
  void initState() {
    super.initState();
    _loadProfiles();
  }

  @override
  void dispose() {
    _profileNameController.dispose();
    _nameController.dispose();
    _heightController.dispose();
    _appearanceController.dispose();
    _occupationController.dispose();
    _personalityController.dispose();
    super.dispose();
  }

  Future<void> _loadProfiles() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      final data = doc.data() ?? <String, dynamic>{};

      List<Map<String, dynamic>> loadedProfiles = [];

      bool needsProfileMigration = false;

      if (data.containsKey('profiles')) {
        loadedProfiles = List<Map<String, dynamic>>.from(data['profiles'])
            .map((profile) {
          final normalized = Map<String, dynamic>.from(profile);

          // 舊版是以 characterId 區隔角色專屬身分。
          // 新版改為全帳號共用，因此移除舊的角色歸屬欄位。
          if (normalized.containsKey('characterId')) {
            normalized.remove('characterId');
            needsProfileMigration = true;
          }

          return normalized;
        }).toList();
      } else if (data.containsKey('profile')) {
        // 舊版單一名片相容：轉入全帳號共用 profiles。
        final oldProfile = Map<String, dynamic>.from(data['profile'] ?? {});
        final defaultId = DateTime.now().millisecondsSinceEpoch.toString();
        loadedProfiles = [
          {
            'id': defaultId,
            'profileName': '預設檔案',
            'name': data['nickname'] ?? '',
            if (_profileGenderCode(oldProfile['gender']) != null)
              'gender': _profileGenderCode(oldProfile['gender']),
            'height': oldProfile['height'] ?? '',
            'appearance': oldProfile['appearance'] ?? '',
            'occupation': oldProfile['occupation'] ?? '',
            'intro': oldProfile['intro'] ?? '',
          },
        ];
        needsProfileMigration = true;
      }

      // 安全遷移：
      // 1. 不刪除任何既有身分，避免舊玩家資料遺失。
      // 2. 若舊版累積超過 10 份，全部先保留，但禁止再建立新檔案。
      // 3. 之後任何新增/編輯儲存，都只使用全帳號共用 schema。
      if (needsProfileMigration) {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .set({
          'profiles': loadedProfiles,
          'profileSchemaVersion': 2,
        }, SetOptions(merge: true));
      }

      String? selectedId;
      if (data.containsKey('roomProfiles')) {
        final roomProfiles = Map<String, dynamic>.from(data['roomProfiles']);
        selectedId = roomProfiles['world_${widget.worldId}']?.toString();
      }

      // The room, not the world-wide last-selection hint, is authoritative.
      if (widget.sessionId != null) {
        selectedId = null;
        try {
          final response = await FirebaseFunctions.instanceFor(region: 'asia-east1')
              .httpsCallable('worldPrivateTest',
                  options: HttpsCallableOptions(timeout: const Duration(seconds: 60)))
              .call({'worldId': widget.worldId, 'sessionId': widget.sessionId, 'action': 'loadProfile'});
          final result = Map<String, dynamic>.from(response.data as Map);
          final profile = result['profile'];
          selectedId = profile is Map ? profile['profileId']?.toString() : null;
        } catch (error) {
          debugPrint('World room profile load failed: ${error is FirebaseFunctionsException ? error.code : error.runtimeType}');
        }
      }
      if (!mounted || FirebaseAuth.instance.currentUser?.uid != user.uid) return;
      setState(() {
        _profiles = loadedProfiles;
        _currentRoomProfileId = loadedProfiles.any((p) => p['id']?.toString() == selectedId) ? selectedId : null;
        _isLoading = false;
        // 全帳號完全沒有檔案時，直接引導建立第一份。
        _isEditingView = loadedProfiles.isEmpty;
      });
    } catch (e) {
      debugPrint('讀取拾光檔案失敗: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _startCreate() {
    _editingProfileId = null;
    _pendingCreateProfileId = null;
    _profileGender = 'unset';
    _profileNameController.clear();
    _nameController.clear();
    _heightController.clear();
    _appearanceController.clear();
    _occupationController.clear();
    _personalityController.clear();
    setState(() => _isEditingView = true);
  }

  void _startEdit(Map<String, dynamic> profile) {
    _pendingCreateProfileId = null;
    final l10n = AppLocalizations.of(context)!;
    _editingProfileId = profile['id']?.toString();
    _profileGender = _profileGenderCode(profile['gender']);
    final rawProfileName = (profile['profileName'] ?? '').toString();
    _profileNameController.text =
    rawProfileName == '預設檔案' ? l10n.defaultProfileName : rawProfileName;
    _nameController.text = profile['name'] ?? '';
    _heightController.text = profile['height'] ?? '';
    _appearanceController.text = profile['appearance'] ?? '';
    _occupationController.text = profile['occupation'] ?? '';
    _personalityController.text = profile['intro'] ?? '';
    setState(() => _isEditingView = true);
  }

  Future<void> _saveProfile() async {
    final l10n = AppLocalizations.of(context)!;
    if (_isSaving) return;
    if (_profileNameController.text.trim().isEmpty) {
      ToastUtils.showCenterToast(context, l10n.profileNameEmptyWarning, isError: true);
      return;
    }
    final editingId = _editingProfileId;
    if (editingId == null && _pendingCreateProfileId == null && _profiles.length >= 10) return;
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final nickname = _nameController.text.trim();
    final height = _heightController.text.trim();
    final appearance = _appearanceController.text.trim();
    final occupation = _occupationController.text.trim();
    final intro = _personalityController.text.trim();
    final identity = [
      if (height.isNotEmpty) '身高：$height',
      if (appearance.isNotEmpty) '外貌：$appearance',
      if (occupation.isNotEmpty) '職業：$occupation',
      if (intro.isNotEmpty) '關於這個我：$intro',
    ].join('\n');
    if (nickname.runes.length > 40 || identity.runes.length > 2000) {
      ToastUtils.showCenterToast(context, nickname.runes.length > 40
          ? l10n.world_profile_name_too_long1 : l10n.world_profile_identity_too_long1,
          isError: true);
      return;
    }
    // Allocate only an ID locally. Reuse it when retrying an uncertain create response.
    final selectedProfileId = editingId ?? (_pendingCreateProfileId ??=
        FirebaseFirestore.instance.collection('users').doc().id);
    setState(() => _isSaving = true);
    try {
      final newProfile = <String, dynamic>{
        'id': selectedProfileId,
        'profileName': _profileNameController.text.trim(),
        'name': nickname,
        if (_profileGender != null) 'gender': _profileGender,
        'height': height,
        'appearance': appearance,
        'occupation': occupation,
        'intro': intro,
      };
      final result = await _syncWorldProfile(newProfile,
          operation: editingId == null ? 'create' : 'edit');
      final profiles = (result['profiles'] as List)
          .map((item) => Map<String, dynamic>.from(item as Map)).toList();
      if (result['selectedProfileId'] != selectedProfileId) {
        throw StateError('World profile binding not confirmed');
      }
      if (!mounted || FirebaseAuth.instance.currentUser?.uid != user.uid) return;
      setState(() {
        _profiles = profiles;
        _currentRoomProfileId = selectedProfileId;
        _editingProfileId = null;
        _pendingCreateProfileId = null;
        _isEditingView = false;
      });
      widget.onSaved();
    } catch (e) {
      if (!mounted || FirebaseAuth.instance.currentUser?.uid != user.uid) return;
      ToastUtils.showCenterToast(context, l10n.profileSaveError(_profileError(l10n, e)), isError: true);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _selectProfile(String profileId) async {
    final l10n = AppLocalizations.of(context)!;
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || _isSaving) return;
    final isDeselecting = _currentRoomProfileId == profileId;
    setState(() => _isSaving = true);
    try {
      final chosen = isDeselecting ? null : _profiles.firstWhere(
          (item) => item['id']?.toString() == profileId);
      final result = await _syncWorldProfile(chosen,
          operation: isDeselecting ? 'clear' : 'select');
      final profiles = (result['profiles'] as List)
          .map((item) => Map<String, dynamic>.from(item as Map)).toList();
      final selectedId = result['selectedProfileId']?.toString();
      if (selectedId != (isDeselecting ? null : profileId)) {
        throw StateError('World profile binding not confirmed');
      }
      if (!mounted || FirebaseAuth.instance.currentUser?.uid != user.uid) return;
      setState(() {
        _profiles = profiles;
        _currentRoomProfileId = selectedId;
      });
      widget.onSaved();
    } catch (e) {
      if (!mounted || FirebaseAuth.instance.currentUser?.uid != user.uid) return;
      ToastUtils.showCenterToast(context, l10n.profileSwitchError(_profileError(l10n, e)), isError: true);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _deleteProfile(Map<String, dynamic> profile) async {
    final user = FirebaseAuth.instance.currentUser;
    final profileId = profile['id']?.toString() ?? '';
    if (_isSaving || user == null || profileId.isEmpty || profileId == 'default') return;
    final l10n = AppLocalizations.of(context)!;
    final name = (profile['profileName'] ?? '').toString();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('${l10n.delete_btn}：$name'),
        content: Text(l10n.profile_delete_confirm_message),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(l10n.cancelButton)),
          TextButton(onPressed: () => Navigator.pop(dialogContext, true),
              style: TextButton.styleFrom(foregroundColor: Theme.of(dialogContext).colorScheme.error),
              child: Text(l10n.delete_btn)),
        ],
      ),
    );
    if (confirmed != true || !mounted || _isSaving ||
        FirebaseAuth.instance.currentUser?.uid != user.uid) return;
    setState(() => _isSaving = true);
    try {
      final response = await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('deletePlayerProfileUs',
              options: HttpsCallableOptions(timeout: const Duration(seconds: 70)))
          .call({'profileId': profileId});
      final result = Map<String, dynamic>.from(response.data as Map);
      if (result['ok'] != true) throw StateError('Profile deletion failed');
      final remaining = (result['profiles'] as List)
          .map((item) => Map<String, dynamic>.from(item as Map)).toList();
      final rooms = Map<String, dynamic>.from(result['roomProfiles'] as Map);
      final selected = rooms['world_${widget.worldId}']?.toString();
      if (!mounted || FirebaseAuth.instance.currentUser?.uid != user.uid) return;
      setState(() {
        _profiles = remaining;
        _currentRoomProfileId = remaining.any((p) => p['id']?.toString() == selected) ? selected : null;
        _editingProfileId = null;
        _isEditingView = false;
      });
      widget.onSaved();
    } catch (e) {
      if (mounted) ToastUtils.showCenterToast(context, '${l10n.delete_failed_msg}: ${_profileError(l10n, e)}', isError: true);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _fillLater() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      try {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .set({
          'hasHandledProfileIntro': true,
          'hasSkippedProfile': true,
        }, SetOptions(merge: true));
      } catch (e) {
        debugPrint('❌ 記錄拾光檔案稍後填寫失敗：$e');
      }
    }

    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final l10n = AppLocalizations.of(context)!;

    return PopScope(
      canPop: !_isSaving,
      onPopInvoked: (didPop) {
        if (didPop) return;
        ToastUtils.showCenterToast(
          context,
          l10n.pleaseWait,
          isError: false,
        );
      },
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: theme.scaffoldBackgroundColor,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          titleSpacing: 0,
          title: Text(
            _isEditingView
                ? (_editingProfileId == null
                ? l10n.createNewProfileTitle
                : l10n.editProfileTitle)
                : l10n.exclusiveProfileTitle,
            style: GoogleFonts.notoSerifTc(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: _isSaving
                ? null
                : () {
              if (_isEditingView && _profiles.isNotEmpty) {
                setState(() {
                  _editingProfileId = null;
                  _isEditingView = false;
                });
              } else {
                Navigator.pop(context);
              }
            },
          ),
        ),
        body: Stack(
          children: [
            Positioned(
              top: -16,
              right: -26,
              child: IgnorePointer(
                child: Opacity(
                  opacity: 0.10,
                  child: Image.asset(
                    'assets/images/contact/contact_top_right_botanical.webp',
                    width: 190,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            if (_isLoading)
              Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: primary.withValues(alpha: 0.7),
                ),
              )
            else if (_isEditingView)
              _buildEditPage(context)
            else
              _buildListPage(context),
          ],
        ),
      ),
    );
  }

  Widget _buildListPage(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final l10n = AppLocalizations.of(context)!;

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 48),
      children: [
        Text(
          l10n.profileSelectionDescription,
          textAlign: TextAlign.center,
          style: GoogleFonts.notoSerifTc(
            fontSize: 14,
            height: 1.7,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.58),
          ),
        ),
        const SizedBox(height: 24),
        ..._profiles.map((profile) {
          final profileId = profile['id']?.toString() ?? '';
          final isSelected = profileId == _currentRoomProfileId;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildProfileCard(
              context: context,
              profile: profile,
              isSelected: isSelected,
              onTap: () => _selectProfile(profileId),
              onEdit: () => _startEdit(profile),
            ),
          );
        }),
        if (_profiles.length < 10) ...[
          const SizedBox(height: 8),
          SizedBox(
            height: 54,
            child: OutlinedButton(
              onPressed: _isSaving ? null : _startCreate,
              style: OutlinedButton.styleFrom(
                foregroundColor: primary,
                backgroundColor: primary.withValues(alpha: 0.025),
                side: BorderSide(
                  color: primary.withValues(alpha: 0.30),
                  width: 1,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: Text(
                '＋  ${l10n.createNewProfileButton}',
                style: GoogleFonts.notoSerifTc(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
        const SizedBox(height: 14),
        Center(
          child: Text(
            '${_profiles.length} / 10',
            style: GoogleFonts.notoSerifTc(
              fontSize: 12,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.38),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileCard({
    required BuildContext context,
    required Map<String, dynamic> profile,
    required bool isSelected,
    required VoidCallback onTap,
    required VoidCallback onEdit,
  }) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final l10n = AppLocalizations.of(context)!;

    final name = (profile['name'] ?? '').toString().trim();
    final occupation = (profile['occupation'] ?? '').toString().trim();
    final intro = (profile['intro'] ?? '').toString().trim();

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: _isSaving ? null : onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.fromLTRB(16, 16, 10, 16),
          decoration: BoxDecoration(
            color: isSelected
                ? primary.withValues(alpha: 0.055)
                : theme.colorScheme.surface.withValues(alpha: 0.94),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected
                  ? primary.withValues(alpha: 0.42)
                  : primary.withValues(alpha: 0.10),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: primary.withValues(alpha: isSelected ? 0.055 : 0.025),
                blurRadius: 16,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 25,
                height: 25,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? primary : Colors.transparent,
                  border: Border.all(
                    color: isSelected
                        ? primary
                        : theme.colorScheme.onSurface.withValues(alpha: 0.24),
                    width: 1.5,
                  ),
                ),
                child: isSelected
                    ? Icon(
                  Icons.check_rounded,
                  size: 16,
                  color: theme.colorScheme.onPrimary,
                )
                    : null,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            (profile['profileName'] ?? '').toString() == '預設檔案'
                                ? l10n.defaultProfileName
                                : ((profile['profileName'] ?? '').toString().trim().isEmpty
                                ? l10n.unnamedProfile
                                : profile['profileName'].toString()),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.notoSerifTc(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.90),
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        IconButton(
                          tooltip: l10n.delete_btn,
                          onPressed: _isSaving ||
                                  (profile['id']?.toString() ?? '').isEmpty ||
                                  profile['id']?.toString() == 'default'
                              ? null
                              : () => _deleteProfile(profile),
                          padding: const EdgeInsets.all(4),
                          constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                          icon: Image.asset(
                            'assets/images/chat/chat_msg_delete_mask.webp',
                            width: 36,
                            height: 36,
                            fit: BoxFit.contain,
                            color: theme.colorScheme.error,
                            colorBlendMode: BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                    if (name.isNotEmpty || occupation.isNotEmpty) ...[
                      const SizedBox(height: 5),
                      Text(
                        [name, occupation]
                            .where((e) => e.isNotEmpty)
                            .join('  ·  '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.notoSerifTc(
                          fontSize: 13,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.60),
                        ),
                      ),
                    ],
                    if (intro.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        intro,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.notoSerifTc(
                          fontSize: 13,
                          height: 1.55,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.48),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              IconButton(
                tooltip: l10n.edit_btn,
                onPressed: _isSaving ? null : onEdit,
                padding: const EdgeInsets.all(4),
                constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                icon: Image.asset(
                  'assets/images/chat/chat_msg_edit_mask.webp',
                  width: 36,
                  height: 36,
                  fit: BoxFit.contain,
                  color: primary.withValues(alpha: 0.72),
                  colorBlendMode: BlendMode.srcIn,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEditPage(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final l10n = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        24,
        18,
        24,
        MediaQuery.of(context).viewInsets.bottom + 42,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.profileEditDescription,
            style: GoogleFonts.notoSerifTc(
              fontSize: 14,
              height: 1.7,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.56),
            ),
          ),
          const SizedBox(height: 26),
          _buildFieldLabel(context, l10n.profileNameLabel),
          const SizedBox(height: 8),
          _buildTextField(
            context: context,
            controller: _profileNameController,
            hint: l10n.profileNameHint,
          ),
          const SizedBox(height: 28),
          _buildSectionTitle(context, l10n.profile_section_basic_info),
          const SizedBox(height: 20),
          _buildFieldLabel(context, l10n.profileNicknameLabel),
          const SizedBox(height: 8),
          _buildTextField(
            context: context,
            controller: _nameController,
            hint: l10n.profileNicknameHint,
          ),
          const SizedBox(height: 16),
          _buildFieldLabel(context, l10n.charGenderLabel),
          const SizedBox(height: 8),
          _buildProfileGenderField(context),
          const SizedBox(height: 16),
          _buildFieldLabel(context, l10n.profileHeightLabel),
          const SizedBox(height: 8),
          _buildTextField(
            context: context,
            controller: _heightController,
            hint: l10n.profileHeightHint,
          ),
          const SizedBox(height: 16),
          _buildFieldLabel(context, l10n.profileAppearanceLabel),
          const SizedBox(height: 8),
          _buildTextField(
            context: context,
            controller: _appearanceController,
            hint: l10n.profileAppearanceHint,
          ),
          const SizedBox(height: 16),
          _buildFieldLabel(context, l10n.profileOccupationLabel),
          const SizedBox(height: 8),
          _buildTextField(
            context: context,
            controller: _occupationController,
            hint: l10n.profileOccupationHint,
          ),
          const SizedBox(height: 30),
          _buildSectionTitle(context, l10n.profile_section_about_me),
          const SizedBox(height: 20),
          _buildFieldLabel(context, l10n.profileIntroLabel),
          const SizedBox(height: 8),
          _buildTextField(
            context: context,
            controller: _personalityController,
            hint: l10n.profileIntroHint,
            maxLines: 5,
          ),
          const SizedBox(height: 28),
          SizedBox(
            width: double.infinity,
            height: 54,
            child: FilledButton(
              onPressed: _isSaving ? null : _saveProfile,
              style: FilledButton.styleFrom(
                backgroundColor: primary.withValues(alpha: 0.12),
                foregroundColor: primary,
                disabledBackgroundColor: primary.withValues(alpha: 0.06),
                disabledForegroundColor: primary.withValues(alpha: 0.35),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: BorderSide(
                    color: primary.withValues(alpha: 0.25),
                    width: 1,
                  ),
                ),
              ),
              child: _isSaving
                  ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: primary,
                ),
              )
                  : Text(
                l10n.saveProfileButton,
                style: GoogleFonts.notoSerifTc(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          if (_profiles.isEmpty) ...[
            const SizedBox(height: 10),
            Center(
              child: TextButton(
                onPressed: _isSaving ? null : _fillLater,
                child: Text(
                  l10n.fillLaterButton,
                  style: GoogleFonts.notoSerifTc(
                    fontSize: 14,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.45),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    final theme = Theme.of(context);

    return Center(
      child: Text(
        '—— $title ——',
        textAlign: TextAlign.center,
        style: GoogleFonts.notoSerifTc(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.1,
          color: theme.colorScheme.onSurface.withValues(alpha: 0.72),
        ),
      ),
    );
  }

  String? _profileGenderCode(dynamic value) {
    switch (value?.toString().trim().toLowerCase()) {
      case 'male': case 'm': case '男': case '男性': case '男生':
        return 'male';
      case 'female': case 'f': case '女': case '女性': case '女生':
        return 'female';
      case 'other': case '其他':
        return 'other';
      case 'unset': case '未設定': case '未選擇': case '未选择': case 'not selected':
        return 'unset';
      default:
        return null;
    }
  }

  Widget _buildProfileGenderField(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context);
    final other = locale.languageCode == 'zh'
        ? '其他'
        : const <String, String>{
            'en': 'Other', 'ja': 'その他', 'ko': '기타', 'vi': 'Khác',
            'id': 'Lainnya', 'th': 'อื่น ๆ', 'ar': 'أخرى', 'fr': 'Autre',
            'ms': 'Lain-lain', 'es': 'Otro', 'hi': 'अन्य', 'pt': 'Outro',
          }[locale.languageCode] ?? 'Other';
    return DropdownButtonFormField<String>(
      value: _profileGender,
      isExpanded: true,
      decoration: const InputDecoration(border: OutlineInputBorder()),
      hint: Text(l10n.genderNotSelected),
      items: [
        DropdownMenuItem(value: 'male', child: Text(l10n.genderMale)),
        DropdownMenuItem(value: 'female', child: Text(l10n.genderFemale)),
        DropdownMenuItem(value: 'other', child: Text(other)),
        DropdownMenuItem(value: 'unset', child: Text(l10n.genderNotSelected)),
      ],
      onChanged: _isSaving ? null : (value) {
        setState(() => _profileGender = value);
      },
    );
  }

  Widget _buildFieldLabel(BuildContext context, String label) {
    final theme = Theme.of(context);
    return Text(
      label,
      style: GoogleFonts.notoSerifTc(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: theme.colorScheme.onSurface.withValues(alpha: 0.74),
      ),
    );
  }

  Widget _buildTextField({
    required BuildContext context,
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
  }) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: GoogleFonts.notoSerifTc(
        fontSize: 15,
        color: theme.colorScheme.onSurface.withValues(alpha: 0.86),
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.notoSerifTc(
          fontSize: 14,
          color: theme.colorScheme.onSurface.withValues(alpha: 0.32),
        ),
        filled: true,
        fillColor: theme.colorScheme.surface.withValues(alpha: 0.82),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 16,
          vertical: maxLines > 1 ? 15 : 14,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: primary.withValues(alpha: 0.18),
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: primary.withValues(alpha: 0.52),
            width: 1.2,
          ),
        ),
      ),
    );
  }
}