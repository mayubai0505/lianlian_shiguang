import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:intl/intl.dart';
import '../services/toast_utils.dart';
import 'moment_detail_page.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';
import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'dart:typed_data';

import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lianlian_shiguang/l10n/app_l10n.dart';
// Local labels for the new mailbox operations; existing ARB keys remain unchanged.
String _mailActionText(BuildContext context, int key) {
  final locale = Localizations.localeOf(context);
  final language = locale.languageCode;
  const labels = <String, List<String>>{
    'zh_Hant': ['一鍵全部已讀','確定將所有未讀信件標記為已讀？','全部標記為已讀','回覆','輸入回覆內容','送出','回覆已送出','讀取往來紀錄失敗','我','客服','重試','寄送中','操作失敗，請稍後再試'],
    'zh_Hans': ['一键全部已读','确定将所有未读信件标记为已读？','全部标记为已读','回复','输入回复内容','发送','回复已发送','读取往来记录失败','我','客服','重试','发送中','操作失败，请稍后再试'],
    'en': ['Mark all as read','Mark every unread message as read?','All marked as read','Reply','Write a reply','Send','Reply sent','Could not load conversation','Me','Support','Retry','Sending','Operation failed. Please try again.'],
    'ja': ['すべて既読にする','未読のメールをすべて既読にしますか？','すべて既読にしました','返信','返信を入力','送信','返信を送信しました','履歴を読み込めませんでした','自分','サポート','再試行','送信中','操作に失敗しました。もう一度お試しください。'],
    'ko': ['모두 읽음 표시','읽지 않은 모든 메시지를 읽음으로 표시할까요?','모두 읽음으로 표시했습니다','답장','답장을 입력하세요','보내기','답장을 보냈습니다','대화 기록을 불러오지 못했습니다','나','고객 지원','다시 시도','전송 중','실패했습니다. 다시 시도해 주세요.'],
    'es': ['Marcar todo como leído','¿Marcar todos los mensajes no leídos como leídos?','Todo marcado como leído','Responder','Escribe una respuesta','Enviar','Respuesta enviada','No se pudo cargar la conversación','Yo','Soporte','Reintentar','Enviando','No se pudo completar. Inténtalo de nuevo.'],
    'fr': ['Tout marquer comme lu','Marquer tous les messages non lus comme lus ?','Tout est marqué comme lu','Répondre','Écrire une réponse','Envoyer','Réponse envoyée','Impossible de charger la conversation','Moi','Assistance','Réessayer','Envoi en cours','Échec. Veuillez réessayer.'],
    'pt': ['Marcar tudo como lido','Marcar todas as mensagens não lidas como lidas?','Tudo marcado como lido','Responder','Escreva uma resposta','Enviar','Resposta enviada','Não foi possível carregar a conversa','Eu','Suporte','Tentar novamente','Enviando','Falha na operação. Tente novamente.'],
    'id': ['Tandai semua telah dibaca','Tandai semua pesan belum dibaca sebagai telah dibaca?','Semua ditandai telah dibaca','Balas','Tulis balasan','Kirim','Balasan terkirim','Gagal memuat percakapan','Saya','Dukungan','Coba lagi','Mengirim','Operasi gagal. Coba lagi.'],
    'ms': ['Tandakan semua sebagai dibaca','Tandakan semua mesej belum dibaca sebagai dibaca?','Semua ditandakan dibaca','Balas','Tulis balasan','Hantar','Balasan dihantar','Gagal memuatkan perbualan','Saya','Sokongan','Cuba lagi','Menghantar','Operasi gagal. Cuba lagi.'],
    'th': ['ทำเครื่องหมายว่าอ่านทั้งหมด','ทำเครื่องหมายข้อความที่ยังไม่ได้อ่านทั้งหมดหรือไม่','ทำเครื่องหมายว่าอ่านทั้งหมดแล้ว','ตอบกลับ','เขียนข้อความตอบกลับ','ส่ง','ส่งข้อความแล้ว','โหลดการสนทนาไม่สำเร็จ','ฉัน','ฝ่ายสนับสนุน','ลองอีกครั้ง','กำลังส่ง','ดำเนินการไม่สำเร็จ โปรดลองอีกครั้ง'],
    'vi': ['Đánh dấu tất cả đã đọc','Đánh dấu mọi thư chưa đọc là đã đọc?','Đã đánh dấu tất cả đã đọc','Trả lời','Nhập câu trả lời','Gửi','Đã gửi trả lời','Không tải được cuộc trò chuyện','Tôi','Hỗ trợ','Thử lại','Đang gửi','Thao tác thất bại. Vui lòng thử lại.'],
    'ar': ['تمييز الكل كمقروء','هل تريد تمييز جميع الرسائل غير المقروءة كمقروءة؟','تم تمييز الكل كمقروء','رد','اكتب ردًا','إرسال','تم إرسال الرد','تعذر تحميل المحادثة','أنا','الدعم','إعادة المحاولة','جارٍ الإرسال','تعذر إكمال العملية. حاول مرة أخرى.'],
    'hi': ['सभी को पढ़ा हुआ चिह्नित करें','सभी अपठित संदेशों को पढ़ा हुआ चिह्नित करें?','सभी पढ़े हुए चिह्नित हैं','उत्तर दें','उत्तर लिखें','भेजें','उत्तर भेजा गया','वार्तालाप लोड नहीं हो सका','मैं','सहायता','फिर कोशिश करें','भेज रहे हैं','कार्रवाई असफल रही। फिर कोशिश करें।'],
  };
  final lang = language == 'zh' ? ((locale.scriptCode == 'Hans' || ['CN','SG'].contains(locale.countryCode)) ? 'zh_Hans' : 'zh_Hant') : language;
  return (labels[lang] ?? labels['en']!)[key];
}

// 信件內容
class NotificationListPage extends StatefulWidget {
  const NotificationListPage({super.key});

  @override
  State<NotificationListPage> createState() => _NotificationListPageState();
}

class _NotificationListPageState extends State<NotificationListPage> {
  bool _isSelectionMode = false;
  bool _isMarkingAllRead = false;
  bool _isSyncingRewardMail = false;
  bool _showCollectedOnly = false;
  final Set<String> _selectedMailIds = <String>{};
  final Map<String, List<String>> _selectedMailGroups = {};

  String _mailGroupKey(QueryDocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    final type = data['type'];
    final reportId = data['reportId']?.toString().trim() ?? '';
    if ((type == 'cs_received' || type == 'cs_reply') && reportId.isNotEmpty) {
      return 'support:$reportId';
    }
    return 'mail:${doc.id}';
  }

