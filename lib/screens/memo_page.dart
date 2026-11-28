import 'package:lianlian_shiguang/l10n/app_l10n.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/reminder_notification_service.dart';
import '../services/toast_utils.dart';
import 'character_model.dart';
import 'memo_editor_page.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';

//備忘錄
class MemoReminderCharacter {
  final String id;
  final String name;
  final String personalityType;

  const MemoReminderCharacter({
    required this.id,
    required this.name,
    required this.personalityType,
  });
}
// ✨ 3. 升級 Memo 模型，讓它能和 Firestore 溝通
class Memo {
  final String id;
  final String content;
  final DateTime reminderDate;
  final DateTime createdAt;

  Memo({
    required this.id,
    required this.content,
    required this.reminderDate,
    required this.createdAt,
  });

  // 從 Firestore 文件轉換成 Memo 物件
  factory Memo.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return Memo(
      id: doc.id,
      content: data['content'] ?? '',
      reminderDate: (data['reminderDate'] as Timestamp).toDate(),
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  // 將 Memo 物件轉換成可以存入 Firestore 的 Map
  Map<String, dynamic> toJson() {
    return {
      'content': content,
      'reminderDate': Timestamp.fromDate(reminderDate),
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}

class MemoPage extends StatefulWidget {
  // 1. 宣告它接收一個 Character 物件
  final Character character;

  // 2. 修改建構子
  const MemoPage({super.key, required this.character});

  @override
  State<MemoPage> createState() => _MemoPageState();
}

class _MemoPageState extends State<MemoPage> with SingleTickerProviderStateMixin {
  late final TabController _memoTabs;

  // 正式約定與玩家手動備忘完全分離。約定只能由後端在玩家確認後建立。
  CollectionReference<Map<String, dynamic>>? get _agreementsCollection {
    final uid = _userId;
    if (uid == null || uid.isEmpty) return null;
    return FirebaseFirestore.instance
        .collection('users').doc(uid)
        .collection('characters').doc(widget.character.id)
        .collection('role_agreements');
  }

  @override
  void initState() {
    super.initState();
    _memoTabs = TabController(length: 2, vsync: this);
    _memoTabs.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _memoTabs.dispose();
    super.dispose();
  }

  bool _isLoading = false; // <-- 這個可以保留，用於某些操作
  String? get _userId => FirebaseAuth.instance.currentUser?.uid;

  // ✨ 修改後的通用備忘錄路徑
  CollectionReference<Memo> get _memosCollection {
    if (_userId == null) {
      return FirebaseFirestore.instance.collection('dummy').withConverter<Memo>(
        fromFirestore: (snapshot, _) => Memo.fromFirestore(snapshot),
        toFirestore: (memo, _) => memo.toJson(),
      );
    }
    // 每個角色使用自己的備忘錄集合：
    // users/{uid}/characters/{characterId}/memos
    return FirebaseFirestore.instance
        .collection('users')
        .doc(_userId)
        .collection('characters')
        .doc(widget.character.id)
        .collection('memos')
        .withConverter<Memo>(
      fromFirestore: (snapshot, _) => Memo.fromFirestore(snapshot),
      toFirestore: (memo, _) => memo.toJson(),
    );
  }

  Future<void> _addMemo(
      String content,
      DateTime reminderDate,
      ) async {
    final l10n = AppLocalizations.of(context)!;
    if (_userId == null) return;

    final bool notificationGranted =
    await ReminderNotificationService
        .requestPermission();

    if (!notificationGranted && mounted) {
      ToastUtils.showCenterToast(
        context,
        l10n.memo_notification_permission_missing,
        isError: true,
      );
    }

    // 💌 使用目前聊天室角色作為提醒角色。
    final MemoReminderCharacter
    reminderCharacter =
    await _findMostChattedCharacter();

    final docRef =
    _memosCollection.doc();

    final memo = Memo(
      id: docRef.id,
      content: content,
      reminderDate: reminderDate,
      createdAt: DateTime.now(),
    );

    /*
   * 因為 Memo.toJson() 目前沒有提醒角色欄位，
   * 這裡直接用 Map 寫入額外資料。
   */
    await docRef.set(memo);

    await docRef.update({
      'reminderCharacterId':
      reminderCharacter.id,
      'reminderCharacterName':
      reminderCharacter.name,
      'reminderPersonalityType':
      reminderCharacter.personalityType,
      'notificationEnabled':
      notificationGranted,
    });

    if (notificationGranted) {
      await ReminderNotificationService
          .scheduleMemoNotification(
        memoId: docRef.id,
        reminderDateTime: reminderDate,
        characterName: reminderCharacter.name,
        memoContent: content,
        characterId: reminderCharacter.id,
        personalityType:
        reminderCharacter.personalityType,
      );
    }

    if (!mounted) return;

    ToastUtils.showCenterToast(
      context,
      notificationGranted
          ? l10n.memo_saved_with_reminder(reminderCharacter.name)
          : l10n.memo_saved_without_notification,
    );
    final pending =
    await ReminderNotificationService
        .getPendingNotifications();

    debugPrint(
        '目前通知數量：${pending.length}');

    for (final n in pending) {
      debugPrint(
          '${n.id} ${n.title} ${n.body}');
    }
  }

  Future<MemoReminderCharacter>
  _findMostChattedCharacter() async {
    final String? userId = _userId;

    // 備忘錄現在是角色專屬：
    // 在哪個角色聊天室新增，就由哪個角色負責提醒。
    if (userId == null) {
      return MemoReminderCharacter(
        id: widget.character.id,
        name: widget.character.name,
        personalityType: '',
      );
    }

    String personalityType = '';

    try {
      // 優先讀公開角色資料，保留原本依角色個性產生提醒文案的能力。
      final publicCharacterDoc =
      await FirebaseFirestore.instance
          .collection('artifacts')
          .doc(
        const String.fromEnvironment(
          'APP_ID',
          defaultValue: 'lianlianshiguang',
        ),
      )
          .collection('public_characters')
          .doc(widget.character.id)
          .get();

      Map<String, dynamic> characterData =
          publicCharacterDoc.data() ?? <String, dynamic>{};

      // 公開角色找不到時，再讀玩家自己的私人角色。
      if (characterData.isEmpty) {
        final privateCharacterDoc =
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
            .doc(widget.character.id)
            .get();

        characterData =
            privateCharacterDoc.data() ?? <String, dynamic>{};
      }

      final List<String> personalityParts = <String>[];

      final String detailedPersonality =
          characterData['detailedPersonality']
              ?.toString()
              .trim() ??
              '';

      final String toneAndStyle =
          characterData['toneAndStyle']
              ?.toString()
              .trim() ??
              '';

      final String personality =
          characterData['personality']
              ?.toString()
              .trim() ??
              '';

      if (detailedPersonality.isNotEmpty) {
        personalityParts.add(detailedPersonality);
      }

      if (toneAndStyle.isNotEmpty) {
        personalityParts.add(toneAndStyle);
      }

      if (personality.isNotEmpty) {
        personalityParts.add(personality);
      }

      final dynamic rawTags =
      characterData['personalityTags'];

      if (rawTags is List) {
        personalityParts.addAll(
          rawTags
              .map((tag) => tag.toString().trim())
              .where((tag) => tag.isNotEmpty),
        );
      }

      personalityType = personalityParts.join(' ');
    } catch (error, stackTrace) {
      debugPrint(
        '讀取目前角色提醒個性失敗：$error',
      );
      debugPrintStack(
        stackTrace: stackTrace,
      );
    }

    return MemoReminderCharacter(
      id: widget.character.id,
      name: widget.character.name,
      personalityType: personalityType,
    );
  }


  Future<void> _updateMemo(
      Memo memo,
      String newContent,
      DateTime newReminderDate,
      ) async {
    final l10n = AppLocalizations.of(context)!;
    if (_userId == null) return;

    final bool permissionGranted =
    await ReminderNotificationService
        .requestPermission();

    final MemoReminderCharacter
    reminderCharacter =
    await _findMostChattedCharacter();

    await _memosCollection
        .doc(memo.id)
        .update({
      'content': newContent,
      'reminderDate':
      Timestamp.fromDate(
        newReminderDate,
      ),
      'reminderCharacterId':
      reminderCharacter.id,
      'reminderCharacterName':
      reminderCharacter.name,
      'reminderPersonalityType':
      reminderCharacter.personalityType,
      'notificationEnabled':
      permissionGranted,
      'updatedAt':
      FieldValue.serverTimestamp(),
    });

    if (permissionGranted) {
      await ReminderNotificationService
          .rescheduleMemoNotification(
        memoId: memo.id,
        reminderDateTime:
        newReminderDate,
        characterName:
        reminderCharacter.name,
        memoContent: newContent,
        characterId:
        reminderCharacter.id,
        personalityType:
        reminderCharacter.personalityType,
      );
    } else {
      // 原本有通知但玩家後來關閉權限時，
      // 至少取消 App 中既有的排程。
      await ReminderNotificationService
          .cancelMemoNotification(
        memo.id,
      );
    }

    if (!mounted) return;

    ToastUtils.showCenterToast(
      context,
      permissionGranted
          ? l10n.memo_updated_with_reminder(reminderCharacter.name)
          : l10n.memo_updated_without_notification,
    );
  }

  Future<void> _deleteMemo(String memoId) async {
    final l10n = AppLocalizations.of(context)!;
    if (_userId == null) return;
    // 增加一個確認對話框，避免誤刪
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title:  Text(l10n.confirm_delete_title),
        content:Text(l10n.memo_delete_confirm),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child:  Text(l10n.cancelButton
          )),
          TextButton(onPressed: () => Navigator.of(context).pop(true), child:Text(l10n.delete_btn)),
        ],
      ),
    );
    if (confirm == true) {
      await ReminderNotificationService
          .cancelMemoNotification(
        memoId,
      );

      await _memosCollection.doc(memoId).delete();
    }
  }

  Future<void> _openMemoEditor({Memo? existingMemo}) async {
    final MemoEditorResult? result =
    await Navigator.push<MemoEditorResult>(
      context,
      MaterialPageRoute(
        builder: (_) => MemoEditorPage(
          characterName: widget.character.name,
          initialContent: existingMemo?.content ?? '',
          initialReminderDate:
          existingMemo?.reminderDate ?? DateTime.now(),
          isEditing: existingMemo != null,
        ),
      ),
    );

    if (result == null || !mounted) return;

    if (existingMemo == null) {
      await _addMemo(
        result.content,
        result.reminderDate,
      );
    } else {
      await _updateMemo(
        existingMemo,
        result.content,
        result.reminderDate,
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final onSurface = theme.colorScheme.onSurface;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 0,
        title: Text(
          l10n.memo_list_title(widget.character.name),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.notoSerifTc(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: onSurface,
          ),
        ),
        bottom: TabBar(
          controller: _memoTabs,
          indicatorColor: primary,
          labelColor: primary,
          unselectedLabelColor: onSurface.withValues(alpha: 0.54),
          tabs: [
            Tab(text: appL10n.role_agreement_tab_memo),
            Tab(text: appL10n.role_agreement_tab_appointments),
          ],
        ),
        actions: [
          StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
            stream: _userId == null ? null : FirebaseFirestore.instance
                .collection('users').doc(_userId).snapshots(),
            builder: (context, snapshot) {
              final on = snapshot.data?.data()?['roleAgreementDndEnabled'] == true;
              return IconButton(
                tooltip: on ? appL10n.role_agreement_dnd_on : appL10n.role_agreement_dnd_settings,
                icon: Icon(on ? Icons.bedtime_rounded : Icons.bedtime_outlined,
                  color: on ? primary : onSurface.withValues(alpha: 0.65)),
                onPressed: () async {
                  final uid = _userId;
                  if (uid == null) return;
                  final enable = await showDialog<bool>(context: context,
                    builder: (dialogContext) => AlertDialog(
                      title: Text(appL10n.role_agreement_dnd_title),
                      content: Text(on
                        ? appL10n.role_agreement_dnd_disable_note
                        : appL10n.role_agreement_dnd_enable_note),
                      actions: [
                        TextButton(onPressed:()=>Navigator.pop(dialogContext),child:Text(appL10n.cancel)),
                        FilledButton(onPressed:()=>Navigator.pop(dialogContext,true),
                          child:Text(on?appL10n.role_agreement_dnd_disable:appL10n.role_agreement_dnd_enable)),
                      ],
                    ));
                  if (enable != true) return;
                  try {
                    await FirebaseFirestore.instance.collection('users').doc(uid).set({
                      'roleAgreementDndEnabled': !on,
                      'roleAgreementTimezoneOffsetMinutes':DateTime.now().timeZoneOffset.inMinutes,
                    },SetOptions(merge:true));
                  } catch(e) {
                    if (mounted) ToastUtils.showCenterToast(context,appL10n.role_agreement_dnd_error(e.toString()),isError:true);
                  }
                },
              );
            },
          ),
          if (_memoTabs.index == 0) IconButton(
            tooltip: l10n.memo_add_title,
            icon: Icon(
              Icons.add_circle_outline_rounded,
              color: primary,
              size: 30,
            ),
            onPressed: () => _openMemoEditor(),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: TabBarView(
        controller: _memoTabs,
        children: [
          Stack(
        children: [
          Positioned(
            right: -22,
            bottom: -16,
            child: IgnorePointer(
              child: Opacity(
                opacity: 0.09,
                child: Image.asset(
                  'assets/images/chat/chat_tool_floral_right_bottom_mask.png',
                  width: 185,
                  fit: BoxFit.contain,
                  color: primary,
                  colorBlendMode: BlendMode.srcIn,
                  errorBuilder: (_, __, ___) =>
                  const SizedBox.shrink(),
                ),
              ),
            ),
          ),
          StreamBuilder<QuerySnapshot<Memo>>(
            stream: _memosCollection
                .orderBy('createdAt', descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState ==
                  ConnectionState.waiting) {
                return Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: primary,
                  ),
                );
              }

              if (snapshot.hasError) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      l10n.memo_load_error(snapshot.error.toString()),
                      textAlign: TextAlign.center,
                      style: GoogleFonts.notoSerifTc(
                        color: onSurface.withValues(alpha: 0.60),
                      ),
                    ),
                  ),
                );
              }

              if (!snapshot.hasData ||
                  snapshot.data!.docs.isEmpty) {
                return _buildEmptyState(
                  context,
                  l10n,
                );
              }

              final memos = snapshot.data!.docs
                  .map((doc) => doc.data())
                  .toList();

              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(
                  18,
                  14,
                  18,
                  36,
                ),
                physics: const BouncingScrollPhysics(),
                itemCount: memos.length,
                itemBuilder: (context, index) {
                  final memo = memos[index];
                  return _buildMemoCard(
                    context,
                    memo,
                    l10n,
                  );
                },
              );
            },
          ),
        ],
          ),
          _buildRoleAgreements(),
        ],
      ),
    );
  }

  String _roleAgreementFriendlyError(Object error, {required String action}) {
    if (error is FirebaseFunctionsException) {
      switch (error.code) {
        case 'not-found':
          return '找不到這筆約定，可能已經取消或刪除。';
        case 'failed-precondition':
          return action == 'delete'
              ? '這筆約定正在執行中，請先取消或稍後再刪除。'
              : '這筆約定目前無法變更，請重新整理後再試。';
        case 'unauthenticated':
          return '登入狀態已失效，請重新登入後再試。';
        case 'permission-denied':
          return '目前無法操作這筆約定。';
        case 'unavailable':
        case 'deadline-exceeded':
          return '目前連線不穩定，請稍後再試。';
      }
    }
    return '目前無法完成操作，請稍後再試。';
  }

  // 正式取消才更新雲端，刪除本機畫面不等於取消排程。
  Future<void> _cancelRoleAgreement(String agreementId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(appL10n.role_agreement_cancel_title),
        content: Text(appL10n.role_agreement_cancel_note),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(appL10n.world_chat_back1)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(appL10n.role_agreement_confirm_cancel)),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    try {
      await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('cancelRoleAgreement').call({
        'characterId': widget.character.id,
        'agreementId': agreementId,
      });
      if (mounted) ToastUtils.showCenterToast(context, appL10n.role_agreement_cancelled);
    } catch (e) {
      debugPrint('❌ 取消角色約定失敗: $e');
      if (mounted) ToastUtils.showCenterToast(
        context, _roleAgreementFriendlyError(e, action: 'cancel'), isError: true);
    }
  }

  // 從備忘錄直接修改已排程約定；伺服器會原子更新原約定和排程。
  Future<void> _editRoleAgreement(
      String agreementId, Map<String, dynamic> data) async {
    final stamp = data['scheduledAt'];
    if (stamp is! Timestamp || data['status'] != 'scheduled' ||
        data['deliveryEnabled'] == false) {
      ToastUtils.showCenterToast(context, appL10n.role_agreement_cannot_edit, isError: true);
      return;
    }
    final sessionId = (data['sessionId'] ?? '').toString();
    if (sessionId.isEmpty) {
      ToastUtils.showCenterToast(context, appL10n.role_agreement_chat_missing, isError: true);
      return;
    }
    final original = stamp.toDate();
    var edited = original;
    var submitting = false;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, refresh) => AlertDialog(
          title: Text(appL10n.role_agreement_edit),
          content: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.edit_calendar_outlined),
            title: Text(DateFormat('yyyy/MM/dd HH:mm').format(edited)),
            subtitle: Text(appL10n.role_agreement_edit_datetime),
            onTap: submitting ? null : () async {
              final now = DateTime.now();
              final initial = edited.isAfter(now) ? edited : now.add(const Duration(days: 1));
              final day = await showDatePicker(
                context: ctx,
                initialDate: initial,
                firstDate: DateTime(now.year, now.month, now.day),
                lastDate: DateTime(now.year + 1, now.month, now.day));
              if (day == null || !ctx.mounted) return;
              final time = await showTimePicker(
                  context: ctx, initialTime: TimeOfDay.fromDateTime(edited));
              if (time == null || !ctx.mounted) return;
              refresh(() => edited = DateTime(day.year, day.month, day.day,
                  time.hour, time.minute));
            },
          ),
          actions: [
            TextButton(onPressed: submitting ? null : () => Navigator.pop(ctx),
                child: Text(appL10n.role_agreement_keep_time)),
            FilledButton(
              onPressed: submitting ? null : () async {
                if (!edited.isAfter(DateTime.now().add(const Duration(minutes: 1)))) {
                  ScaffoldMessenger.of(ctx).showSnackBar(
                      SnackBar(content: Text(appL10n.role_agreement_future_time)));
                  return;
                }
                refresh(() => submitting = true);
                try {
                  final result = await FirebaseFunctions.instanceFor(region: 'us-central1')
                      .httpsCallable('updateRoleAgreementUs').call({
                    'characterId': widget.character.id,
                    'agreementId': agreementId,
                    'sessionId': sessionId,
                    'scheduledAtMs': edited.millisecondsSinceEpoch,
                  });
                  if (result.data is! Map || result.data['success'] != true) {
                    throw StateError('伺服器未確認修改成功');
                  }
                  if (!ctx.mounted) return;
                  Navigator.pop(ctx);
                  if (mounted) ToastUtils.showCenterToast(context, appL10n.role_agreement_time_updated);
                } catch (e) {
                  if (ctx.mounted) {
                    debugPrint('❌ 更新角色約定失敗: $e');
                    ScaffoldMessenger.of(ctx).showSnackBar(
                        SnackBar(content: Text(_roleAgreementFriendlyError(e, action: 'update'))));
                    refresh(() => submitting = false);
                  }
                }
              },
              child: Text(submitting ? appL10n.role_agreement_updating : appL10n.about_us_edit_confirm),
            ),
          ],
        ),
      ),
    );
  }

  // 刪除與取消分開：刪除需要後端同步移除待送排程，禁止直接從 App 刪除 Firestore。
  Future<void> _deleteRoleAgreement(String agreementId) async {
    final confirmed = await showDialog<bool>(context: context,
      builder: (ctx) => AlertDialog(
        title: Text(appL10n.role_agreement_delete_title),
        content: Text(appL10n.role_agreement_delete_note),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(appL10n.world_chat_back1)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(appL10n.confirm_delete_title)),
        ],
      ));
    if (confirmed != true || !mounted) return;
    try {
      final result = await FirebaseFunctions.instanceFor(region: 'us-central1')
        .httpsCallable('deleteRoleAgreementUs').call({
          'characterId': widget.character.id,
          'agreementId': agreementId,
        });
      if (result.data is! Map || result.data['success'] != true) {
        throw StateError('伺服器未確認刪除成功');
      }
      if (mounted) ToastUtils.showCenterToast(context, appL10n.role_agreement_deleted);
    } catch (e) {
      debugPrint('❌ 刪除角色約定失敗: $e');
      if (mounted) ToastUtils.showCenterToast(
        context, _roleAgreementFriendlyError(e, action: 'delete'), isError: true);
    }
  }

  // 只讀取正式約定。待同意提案不可顯示在這裡，避免誤導玩家已排程。
  Widget _buildRoleAgreements() {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final onSurface = theme.colorScheme.onSurface;
    final collection = _agreementsCollection;
    if (collection == null) {
      return Center(child: Text(appL10n.role_agreement_sign_in));
    }
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: collection.snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(appL10n.role_agreement_load_error(snapshot.error.toString()), textAlign: TextAlign.center),
          ));
        }
        if (!snapshot.hasData) {
          return Center(child: CircularProgressIndicator(color: primary, strokeWidth: 2));
        }
        final docs = snapshot.data!.docs.where((doc) {
          final status = doc.data()['status']?.toString() ?? '';
          return status != 'proposal' && status != 'pending_confirmation';
        }).toList();
        docs.sort((a, b) {
          final at = a.data()['scheduledAt'];
          final bt = b.data()['scheduledAt'];
          final aTime = at is Timestamp ? at.millisecondsSinceEpoch : 0;
          final bTime = bt is Timestamp ? bt.millisecondsSinceEpoch : 0;
          return bTime.compareTo(aTime);
        });
        if (docs.isEmpty) {
          return Center(child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 35),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.event_available_outlined, color: primary.withValues(alpha: .55), size: 56),
              const SizedBox(height: 18),
              Text(appL10n.role_agreement_empty, style: GoogleFonts.notoSerifTc(
                fontSize: 17, fontWeight: FontWeight.w600, color: onSurface)),
              const SizedBox(height: 10),
              Text(appL10n.role_agreement_empty_note,
                textAlign: TextAlign.center, style: TextStyle(color: onSurface.withValues(alpha: .6), height: 1.6)),
            ]),
          ));
        }
        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 32),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final data = docs[index].data();
            final content = (data['content'] ?? '').toString();
            final scheduledAt = data['scheduledAt'];
            final when = scheduledAt is Timestamp
                ? DateFormat('yyyy/MM/dd HH:mm').format(scheduledAt.toDate())
                : appL10n.role_agreement_time_pending;
            final isCall = data['method'] == 'call';
            final status = (data['status'] ?? 'scheduled').toString();
            final statusText = switch (status) {
              'scheduled' => appL10n.role_agreement_status_scheduled,
              'pending_delivery' => appL10n.role_agreement_status_pending,
              'completed' => appL10n.role_agreement_status_completed,
              'cancelled' => appL10n.role_agreement_status_cancelled,
              'missed' => appL10n.role_agreement_status_missed,
              'ringing' => appL10n.role_agreement_status_ringing,
              'accepted' => appL10n.role_agreement_status_accepted,
              'connection_failed' => appL10n.role_agreement_status_refunded,
              'delivery_failed' => appL10n.role_agreement_status_delivery_failed,
              'suppressed_dnd' => appL10n.role_agreement_status_dnd,
              _ => appL10n.role_agreement_status_unknown(status),
            };
            return Card(
              color: theme.colorScheme.surface,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Icon(isCall ? Icons.phone_in_talk_outlined : Icons.notifications_active_outlined,
                      color: primary, size: 20),
                    const SizedBox(width: 8),
                    Expanded(child: Text(isCall ? appL10n.role_agreement_incoming : appL10n.role_agreement_reminder,
                      style: TextStyle(color: primary, fontWeight: FontWeight.w600))),
                    Text(statusText, style: TextStyle(color: onSurface.withValues(alpha: .56), fontSize: 12)),
                  ]),
                  const SizedBox(height: 12),
                  Text(content.isEmpty ? appL10n.role_agreement_no_content : content,
                    style: GoogleFonts.notoSerifTc(fontSize: 15, color: onSurface)),
                  const SizedBox(height: 9),
                  Text(when, style: TextStyle(color: onSurface.withValues(alpha: .65), fontSize: 12)),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Wrap(
                      spacing: 6,
                      children: [
                        if (status == 'scheduled' && data['deliveryEnabled'] != false)
                          TextButton.icon(
                            onPressed: () => _editRoleAgreement(docs[index].id, data),
                            icon: const Icon(Icons.edit_calendar_outlined, size: 18),
                            label: Text(appL10n.edit_btn),
                          ),
                        if (status == 'scheduled' || status == 'pending_delivery' || status == 'ringing')
                          TextButton.icon(
                            onPressed: () => _cancelRoleAgreement(docs[index].id),
                            icon: const Icon(Icons.event_busy_outlined, size: 18),
                            label: Text(appL10n.cancel),
                          ),
                        TextButton.icon(
                          onPressed: () => _deleteRoleAgreement(docs[index].id),
                          icon: const Icon(Icons.delete_outline, size: 18),
                          label: Text(appL10n.delete_btn),
                        ),
                      ],
                    ),
                  ),
                  if (isCall) Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(appL10n.role_agreement_charge_note,
                      style: TextStyle(color: onSurface.withValues(alpha: .56), fontSize: 11)),
                  ),
                ]),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState(
      BuildContext context,
      AppLocalizations l10n,
      ) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final onSurface = theme.colorScheme.onSurface;

    return Center(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(32, 20, 32, 80),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Opacity(
              opacity: 0.22,
              child: Image.asset(
                'assets/images/chat/chat_menu_memo_mask.png',
                width: 112,
                height: 112,
                fit: BoxFit.contain,
                color: primary,
                colorBlendMode: BlendMode.srcIn,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              ),
            ),
            const SizedBox(height: 26),
            Text(
              l10n.memo_empty_state,
              textAlign: TextAlign.center,
              style: GoogleFonts.notoSerifTc(
                color: onSurface.withValues(alpha: 0.54),
                fontSize: 15.5,
                height: 1.75,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMemoCard(
      BuildContext context,
      Memo memo,
      AppLocalizations l10n,
      ) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final onSurface = theme.colorScheme.onSurface;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.97),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: primary.withValues(alpha: 0.11),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => _openMemoEditor(
          existingMemo: memo,
        ),
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 17, 12, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                memo.content,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.notoSerifTc(
                  fontSize: 15.5,
                  height: 1.65,
                  color: onSurface.withValues(alpha: 0.86),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.memo_reminder_date_display(
                        DateFormat('yyyy/MM/dd HH:mm')
                            .format(memo.reminderDate),
                      ),
                      style: GoogleFonts.notoSerifTc(
                        fontSize: 11.8,
                        color: onSurface.withValues(alpha: 0.46),
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.memo_edit_title,
                    onPressed: () => _openMemoEditor(
                      existingMemo: memo,
                    ),
                    icon: Image.asset(
                      'assets/images/chat/chat_msg_edit_mask.webp',
                      width: 28,
                      height: 28,
                      color: primary,
                      colorBlendMode: BlendMode.srcIn,
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.delete_btn,
                    onPressed: () => _deleteMemo(memo.id),
                    icon: Image.asset(
                      'assets/images/chat/chat_msg_delete_mask.webp',
                      width: 28,
                      height: 28,
                      color: theme.colorScheme.error,
                      colorBlendMode: BlendMode.srcIn,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}