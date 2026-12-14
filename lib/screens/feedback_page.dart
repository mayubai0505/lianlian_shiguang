import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../services/theme_notifier.dart';
import 'package:flutter/services.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';

import '../services/toast_utils.dart';
import 'dart:typed_data';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

// 意見回饋

enum ReportCategory {
  feedback,
  bug,
  suggestion,
  flower,
  payment,
  aiReply,
  character,
  moment,
}

class FeedbackPage extends StatefulWidget {
  final ReportCategory category;
  final String? initialReason;
  /// true = 從聊天室／角色／貼文進來，
  /// 類型固定，不讓玩家自己切換。
  final bool lockCategory;

  final String? characterId;
  final String? characterName;

  final String? sessionId;
  final String? messageId;
  // 開放世界的同一則 AI 訊息可能有多位 NPC 的獨立段落。
  final int? segmentIndex;

  final String? momentId;

  // 例如：被檢舉的 AI 訊息內容
  final String? reportedContent;

  const FeedbackPage({
    super.key,
    this.category = ReportCategory.feedback,
    this.lockCategory = false,
    this.characterId,
    this.characterName,
    this.sessionId,
    this.messageId,
    this.segmentIndex,
    this.momentId,
    this.reportedContent,
    this.initialReason,
  });

  @override
  State<FeedbackPage> createState() =>
      _FeedbackPageState();
}