  // A thread may contain old notification documents. Read only the revisions
  // the player actually opened, so a concurrent new reply remains unread.
  Future<void> _markSupportGroupRead(String uid, List<QueryDocumentSnapshot> docs) async {
    if (FirebaseAuth.instance.currentUser?.uid != uid) return;
    final db = FirebaseFirestore.instance;
    final unread = docs.where((doc) => (doc.data() as Map<String, dynamic>)['isRead'] == false);
    for (final doc in unread) {
      if (FirebaseAuth.instance.currentUser?.uid != uid) return;
      final observed = doc.data() as Map<String, dynamic>;
      await db.runTransaction<void>((tx) async {
        final ref = db.collection('users').doc(uid).collection('mailbox').doc(doc.id);
        final latest = await tx.get(ref);
        final data = latest.data();
        if (FirebaseAuth.instance.currentUser?.uid != uid || data == null ||
            data['isRead'] != false || data['reportId'] != observed['reportId'] ||
            data['type'] != observed['type'] ||
            data['supportThreadSeq'] != observed['supportThreadSeq'] ||
            data['createdAt'] != observed['createdAt']) return;
        tx.update(ref, {'isRead': true});
      });
    }
  }
  final FirebaseFunctions _rewardMailFunctions = FirebaseFunctions.instanceFor(
    region: 'us-central1',
  );

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _syncRewardCampaignsToMailbox();
    });
  }

  Future<void> _syncRewardCampaignsToMailbox() async {
    if (_isSyncingRewardMail ||
        FirebaseAuth.instance.currentUser == null) {
      return;
    }

    _isSyncingRewardMail = true;

    try {
      await _rewardMailFunctions
          .httpsCallable('syncRewardCampaignsToMailboxUs')
          .call();
    } on FirebaseFunctionsException catch (error) {
      // 同步活動信失敗不能妨礙玩家閱讀原有信件。
      debugPrint(
        '⚠️ 同步活動禮物信件失敗：'
            '${error.code} ${error.message}',
      );
    } catch (error, stackTrace) {
      debugPrint('⚠️ 同步活動禮物信件發生錯誤：$error');
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      _isSyncingRewardMail = false;
    }
  }

  // 點擊信件時，標記為已讀
  Future<void> _markAsRead(String userId, String docId) async {
    await FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('mailbox')
        .doc(docId)
        .update({'isRead': true});
  }

  Future<void> _markAllAsRead(String uid) async {
    if (_isMarkingAllRead || FirebaseAuth.instance.currentUser?.uid != uid) return;
    final confirmed = await showDialog<bool>(context: context, builder: (ctx) => AlertDialog(
      title: Text(_mailActionText(ctx, 0)), content: Text(_mailActionText(ctx, 1)),
      actions: [TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(AppLocalizations.of(ctx)!.cancelButton)),
        FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(_mailActionText(ctx, 0)))],
    ));
    if (confirmed != true || !mounted || _isMarkingAllRead || FirebaseAuth.instance.currentUser?.uid != uid) return;
    setState(() => _isMarkingAllRead = true);
    try {
      final result = await _rewardMailFunctions.httpsCallable('markAllMailboxReadUs', options: HttpsCallableOptions(timeout: const Duration(seconds: 120))).call({'expectedUid':uid});
      if (result.data is! Map || result.data['success'] != true) throw StateError('Read-all not confirmed');
      if (mounted && FirebaseAuth.instance.currentUser?.uid == uid) ToastUtils.showCenterToast(context, _mailActionText(context, 2));
    } catch (e) {
      debugPrint('mail read-all failed: ${e is FirebaseFunctionsException ? e.code : e.runtimeType}');
      if (mounted && FirebaseAuth.instance.currentUser?.uid == uid) ToastUtils.showCenterToast(context, _mailActionText(context, 12), isError: true);
    } finally {
      if (mounted) setState(() => _isMarkingAllRead = false);
    }
  }

  Future<void> _toggleMailCollected({
    required String userId,
    required String docId,
    required bool isCollected,
  }) async {
    final mailRef = FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('mailbox')
        .doc(docId);

    if (isCollected) {
      await mailRef.update({
        'isCollected': false,
        'collectedAt': FieldValue.delete(),
      });
    } else {
      await mailRef.update({
        'isCollected': true,
        'collectedAt': FieldValue.serverTimestamp(),
      });
    }
  }

  void _enterSelectionMode() {
    setState(() {
      _isSelectionMode = true;
      _selectedMailIds.clear();
      _selectedMailGroups.clear();
    });
  }

  void _exitSelectionMode() {
    setState(() {
      _isSelectionMode = false;
      _selectedMailIds.clear();
      _selectedMailGroups.clear();
    });
  }

  void _toggleMailSelection(String key, List<QueryDocumentSnapshot> group) {
    setState(() {
      if (_selectedMailIds.contains(key)) {
        _selectedMailIds.remove(key);
        _selectedMailGroups.remove(key);
      } else {
        _selectedMailIds.add(key);
        _selectedMailGroups[key] = group.map((doc) => doc.id).toList();
      }
    });
  }

  Future<void> _deleteSelectedMails(
      String userId,
      ) async {
    if (_selectedMailIds.isEmpty) {
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    final int deleteCount = _selectedMailIds.length;
    final mailIds = _selectedMailIds.expand((key) => _selectedMailGroups[key] ?? const <String>[]).toSet();

    // ==========================================
    // 1. 置中確認
    // ==========================================
    final bool confirmed =
        await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (dialogContext) {
            return AlertDialog(
              title:  Row(
                children: [
                  Text(l10n.mailDeleteTitle),
                ],
              ),
              content: Text(l10n.mailDeleteConfirm(_selectedMailIds.length),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(
                      dialogContext,
                    ).pop(false);
                  },
                  child:
                  Text(l10n.cancelButton),
                ),
                FilledButton(
                  style:
                  FilledButton.styleFrom(
                    backgroundColor:
                    Colors.redAccent,
                  ),
                  onPressed: () {
                    Navigator.of(
                      dialogContext,
                    ).pop(true);
                  },
                  child:
                  Text(l10n.delete_btn),
                ),
              ],
            );
          },
        ) ??
            false;

    if (!confirmed || !mounted || FirebaseAuth.instance.currentUser?.uid != userId) {
      return;
    }

    try {
      final db =
          FirebaseFirestore.instance;

      // 未領取的創作者禮物必須保留信件入口，避免玩家失去領取管道。
      final pendingChecks = await Future.wait(mailIds.map((mailId) =>
          db.collection('users').doc(userId).collection('mailbox').doc(mailId).get()));
      if (pendingChecks.any((mail) => (mail.data()?['type'] == 'creator_flower_gift' &&
          mail.data()?['claimStatus'] == 'pending') ||
          (mail.data()?['type'] == 'collectible_gift' && mail.data()?['claimed'] != true))) {
        if (mounted) ToastUtils.showCenterToast(context, AppLocalizations.of(context)!.notification_claim_before_delete1, isError: true);
        return;
      }
      final ids = mailIds.toList();
      for (var i = 0; i < ids.length; i += 400) {
        if (FirebaseAuth.instance.currentUser?.uid != userId) return;
        final batch = db.batch();
        for (final mailId in ids.skip(i).take(400)) {
          batch.delete(db.collection('users').doc(userId).collection('mailbox').doc(mailId));
        }
        await batch.commit();
      }

      if (!mounted) return;

      // ==========================================
      // 2. 回復一般信箱模式
      // ==========================================
      setState(() {
        _isSelectionMode = false;
        _selectedMailIds.clear();
        _selectedMailGroups.clear();
      });

      // ==========================================
      // 3. 共用的置中提示
      // ==========================================
      ToastUtils.showCenterToast(
        context,
        l10n.mailDeleteSuccess(deleteCount),
      );
    } catch (e, stackTrace) {
      debugPrint(
        '❌ 批次刪除信件失敗：$e',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        l10n.mailDeleteFailed,
        isError: true,
      );
    }
  }

  // 好感度專屬情話系統
  String _getAffectionQuote(int score, AppLocalizations l10n) {
    if (score >= 2430) return l10n.affection_quote_lv5;
    if (score >= 1720) return l10n.affection_quote_lv4;
    if (score >= 550) return l10n.affection_quote_lv3;
    if (score >= 150) return l10n.affection_quote_lv2;
    if (score >= 60) return l10n.affection_quote_lv1;
    return l10n.affection_quote_lv0;
  }

  Future<void> _openMailDetail({
    required BuildContext context,
    required String userId,
    required String docId,
    required bool isRead,
    required String title,
    required String body,
    required String caseNumber,
    required String timeText,
    String originalQuestion = '',
    String fromName = '',
    bool isCollectible = false,
    bool isCollected = false,
    String mailTheme = '',
    String characterAvatarPath = '',
    List<String> interactionDates = const [],
    String mailType = '',
    String reportId = '',
    List<QueryDocumentSnapshot> supportGroup = const [],
  }) async {
    if (supportGroup.isNotEmpty) {
      try {
        await _markSupportGroupRead(userId, supportGroup);
      } catch (e) {
        debugPrint('Support group read failed: ${e.runtimeType}');
        if (mounted) ToastUtils.showCenterToast(this.context, _mailActionText(this.context, 12), isError: true);
      }
    } else if (!isRead) {
      await _markAsRead(userId, docId);
    }

    if (!context.mounted || FirebaseAuth.instance.currentUser?.uid != userId) return;

    String supportSubject = '';
    String supportContent = '';
    String supportReportedContent = '';
    String supportImageUrl = '';
    String supportReply = '';

    if ((mailType == 'cs_received' || mailType == 'cs_reply') &&
        reportId.trim().isNotEmpty) {
      try {
        final reportSnapshot = await FirebaseFirestore.instance
            .collection('reports')
            .doc(reportId.trim())
            .get();

        final reportData =
            reportSnapshot.data() ?? <String, dynamic>{};

        final categoryLabel =
            reportData['categoryLabel']?.toString().trim() ?? '';
        final reason =
            reportData['reason']?.toString().trim() ?? '';

        supportSubject = [
          categoryLabel,
          reason,
        ].where((value) => value.isNotEmpty).join('・');

        supportContent =
            reportData['content']?.toString().trim() ?? '';
        supportReportedContent =
            reportData['reportedContent']?.toString().trim() ?? '';
        supportImageUrl =
            reportData['imageUrl']?.toString().trim() ?? '';

        final storedReply =
            reportData['adminReply']?.toString().trim() ?? '';

        supportReply = storedReply.isNotEmpty
            ? storedReply
            : (mailType == 'cs_reply' ? body.trim() : '');
      } catch (error, stackTrace) {
        debugPrint('⚠️ 讀取客服案件內容失敗：$error');
        debugPrintStack(stackTrace: stackTrace);
      }
    }

    if (!context.mounted || FirebaseAuth.instance.currentUser?.uid != userId) return;

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _MailDetailPage(
          userId: userId,
          docId: docId,
          title: title,
          body: body,
          caseNumber: caseNumber,
          timeText: timeText,
          originalQuestion: originalQuestion,
          fromName: fromName,
          isCollectible: isCollectible,
          initiallyCollected: isCollected,
          mailTheme: mailTheme,
          characterAvatarPath: characterAvatarPath,
          interactionDates: interactionDates,
          mailType: mailType,
          reportId: reportId,
          supportSubject: supportSubject,
          supportContent: supportContent,
          supportReportedContent: supportReportedContent,
          supportImageUrl: supportImageUrl,
          supportReply: supportReply,
          legacyMailboxReplies: supportGroup.reversed.where((doc) => (doc.data() as Map<String, dynamic>)['type'] == 'cs_reply').map((doc) {
            final data = doc.data() as Map<String, dynamic>;
            final stamp = data['createdAt'];
            return <String, dynamic>{'role':'admin', 'body':data['body']?.toString() ?? '', 'createdAtMs':stamp is Timestamp ? stamp.millisecondsSinceEpoch : null, 'supportThreadSeq':data['supportThreadSeq']};
          }).toList(),
        ),
      ),
    );
  }

  Future<void> _openRewardCampaignDetail({
    required String userId,
    required String docId,
    required bool isRead,
    required Map<String, dynamic> data,
    required String timeText,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    if (!isRead) {
      await _markAsRead(userId, docId);
    }

    if (!mounted) return;

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _RewardCampaignDetailPage(
          recipientUid: userId,
          campaignId: data['type'] == 'collectible_gift' ? docId : data['rewardCampaignId']?.toString() ??
              data['campaignId']?.toString() ??
              '',
          title: data['title']?.toString() ?? l10n.mailActivityGiftFallback,
          body: data['body']?.toString() ?? '',
          rewardAmount: (data['rewardAmount'] as num?)?.toInt() ??
              int.tryParse(data['rewardAmount']?.toString() ?? '') ??
              0,
          rewardType: data['rewardType']?.toString() ?? 'flowerPoints',
          rewardItem: data['rewardItem'] is Map
              ? Map<String, dynamic>.from(data['rewardItem'] as Map)
              : const <String, dynamic>{},
          attachments: (data['attachments'] is List ? data['attachments'] as List : const [])
              .whereType<Map>().map((item) => Map<String, dynamic>.from(item)).toList(),
          timeText: timeText,
          endAt: _readMailDateTime(
            data['endAt'] ?? data['expiresAt'],
          ),
          initiallyClaimed:
          data['claimed'] == true || data['isClaimed'] == true,
        ),
      ),
    );
  }

  DateTime? _readMailDateTime(dynamic value) {
    if (value is Timestamp) {
      return value.toDate();
    }

    if (value is DateTime) {
      return value;
    }

    return DateTime.tryParse(value?.toString() ?? '')?.toLocal();
  }


  Widget _buildMailboxBadge(
      String assetPath, {
        double size = 44,
      }) {
    return SizedBox(
      width: size,
      height: size,
      child: Image.asset(
        assetPath,
        width: size,
        height: size,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Theme.of(context)
                .colorScheme
                .primary
                .withValues(alpha: 0.08),
          ),
        ),
      ),
    );
  }

  Widget _buildMailboxFilterTab({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          height: 38,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected
                ? primary.withValues(alpha: 0.10)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Text(
            label,
            style: GoogleFonts.notoSerifTc(
              fontSize: 13,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              color: selected
                  ? primary
                  : theme.colorScheme.onSurface.withValues(alpha: 0.58),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final String? userId = FirebaseAuth.instance.currentUser?.uid;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: _isSelectionMode
            ? IconButton(
          tooltip: l10n.mailCancelSelection,
          icon: const Icon(Icons.close_rounded),
          onPressed: _exitSelectionMode,
        )
            : null,
        title: Text(
          _isSelectionMode
              ? l10n.mailSelectedCount(_selectedMailIds.length)
              : l10n.mailbox_title,
          style: GoogleFonts.notoSerifTc(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        actions: [
          if (!_isSelectionMode)
            PopupMenuButton<String>(
              tooltip: l10n.moreOptions,
              icon: const Icon(Icons.more_vert_rounded),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: theme.colorScheme.surface,
              onSelected: (value) {
                if (value == 'delete') {
                  _enterSelectionMode();
                } else if (value == 'read_all' && userId != null) {
                  _markAllAsRead(userId);
                }
              },
              itemBuilder: (_) =>  [
                PopupMenuItem<String>(
                  value: 'read_all',
                  enabled: userId != null && !_isMarkingAllRead,
                  child: Row(children: [
                    Icon(Icons.mark_email_read_outlined, color: theme.colorScheme.primary, size: 22),
                    const SizedBox(width: 10),
                    Flexible(child: Text(_mailActionText(context, 0), style: GoogleFonts.notoSerifTc(fontSize: 13))),
                  ]),
                ),
                PopupMenuItem<String>(
                  value: 'delete',
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/images/chat/chat_msg_delete_mask.webp',
                        width: 22,
                        height: 22,
                        color: Colors.redAccent,
                        colorBlendMode: BlendMode.srcIn,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        l10n.mailDeleteTitle,
                        style: GoogleFonts.notoSerifTc(
                          fontSize: 13,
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
      bottomNavigationBar: _isSelectionMode &&
          _selectedMailIds.isNotEmpty &&
          userId != null
          ? SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.redAccent.withValues(alpha: 0.05),
              foregroundColor: Colors.redAccent,
              side: BorderSide(
                color: Colors.redAccent.withValues(alpha: 0.45),
              ),
              padding: const EdgeInsets.symmetric(vertical: 13),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: () => _deleteSelectedMails(userId),
            icon: Image.asset(
              'assets/images/chat/chat_msg_delete_mask.webp',
              width: 21,
              height: 21,
              color: Colors.redAccent,
              colorBlendMode: BlendMode.srcIn,
            ),
            label: Text(
              l10n.mailDeleteSelected(_selectedMailIds.length),
              style: GoogleFonts.notoSerifTc(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      )
          : null,
      body: userId == null
          ? Center(child: Text(l10n.please_login_first))
          : Column(
        children: [
          if (!_isSelectionMode)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(21),
                  border: Border.all(
                    color: theme.colorScheme.primary.withValues(alpha: 0.16),
                  ),
                ),
                child: Row(
                  children: [
                    _buildMailboxFilterTab(
                      label: l10n.mailFilterAll,
                      selected: !_showCollectedOnly,
                      onTap: () {
                        setState(() {
                          _showCollectedOnly = false;
                          _selectedMailIds.clear();
                          _selectedMailGroups.clear();
                        });
                      },
                    ),
                    _buildMailboxFilterTab(
                      label: l10n.mailFilterCollected,
                      selected: _showCollectedOnly,
                      onTap: () {
                        setState(() {
                          _showCollectedOnly = true;
                          _selectedMailIds.clear();
                          _selectedMailGroups.clear();
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .doc(userId)
                  .collection('mailbox')
                  .orderBy('createdAt', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting &&
                    !snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  if (_isSelectionMode || _selectedMailIds.isNotEmpty) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (mounted) {
                        _exitSelectionMode();
                      }
                    });
                  }

                  return Center(
                    child: Text(
                      l10n.mailbox_empty,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  );
                }

                final allMailbox = snapshot.data!.docs;
                // Firestore already sorts newest-first. Group by reportId only,
                // not by title or case number, so different cases never merge.
                final groups = <String, List<QueryDocumentSnapshot>>{};
                for (final doc in allMailbox) {
                  (groups[_mailGroupKey(doc)] ??= <QueryDocumentSnapshot>[]).add(doc);
                }
                final mailbox = groups.entries.where((entry) => !_showCollectedOnly ||
                    entry.value.any((doc) => (doc.data() as Map<String, dynamic>)['isCollected'] == true)).toList();

                if (mailbox.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          l10n.mailCollectedEmptyTitle,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          l10n.mailCollectedEmptyHint,
                          style: TextStyle(
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(12, 2, 12, 14),
                  itemCount: mailbox.length,
                  itemBuilder: (context, index) {
                    final entry = mailbox[index];
                    final group = entry.value;
                    final doc = group.first;
                    final data = doc.data() as Map<String, dynamic>;
                    final bool isSupportThread = entry.key.startsWith('support:');
                    final bool isRead = group.every((mail) => (mail.data() as Map<String, dynamic>)['isRead'] != false);
                    final String type =
                        data['type']?.toString() ?? 'system';
                    final bool isQixiLetter =
                        type == 'qixi_letter' ||
                            data['theme']?.toString() == 'qixi_2026';

                    final bool isCollected = group.any((mail) => (mail.data() as Map<String, dynamic>)['isCollected'] == true);
                    String title =
                        data['title']?.toString() ?? l10n.new_notification;
                    String body = data['body']?.toString() ?? '';

                    final String caseNumber =
                        data['caseNumber']?.toString().trim() ?? '';

                    final String originalQuestion = [
                      data['originalQuestion'],
                      data['question'],
                      data['originalMessage'],
                      data['inquiry'],
                      data['customerQuestion'],
                    ]
                        .map((value) => value?.toString().trim() ?? '')
                        .firstWhere(
                          (value) => value.isNotEmpty,
                      orElse: () => '',
                    );

                    final String storedFromName =
                        data['fromName']?.toString().trim() ?? '';

                    final String fromName = storedFromName.isNotEmpty
                        ? storedFromName
                        : type == 'admin_mail'
                        ? l10n.officialManagementTeam
                        : '';

                    if (type == 'follow') {
                      title = l10n.mailbox_follow_title;
                      final String followFromName = data['fromName']?.toString() ??
                          l10n.default_new_player;
                      body = l10n.mailbox_follow_body(followFromName);
                    }

                    final Timestamp? createdAt = data['createdAt'] as Timestamp?;
                    final String? postId = data['postId']?.toString();

                    final String timeText = createdAt != null
                        ? DateFormat('MM/dd HH:mm').format(createdAt.toDate())
                        : '';

                    final bool isSelected = _selectedMailIds.contains(entry.key);

                    Widget leadingIcon;

                    if (isQixiLetter) {
                      leadingIcon = Container(
                        width: 48,
                        height: 48,
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.90),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFFE9B4CA),
                          ),
                        ),
                        child: Image.asset(
                          'assets/images/love.webp',
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                        ),
                      );
                    } else if (type == 'like') {
                      leadingIcon = _buildMailboxBadge(
                        'assets/images/chat/chat_mail_like_badge.png',
                      );
                    } else if (type == 'follow') {
                      leadingIcon = _buildMailboxBadge(
                        'assets/images/chat/chat_mail_follow_badge.png',
                      );
                    } else if (type == 'comment') {
                      leadingIcon = _buildMailboxBadge(
                        'assets/images/chat/chat_mail_comment_badge.png',
                      );
                    } else if (type == 'creator_moment' ||
                        type == 'character_moment') {
                      leadingIcon = _buildMailboxBadge(
                        'assets/images/chat/chat_mail_notification_badge.png',
                      );
                    } else if (type == 'cs_reply' || type == 'cs_received') {
                      leadingIcon = _buildMailboxBadge(
                        'assets/images/chat/chat_mail_support_badge.png',
                      );
                    } else if (type == 'admin_mail' ||
                        type == 'reward_campaign' || type == 'collectible_gift' ||
                        type == 'affection') {
                      leadingIcon = _buildMailboxBadge(
                        'assets/images/chat/chat_mail_announcement_badge.png',
                      );
                    } else {
                      leadingIcon = _buildMailboxBadge(
                        'assets/images/chat/chat_mail_notification_badge.png',
                      );
                    }

                    Widget buildSelectionLeading() {
                      if (_isSelectionMode) {
                        return Checkbox(
                          value: isSelected,
                          activeColor: theme.colorScheme.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                          onChanged: (_) => _toggleMailSelection(entry.key, group),
                        );
                      }

                      return Stack(
                        children: [
                          leadingIcon,
                          if (!isRead)
                            Positioned(
                              top: 0,
                              right: 0,
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.primary,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: theme.colorScheme.surface,
                                    width: 1.5,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      );
                    }

                    // 好感度升級卡片
                    if (type == 'affection') {
                      final int score = data['score'] is num
                          ? (data['score'] as num).toInt()
                          : int.tryParse(data['score']?.toString() ?? '') ?? 0;
                      final String charName =
                          data['characterName']?.toString() ?? l10n.default_he;
                      final String affectionTitle =
                      l10n.affection_upgrade_title(charName);
                      final String affectionBody =
                          '${_getAffectionQuote(score, l10n)}\n\n${l10n.flower_reward}';

                      return Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: isRead
                                ? [theme.cardColor, theme.cardColor]
                                : [
                              Colors.pink.shade50,
                              Colors.orange.shade50,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Colors.pinkAccent.withValues(alpha: 0.3),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.pink.withValues(alpha: 0.1),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(16),
                          leading: buildSelectionLeading(),
                          title: Text(
                            affectionTitle,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.pink,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 8),
                              Text(
                                _getAffectionQuote(score, l10n),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.grey[800],
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Colors.pinkAccent.shade100,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      l10n.flower_reward,
                                      style: const TextStyle(
                                        color: Colors.pinkAccent,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          trailing: _isSelectionMode
                              ? null
                              : Text(
                            timeText,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                          onTap: () async {
                            if (_isSelectionMode) {
                              _toggleMailSelection(entry.key, group);
                              return;
                            }

                            await _openMailDetail(
                              context: context,
                              userId: userId,
                              docId: doc.id,
                              isRead: isRead,
                              title: title,
                              body: body,
                              caseNumber: caseNumber,
                              timeText: timeText,
                              originalQuestion: originalQuestion,
                              fromName: fromName,
                              isCollectible: data['isCollectible'] == true,
                              isCollected: data['isCollected'] == true,
                              mailTheme: data['theme']?.toString() ?? '',
                              characterAvatarPath:
                              data['characterAvatarPath']?.toString() ?? '',
                              interactionDates: List<String>.from(
                                data['interactionDates'] ?? const <String>[],
                              ),
                            );
                          },
                        ),
                      );
                    }

                    // 一般信件／通知：緊湊文青卡片
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      decoration: BoxDecoration(
                        color: isRead
                            ? theme.colorScheme.surface
                            : Color.alphaBlend(
                          theme.colorScheme.primary
                              .withValues(alpha: 0.055),
                          theme.colorScheme.surface,
                        ),
                        borderRadius: BorderRadius.circular(17),
                        border: Border.all(
                          color: isQixiLetter
                              ? const Color(0xFFE8C6D5)
                              : theme.colorScheme.primary
                              .withValues(alpha: isRead ? 0.10 : 0.18),
                        ),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(17),
                        onTap: () async {
                          if (_isSelectionMode) {
                            _toggleMailSelection(entry.key, group);
                            return;
                          }

                          if (postId != null &&
                              (type == 'like' ||
                                  type == 'comment' ||
                                  type == 'creator_moment' ||
                                  type == 'character_moment')) {
                            if (!isRead) {
                              await _markAsRead(userId, doc.id);
                            }

                            if (!context.mounted) return;

                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    MomentDetailPage(postId: postId),
                              ),
                            );
                            return;
                          }

                          if (type == 'creator_flower_gift' &&
                              data['claimStatus'] == 'pending') {
                            if (!isRead) await _markAsRead(userId, doc.id);
                            if (!context.mounted) return;
                            await Navigator.push(context, MaterialPageRoute(
                              builder: (_) => _CreatorGiftClaimDetailPage(
                                giftId: data['giftId']?.toString() ?? '',
                                title: title,
                                body: body,
                                amount: (data['flowerAmount'] as num?)?.toInt() ?? 0,
                                userId: userId,
                                mailId: doc.id,
                              ),
                            ));
                            return;
                          }

                          if (type == 'reward_campaign' || type == 'collectible_gift') {
                            await _openRewardCampaignDetail(
                              userId: userId,
                              docId: doc.id,
                              isRead: isRead,
                              data: data,
                              timeText: timeText,
                            );
                            return;
                          }

                          await _openMailDetail(
                            context: context,
                            userId: userId,
                            docId: doc.id,
                            isRead: isRead,
                            title: title,
                            body: body,
                            caseNumber: caseNumber,
                            timeText: timeText,
                            originalQuestion: originalQuestion,
                            fromName: fromName,
                            isCollectible: data['isCollectible'] == true,
                            isCollected: data['isCollected'] == true,
                            mailTheme: data['theme']?.toString().trim() ?? '',
                            characterAvatarPath:
                            data['characterAvatarPath']?.toString().trim() ??
                                '',
                            interactionDates: List<String>.from(
                              data['interactionDates'] ?? const <String>[],
                            ),
                            mailType: type,
                            reportId:
                            data['reportId']?.toString().trim() ?? '',
                            supportGroup: isSupportThread ? group : const [],
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 10, 11, 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              buildSelectionLeading(),
                              const SizedBox(width: 11),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            title,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.notoSerifTc(
                                              fontSize: 14,
                                              fontWeight: isQixiLetter || !isRead
                                                  ? FontWeight.w700
                                                  : FontWeight.w600,
                                              color: isQixiLetter
                                                  ? const Color(0xFF68425F)
                                                  : theme
                                                  .colorScheme.onSurface,
                                            ),
                                          ),
                                        ),
                                        if (!_isSelectionMode) ...[
                                          const SizedBox(width: 8),
                                          Text(
                                            timeText,
                                            style: GoogleFonts.notoSerifTc(
                                              fontSize: 10.5,
                                              color: theme.colorScheme.onSurface
                                                  .withValues(alpha: 0.40),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                    if (isQixiLetter) ...[
                                      const SizedBox(height: 4),
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 7,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFFFEFF5),
                                            borderRadius:
                                            BorderRadius.circular(10),
                                            border: Border.all(
                                              color: const Color(0xFFE5ABC4),
                                            ),
                                          ),
                                          child: Text(
                                            l10n.mailQixiLimitedBadge,
                                            style: GoogleFonts.notoSerifTc(
                                              color: const Color(0xFF984A6B),
                                              fontSize: 9,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                    const SizedBox(height: 3),
                                    Text(
                                      body,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.notoSerifTc(
                                        fontSize: 12.5,
                                        height: 1.45,
                                        color: theme.colorScheme.onSurface
                                            .withValues(alpha: 0.62),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (!_isSelectionMode && isCollected) ...[
                                const SizedBox(width: 6),
                                const Padding(
                                  padding: EdgeInsets.only(top: 20),
                                  child: Icon(
                                    Icons.bookmark_rounded,
                                    size: 17,
                                    color: Color(0xFFD96391),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// 創作者贈禮專用：僅「新版待領取信件」會進入此頁。
class _CreatorGiftClaimDetailPage extends StatefulWidget {
  final String giftId;
  final String title;
  final String body;
  final int amount;
  final String userId;
  final String mailId;
  const _CreatorGiftClaimDetailPage({
    required this.giftId, required this.title, required this.body,
    required this.amount, required this.userId, required this.mailId,
  });
  @override
  State<_CreatorGiftClaimDetailPage> createState() => _CreatorGiftClaimDetailPageState();
}

class _CreatorGiftClaimDetailPageState extends State<_CreatorGiftClaimDetailPage> {
  bool _busy = false;
  Future<void> _claim() async {
    if (_busy || widget.giftId.isEmpty) return;
    setState(() => _busy = true);
    try {
      final result = await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('claimCreatorFlowerGiftUs').call({'giftId': widget.giftId});
      final data = result.data is Map ? Map<String, dynamic>.from(result.data as Map) : <String, dynamic>{};
      if (!mounted) return;
      ToastUtils.showCenterToast(context,
        data['alreadyClaimed'] == true ? AppLocalizations.of(context)!.notification_creator_gift_already_claimed1 : AppLocalizations.of(context)!.notification_creator_gift_claim_success1(data['amount'] ?? widget.amount),
      );
    } on FirebaseFunctionsException catch (e) {
      if (mounted) ToastUtils.showCenterToast(context, AppLocalizations.of(context)!.notification_error1, isError: true);
    } catch (e) {
      if (mounted) ToastUtils.showCenterToast(context, AppLocalizations.of(context)!.notification_error1, isError: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }
  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.notification_creator_gift_title1)),
      body: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance.collection('users').doc(widget.userId)
            .collection('mailbox').doc(widget.mailId).snapshots(),
        builder: (context, snapshot) {
          final claimed = snapshot.data?.data()?['claimStatus'] == 'claimed';
          return ListView(padding: const EdgeInsets.all(24), children: [
            Text(widget.title, style: GoogleFonts.notoSerifTc(fontSize: 21, fontWeight: FontWeight.w600)),
            const SizedBox(height: 18),
            Text(widget.body, style: GoogleFonts.notoSerifTc(fontSize: 15, height: 1.7)),
            const SizedBox(height: 24),
            Text(AppLocalizations.of(context)!.notification_creator_gift_amount1(widget.amount), style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: primary)),
            const SizedBox(height: 20),
            FilledButton(onPressed: claimed || _busy ? null : _claim,
                child: Text(claimed ? AppLocalizations.of(context)!.notification_creator_gift_claimed1 : _busy ? AppLocalizations.of(context)!.notification_creator_gift_claiming1 : AppLocalizations.of(context)!.notification_creator_gift_claim_button1)),
          ]);
        },
      ),
    );
  }
}

class _RewardCampaignDetailPage extends StatefulWidget {
  final String campaignId;
  final String recipientUid;
  final String title;
  final String body;
  final int rewardAmount;
  final String rewardType;
  final Map<String, dynamic> rewardItem;
  final List<Map<String, dynamic>> attachments;
  final String timeText;
  final DateTime? endAt;
  final bool initiallyClaimed;

  const _RewardCampaignDetailPage({
    required this.campaignId,
    required this.recipientUid,
    required this.title,
    required this.body,
    required this.rewardAmount,
    required this.rewardType,
    required this.rewardItem,
    this.attachments = const [],
    required this.timeText,
    required this.endAt,
    required this.initiallyClaimed,
  });

  @override
  State<_RewardCampaignDetailPage> createState() =>
      _RewardCampaignDetailPageState();
}

class _RewardCampaignDetailPageState
    extends State<_RewardCampaignDetailPage> {
  final FirebaseFunctions _functions = FirebaseFunctions.instanceFor(
    region: 'us-central1',
  );

  bool _isClaiming = false;
  late bool _isClaimed;

  bool get _isItemReward =>
      widget.rewardType == 'avatar_frame' || widget.rewardType == 'sticker';

  String get _rewardName {
    final name = widget.rewardItem['name']?.toString().trim() ?? '';
    if (name.isNotEmpty) return name;
    final l10n = AppLocalizations.of(context)!;
    return widget.rewardType == 'avatar_frame' ? l10n.avatar_frame_message : l10n.memory_collection_stickers1;
  }

  String get _rewardImageUrl =>
      widget.rewardItem['imageUrl']?.toString().trim() ?? '';


  @override
  void initState() {
    super.initState();
    _isClaimed = widget.initiallyClaimed;
  }

  bool get _isExpired {
    final endAt = widget.endAt;
    return endAt != null && DateTime.now().isAfter(endAt);
  }

  Future<void> _claimReward() async {
    final l10n = AppLocalizations.of(context)!;
    if (_isClaiming || _isClaimed || _isExpired) return;
    if (FirebaseAuth.instance.currentUser?.uid != widget.recipientUid) return;

    if (widget.campaignId.isEmpty) {
      ToastUtils.showCenterToast(
        context,
        l10n.rewardCampaignMissingData,
        isError: true,
      );
      return;
    }

    setState(() {
      _isClaiming = true;
    });

    try {
      final result = await _functions
          .httpsCallable('claimRewardCampaignUs')
          .call({
        'campaignId': widget.campaignId,
        'expectedUid': widget.recipientUid,
      });

      final data = result.data is Map
          ? Map<String, dynamic>.from(result.data as Map)
          : <String, dynamic>{};

      if (!mounted || FirebaseAuth.instance.currentUser?.uid != widget.recipientUid) return;

      setState(() {
        _isClaimed = true;
      });

      final int receivedAmount =
          (data['rewardAmount'] as num?)?.toInt() ?? widget.rewardAmount;
      final claimedItem = data['rewardItem'] is Map
          ? Map<String, dynamic>.from(data['rewardItem'] as Map)
          : const <String, dynamic>{};
      final claimedName = claimedItem['name']?.toString().trim() ?? '';
      final receivedType = data['rewardType']?.toString() ?? widget.rewardType;

      ToastUtils.showCenterToast(
        context,
        receivedType == 'collectible_gift' ? l10n.rewardCampaignClaimed :
        receivedType == 'avatar_frame'
            ? l10n.reward_claim_named(claimedName.isNotEmpty ? claimedName : _rewardName)
            : receivedType == 'sticker'
                ? l10n.reward_claim_named(claimedName.isNotEmpty ? claimedName : _rewardName)
                : l10n.rewardCampaignClaimSuccess(receivedAmount),
      );
    } on FirebaseFunctionsException catch (error) {
      debugPrint(
        '❌ 領取活動禮物失敗：'
            '${error.code} ${error.message}',
      );

      if (!mounted) return;

      // 後端若告知已領過，當作已領取，不再讓玩家重複按。
      if (error.code == 'already-exists') {
        setState(() {
          _isClaimed = true;
        });

        ToastUtils.showCenterToast(
          context,
          l10n.rewardCampaignAlreadyClaimed,
        );
        return;
      }

      ToastUtils.showCenterToast(
        context,
        l10n.rewardCampaignClaimFailed,
        isError: true,
      );
    } catch (error, stackTrace) {
      debugPrint('❌ 領取活動禮物發生錯誤：$error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        l10n.rewardCampaignClaimFailed,
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isClaiming = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final endAt = widget.endAt;
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.rewardCampaignTitle),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title,
                style: GoogleFonts.notoSerifTc(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              if (widget.timeText.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  widget.timeText,
                  style: TextStyle(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                    fontSize: 12,
                  ),
                ),
              ],
              const SizedBox(height: 26),
              SelectableText(
                widget.body,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.75,
                ),
              ),
              const SizedBox(height: 26),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.pink.shade50,
                      Colors.purple.shade50,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: Colors.pinkAccent.withValues(alpha: 0.25),
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      l10n.rewardCampaignContains,
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    if (widget.rewardType == 'collectible_gift') ...[
                      Wrap(
                        spacing: 12, runSpacing: 16, alignment: WrapAlignment.center,
                        children: widget.attachments.map((item) => SizedBox(
                          width: 106,
                          child: Column(mainAxisSize: MainAxisSize.min, children: [
                            SizedBox(width: 92, height: 92, child: CachedNetworkImage(
                              imageUrl: item['imageUrl']?.toString() ?? '', fit: BoxFit.contain,
                              errorWidget: (_, __, ___) => const Icon(Icons.image_not_supported_outlined),
                            )),
                            const SizedBox(height: 6),
                            Text(item['name']?.toString() ?? '', textAlign: TextAlign.center,
                                style: TextStyle(color: theme.colorScheme.onSurface)),
                          ]),
                        )).toList(),
                      ),
                    ] else if (_isItemReward) ...[
                      if (_rewardImageUrl.isNotEmpty) ...[
                        SizedBox(
                          width: 172,
                          height: 172,
                          child: CachedNetworkImage(
                            imageUrl: _rewardImageUrl,
                            fit: BoxFit.contain,
                            placeholder: (_, __) => const Center(
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                            errorWidget: (_, __, ___) => const Center(
                              child: Icon(Icons.image_not_supported_outlined, size: 40),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                      Text(
                        _rewardName,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: theme.colorScheme.onSurface,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.rewardType == 'avatar_frame' ? l10n.mail_reward_limited_frame : l10n.mail_reward_limited_sticker,
                        style: TextStyle(
                          color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
                          fontSize: 12,
                        ),
                      ),
                    ] else
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            l10n.rewardCampaignFlowerAmount(widget.rewardAmount),
                            style: const TextStyle(
                              color: Colors.pinkAccent,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    if (endAt != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        l10n.rewardCampaignDeadline(
                          DateFormat('yyyy/MM/dd HH:mm').format(endAt),
                        ),
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _isClaiming || _isClaimed || _isExpired
                      ? null
                      : _claimReward,
                  icon: _isClaiming
                      ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                      : Icon(
                    _isClaimed
                        ? Icons.check_circle_rounded
                        : _isExpired
                        ? Icons.event_busy_rounded
                        : Icons.redeem_rounded,
                  ),
                  label: Text(
                    _isClaiming
                        ? l10n.rewardCampaignClaiming
                        : _isClaimed
                        ? l10n.rewardCampaignClaimed
                        : _isExpired
                        ? l10n.rewardCampaignEnded
                        : l10n.rewardCampaignClaimButton,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MailDetailPage extends StatefulWidget {
  final String userId;
  final String docId;
  final String title;
  final String body;
  final String caseNumber;
  final String timeText;
  final String originalQuestion;
  final String fromName;
  final bool isCollectible;
  final bool initiallyCollected;
  final String mailTheme;
  final String characterAvatarPath;
  final List<String> interactionDates;
  final String mailType;
  final String reportId;
  final String supportSubject;
  final String supportContent;
  final String supportReportedContent;
  final String supportImageUrl;
  final String supportReply;
  final List<Map<String, dynamic>> legacyMailboxReplies;

  const _MailDetailPage({
    required this.userId,
    required this.docId,
    required this.title,
    required this.body,
    required this.caseNumber,
    required this.timeText,
    required this.originalQuestion,
    required this.fromName,
    required this.isCollectible,
    required this.initiallyCollected,
    required this.mailTheme,
    required this.characterAvatarPath,
    required this.interactionDates,
    this.mailType = '',
    this.reportId = '',
    this.supportSubject = '',
    this.supportContent = '',
    this.supportReportedContent = '',
    this.supportImageUrl = '',
    this.supportReply = '',
    this.legacyMailboxReplies = const [],
  });

  @override
  State<_MailDetailPage> createState() => _MailDetailPageState();
}

class _MailDetailPageState extends State<_MailDetailPage> {
  late bool _isCollected;
  bool _isUpdatingCollected = false;
  OverlayEntry? _mailToastEntry;
  Timer? _mailToastTimer;
  bool get _isQixiLetter => widget.mailTheme == 'qixi_2026';

  @override
  void initState() {
    super.initState();
    _isCollected = widget.initiallyCollected;
  }

  @override
  void dispose() {
    _mailToastTimer?.cancel();
    _mailToastEntry?.remove();
    _mailToastEntry = null;
    super.dispose();
  }

  Widget _buildMailShareCard({
    ImageProvider<Object>? avatarProvider,
  }) {
    final bool isQixi = _isQixiLetter;
    final l10n = AppLocalizations.of(context)!;

    return Material(
      color: Colors.transparent,
      child: Container(
        width: 420,
        padding: const EdgeInsets.fromLTRB(28, 30, 28, 28),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isQixi
                ? const [
              Color(0xFFFFEAF2),
              Color(0xFFF0E8FF),
              Color(0xFFFFF9FC),
            ]
                : const [
              Color(0xFFF8F5F7),
              Color(0xFFFFFFFF),
            ],
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isQixi) ...[
              Image.asset(
                'assets/images/love.webp',
                width: 82,
                height: 82,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 7),
              Text(
                l10n.mailQixiThreeDayPromise,
                style: TextStyle(
                  color: Color(0xFF68425F),
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  final bool completed =
                      index < widget.interactionDates.length.clamp(0, 3);

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 7),
                    child: Image.asset(
                      completed
                          ? 'assets/images/qixi_progress_on.webp'
                          : 'assets/images/qixi_progress_off.webp',
                      width: 38,
                      height: 38,
                      fit: BoxFit.contain,
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),
            ],
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 25, 24, 28),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.88),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: isQixi
                      ? const Color(0xFFE6AEC7)
                      : const Color(0xFFE1D9DE),
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF9E718B).withValues(alpha: 0.12),
                    blurRadius: 18,
                    offset: const Offset(0, 7),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (avatarProvider != null) ...[
                    Center(
                      child: Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [
                              Color(0xFFFFB7D0),
                              Color(0xFFBDA7F2),
                            ],
                          ),
                        ),
                        child: ClipOval(
                          child: Image(
                            image: avatarProvider,
                            width: 62,
                            height: 62,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                  ],
                  Text(
                    widget.title,
                    style: const TextStyle(
                      color: Color(0xFF68425F),
                      fontSize: 23,
                      height: 1.35,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (widget.fromName.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(
                      isQixi
                          ? l10n.mailQixiFromCharacter(widget.fromName)
                          : l10n.mailFromCharacter(widget.fromName),
                      style: const TextStyle(
                        color: Color(0xFF806779),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  const SizedBox(height: 18),
                  Container(
                    height: 1,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          Color(0xFFE5ABC4),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    widget.body,
                    style: const TextStyle(
                      color: Color(0xFF4F414B),
                      fontSize: 16,
                      height: 1.85,
                    ),
                  ),
                  if (isQixi) ...[
                    const SizedBox(height: 24),
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        l10n.mailQixiCollectionLabel,
                        style: TextStyle(
                          color: Color(0xFF9A456A),
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              l10n.lianlianShiguang,
              style: TextStyle(
                color: Color(0xFF8D7284),
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _shareMailAsImage() async {
    final l10n = AppLocalizations.of(context)!;
    ImageProvider<Object>? avatarProvider;

    try {
      final String avatarPath = widget.characterAvatarPath.trim();

      if (avatarPath.startsWith('http')) {
        avatarProvider = CachedNetworkImageProvider(avatarPath);
      } else if (avatarPath.isNotEmpty) {
        avatarProvider = AssetImage(avatarPath);
      }

      if (avatarProvider != null) {
        await precacheImage(avatarProvider, context);
      }

      if (!mounted) return;

      _showMailCenterToast(
        l10n.mailShareGenerating,
      );

      final Uint8List imageBytes =
      await ScreenshotController().captureFromLongWidget(
        InheritedTheme.captureAll(
          context,
          Directionality(
            textDirection: Directionality.of(context),
            child: _buildMailShareCard(
              avatarProvider: avatarProvider,
            ),
          ),
        ),
        constraints: const BoxConstraints(
          maxWidth: 420,
        ),
        delay: const Duration(milliseconds: 150),
        pixelRatio: 2,
      );

      if (!mounted) return;

      final String safeFileName = widget.title
          .replaceAll(RegExp(r'[\\/:*?"<>|]'), '')
          .trim();

      await Share.shareXFiles(
        [
          XFile.fromData(
            imageBytes,
            mimeType: 'image/png',
            name: safeFileName.isNotEmpty
                ? '$safeFileName.png'
                : 'lianlian_letter.png',
          ),
        ],
        text: _isQixiLetter && widget.fromName.isNotEmpty
            ? l10n.mailShareQixiMessage(widget.fromName)
            : l10n.mailShareDefaultMessage,
      );
    } catch (error, stackTrace) {
      debugPrint('❌ 生成信件分享圖片失敗：$error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      _showMailCenterToast(
        l10n.mailShareImageFailed,
        isError: true,
      );
    }
  }

  void _showMailCenterToast(
      String message, {
        bool isError = false,
        IconData? icon,
      }) {
    _mailToastTimer?.cancel();
    _mailToastEntry?.remove();
    _mailToastEntry = null;

    final overlay = Overlay.of(context);

    _mailToastEntry = OverlayEntry(
      builder: (_) {
        return Positioned.fill(
          child: IgnorePointer(
            child: Material(
              color: Colors.transparent,
              child: Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 32),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2B252A)
                        .withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 14,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        icon ??
                            (isError
                                ? Icons.error_outline_rounded
                                : Icons.bookmark_rounded),
                        color: isError
                            ? Colors.redAccent.shade100
                            : const Color(0xFFFFB7D0),
                        size: 21,
                      ),
                      const SizedBox(width: 9),
                      Flexible(
                        child: Text(
                          message,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );

    overlay.insert(_mailToastEntry!);

    _mailToastTimer = Timer(
      const Duration(milliseconds: 1500),
          () {
        _mailToastEntry?.remove();
        _mailToastEntry = null;
      },
    );
  }

  Future<void> _toggleCollected() async {
    if (!widget.isCollectible || _isUpdatingCollected) {
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    final bool nextValue = !_isCollected;

    setState(() {
      _isCollected = nextValue;
      _isUpdatingCollected = true;
    });

    try {
      final mailRef = FirebaseFirestore.instance
          .collection('users')
          .doc(widget.userId)
          .collection('mailbox')
          .doc(widget.docId);

      await mailRef.set(
        {
          'isCollected': nextValue,
          if (nextValue)
            'collectedAt': FieldValue.serverTimestamp()
          else
            'collectedAt': FieldValue.delete(),
        },
        SetOptions(merge: true),
      );

      if (!mounted) return;

      _showMailCenterToast(
        nextValue ? l10n.mailCollectedSuccess : l10n.mailCollectedCancelled,
      );
    } catch (error, stackTrace) {
      debugPrint('❌ 更新信件收藏狀態失敗：$error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      setState(() {
        _isCollected = !nextValue;
      });

      _showMailCenterToast(
        l10n.mailCollectedUpdateFailed,
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isUpdatingCollected = false;
        });
      }
    }
  }

  Widget _buildCollectButton({
    required Color color,
  }) {
    if (!widget.isCollectible) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context)!;
    return IconButton(
      tooltip: _isCollected ? l10n.mailRemoveCollectionTooltip : l10n.mailAddCollectionTooltip,
      onPressed: _isUpdatingCollected ? null : _toggleCollected,
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        child: _isUpdatingCollected
            ? SizedBox(
          key: const ValueKey('loading'),
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: color,
          ),
        )
            : Icon(
          _isCollected
              ? Icons.bookmark_rounded
              : Icons.bookmark_border_rounded,
          key: ValueKey(_isCollected),
          color: color,
        ),
      ),
    );
  }

  Widget _buildCaseNumberCard(
      ThemeData theme,
      AppLocalizations l10n,
      ) {
    if (widget.caseNumber.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer
            .withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.mailCaseNumber,
                  style: TextStyle(
                    fontSize: 12,
                    color: theme.colorScheme.onSurface
                        .withValues(alpha: 0.55),
                  ),
                ),
                const SizedBox(height: 4),
                SelectableText(
                  widget.caseNumber,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: l10n.mailCopyCaseNumber,
            icon: const Icon(
              Icons.copy_rounded,
              size: 20,
            ),
            onPressed: () async {
              await Clipboard.setData(
                ClipboardData(text: widget.caseNumber),
              );

              if (!mounted) return;

              _showMailCenterToast(
                l10n.mailCaseNumberCopied,
                icon: Icons.copy_rounded,
              );
            },
          ),
        ],
      ),
    );
  }

  bool get _isCustomerServiceMail =>
      widget.mailType == 'cs_received' ||
          widget.mailType == 'cs_reply';

  Widget _buildSupportSection({
    required ThemeData theme,
    required String label,
    required String content,
  }) {
    if (content.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.045),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.primary.withValues(alpha: 0.12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.notoSerifTc(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 8),
          SelectableText(
            content,
            style: GoogleFonts.notoSerifTc(
              fontSize: 14.5,
              height: 1.7,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.82),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerServiceMail(
      ThemeData theme,
      AppLocalizations l10n,
      ) {
    final bool hasReply = widget.supportReply.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.mailDetailTitle,
          style: GoogleFonts.notoSerifTc(
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (widget.timeText.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  widget.timeText,
                  style: TextStyle(
                    color: theme.colorScheme.onSurface
                        .withValues(alpha: 0.5),
                    fontSize: 12,
                  ),
                ),
              ],
              if (widget.caseNumber.isNotEmpty) ...[
                const SizedBox(height: 24),
                _buildCaseNumberCard(theme, l10n),
              ],

              const SizedBox(height: 22),

              _buildSupportSection(
                theme: theme,
                label: AppLocalizations.of(context)!.notification_support_subject1,
                content: widget.supportSubject,
              ),

              if (widget.supportContent.trim().isNotEmpty) ...[
                const SizedBox(height: 14),
                _buildSupportSection(
                  theme: theme,
                  label: AppLocalizations.of(context)!.notification_support_content1,
                  content: widget.supportContent,
                ),
              ],

              if (widget.supportReportedContent.trim().isNotEmpty) ...[
                const SizedBox(height: 14),
                _buildSupportSection(
                  theme: theme,
                  label: AppLocalizations.of(context)!.notification_support_reported1,
                  content: widget.supportReportedContent,
                ),
              ],

              if (widget.supportImageUrl.trim().isNotEmpty) ...[
                const SizedBox(height: 14),
                Text(
                  appL10n.notification_message_player,
                  style: GoogleFonts.notoSerifTc(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: CachedNetworkImage(
                    imageUrl: widget.supportImageUrl,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      height: 180,
                      alignment: Alignment.center,
                      color: theme.colorScheme.primary
                          .withValues(alpha: 0.04),
                      child: const CircularProgressIndicator(),
                    ),
                    errorWidget: (_, __, ___) => Container(
                      height: 120,
                      alignment: Alignment.center,
                      color: theme.colorScheme.primary
                          .withValues(alpha: 0.04),
                    ),
                  ),
                ),
              ],

              if (widget.reportId.trim().isNotEmpty) ...[
                const SizedBox(height: 24),
                _SupportMailThreadPanel(userId: widget.userId, reportId: widget.reportId, legacyReply: widget.supportReply, legacyMailboxReplies: widget.legacyMailboxReplies),
              ] else if (hasReply) ...[
                const SizedBox(height: 24),
                Divider(
                  color: theme.colorScheme.primary
                      .withValues(alpha: 0.18),
                ),
                const SizedBox(height: 18),
                _buildSupportSection(
                  theme: theme,
                  label: AppLocalizations.of(context)!.notification_support_reply1,
                  content: widget.supportReply,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNormalMail(
      ThemeData theme,
      AppLocalizations l10n,
      ) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.mailDetailTitle,
          style: GoogleFonts.notoSerifTc(
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        elevation: 0,
        actions: [
          IconButton(
            tooltip: AppLocalizations.of(context)!.notification_share_mail1,
            onPressed: _shareMailAsImage,
            icon: Transform.flip(
              flipX: true,
              child: const Icon(
                Icons.reply_rounded,
              ),
            ),
          ),
          _buildCollectButton(
            color: theme.colorScheme.primary,
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (widget.fromName.isNotEmpty) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.mailSender(widget.fromName),
                        style: TextStyle(
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.65),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              if (widget.timeText.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  widget.timeText,
                  style: TextStyle(
                    color: theme.colorScheme.onSurface
                        .withValues(alpha: 0.5),
                    fontSize: 12,
                  ),
                ),
              ],
              if (widget.caseNumber.isNotEmpty) ...[
                const SizedBox(height: 24),
                _buildCaseNumberCard(theme, l10n),
              ],
              if (widget.originalQuestion.trim().isNotEmpty) ...[
                const SizedBox(height: 18),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 15),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.055),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: theme.colorScheme.primary.withValues(alpha: 0.14),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.notification_original_question1,
                        style: GoogleFonts.notoSerifTc(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 7),
                      SelectableText(
                        widget.originalQuestion,
                        style: GoogleFonts.notoSerifTc(
                          fontSize: 14,
                          height: 1.6,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.72),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 24),
              SelectableText(
                widget.body,
                style: GoogleFonts.notoSerifTc(
                  fontSize: 15,
                  height: 1.75,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQixiProgress() {
    final int completedCount =
    widget.interactionDates.length.clamp(0, 3);
    final l10n = AppLocalizations.of(context)!;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        final bool isCompleted = index < completedCount;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                isCompleted
                    ? 'assets/images/qixi_progress_on.webp'
                    : 'assets/images/qixi_progress_off.webp',
                width: 42,
                height: 42,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              ),
              const SizedBox(height: 2),
              Text(
                l10n.mailQixiDayNumber(index + 1),
                style: TextStyle(
                  color: isCompleted
                      ? const Color(0xFF9A456A)
                      : const Color(0xFF837686),
                  fontSize: 10,
                  fontWeight: isCompleted
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildQixiMail(
      ThemeData theme,
      AppLocalizations l10n,
      ) {
    const darkPurple = Color(0xFF68425F);
    const mutedPurple = Color(0xFF806779);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FB),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(l10n.mailQixiDetailTitle),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: darkPurple,
        actions: [
          IconButton(
            tooltip: l10n.mailQixiShareTooltip,
            onPressed: _shareMailAsImage,
            icon: Transform.flip(
              flipX: true,
              child: const Icon(
                Icons.reply_rounded,
                color: Color(0xFFD75E8E),
              ),
            ),
          ),
          _buildCollectButton(
            color: const Color(0xFFD75E8E),
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFEAF2),
              Color(0xFFF1E9FF),
              Color(0xFFFFF9FC),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 42),
            child: Column(
              children: [
                Image.asset(
                  'assets/images/qixi_chat_badge.png',
                  width: 68,
                  height: 68,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.mailQixiThreeDayPromise,
                  style: TextStyle(
                    color: darkPurple,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 14),
                _buildQixiProgress(),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(
                    22,
                    26,
                    22,
                    30,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.82),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: const Color(0xFFE7B5CB)
                          .withValues(alpha: 0.75),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF9D6887)
                            .withValues(alpha: 0.13),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (widget.characterAvatarPath.isNotEmpty)
                        Center(
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFFFFB7D0),
                                  Color(0xFFBDA7F2),
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFE88AAE)
                                      .withValues(alpha: 0.22),
                                  blurRadius: 12,
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: SizedBox(
                                width: 64,
                                height: 64,
                                child: CachedNetworkImage(
                                  imageUrl: widget.characterAvatarPath,
                                  fit: BoxFit.cover,
                                  fadeInDuration: const Duration(milliseconds: 180),
                                  placeholder: (_, __) {
                                    return Container(
                                      color: const Color(0xFFF4EAF1),
                                      alignment: Alignment.center,
                                      child: const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Color(0xFFD8789D),
                                        ),
                                      ),
                                    );
                                  },
                                  errorWidget: (_, __, ___) {
                                    return Container(
                                      color: const Color(0xFFF4EAF1),
                                      alignment: Alignment.center,
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      if (widget.characterAvatarPath.isNotEmpty)
                        const SizedBox(height: 18),
                      Text(
                        widget.title,
                        style: const TextStyle(
                          color: darkPurple,
                          fontSize: 23,
                          height: 1.35,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (widget.fromName.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                appL10n.notification_message_qixi_letter(widget.fromName),
                                style: const TextStyle(
                                  color: mutedPurple,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                      if (widget.timeText.isNotEmpty) ...[
                        const SizedBox(height: 7),
                        Text(
                          widget.timeText,
                          style: const TextStyle(
                            color: Color(0xFF9A8794),
                            fontSize: 11,
                          ),
                        ),
                      ],
                      const SizedBox(height: 18),
                      Container(
                        height: 1,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              Color(0xFFE6AFC7),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      SelectableText(
                        widget.body,
                        style: const TextStyle(
                          color: Color(0xFF4F414B),
                          fontSize: 16,
                          height: 1.9,
                          letterSpacing: 0.15,
                        ),
                      ),
                      const SizedBox(height: 26),
                      Align(
                        alignment: Alignment.center,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFE3EE),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: const Color(0xFFEAB2CA),
                            ),
                          ),
                          child: Text(
                            l10n.mailQixiCollectionLabel,
                            style: TextStyle(
                              color: Color(0xFF9A456A),
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.8,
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
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    if (_isQixiLetter) {
      return _buildQixiMail(theme, l10n);
    }

    if (_isCustomerServiceMail) {
      return _buildCustomerServiceMail(theme, l10n);
    }

    return _buildNormalMail(theme, l10n);
  }
}

class _SupportMailThreadPanel extends StatefulWidget {
  final String userId, reportId, legacyReply;
  final List<Map<String, dynamic>> legacyMailboxReplies;
  const _SupportMailThreadPanel({required this.userId, required this.reportId, required this.legacyReply, required this.legacyMailboxReplies});
  @override
  State<_SupportMailThreadPanel> createState() => _SupportMailThreadPanelState();
}

class _SupportMailThreadPanelState extends State<_SupportMailThreadPanel> {
  final _functions = FirebaseFunctions.instanceFor(region: 'us-central1');
  final _reply = TextEditingController();
  List<Map<String, dynamic>> _messages = [];
  bool _loading = true, _failed = false, _canReply = false, _sending = false, _composing = false;
  String? _requestId;
  String _requestBody = '';
  bool get _ownAccount => FirebaseAuth.instance.currentUser?.uid == widget.userId;
  @override
  void initState() { super.initState(); _load(); }
  @override
  void dispose() { _reply.dispose(); super.dispose(); }
  Future<void> _load() async {
    if (!_ownAccount) return;
    if (mounted) setState(() { _loading = true; _failed = false; });
    try {
      final result = await _functions.httpsCallable('getSupportMailThreadUs').call({'reportId':widget.reportId});
      if (result.data is! Map || result.data['success'] != true) throw StateError('Thread not confirmed');
      final raw = result.data['messages'];
      if (!mounted || !_ownAccount) return;
      setState(() {
        _messages = raw is List ? raw.whereType<Map>().map((m)=>Map<String,dynamic>.from(m)).toList() : [];
        _canReply = result.data['canReply'] == true;
      });
    } catch (e) {
      if (mounted && _ownAccount) setState(() { _failed = true; _canReply = false; });
    } finally { if (mounted) setState(() => _loading = false); }
  }
  Future<void> _send() async {
    final body = _reply.text.trim();
    if (_sending || !_canReply || !_ownAccount || body.isEmpty || body.length > 2000) return;
    if (_requestId == null || _requestBody != body) {
      _requestId = FirebaseFirestore.instance.collection('support_mail_threads').doc().id;
      _requestBody = body;
    }
    setState(() => _sending = true);
    try {
      final result = await _functions.httpsCallable('sendSupportMailReplyUs', options: HttpsCallableOptions(timeout: const Duration(seconds: 60))).call({
        'reportId':widget.reportId,'expectedUid':widget.userId,'requestId':_requestId,'body':body,
      });
      if (result.data is! Map || result.data['success'] != true) throw StateError('Send not confirmed');
      if (!mounted || !_ownAccount) return;
      setState(() { _reply.clear(); _requestId = null; _requestBody = ''; _composing = false; });
      ToastUtils.showCenterToast(context, _mailActionText(context, 6));
      await _load();
    } catch (e) {
      debugPrint('Support reply failed: ${e is FirebaseFunctionsException ? e.code : e.runtimeType}');
      if (mounted && _ownAccount) ToastUtils.showCenterToast(context, _mailActionText(context, 12), isError: true);
    } finally { if (mounted) setState(() => _sending = false); }
  }
  @override
  Widget build(BuildContext context) {
    if (!_ownAccount) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final current = _messages.isNotEmpty ? _messages : <Map<String, dynamic>>[if (widget.legacyReply.trim().isNotEmpty) {'role':'admin','body':widget.legacyReply}];
    // Old notifications remain in Firestore. Show older stored mail bodies only
    // when no authoritative thread entry already represents that notification.
    final archived = <Map<String, dynamic>>[];
    for (final mail in widget.legacyMailboxReplies) {
      final body = (mail['body']?.toString() ?? '').trim();
      if (body.isEmpty) continue;
      final represented = current.any((m) {
        if (m['role'] != 'admin') return false;
        final seq = mail['supportThreadSeq'];
        if (seq is num && m['seq'] == seq) return true;
        final text = (m['body']?.toString() ?? '').trim();
        final amount = m['amount'];
        return text.isNotEmpty && (body == text ||
            (amount is num && amount > 0 && body == '$text\n\n已補償 ${amount.toInt()} 點花花至您的帳號。') ||
            (m['seq'] == 0 && body.startsWith('$text\n\n已補償 ')));
      });
      if (!represented && !archived.any((m) => m['body'] == body)) archived.add(mail);
    }
    final messages = <Map<String, dynamic>>[...archived, ...current];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (final m in messages) Container(
        margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: theme.colorScheme.primary.withValues(alpha: .045), borderRadius: BorderRadius.circular(16), border: Border.all(color: theme.colorScheme.primary.withValues(alpha: .12))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [Icon(m['role']=='player' ? Icons.person_outline : Icons.support_agent, size: 17, color: theme.colorScheme.primary), const SizedBox(width: 8),
            Expanded(child: Text(_mailActionText(context, m['role']=='player' ? 8 : 9), style: TextStyle(fontWeight: FontWeight.w600, color: theme.colorScheme.primary))),
            if (m['createdAtMs'] is num) Text(DateFormat('MM/dd HH:mm').format(DateTime.fromMillisecondsSinceEpoch((m['createdAtMs'] as num).toInt())), style: theme.textTheme.bodySmall),
          ]), const SizedBox(height: 8), SelectableText(m['body']?.toString() ?? '', style: GoogleFonts.notoSerifTc(fontSize: 14.5, height: 1.7)),
          if (m['amount'] is num && (m['amount'] as num) > 0) Padding(padding: const EdgeInsets.only(top: 8), child: Text(AppLocalizations.of(context)!.rewardCampaignFlowerAmount((m['amount'] as num).toInt()), style: TextStyle(color: theme.colorScheme.primary))),
        ]),
      ),
      if (_loading) const Center(child: CircularProgressIndicator(strokeWidth: 2)),
      if (_failed) TextButton.icon(onPressed: _sending ? null : _load, icon: const Icon(Icons.refresh), label: Text('${_mailActionText(context,7)} · ${_mailActionText(context,10)}')),
      if (_canReply && !_loading && !_failed) ...[
        if (!_composing) OutlinedButton.icon(onPressed: _sending ? null : () => setState(() => _composing = true), icon: const Icon(Icons.reply_rounded), label: Text(_mailActionText(context,3))),
        if (_composing) ...[
          TextField(controller: _reply, enabled: !_sending, maxLength: 2000, minLines: 3, maxLines: 7, decoration: InputDecoration(hintText: _mailActionText(context,4), border: const OutlineInputBorder())),
          FilledButton.icon(onPressed: _sending ? null : _send, icon: const Icon(Icons.send_rounded), label: Text(_mailActionText(context, _sending ? 11 : 5))),
        ],
      ],
    ]);
  }
}
