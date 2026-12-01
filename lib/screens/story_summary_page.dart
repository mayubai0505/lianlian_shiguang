import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/toast_utils.dart';
import 'character_model.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';

//劇情摘要

class StorySummary {
  final String id;
  final String content;
  final DateTime createdAt;

  StorySummary({
    required this.id,
    required this.content,
    required this.createdAt,
  });
  factory StorySummary.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return StorySummary(
      id: doc.id,
      // ✨ 退回最純淨的狀態：找不到就給空字串，不要在這裡用 l10n 或 :
      content: data['content'] ?? '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'content': content,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}

class StorySummaryPage extends StatefulWidget {
  const StorySummaryPage({
    super.key,
    required this.character,
    required this.sessionId,
  });

  final Character character;

  // 目前聊天室 ID，用來分開不同聊天室的劇情摘要
  final String sessionId;

  @override
  State<StorySummaryPage> createState() =>
      _StorySummaryPageState();
}
class _StorySummaryPageState extends State<StorySummaryPage> {
  // 🔹 修改：確保 userId 抓取更嚴謹，不建議在 getter 裡寫死測試 ID
  String? get _userId => FirebaseAuth.instance.currentUser?.uid;
  late final String? _entryUid = _userId;
  late final Stream<QuerySnapshot<StorySummary>> _summaryStream =
      _summariesCollection.orderBy('createdAt', descending: true).snapshots();

  CollectionReference<StorySummary> get _summariesCollection {
    final effectiveUserId = _entryUid ?? 'anonymous'; // 建議用 anonymous 或導向登入頁
    return FirebaseFirestore.instance
        .collection('users')
        .doc(effectiveUserId)
        .collection('friendships')
        .doc(widget.character.id)
        .collection('chat_sessions')
        .doc(widget.sessionId)
        .collection('summaries')
        .withConverter<StorySummary>(
      fromFirestore: (snapshot, _) =>
          StorySummary.fromFirestore(snapshot),
      toFirestore: (summary, _) =>
          summary.toJson(),
    );
  }

  DocumentReference<StorySummary> _summaryRef(String summaryId) {
    return _summariesCollection.doc(summaryId);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      // 🔹 修正：既然 body 已經有顏色，這裡就不需要透明和 extendBody
      appBar: AppBar(
        title: Text(
          l10n.story_summary_title,
          style: GoogleFonts.notoSerifTc(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        color: theme.scaffoldBackgroundColor,
        child: StreamBuilder<QuerySnapshot<StorySummary>>(
          stream: _summaryStream,
          builder: (context, snapshot) {
            if (_entryUid == null || _userId != _entryUid) {
              return Center(child: Text(l10n.error_loading_memory));
            }
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text(l10n.error_loading_memory));
            }
            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(l10n.story_summary_empty_list(widget.character.name),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha:0.6),
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              );
            }

            // Render every update directly from the authoritative snapshot.
            final summaries = snapshot.data!.docs.map((doc) => doc.data()).toList();
            return ListView.builder(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 16,
                left: 16, right: 16, bottom: 16,
              ),
              itemCount: summaries.length,
              itemBuilder: (context, index) {
                final summary = summaries[index];
                return KeyedSubtree(
                  key: ValueKey(summary.id),
                  child: _buildAnimatedItem(context, summary,
                      const AlwaysStoppedAnimation<double>(1.0)),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Future<void> _confirmDeleteSummary(StorySummary summary) async {
    final l10n = AppLocalizations.of(context)!;
    final uid = _userId;
    if (uid == null || uid != _entryUid) return;
    final ref = _summaryRef(summary.id);
    final bool confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.delete_btn),
        content:  Text(l10n.about_us_delete_confirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child:  Text(l10n.cancelButton),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.confirm_delete_title,
              style: TextStyle(color: Colors.redAccent),
            ),
          ),
        ],
      ),
    ) ??
        false;

    if (!confirm || !mounted || _userId != uid) return;
    try {
      await ref.delete();
      if (mounted) ToastUtils.showCenterToast(context, l10n.story_summary_deleted_toast);
    } catch (e) {
      if (mounted) ToastUtils.showCenterToast(context, l10n.delete_failed_msg, isError: true);
    }
  }

  Future<void> _openEditSummaryPage(StorySummary summary) async {
    if (_userId == null || _userId != _entryUid) return;
    final ref = _summaryRef(summary.id);
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => EditStorySummaryPage(
          summaryId: summary.id,
          initialContent: summary.content,
          summaryRef: ref,
        ),
      ),
    );
    // StreamBuilder receives edits, insertions and deletions automatically.
  }

  // ✨ 整合函數：同時擁有動畫、側滑刪除與時間線視覺
  Widget _buildAnimatedItem(BuildContext context, StorySummary summary,
      Animation<double> animation) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    // 1. 定義進場動畫 (由下而上 + 淡入)
    final slideAnimation = Tween<Offset>(
        begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(
        CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));

    return SlideTransition(
      position: slideAnimation,
      child: FadeTransition(
        opacity: animation,
        // 3. 核心內容：時間線 + 卡片
        child: IntrinsicHeight(
          child: Row(
            children: [
              // 🔹 左側時間線視覺
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                          color: colorScheme.primary, shape: BoxShape.circle),
                    ),
                    Expanded(
                      child: Container(
                        width: 2,
                        color: colorScheme.primary.withValues(alpha: 0.28),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // 🔹 右側故事卡片
              Expanded(
                child: Card(
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 24),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                        color: colorScheme.primary.withValues(alpha: 0.16)),
                  ),
                  color: colorScheme.surfaceContainerHighest.withValues(alpha:0.3),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              DateFormat('yyyy/MM/dd').format(
                                  summary.createdAt),
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            PopupMenuButton<String>(
                              icon: Image.asset(
                                'assets/images/chat/chat_msg_edit_mask.webp',
                                width: 24,
                                height: 24,
                                fit: BoxFit.contain,
                                color: colorScheme.outline,
                                colorBlendMode: BlendMode.srcIn,
                              ),
                              onSelected: (value) async {
                                if (value == 'edit') {
                                  await _openEditSummaryPage(summary);
                                } else if (value == 'delete') {
                                  await _confirmDeleteSummary(summary);
                                }
                              },
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  value: 'edit',
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        'assets/images/chat/chat_msg_edit_mask.webp',
                                        width: 20,
                                        height: 20,
                                        fit: BoxFit.contain,
                                        color: colorScheme.primary,
                                        colorBlendMode: BlendMode.srcIn,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(l10n.edit_btn),
                                    ],
                                  ),
                                ),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        'assets/images/chat/chat_msg_delete_mask.webp',
                                        width: 20,
                                        height: 20,
                                        fit: BoxFit.contain,
                                        color: Colors.redAccent,
                                        colorBlendMode: BlendMode.srcIn,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        l10n.delete_btn,
                                        style: TextStyle(color: Colors.redAccent),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const Divider(height: 24),
                        Text(
                          summary.content,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            height: 1.6, // ✨ 小說般的閱讀行高
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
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

class EditStorySummaryPage extends StatefulWidget {
  final String summaryId;
  final String initialContent;
  final DocumentReference summaryRef;

  const EditStorySummaryPage({
    super.key,
    required this.summaryId,
    required this.initialContent,
    required this.summaryRef,
  });

  @override
  State<EditStorySummaryPage> createState() => _EditStorySummaryPageState();
}

class _EditStorySummaryPageState extends State<EditStorySummaryPage> {
  late final TextEditingController _controller;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialContent);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_isSaving) return;
    final l10n = AppLocalizations.of(context)!;
    final newContent = _controller.text.trim();

    if (newContent.isEmpty) {
      ToastUtils.showCenterToast(
        context,
        l10n.story_summary_content_required,
        isError: true,
      );
      return;
    }

    if (newContent == widget.initialContent.trim()) {
      Navigator.of(context).pop({
        'changed': false,
        'summaryId': widget.summaryId,
      });
      return;
    }

    setState(() => _isSaving = true);

    try {
      await widget.summaryRef.update({
        'content': newContent,
        'updatedAt': FieldValue.serverTimestamp(),
        'lastEditedAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;

      Navigator.of(context).pop({
        'changed': true,
        'summaryId': widget.summaryId,
        'content': newContent,
      });
    } catch (e) {
      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        l10n.save_error_detail(e.toString()),
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title:  Text(l10n.edit_btn),
        actions: [
          _isSaving
              ? const Padding(
            padding: EdgeInsets.all(16),
            child: SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          )
              : IconButton(
            icon: const Icon(Icons.check),
            onPressed: _save,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: TextField(
          controller: _controller,
          maxLines: null,
          autofocus: true,
          decoration: InputDecoration(
            hintText: l10n.story_summary_edit_hint,
            filled: true,
            fillColor: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }
}