class _FeedbackPageState
    extends State<FeedbackPage> {
  final TextEditingController
  _feedbackController =
  TextEditingController();
  late ReportCategory _selectedCategory;
  late String _selectedReason;
  final ImagePicker _imagePicker =
  ImagePicker();

  static const int _maxFeedbackImages = 3;
  final List<XFile> _selectedImages = [];
  final List<Uint8List> _selectedImageBytes = [];
  int _uploadedImageCount = 0;

  bool _isPickingImage = false;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();

    _selectedCategory =
        widget.category;

    _selectedReason =
        widget.initialReason ?? '';
  }

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final l10n = AppLocalizations.of(context)!;
    if (_isPickingImage || _isSubmitting ||
        _selectedImages.length >= _maxFeedbackImages) {
      return;
    }

    setState(() {
      _isPickingImage = true;
    });

    try {
      final XFile? image =
      await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1800,
        maxHeight: 1800,
        imageQuality: 85,
      );

      if (image == null) return;

      final Uint8List bytes =
      await image.readAsBytes();

      const int maxImageBytes =
          10 * 1024 * 1024;

      if (bytes.lengthInBytes >
          maxImageBytes) {
        if (!mounted) return;

        ToastUtils.showCenterToast(
          context,
          l10n.feedback_image_too_large,
          isError: true,
        );
        return;
      }

      if (!mounted) return;

      setState(() {
        if (_selectedImages.length < _maxFeedbackImages) {
          _selectedImages.add(image);
          _selectedImageBytes.add(bytes);
        }
      });
    } catch (error, stackTrace) {
      debugPrint(
        '選擇回報圖片失敗：$error',
      );
      debugPrintStack(
        stackTrace: stackTrace,
      );

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        l10n.feedback_image_pick_failed,
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isPickingImage = false;
        });
      }
    }
  }

  void _removeSelectedImage(int index) {
    if (_isSubmitting || _isPickingImage) return;
    setState(() {
      _selectedImages.removeAt(index);
      _selectedImageBytes.removeAt(index);
    });
  }

  String _getFileExtension(
      String fileName,
      ) {
    final int dotIndex =
    fileName.lastIndexOf('.');

    if (dotIndex < 0 ||
        dotIndex ==
            fileName.length - 1) {
      return 'jpg';
    }

    return fileName
        .substring(dotIndex + 1)
        .toLowerCase();
  }

  String _getContentType(
      String extension,
      ) {
    switch (extension) {
      case 'png':
        return 'image/png';

      case 'webp':
        return 'image/webp';

      case 'gif':
        return 'image/gif';

      case 'heic':
      case 'heif':
        return 'image/heic';

      case 'jpeg':
      case 'jpg':
      default:
        return 'image/jpeg';
    }
  }

  Future<List<String>> _uploadImages({
    required String reportId,
    required String userId,
    required List<Reference> uploadedRefs,
  }) async {
    final urls = <String>[];
    final stamp = DateTime.now().millisecondsSinceEpoch;
    for (var i = 0; i < _selectedImages.length; i++) {
      if (FirebaseAuth.instance.currentUser?.uid != userId) {
        throw StateError('Feedback account changed');
      }
      final image = _selectedImages[i];
      final extension = _getFileExtension(image.name);
      final imageRef = FirebaseStorage.instance.ref()
          .child('feedback_images').child(userId)
          .child('${reportId}_${stamp + i}.$extension');
      await imageRef.putData(_selectedImageBytes[i], SettableMetadata(
        contentType: _getContentType(extension),
        customMetadata: {'reportId': reportId, 'userId': userId,
          'originalFileName': image.name},
      ));
      uploadedRefs.add(imageRef);
      urls.add(await imageRef.getDownloadURL());
      if (mounted) setState(() => _uploadedImageCount = urls.length);
    }
    return urls;
  }

  String _categoryLabel(
      ReportCategory category,
      ) {
    final l10n = AppLocalizations.of(context)!;
    switch (category) {
      case ReportCategory.feedback:
        return l10n.feedback_category_general;

      case ReportCategory.bug:
        return l10n.feedback_category_bug;

      case ReportCategory.suggestion:
        return l10n.feedback_category_suggestion;

      case ReportCategory.flower:
        return l10n.feedback_category_flower;

      case ReportCategory.payment:
        return l10n.feedback_category_payment;

      case ReportCategory.aiReply:
        return l10n.feedback_category_ai_reply;

      case ReportCategory.character:
        return l10n.feedback_category_character_report;

      case ReportCategory.moment:
        return l10n.feedback_category_moment_report;
    }
  }

  bool get _requiresScreenshot {
    return _selectedCategory ==
        ReportCategory.bug ||
        _selectedCategory ==
            ReportCategory.flower ||
        _selectedCategory ==
            ReportCategory.payment;
  }

  Future<void> _submitFeedback() async {
    if (_isSubmitting || _isPickingImage) return;
    final l10n =
    AppLocalizations.of(context)!;

    final String feedbackText =
    _feedbackController.text.trim();

    if (feedbackText.isEmpty) {
      ToastUtils.showCenterToast(
        context,
        l10n.error_feedback_empty,
        isError: true,
      );
      return;
    }

    if (_requiresScreenshot &&
        _selectedImages.isEmpty) {
      ToastUtils.showCenterToast(
        context,
        l10n.feedback_screenshot_required_error,
        isError: true,
      );
      return;
    }

    if (_isSubmitting) return;

    final user =
        FirebaseAuth.instance.currentUser;

    if (user == null) {
      ToastUtils.showCenterToast(
        context,
        l10n.feedback_login_required,
        isError: true,
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
      _uploadedImageCount = 0;
    });

    final uploadedRefs = <Reference>[];
    var commitAttempted = false;

    try {
      final db =
          FirebaseFirestore.instance;

      // ==========================================
      // 1. 先建立 report 文件 ID
      // ==========================================
      final DocumentReference<
          Map<String, dynamic>>
      reportRef =
      db.collection('reports').doc();

      // ==========================================
      // 2. 產生案件編號
      // 例如：R-20260807-A1B2C3
      // ==========================================
      final now = DateTime.now();

      final String datePart =
          '${now.year}'
          '${now.month.toString().padLeft(2, '0')}'
          '${now.day.toString().padLeft(2, '0')}';

      final String shortId =
      reportRef.id
          .substring(0, 6)
          .toUpperCase();

      final String caseNumber =
          'R-$datePart-$shortId';

      // ==========================================
      // 3. 有圖片的話先上傳
      // ==========================================
      final uploadedImageUrls = await _uploadImages(
        reportId: reportRef.id,
        userId: user.uid,
        uploadedRefs: uploadedRefs,
      );
      if (!mounted || FirebaseAuth.instance.currentUser?.uid != user.uid) {
        throw StateError('Feedback page or account changed');
      }

      // ==========================================
      // 4. 取得玩家資料
      // ==========================================
      final userSnapshot =
      await db
          .collection('users')
          .doc(user.uid)
          .get();

      final Map<String, dynamic>
      userData =
          userSnapshot.data() ??
              <String, dynamic>{};

      final String nickname =
          userData['nickname']
              ?.toString()
              .trim() ??
              user.displayName?.trim() ??
              '未命名玩家';

      // ==========================================
      // 5. 建立 Batch
      // reports + 系統收件信一起寫入
      // ==========================================
      final batch = db.batch();

      // ==========================================
      // 6. 寫入客服案件
      // ==========================================
      batch.set(
        reportRef,
        {
          'type': 'feedback',

          // ⭐ 案件編號
          'caseNumber':
          caseNumber,

          // ⭐ 統一分類
          'category':
          _selectedCategory.name,

          'categoryLabel':
          _categoryLabel(
            _selectedCategory,
          ),

          // 保留舊欄位，相容後台
          'relatedType':
          _selectedCategory ==
              ReportCategory.aiReply
              ? 'chat'
              : _selectedCategory ==
              ReportCategory.character
              ? 'character'
              : _selectedCategory ==
              ReportCategory.moment
              ? 'moment'
              : 'contact_us',

          // 客服進度：pending 已寄出、processing 處理中、resolved 已回覆。
          // 顯示名稱由新版信箱根據實際 reports.status 決定。
          'status': 'pending',
          'statusUpdatedAt': FieldValue.serverTimestamp(),

          // 玩家填寫內容
          'content':
          feedbackText,

          'reason':
          _selectedReason,

          // 被檢舉／回報內容
          'reportedContent':
          widget.reportedContent ?? '',

          // 角色
          'characterId':
          widget.characterId ?? '',

          'characterName':
          widget.characterName ?? '',

          // 聊天
          'sessionId':
          widget.sessionId ?? '',

          'messageId':
          widget.messageId ?? '',

          // 同一 AI 訊息中的 NPC 段落索引；一般角色為 null。
          'segmentIndex': widget.segmentIndex,
          'reportedContentCapturedAt':
              widget.reportedContent?.trim().isNotEmpty == true
                  ? FieldValue.serverTimestamp() : null,

          // Moment
          'momentId':
          widget.momentId ?? '',

          // 玩家
          'reporterId':
          user.uid,

          'createdBy':
          user.uid,

          'reporterName':
          nickname,

          'reporterEmail':
          user.email ?? '',

          // 圖片
          'imageUrls': uploadedImageUrls,
          'imageUrl': uploadedImageUrls.isEmpty ? '' : uploadedImageUrls.first,
          'hasImage': uploadedImageUrls.isNotEmpty,

          // 時間
          'createdAt':
          FieldValue.serverTimestamp(),

          'updatedAt':
          FieldValue.serverTimestamp(),

          // 管理員回覆
          'adminReply': '',
        },
      );

      // ==========================================
      // 7. 寫入「已收到你的回報」系統信
      // ==========================================
      final mailboxRef =
      db
          .collection('users')
          .doc(user.uid)
          .collection('mailbox')
          .doc();

      batch.set(
        mailboxRef,
        {
          'type':
          'cs_received',

          'title': l10n.feedback_mail_received_title,

          'body': l10n.feedback_mail_received_body(
            caseNumber,
          ),

          // ⭐ 方便之後客服回覆對應
          'caseNumber':
          caseNumber,

          'reportId':
          reportRef.id,

          // 保存送出當時的內容：舊案件或 reports 權限讀取失敗時，
          // 玩家仍可在信箱查看自己提交的問題。
          'originalTitle': _categoryLabel(_selectedCategory),
          'originalReason': _selectedReason,
          'originalBody': feedbackText,

          'isRead':
          false,
          // 相容舊版 badge 已讀計算。
          'read': false,

          'createdAt':
          FieldValue.serverTimestamp(),
        },
      );

      // ==========================================
      // 8. 一次送出
      // ==========================================
      if (!mounted || FirebaseAuth.instance.currentUser?.uid != user.uid) {
        throw StateError('Feedback page or account changed');
      }
      commitAttempted = true;
      await batch.commit();

      if (!mounted) return;

      // ==========================================
      // 9. 清除畫面內容
      // ==========================================
      _feedbackController.clear();

      setState(() {
        _selectedImages.clear();
        _selectedImageBytes.clear();
        _uploadedImageCount = 0;
      });

      // ==========================================
      // 10. 聊天／角色／貼文檢舉
      // 送完直接回上一頁
      // ==========================================
      if (widget.lockCategory &&
          Navigator.of(context).canPop()) {
        Navigator.of(context).pop(true);
        return;
      }

      // ==========================================
      // 11. 一般客服中心
      // ==========================================
      ToastUtils.showCenterToast(
        context,
        l10n.feedback_submit_success,
      );
    } catch (error, stackTrace) {
      // Only clean uploads before a commit attempt. A network error after
      // commit may mean the report already exists; do not delete its images.
      if (!commitAttempted) {
        for (final ref in uploadedRefs) {
          try { await ref.delete(); } catch (_) { /* best effort */ }
        }
      }
      debugPrint(
        '送出玩家回報失敗：$error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      if (!mounted) return;

      ToastUtils.showCenterToast(
        context,
        l10n.feedback_submit_failed,
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeNotifier = context.watch<ThemeNotifier>();
    final l10n = AppLocalizations.of(context)!;
    final mediaQuery = MediaQuery.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final primary = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onSurface;
    final double screenWidth = mediaQuery.size.width;
    final double screenHeight = mediaQuery.size.height;
    // 桌面網頁使用信箋式表單；窄視窗與手機沿用原版。
    final bool isWebDesktop = kIsWeb && screenWidth >= 850;

    // 以目前 390px 寬手機上的位置為基準，依裝置尺寸等比例縮放。
    // clamp 避免小手機裝飾太小，也避免平板上的花草被放得過大。
    final double layoutScale = (screenWidth / 390).clamp(0.84, 1.20);
    final double topRightBotanicalWidth =
    (screenWidth * 0.58).clamp(190.0, 300.0);
    final double floatingPetalsWidth =
    (screenWidth * 0.74).clamp(230.0, 520.0);
    final double bottomLeftBotanicalWidth =
    (screenWidth * 0.48).clamp(158.0, 250.0);
    final double bottomRightBotanicalWidth =
    (screenWidth * 0.43).clamp(142.0, 224.0);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.transparent,
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusScope.of(context).unfocus(),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: themeNotifier.currentBackground,
          child: Stack(
            children: [
              Positioned.fill(
                child: IgnorePointer(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        top: mediaQuery.padding.top - (18 * layoutScale),
                        right: -42 * layoutScale,
                        width: topRightBotanicalWidth,
                        child: _tintedContactAsset(
                          theme,
                          'assets/images/contact/contact_top_right_botanical.webp',
                          opacity: isDarkMode ? 0.11 : 0.25,
                        ),
                      ),
                      Positioned(
                        top: (screenHeight * 0.18).clamp(118.0, 220.0),
                        left: screenWidth * 0.18,
                        width: floatingPetalsWidth,
                        child: _tintedContactAsset(
                          theme,
                          'assets/images/contact/contact_floating_petals.webp',
                          opacity: isDarkMode ? 0.045 : 0.09,
                        ),
                      ),
                      Positioned(
                        left: -45 * layoutScale,
                        bottom: -45 * layoutScale,
                        width: bottomLeftBotanicalWidth,
                        child: _tintedContactAsset(
                          theme,
                          'assets/images/contact/contact_bottom_left_botanical.webp',
                          opacity: isDarkMode ? 0.08 : 0.17,
                        ),
                      ),
                      Positioned(
                        right: -40 * layoutScale,
                        bottom: -42 * layoutScale,
                        width: bottomRightBotanicalWidth,
                        child: _tintedContactAsset(
                          theme,
                          'assets/images/contact/contact_bottom_right_botanical.webp',
                          opacity: isDarkMode ? 0.08 : 0.17,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SafeArea(
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                  ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: EdgeInsets.fromLTRB(
                    isWebDesktop ? 28 : 22,
                    isWebDesktop ? 22 : 10,
                    isWebDesktop ? 28 : 22,
                    42 + mediaQuery.viewInsets.bottom,
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: isWebDesktop ? 850 : 720),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IconButton(
                            tooltip: MaterialLocalizations.of(context)
                                .backButtonTooltip,
                            onPressed: () => Navigator.maybePop(context),
                            padding: EdgeInsets.zero,
                            alignment: Alignment.centerLeft,
                            icon: Icon(
                              Icons.arrow_back_ios_new_rounded,
                              color: textColor.withValues(alpha: 0.82),
                              size: 25,
                            ),
                          ),
                          SizedBox(height: isWebDesktop ? 8 : 18),
                          Align(
                            alignment: isWebDesktop ? Alignment.center : Alignment.centerLeft,
                            child: Text(
                            l10n.title_contact_us,
                            style: GoogleFonts.notoSerifTc(
                              color: textColor,
                              fontSize: isWebDesktop ? 38 : 34,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 3.2,
                              height: 1.15,
                            ),
                          ),
                          ),
                          SizedBox(height: isWebDesktop ? 24 : 30),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: 26,
                                height: 26,
                                child: Opacity(
                                  opacity: 0.82,
                                  child: Image.asset(
                                    'assets/images/contact/contact_section_flower.webp',
                                    fit: BoxFit.contain,
                                    errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 9),
                              Expanded(
                                child: Text(
                                  l10n.title_contact_us_heading,
                                  style: GoogleFonts.notoSerifTc(
                                    color: textColor,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1.0,
                                    height: 1.45,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            l10n.desc_contact_us_body,
                            textAlign: TextAlign.start,
                            style: GoogleFonts.notoSerifTc(
                              color: textColor.withValues(alpha: 0.64),
                              fontSize: 14,
                              height: 1.75,
                              letterSpacing: 0.7,
                            ),
                          ),
                          SizedBox(height: isWebDesktop ? 24 : 30),
                          Container(
                            width: double.infinity,
                            padding: isWebDesktop
                                ? const EdgeInsets.fromLTRB(32, 30, 32, 30)
                                : EdgeInsets.zero,
                            decoration: isWebDesktop
                                ? BoxDecoration(
                                    color: theme.colorScheme.surface.withValues(
                                      alpha: isDarkMode ? 0.90 : 0.86,
                                    ),
                                    borderRadius: BorderRadius.circular(26),
                                    border: Border.all(
                                      color: primary.withValues(alpha: 0.18),
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: primary.withValues(alpha: 0.075),
                                        blurRadius: 28,
                                        offset: const Offset(0, 12),
                                      ),
                                    ],
                                  )
                                : null,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                          _buildContactSectionTitle(
                            theme,
                            l10n.feedback_category_section_title,
                            'assets/images/contact/contact_section_leaves.webp',
                          ),
                          const SizedBox(height: 10),
                          if (widget.lockCategory)
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 17,
                              ),
                              decoration: _contactFieldBox(theme),
                              child: Row(
                                children: [
                                  Text(
                                    _categoryLabel(_selectedCategory),
                                    style: GoogleFonts.notoSerifTc(
                                      color: textColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else
                            DropdownButtonFormField<ReportCategory>(
                              value: _selectedCategory,
                              isExpanded: true,
                              icon: Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: primary,
                              ),
                              dropdownColor: theme.colorScheme.surface,
                              style: GoogleFonts.notoSerifTc(
                                color: textColor,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                              decoration: _contactInputDecoration(theme),
                              items: ReportCategory.values
                                  .where(
                                    (category) =>
                                category != ReportCategory.aiReply &&
                                    category != ReportCategory.character &&
                                    category != ReportCategory.moment,
                              )
                                  .map(
                                    (category) => DropdownMenuItem(
                                  value: category,
                                  child: Text(_categoryLabel(category)),
                                ),
                              )
                                  .toList(),
                              onChanged: _isSubmitting
                                  ? null
                                  : (value) {
                                if (value == null) return;
                                setState(() {
                                  _selectedCategory = value;
                                });
                              },
                            ),
                          if (widget.reportedContent != null &&
                              widget.reportedContent!.trim().isNotEmpty) ...[
                            const SizedBox(height: 18),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: _contactFieldBox(theme),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.feedback_reported_content_title,
                                    style: GoogleFonts.notoSerifTc(
                                      color: primary,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 7),
                                  Text(
                                    widget.reportedContent!,
                                    style: GoogleFonts.notoSerifTc(
                                      color: textColor.withValues(alpha: 0.78),
                                      fontSize: 13,
                                      height: 1.6,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          const SizedBox(height: 18),
                          Stack(
                            children: [
                              TextField(
                                controller: _feedbackController,
                                minLines: 8,
                                maxLines: 12,
                                enabled: !_isSubmitting,
                                style: GoogleFonts.notoSerifTc(
                                  color: textColor,
                                  fontSize: 15,
                                  height: 1.6,
                                ),
                                decoration: _contactInputDecoration(theme)
                                    .copyWith(
                                  hintText: l10n.hint_enter_feedback,
                                  hintStyle: GoogleFonts.notoSerifTc(
                                    color: textColor.withValues(alpha: 0.42),
                                    fontSize: 15,
                                  ),
                                  contentPadding: const EdgeInsets.fromLTRB(
                                    20,
                                    20,
                                    20,
                                    28,
                                  ),
                                ),
                              ),
                              Positioned(
                                right: 10,
                                bottom: 8,
                                width: 105,
                                child: IgnorePointer(
                                  child: _tintedContactAsset(
                                    theme,
                                    'assets/images/contact/contact_input_sprig.webp',
                                    opacity: isDarkMode ? 0.12 : 0.31,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 28),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _requiresScreenshot
                                      ? l10n.feedback_screenshot_required_title
                                      : l10n.feedback_image_optional_title,
                                  style: GoogleFonts.notoSerifTc(
                                    color: textColor,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _requiresScreenshot
                                ? l10n.feedback_screenshot_required_description
                                : l10n.feedback_image_optional_description,
                            style: GoogleFonts.notoSerifTc(
                              color: textColor.withValues(alpha: 0.58),
                              fontSize: 13,
                              height: 1.6,
                            ),
                          ),
                          const SizedBox(height: 14),
                          if (_selectedImages.isNotEmpty)
                            _buildSelectedImagePreview(theme),
                          if (_selectedImages.length < _maxFeedbackImages) ...[
                            if (_selectedImages.isNotEmpty) const SizedBox(height: 10),
                            _buildContactUploadArea(theme),
                          ],
                          Text('${_selectedImages.length}/$_maxFeedbackImages',
                            textAlign: TextAlign.end),
                          if (_isSubmitting && _selectedImages.isNotEmpty)
                            LinearProgressIndicator(value: _uploadedImageCount / _selectedImages.length),
                          const SizedBox(height: 28),
                          _buildContactSubmitButton(theme),
                          const SizedBox(height: 16),
                          Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  l10n.feedback_footer_message,
                                  style: GoogleFonts.notoSerifTc(
                                    color: textColor.withValues(alpha: 0.46),
                                    fontSize: 10.5,
                                    height: 1.5,
                                  ),
                                ),
                              ],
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
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tintedContactAsset(
      ThemeData theme,
      String asset, {
        double opacity = 1,
      }) {
    return Opacity(
      opacity: opacity,
      child: ColorFiltered(
        colorFilter: ColorFilter.mode(
          theme.colorScheme.primary,
          BlendMode.srcIn,
        ),
        child: Image.asset(
          asset,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const SizedBox.shrink(),
        ),
      ),
    );
  }

  Widget _buildContactSectionTitle(
      ThemeData theme,
      String title,
      String asset,
      ) {
    return Row(
      children: [
        SizedBox(
          width: 28,
          height: 28,
          child: _tintedContactAsset(theme, asset, opacity: 0.82),
        ),
        const SizedBox(width: 9),
        Text(
          title,
          style: GoogleFonts.notoSerifTc(
            color: theme.colorScheme.onSurface,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.8,
          ),
        ),
      ],
    );
  }

  BoxDecoration _contactFieldBox(ThemeData theme) {
    final isDarkMode = theme.brightness == Brightness.dark;
    return BoxDecoration(
      color: theme.colorScheme.surface.withValues(
        alpha: isDarkMode ? 0.78 : 0.72,
      ),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(
        color: theme.colorScheme.primary.withValues(alpha: 0.25),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: theme.colorScheme.primary.withValues(alpha: 0.055),
          blurRadius: 14,
          offset: const Offset(0, 5),
        ),
      ],
    );
  }

  InputDecoration _contactInputDecoration(ThemeData theme) {
    final isDarkMode = theme.brightness == Brightness.dark;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide(
        color: theme.colorScheme.primary.withValues(alpha: 0.27),
        width: 1,
      ),
    );

    return InputDecoration(
      filled: true,
      fillColor: theme.colorScheme.surface.withValues(
        alpha: isDarkMode ? 0.78 : 0.72,
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 17,
      ),
      border: border,
      enabledBorder: border,
      disabledBorder: border,
      focusedBorder: border.copyWith(
        borderSide: BorderSide(
          color: theme.colorScheme.primary.withValues(alpha: 0.7),
          width: 1.35,
        ),
      ),
    );
  }

  Widget _buildContactUploadArea(ThemeData theme) {
    final primary = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onSurface;
    final disabled = _isPickingImage || _isSubmitting;
    final l10n = AppLocalizations.of(context)!;

    return Semantics(
      button: true,
      label: l10n.feedback_select_image_semantics,
      child: InkWell(
        onTap: disabled ? null : _pickImage,
        borderRadius: BorderRadius.circular(20),
        child: CustomPaint(
          painter: _ContactDashedBorderPainter(
            color: primary.withValues(alpha: disabled ? 0.22 : 0.52),
            radius: 20,
          ),
          child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 150),
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 26,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: _isPickingImage
                      ? SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: primary,
                    ),
                  )
                      : Icon(
                    Icons.cloud_upload_outlined,
                    color: primary,
                    size: 31,
                  ),
                ),
                const SizedBox(height: 13),
                Text(
                  _isPickingImage ? l10n.feedback_opening_gallery : l10n.feedback_select_image_upload,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.notoSerifTc(
                    color: textColor.withValues(alpha: 0.75),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  l10n.feedback_image_requirements,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.notoSerifTc(
                    color: textColor.withValues(alpha: 0.44),
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContactSubmitButton(ThemeData theme) {
    final primary = theme.colorScheme.primary;
    final l10n = AppLocalizations.of(context)!;

    final lightPrimary = Color.lerp(
      primary,
      Colors.white,
      0.28,
    )!;

    final darkPrimary = Color.lerp(
      primary,
      Colors.black,
      0.08,
    )!;

    return Semantics(
      button: true,
      enabled: !_isSubmitting,
      label: _isSubmitting ? l10n.feedback_submitting_semantics : l10n.feedback_submit_semantics,
      child: Opacity(
        opacity: _isSubmitting ? 0.65 : 1,
        child: InkWell(
          onTap: _isSubmitting || _isPickingImage ? null : _submitFeedback,
          borderRadius: BorderRadius.circular(27),
          child: Container(
            width: double.infinity,

            // 原本是 66
            height: 54,

            padding: const EdgeInsets.all(1.5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(27),
              border: Border.all(
                color: primary.withValues(alpha: 0.48),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: primary.withValues(alpha: 0.16),
                  blurRadius: 9,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    lightPrimary,
                    primary,
                    darkPrimary,
                  ],
                  stops: const [0, 0.52, 1],
                ),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.5),
                  width: 0.8,
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    left: 24,
                    child: Transform.rotate(
                      angle: -0.12,
                      child: ColorFiltered(
                        colorFilter: const ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        ),
                        child: Image.asset(
                          'assets/images/contact/contact_section_leaves.webp',

                          // 原本是 48 × 30
                          width: 38,
                          height: 22,

                          fit: BoxFit.contain,
                          opacity: const AlwaysStoppedAnimation(0.68),
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    right: 24,
                    child: Transform.flip(
                      flipX: true,
                      child: Transform.rotate(
                        angle: -0.12,
                        child: ColorFiltered(
                          colorFilter: const ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                          child: Image.asset(
                            'assets/images/contact/contact_section_leaves.webp',
                            width: 38,
                            height: 22,
                            fit: BoxFit.contain,
                            opacity:
                            const AlwaysStoppedAnimation(0.68),
                          ),
                        ),
                      ),
                    ),
                  ),

                  if (_isSubmitting)
                    const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  else
                    Text(
                      l10n.feedback_submit_button,
                      style: GoogleFonts.notoSerifTc(
                        color: Colors.white,

                        // 原本是 22
                        fontSize: 19,

                        fontWeight: FontWeight.w500,
                        letterSpacing: 4,
                        shadows: [
                          Shadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            offset: const Offset(0, 1),
                            blurRadius: 2,
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSelectedImagePreview(ThemeData theme) {
    final l10n = AppLocalizations.of(context)!;
    return Wrap(spacing: 8, runSpacing: 8, children: [
      for (var i = 0; i < _selectedImageBytes.length; i++)
        SizedBox(width: 104, child: Column(children: [
          Stack(children: [
            InkWell(onTap: () {
              final bytes = _selectedImageBytes[i];
              showDialog<void>(context: context, builder: (_) => Dialog(
                child: InteractiveViewer(child: Image.memory(bytes, fit: BoxFit.contain)),
              ));
            }, child: ClipRRect(borderRadius: BorderRadius.circular(12),
              child: Image.memory(_selectedImageBytes[i], width: 104, height: 104, fit: BoxFit.cover))),
            Positioned(top: 0, right: 0, child: Material(
              color: Colors.black54, shape: const CircleBorder(),
              child: IconButton(tooltip: l10n.feedback_remove_image,
                onPressed: _isSubmitting || _isPickingImage ? null : () => _removeSelectedImage(i),
                icon: const Icon(Icons.close, color: Colors.white, size: 18)),
            )),
          ]),
          Text(_selectedImages[i].name, maxLines: 1, overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall),
        ])),
    ]);
  }

}

class _ContactDashedBorderPainter extends CustomPainter {
  final Color color;
  final double radius;

  const _ContactDashedBorderPainter({
    required this.color,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Offset.zero & size,
          Radius.circular(radius),
        ),
      );

    for (final metric in path.computeMetrics()) {
      double distance = 0;
      const dashLength = 7.0;
      const gapLength = 6.0;

      while (distance < metric.length) {
        canvas.drawPath(
          metric.extractPath(
            distance,
            (distance + dashLength)
                .clamp(0.0, metric.length)
                .toDouble(),
          ),
          paint,
        );
        distance += dashLength + gapLength;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _ContactDashedBorderPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.radius != radius;
  }
}