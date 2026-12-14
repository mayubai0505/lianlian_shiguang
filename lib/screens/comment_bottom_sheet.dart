import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/toast_utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../services/social_identity_cache.dart';
import '../widgets/social_author_badges.dart';
// ⚠️ 總裁請注意：這裡的 import 請替換成您實際的檔案路徑
import '../models/moment_model.dart';
import '../models/comment_model.dart';
import '../utils/image_utils.dart'; // 為了 getAvatarImageProvider
import '../services/app_constants.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';
import '../widgets/user_avatar_with_frame.dart';
import '../widgets/social_avatar.dart';

//留言功能
class CommentBottomSheet extends StatefulWidget {
  final Moment moment;

  const CommentBottomSheet({super.key, required this.moment});
  // ✨ 總裁專用呼叫函式：在動態牆點擊留言圖示時呼叫這行！
  static void show(BuildContext context, Moment moment) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // 允許面板佔用大半個螢幕
      backgroundColor: Colors.transparent, // 讓頂部導角透明
      builder: (context) => CommentBottomSheet(moment: moment),
    );
  }

  @override
  State<CommentBottomSheet> createState() => _CommentBottomSheetState();
}

class _CommentBottomSheetState extends State<CommentBottomSheet> {
  Comment? _replyTarget;
  final Set<String> _expandedReplyThreads = <String>{};
  // 🌟 總裁指令：不管是大寫還是小寫，通通都要聽 AppConfig 的話！
  final String APP_ID = AppConfig.appId;
  final TextEditingController _commentController = TextEditingController();
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  StreamSubscription? _commentSubscription;
  String _currentAuthorId = '';
  String _currentAuthorName = ''; // ✨ 改成空字串，稍後由 l10n 動態處理
  String _currentAuthorAvatar = '';
  final Map<String, bool> _commentIsPersonalAuthor = <String, bool>{};
  String _playerName = '';
  String _playerAvatar = '';
  Future<List<_CommentIdentity>>? _identitiesFuture;
  final Set<String> _warmedImages = <String>{};
  final Map<String, Future<String>> _photoUrlRefresh = {};
  final Set<String> _photoWarmKeys = {};
  final Set<String> _photoFallbacks = {};
  final Map<String, String> _resolvedPhotoUrls = {};
  final Set<String> _photoFailures = {};
  final Map<String, int> _photoRevisions = {};
  final Set<String> _photoRecovering = {};
  final Map<String, Comment> _photoQueue = {};
  bool _warmingPhotos = false;

  bool _hasPhoto(Comment c) => c.imageUrl.trim().isNotEmpty ||
      c.imageStoragePath.trim().isNotEmpty;

  String _photoKey(Comment c) => '${c.id}|${c.imageUrl}|${c.imageStoragePath}';

  bool _isHttpPhoto(String url) =>
      url.startsWith('https://') || url.startsWith('http://');

  int _photoDecodeWidth(BuildContext context) =>
      (190 * MediaQuery.of(context).devicePixelRatio).ceil().clamp(190, 760).toInt();

  ImageProvider _photoProvider(String url, int width) =>
      ResizeImage.resizeIfNeeded(width, null, CachedNetworkImageProvider(url));

  String _photoUrl(Comment c) => _resolvedPhotoUrls[_photoKey(c)] ?? c.imageUrl.trim();

  Future<String> _refreshPhotoUrl(Comment c) => _photoUrlRefresh.putIfAbsent(
    _photoKey(c), () async {
      try {
        final path = c.imageStoragePath.trim();
        final raw = c.imageUrl.trim();
        final ref = path.isNotEmpty
            ? (path.startsWith('gs://') || _isHttpPhoto(path)
                ? FirebaseStorage.instance.refFromURL(path)
                : FirebaseStorage.instance.ref(path))
            : FirebaseStorage.instance.refFromURL(raw);
        return await ref.getDownloadURL().timeout(const Duration(seconds: 15));
      } catch (e) {
        debugPrint('留言照片網址更新失敗: ${c.id}: $e');
        return '';
      }
    });

  // 每張照片最多自動重新取得網址一次；不在 build 中直接 setState。
  void _recoverPhoto(Comment c) {
    final key = _photoKey(c);
    if (!_photoFallbacks.add(key)) return;
    _photoRecovering.add(key);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final oldUrl = _photoUrl(c);
      final url = await _refreshPhotoUrl(c);
      if (!mounted) return;
      if (_isHttpPhoto(url)) {
        // 若網址不變，先移除本次失敗的記憶體項目再試一次。
        if (url == oldUrl) {
          try {
            await CachedNetworkImage.evictFromCache(url);
            if (!mounted) return;
            await _photoProvider(url, _photoDecodeWidth(context)).evict();
          } catch (_) { /* Retry even if cache eviction fails. */ }
          if (!mounted) return;
        }
        setState(() {
          _resolvedPhotoUrls[key] = url;
          _photoFailures.remove(key);
          _photoRecovering.remove(key);
          _photoRevisions[key] = (_photoRevisions[key] ?? 0) + 1;
        });
      } else {
        setState(() {
          _photoRecovering.remove(key);
          _photoFailures.add(key);
        });
      }
    });
  }

  void _retryPhoto(Comment c) {
    final key = _photoKey(c);
    setState(() {
      _photoFallbacks.remove(key);
      _photoFailures.remove(key);
      _photoUrlRefresh.remove(key);
    });
    _recoverPhoto(c);
  }

  // 只預載少量照片，與實際縮圖使用完全相同的 provider/key。
  // 已收合的回覆也納入；點擊展開時優先安排該串。
  void _queuePhotoWarm(Iterable<Comment> comments, {bool priority = false}) {
    if (!mounted) return;
    final incoming = <String, Comment>{};
    for (final c in comments.where(_hasPhoto).take(8)) {
      final key = _photoKey(c);
      if (!_photoWarmKeys.contains(key)) incoming[key] = c;
    }
    if (priority) {
      final old = Map<String, Comment>.of(_photoQueue);
      _photoQueue..clear()..addAll(incoming)..addAll(old);
    } else {
      _photoQueue.addAll(incoming);
    }
    while (_photoQueue.length > 16) { _photoQueue.remove(_photoQueue.keys.last); }
    if (_warmingPhotos || _photoQueue.isEmpty) return;
    _warmingPhotos = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        while (mounted && _photoQueue.isNotEmpty && _photoWarmKeys.length < 32) {
          final keys = _photoQueue.keys.take(2).toList();
          final batch = keys.map((key) => _photoQueue.remove(key)!).toList();
          await Future.wait(batch.map((c) async {
            final key = _photoKey(c);
            if (!_photoWarmKeys.add(key)) return;
            var url = _photoUrl(c);
            if (!_isHttpPhoto(url)) {
              url = await _refreshPhotoUrl(c);
              if (!mounted || !_isHttpPhoto(url)) return;
              setState(() => _resolvedPhotoUrls[key] = url);
            }
            if (!mounted) return;
            try {
              await precacheImage(_photoProvider(url, _photoDecodeWidth(context)), context,
                  onError: (_, __) {}).timeout(const Duration(seconds: 12));
            } catch (_) { /* Visible images can still load/retry independently. */ }
          }));
        }
      } finally {
        _warmingPhotos = false;
        if (_photoWarmKeys.length >= 32) _photoQueue.clear();
      }
    });
  }

  void _warmInitialCommentPhotos() {
    final byId = {for (final c in _comments) c.id: c};
    final roots = <Comment>[];
    final replies = <String, List<Comment>>{};
    for (final c in _comments) {
      final root = _resolveRootCommentId(c, byId);
      if (root == c.id) { roots.add(c); }
      else { replies.putIfAbsent(root, () => []).add(c); }
    }
    final visible = <Comment>[];
    final hidden = <Comment>[];
    for (final root in roots.take(4)) {
      visible.add(root);
      final thread = replies[root.id] ?? <Comment>[];
      if (thread.isNotEmpty) {
        visible.add(thread.last);
        hidden.addAll(thread.take(thread.length - 1));
      }
    }
    _queuePhotoWarm([...visible, ...hidden]);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      for (final c in [...visible, ...hidden].take(12)) {
        _warmImage(c.authorAvatar);
      }
    });
  }

  Widget _commentPhoto(Comment c, bool isReply) {
    final url = _photoUrl(c);
    final key = _photoKey(c);
    final size = isReply ? 150.0 : 190.0;
    Widget placeholder({bool failed = false}) => Container(
      width: size, height: size,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      alignment: Alignment.center,
      child: failed
          ? IconButton(icon: const Icon(Icons.refresh), tooltip: AppLocalizations.of(context)!.comment_photo_reload, onPressed: () => _retryPhoto(c))
          : const SizedBox(width: 20, height: 20,
              child: CircularProgressIndicator(strokeWidth: 2)),
    );
    if (_photoRecovering.contains(key)) return placeholder();
    if (!_isHttpPhoto(url)) {
      if (!_photoFailures.contains(key)) _recoverPhoto(c);
      return ClipRRect(borderRadius: BorderRadius.circular(12),
        child: placeholder(failed: _photoFailures.contains(key)));
    }
    return GestureDetector(
      onTap: () => _showCommentImage(url),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image(
          key: ValueKey('$key|$url|${_photoRevisions[key] ?? 0}'),
          image: _photoProvider(url, _photoDecodeWidth(context)),
          width: size, height: size, fit: BoxFit.cover,
          frameBuilder: (context, child, frame, sync) =>
              sync || frame != null ? child : placeholder(),
          errorBuilder: (_, __, ___) {
            if (!_photoFallbacks.contains(key)) {
              _recoverPhoto(c);
              return placeholder();
            }
            return placeholder(failed: !_photoRecovering.contains(key));
          },
        ),
      ),
    );
  }

  void _warmImage(String path) {
    if (!mounted || path.trim().isEmpty || _warmedImages.length >= 24 ||
        !_warmedImages.add(path)) return;
    precacheImage(getAvatarImageProvider(path), context, onError: (_, __) {
      _warmedImages.remove(path);
    });
  }

  Future<List<_CommentIdentity>> _identities() =>
      _identitiesFuture ??= _fetchMyCharacters().then((items) {
        if (mounted) {
          for (final item in items.take(8)) { _warmImage(item.avatarPath); }
        }
        return items;
      });

  Widget _creatorBadgeForComment(Comment comment) {
    if (_commentIsPersonalAuthor[comment.id] != true) return const SizedBox.shrink();
    return SocialAuthorBadges(key: ValueKey(comment.authorId), userId: comment.authorId);
  }

  List<Comment> _comments = [];
  bool _isLoadingComments = true;
  bool _isPostingComment = false;
  final ImagePicker _commentImagePicker = ImagePicker();
  XFile? _selectedCommentImage;
  Uint8List? _selectedCommentImageBytes;
  void _cancelReply() {
    setState(() {
      _replyTarget = null;
      _commentController.clear();
      _selectedCommentImage = null;
      _selectedCommentImageBytes = null;
    });
  }

  String _resolveRootCommentId(
      Comment comment,
      Map<String, Comment> commentsById,
      ) {
    Comment current = comment;
    final Set<String> visitedIds = <String>{comment.id};

    while (current.parentCommentId != null &&
        current.parentCommentId!.trim().isNotEmpty) {
      final String parentId = current.parentCommentId!.trim();
      final Comment? parent = commentsById[parentId];

      // 舊資料的父留言若已被刪除，就讓目前留言自行成為主留言，
      // 避免整串留言從畫面消失。
      if (parent == null || !visitedIds.add(parent.id)) {
        return comment.id;
      }

      current = parent;
    }

    return current.id;
  }

  @override
  void initState() {
    super.initState();
    // 延遲一下讓 context 準備好，以便抓取翻譯官
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _loadInitialIdentity();
      Future<void>.delayed(const Duration(milliseconds: 800), () {
        if (mounted) _identities();
      });
    });
    _listenToComments();
  }

  @override
  void dispose() {
    _commentController.dispose();
    _commentSubscription?.cancel();
    super.dispose();
  }

  // --- 核心邏輯 ---

  void _listenToComments() {
    _commentSubscription = _db
        .collection('artifacts')
        .doc(AppConfig.appId)
        .collection('moments')
        .doc(widget.moment.id)
        .collection('comments')
        .orderBy('createdAt', descending: false)
        .snapshots().listen((snapshot) {
      if (mounted) {
        setState(() {
          _comments = snapshot.docs.map((doc) => Comment.fromFirestore(doc)).toList();
          _commentIsPersonalAuthor
            ..clear()
            ..addEntries(snapshot.docs.map((doc) {
              final data = doc.data();
              final authorId = data['authorId'];
              final createdBy = data['createdBy'];
              // 必須是明確標示本人發言且作者 UID 與擁有者 UID 相同。
              return MapEntry(
                doc.id,
                data['isPlayer'] == true &&
                    authorId is String &&
                    authorId.isNotEmpty &&
                    authorId == createdBy,
              );
            }));
          _isLoadingComments = false;
        });
        _warmInitialCommentPhotos();
      }
    });
  }

  // ✨ 修改後的身分初始化
  Future<void> _loadInitialIdentity() async {
    final l10n = AppLocalizations.of(context)!;
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      final data = await SocialIdentityCache.user(user.uid);
      if (data != null && mounted && FirebaseAuth.instance.currentUser?.uid == user.uid) {
        setState(() {
          _playerName = (data['nickname'] ?? l10n.chat_mysterious_player).toString();
          _playerAvatar = (data['avatarPath'] ?? 'assets/images/avatar1.webp').toString();
          if (_currentAuthorId.isEmpty || _currentAuthorId == user.uid) {
            _currentAuthorName = _playerName;
            _currentAuthorAvatar = _playerAvatar;
            _currentAuthorId = user.uid;
          }
        });

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('nickname', _playerName);
        await prefs.setString('avatarPath', _playerAvatar);
        _warmImage(_playerAvatar);
      }
    } catch (e) {
      print("讀取留言身分失敗: $e");
    }
  }

  // ✨ 新增：這就是妳缺少的那個「抓角色」函式！
  Future<List<_CommentIdentity>> _fetchMyCharacters() async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) return [];
    try {
      final root = _db.collection('artifacts').doc(AppConfig.appId);
      final responses = await Future.wait([
        root.collection('public_characters').where('createdBy', isEqualTo: userId).get(),
        root.collection('users').doc(userId).collection('private_characters').get(),
      ]);
      if (FirebaseAuth.instance.currentUser?.uid != userId) return [];
      final docs = {for (final doc in [...responses[0].docs, ...responses[1].docs]) doc.id: doc};
      // Identity picker needs only name/avatar, not every character's entire gallery.
      final result = <_CommentIdentity>[];
      for (final doc in docs.values) {
        final data = doc.data();
        var avatar = (data['avatarPath'] ?? '').toString().trim();
        final paths = data['galleryPaths'];
        if (paths is List && paths.isNotEmpty) {
          final first = paths.first.toString().trim();
          if (first.isNotEmpty) avatar = first;
        } else if (data['gallery'] is List && (data['gallery'] as List).isNotEmpty) {
          final first = (data['gallery'] as List).first;
          if (first is Map && (first['imageUrl'] ?? '').toString().trim().isNotEmpty) {
            avatar = first['imageUrl'].toString().trim();
          }
        }
        result.add(_CommentIdentity(doc.id, (data['name'] ?? '').toString(), avatar));
      }
      // Only resolve storage URLs where necessary; no full photos subcollection scan.
      final resolved = <_CommentIdentity>[];
      for (var start = 0; start < result.length; start += 8) {
        resolved.addAll(await Future.wait(result.skip(start).take(8).map((item) async {
          var avatar = item.avatarPath;
          try {
            // Older characters may have only a photos subcollection. Read at most one photo.
            if (avatar.isEmpty || avatar == 'assets/images/blank_avatar.webp') {
              final photos = await docs[item.id]!.reference.collection('photos')
                  .orderBy('orderIndex').limit(1).get();
              if (photos.docs.isNotEmpty) {
                final first = (photos.docs.first.data()['imageUrl'] ?? '').toString().trim();
                if (first.isNotEmpty) avatar = first;
              }
            }
            if (avatar.startsWith('gs://')) {
              avatar = await FirebaseStorage.instance.refFromURL(avatar).getDownloadURL();
            }
          } catch (_) {
            if (avatar.startsWith('gs://')) avatar = '';
          }
          return _CommentIdentity(item.id, item.name, avatar);
        })));
      }
      return FirebaseAuth.instance.currentUser?.uid == userId ? resolved : [];
    } catch (e) {
      debugPrint('讀取角色失敗: $e');
      return [];
    }
  }

  Future<void> _pickCommentImage() async {
    if (_isPostingComment) return;
    try {
      final picked = await _commentImagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 82,
        maxWidth: 1600,
      );
      if (picked == null) return;
      final bytes = await picked.readAsBytes();
      if (!mounted) return;
      setState(() {
        _selectedCommentImage = picked;
        _selectedCommentImageBytes = bytes;
      });
    } catch (error) {
      if (!mounted) return;
      debugPrint('讀取留言照片失敗：$error');
      ToastUtils.showCenterToast(context, AppLocalizations.of(context)!.comment_error_generic, isError: true);
    }
  }

  void _clearSelectedCommentImage() {
    if (!mounted) return;
    setState(() {
      _selectedCommentImage = null;
      _selectedCommentImageBytes = null;
    });
  }

  String _commentImageContentType(String name) {
    final lower = name.toLowerCase();
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.webp')) return 'image/webp';
    if (lower.endsWith('.heic') || lower.endsWith('.heif')) return 'image/heic';
    return 'image/jpeg';
  }

  Future<Map<String, String>> _uploadCommentImage({
    required String commentId,
    required Uint8List bytes,
    required String originalName,
  }) async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) throw StateError('尚未登入');

    final safeName = originalName.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
    final ext = safeName.contains('.') ? safeName.split('.').last : 'jpg';
    final storagePath =
        'moment_comment_images/${widget.moment.id}/$commentId/${DateTime.now().millisecondsSinceEpoch}.$ext';
    final ref = FirebaseStorage.instance.ref(storagePath);

    await ref.putData(
      bytes,
      SettableMetadata(
        contentType: _commentImageContentType(originalName),
        customMetadata: {
          'ownerUserId': currentUser.uid,
          'momentId': widget.moment.id,
          'commentId': commentId,
        },
      ),
    );

    return {
      'imageUrl': await ref.getDownloadURL(),
      'imageStoragePath': storagePath,
    };
  }

  Future<void> _showCommentImage(String imageUrl) async {
    if (imageUrl.trim().isEmpty) return;
    await showDialog<void>(
      context: context,
      barrierColor: Colors.black87,
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(14),
        child: Stack(
          children: [
            InteractiveViewer(
              minScale: 0.8,
              maxScale: 4,
              child: Center(
                child: Image(
                  image: CachedNetworkImageProvider(imageUrl),
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.broken_image_outlined,
                    color: Colors.white,
                    size: 48,
                  ),
                ),
              ),
            ),
            Positioned(
              right: 6,
              top: 6,
              child: IconButton.filled(
                onPressed: () => Navigator.of(dialogContext).pop(),
                icon: const Icon(Icons.close_rounded),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _postComment() async {
    final l10n = AppLocalizations.of(context)!;

    // 防止連點送出多次留言 / 多封通知
    if (_isPostingComment) return;

    final String text = _commentController.text.trim();
    if (text.isEmpty && _selectedCommentImageBytes == null) return;

    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) return;

    final String finalContent = text;
    final Map<String, Comment> commentsById = <String, Comment>{
      for (final Comment comment in _comments) comment.id: comment,
    };
    final String? parentId = _replyTarget == null
        ? null
        : _resolveRootCommentId(_replyTarget!, commentsById);
    final String? replyName = _replyTarget?.authorName;

    final momentRef = _db
        .collection('artifacts')
        .doc(AppConfig.appId)
        .collection('moments')
        .doc(widget.moment.id);

    // ✅ 先手動建立 commentRef，這樣我們可以拿到固定 commentId
    final newCommentRef = momentRef.collection('comments').doc();
    final String commentId = newCommentRef.id;

    final String safeAuthorId =
    _currentAuthorId.isNotEmpty ? _currentAuthorId : currentUser.uid;

    final String safeAuthorName = _currentAuthorName.isNotEmpty
        ? _currentAuthorName
        : l10n.comment_loading_author;

    String imageUrl = '';
    String imageStoragePath = '';

    try {
      final selectedBytes = _selectedCommentImageBytes;
      final selectedImage = _selectedCommentImage;
      if (selectedBytes != null && selectedImage != null) {
        final uploaded = await _uploadCommentImage(
          commentId: commentId,
          bytes: selectedBytes,
          originalName: selectedImage.name,
        );
        imageUrl = uploaded['imageUrl'] ?? '';
        imageStoragePath = uploaded['imageStoragePath'] ?? '';
      }
    } catch (error) {
      if (mounted) {
        debugPrint('留言照片上傳失敗：$error');
        ToastUtils.showCenterToast(context, AppLocalizations.of(context)!.comment_error_generic, isError: true);
      }
      return;
    }

    final tempComment = Comment(
      id: commentId,
      content: finalContent,
      authorId: safeAuthorId,
      authorName: safeAuthorName,
      authorAvatar: _currentAuthorAvatar,
      imageUrl: imageUrl,
      imageStoragePath: imageStoragePath,
      createdAt: Timestamp.now(),
      parentCommentId: parentId,
      replyToName: replyName,
    );

    setState(() {
      _commentIsPersonalAuthor[commentId] = safeAuthorId == currentUser.uid;
      _isPostingComment = true;
      _replyTarget = null;
      _comments.add(tempComment);
      if (parentId != null) {
        _expandedReplyThreads.add(parentId);
      }
    });

    _commentController.clear();
    FocusScope.of(context).unfocus();

    try {
      final batch = _db.batch();

      batch.set(newCommentRef, {
        'content': finalContent,
        'authorId': safeAuthorId,
        'authorName': safeAuthorName,
        'authorAvatar': _currentAuthorAvatar,
        'imageUrl': imageUrl,
        'imageStoragePath': imageStoragePath,
        'createdAt': FieldValue.serverTimestamp(),
        'parentCommentId': parentId,
        'replyToName': replyName,
        'isPlayer': safeAuthorId == currentUser.uid,
        'createdBy': currentUser.uid,
      });

      batch.update(momentRef, {
        'commentCount': FieldValue.increment(1),
      });

      await batch.commit();

      // ✅ 這裡補上 commentId，讓通知用固定 docId，不會重複寄三封
      final notificationContent =
      finalContent.isNotEmpty ? finalContent : '📷';
      await widget.moment.sendCommentNotification(
        commentText: replyName != null
            ? "@$replyName $notificationContent"
            : notificationContent,
        senderNickname: safeAuthorName,
        commentId: commentId,
      );

      if (mounted) {
        setState(() {
          _selectedCommentImage = null;
          _selectedCommentImageBytes = null;
        });
      }

      print("✅ 留言與通知發送成功！");
    } catch (e) {
      debugPrint('留言發送失敗：$e');
      setState(() {
        _comments.removeWhere((c) => c.id == tempComment.id);
        _commentIsPersonalAuthor.remove(commentId);
      });

      if (mounted) {
        ToastUtils.showCenterToast(
          context,
          l10n.comment_error_generic,
          isError: true,
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isPostingComment = false;
        });
      }
    }
  }

  Future<void> _deleteComment(Comment comment) async {
    final l10n = AppLocalizations.of(context)!;

    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.confirm_delete_title),
        content: Text(l10n.comment_delete_confirm_desc),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.cancelButton)),
          TextButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.delete_btn, style: const TextStyle(color: Colors.red))),
        ],
      ),
    );

    if (confirm != true) return;

    final int originalIndex = _comments.indexWhere((c) => c.id == comment.id);
    if (originalIndex == -1) return;
    final Comment backupComment = _comments[originalIndex];

    setState(() => _comments.removeAt(originalIndex));

    try {
      final momentRef = _db.collection('artifacts').doc(AppConfig.appId).collection('moments').doc(widget.moment.id);
      final commentRef = momentRef.collection('comments').doc(comment.id);
      final batch = _db.batch();
      batch.delete(commentRef);
      batch.update(momentRef, {'commentCount': FieldValue.increment(-1)});
      await batch.commit();

      if (comment.imageStoragePath.trim().isNotEmpty) {
        try {
          await FirebaseStorage.instance.ref(comment.imageStoragePath).delete();
        } catch (error) {
          debugPrint('⚠️ 留言已刪除，但照片 Storage 清理失敗：$error');
        }
      }
    } catch (e) {
      debugPrint('刪除留言失敗：$e');
      if (mounted) {
        // ✨ 總裁級：使用重量級錯誤提示，告知玩家刪除失敗且已復原
        ToastUtils.showCenterToast(
          context,
          l10n.comment_error_generic,
          isError: true, // 💡 必須帶上紅驚嘆號，這是嚴肅的資料操作錯誤
        );
        setState(() => _comments.insert(originalIndex, backupComment));
      }
    }
  }

  Future<void> _showIdentitySwitcher() async {
    final l10n = AppLocalizations.of(context)!;
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || _isPostingComment) return;
    final identities = _identities();
    await showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          ListTile(title: Text(l10n.comment_identity_title, style: const TextStyle(fontWeight: FontWeight.bold))),
          ListTile(
            leading: UserAvatarWithFrame(userId: uid, socialCache: true,
              frameScale: 1.10,
              avatarImage: getAvatarImageProvider(_playerAvatar), size: 44, avatarRadius: 20,
              fallbackChild: const Icon(Icons.person)),
            title: Text(l10n.comment_identity_myself),
            onTap: () {
              if (!mounted || FirebaseAuth.instance.currentUser?.uid != uid) return;
              setState(() {
                _currentAuthorName = _playerName.isNotEmpty ? _playerName : l10n.chat_mysterious_player;
                _currentAuthorAvatar = _playerAvatar;
                _currentAuthorId = uid;
              });
              Navigator.pop(sheetContext);
            },
          ),
          Flexible(child: FutureBuilder<List<_CommentIdentity>>(
            future: identities,
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
              final items = snapshot.data!;
              return ListView.builder(shrinkWrap: true, itemCount: items.length,
                itemBuilder: (context, index) {
                  final char = items[index];
                  return ListTile(
                    leading: CircleAvatar(backgroundImage: getAvatarImageProvider(char.avatarPath)),
                    title: Text(char.name),
                    onTap: () {
                      if (!mounted || FirebaseAuth.instance.currentUser?.uid != uid) return;
                      setState(() {
                        _currentAuthorName = char.name;
                        _currentAuthorAvatar = char.avatarPath;
                        _currentAuthorId = char.id;
                      });
                      Navigator.pop(sheetContext);
                    },
                  );
                });
            },
          )),
        ]),
      ),
    );
  }

  Future<void> _reportComment(Comment comment) async {
    final l10n = AppLocalizations.of(context)!;
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) return;

    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) =>
          AlertDialog(
            title: Row(
              children: [
                Text(l10n.comment_report_title),
                const Spacer(),
                IconButton(
                  icon: const Icon(
                      Icons.help_outline, size: 20, color: Colors.grey),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) =>
                          AlertDialog(
                            title: Text(l10n.comment_report_rules_title,
                                style: const TextStyle(fontWeight: FontWeight
                                    .bold, fontSize: 18)),
                            content: Text(
                              l10n.comment_report_rules_desc,
                              style: const TextStyle(height: 1.5, fontSize: 14),
                            ),
                            actions: [
                              TextButton(onPressed: () =>
                                  Navigator.pop(context), child: Text(
                                  l10n.comment_report_understood,
                                  style: const TextStyle(
                                      color: Colors.pinkAccent))),
                            ],
                          ),
                    );
                  },
                ),
              ],
            ),
            content: Text(l10n.comment_report_confirm_desc),
            actions: [
              TextButton(onPressed: () => Navigator.of(context).pop(false),
                  child: Text(l10n.cancelButton)),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                child: Text(l10n.comment_report_submit_btn,
                    style: const TextStyle(color: Colors.white)),
              ),
            ],
          ),
    );

    if (confirm != true) return;

    try {
      await _db.collection('reports').add({
        // 根目錄 reports 的安全規則會判斷 type；不可省略。
        'type': 'comment_report',
        'targetId': comment.id,
        'targetType': 'comment',
        'momentId': widget.moment.id,
        'content': comment.content,
        'authorId': comment.authorId,
        // 保留舊欄位給既有後台，同時統一報案者身分欄位。
        'reportedBy': currentUser.uid,
        'reporterId': currentUser.uid,
        'createdBy': currentUser.uid,
        'createdAt': FieldValue.serverTimestamp(),
        'status': 'pending',
      });
      // 🌟 檢舉評論後的優雅回饋
      if (mounted) {
        ToastUtils.showCenterToast(
          context,
          l10n.comment_report_success,
          customIcon: Icons.verified_user_rounded, // 💡 總裁細節：代表檢舉已受理、系統已納入安全防護
        );
      }
    } catch (e) {
      debugPrint('檢舉留言失敗：$e');
      if (mounted) {
        // ⚠️ 檢舉失敗：使用重量級錯誤提示，告知玩家系統卡住了
        ToastUtils.showCenterToast(
          context,
          l10n.comment_error_generic,
          isError: true, // 💡 紅驚嘆號告知玩家需稍後再試
        );
      }
    }
  }
  void _showCommentOptions(Comment comment) {
    final l10n = AppLocalizations.of(context)!;
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) return;

    final bool isMyComment = comment.authorId == currentUser.uid;
    final bool isMomentOwner = widget.moment.createdBy == currentUser.uid;
    final bool canDelete = isMyComment || isMomentOwner;
    final bool canReport = !isMyComment;

    if (!canDelete && !canReport) return;

    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            if (canDelete)
              ListTile(
                leading: const Icon(Icons.delete_forever, color: Colors.red),
                title: Text(l10n.comment_option_delete, style: const TextStyle(color: Colors.red)),
                onTap: () { Navigator.pop(context); _deleteComment(comment); },
              ),
            if (canReport)
              ListTile(
                leading: const Icon(Icons.flag, color: Colors.orange),
                title: Text(l10n.comment_option_report, style: const TextStyle(color: Colors.orange)),
                onTap: () { Navigator.pop(context); _reportComment(comment); },
              ),
          ],
        ),
      ),
    );
  }

  // ✨ 將翻譯官傳入時間格式化函式
  String _formatTimestamp(Timestamp timestamp, AppLocalizations l10n) {
    final date = timestamp.toDate();
    final now = DateTime.now();
    final difference = now.difference(date);
    if (difference.inDays > 0) return l10n.comment_time_days_ago(difference.inDays.toString());
    if (difference.inHours > 0) return l10n.comment_time_hours_ago(difference.inHours.toString());
    if (difference.inMinutes > 0) return l10n.comment_time_mins_ago(difference.inMinutes.toString());
    return l10n.comment_time_just_now;
  }

  Widget _buildCommentTile({
    required Comment comment,
    required bool isReply,
    required String safeAuthorName,
    required AppLocalizations l10n,
  }) {
    final currentUser = FirebaseAuth.instance.currentUser;
    final bool isMe = comment.authorId == currentUser?.uid;
    final String displayName = isMe && _playerName.isNotEmpty ? _playerName : comment.authorName;
    final String displayAvatar = isMe && _playerAvatar.isNotEmpty ? _playerAvatar : comment.authorAvatar;

    return Padding(
      key: ValueKey('comment_tile_${comment.id}'),
      padding: EdgeInsets.only(left: isReply ? 40.0 : 0.0),
      child: GestureDetector(
        onLongPress: () => _showCommentOptions(comment),
        child: ListTile(
          // 只有玩家本人留言才顯示其裝備頭像框；角色留言保留原頭像。
          leading: (_commentIsPersonalAuthor[comment.id] == true || isMe)
              ? UserAvatarWithFrame(
                  key: ValueKey('comment_avatar_${comment.authorId}'),
                  userId: comment.authorId,
                  socialCache: true,
                  frameScale: 1.10,
                  avatarImage: getAvatarImageProvider(displayAvatar),
                  size: 44,
                  avatarRadius: 20,
                  backgroundColor: Theme.of(context)
                      .colorScheme.primary.withValues(alpha: 0.08),
                )
              : SizedBox.square(
                  dimension: 44,
                  child: Center(
                    child: SocialAvatar(
                      radius: 20,
                      backgroundImage: getAvatarImageProvider(displayAvatar),
                      backgroundColor: Theme.of(context)
                          .colorScheme.primary.withValues(alpha: 0.08),
                    ),
                  ),
                ),
          title: Row(
            children: [
              Flexible(
                child: Text(
                  displayName,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
              _creatorBadgeForComment(comment),
              if (isReply) ...[
                const Icon(Icons.arrow_right, size: 16, color: Colors.grey),
                Flexible(
                  child: Text(
                    '@${comment.replyToName ?? ''}',
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.blueAccent,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ],
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              if (comment.content.trim().isNotEmpty)
                Text(comment.content),
              if (_hasPhoto(comment)) ...[
                if (comment.content.trim().isNotEmpty) const SizedBox(height: 8),
                _commentPhoto(comment, isReply),
              ],
              const SizedBox(height: 4),
              Text(
                _formatTimestamp(comment.createdAt, l10n),
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          ),
          trailing: TextButton(
            style: TextButton.styleFrom(
              minimumSize: Size.zero,
              padding: EdgeInsets.zero,
            ),
            onPressed: () {
              setState(() {
                _replyTarget = comment;
              });
            },
            child: Text(
              l10n.comment_reply_btn,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.pinkAccent,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // --- UI 渲染區 (底部彈窗面板) ---
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    // 動態判斷名字，如果是空的代表還在讀取
    final safeAuthorName = _currentAuthorName.isNotEmpty ? _currentAuthorName : l10n.comment_loading_author;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      padding: EdgeInsets.only(bottom: bottomInset),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 10, bottom: 5),
            height: 4,
            width: 40,
            decoration: BoxDecoration(color: Colors.grey[400], borderRadius: BorderRadius.circular(2)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(width: 24),
                Text(l10n.comment_sheet_title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
              ],
            ),
          ),
          const Divider(height: 1),

          Expanded(
            child: _isLoadingComments
                ? const Center(child: CircularProgressIndicator())
                : _comments.isEmpty
                ? Center(child: Text(l10n.comment_empty_state))
                : Builder(
              builder: (context) {
                final Map<String, Comment> commentsById =
                <String, Comment>{
                  for (final Comment comment in _comments)
                    comment.id: comment,
                };
                final List<Comment> rootComments = <Comment>[];
                final Map<String, List<Comment>> repliesByRoot =
                <String, List<Comment>>{};

                for (final Comment comment in _comments) {
                  final String rootId =
                  _resolveRootCommentId(comment, commentsById);

                  if (rootId == comment.id) {
                    rootComments.add(comment);
                  } else {
                    repliesByRoot
                        .putIfAbsent(rootId, () => <Comment>[])
                        .add(comment);
                  }
                }

                return ListView.builder(
                  itemCount: rootComments.length,
                  itemBuilder: (context, index) {
                    final Comment rootComment = rootComments[index];
                    final List<Comment> replies =
                        repliesByRoot[rootComment.id] ?? <Comment>[];
                    final bool isExpanded = _expandedReplyThreads.contains(
                      rootComment.id,
                    );
                    final List<Comment> visibleReplies = isExpanded
                        ? replies
                        : replies.isEmpty
                        ? <Comment>[]
                        : <Comment>[replies.last];
                    final int hiddenReplyCount =
                        replies.length - visibleReplies.length;

                    return Column(
                      key: ValueKey('comment_thread_${rootComment.id}'),
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildCommentTile(
                          comment: rootComment,
                          isReply: false,
                          safeAuthorName: safeAuthorName,
                          l10n: l10n,
                        ),
                        for (final Comment reply in visibleReplies)
                          _buildCommentTile(
                            comment: reply,
                            isReply: true,
                            safeAuthorName: safeAuthorName,
                            l10n: l10n,
                          ),
                        if (replies.length > 1)
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 72,
                              right: 16,
                              bottom: 8,
                            ),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: TextButton.icon(
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                                ),
                                onPressed: () {
                                  if (!isExpanded) {
                                    _queuePhotoWarm(replies, priority: true);
                                    for (final reply in replies.take(8)) {
                                      _warmImage(reply.authorAvatar);
                                    }
                                  }
                                  setState(() {
                                    if (isExpanded) {
                                      _expandedReplyThreads.remove(
                                        rootComment.id,
                                      );
                                    } else {
                                      _expandedReplyThreads.add(
                                        rootComment.id,
                                      );
                                    }
                                  });
                                },
                                icon: Icon(
                                  isExpanded
                                      ? Icons.keyboard_arrow_up
                                      : Icons.keyboard_arrow_down,
                                  size: 18,
                                ),
                                label: Text(
                                  isExpanded
                                      ? l10n.momentCollapseReplies
                                      : l10n.momentViewOtherReplies(hiddenReplyCount),
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
          const Divider(height: 1),

          if (_replyTarget != null)
            Container(
              width: double.infinity,
              color: Colors.grey[100],
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  const Icon(Icons.reply, size: 16, color: Colors.grey),
                  const SizedBox(width: 8),
                  Text(
                    l10n.comment_replying_to(_replyTarget!.authorName), // ✨ 回覆提示
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const Spacer(),
                  // 找到這個如果你有選擇回覆對象時出現的 X 按鈕
                  GestureDetector(
                    onTap: _cancelReply, // 👈 確保只有這幾個字，沒有別的括號或 setState
                    child: const Icon(Icons.close, size: 16, color: Colors.grey),
                  ),
                ],
              ),
            ),

          if (_selectedCommentImageBytes != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(58, 10, 12, 2),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.memory(
                        _selectedCommentImageBytes!,
                        width: 82,
                        height: 82,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      right: -10,
                      top: -10,
                      child: Material(
                        color: Theme.of(context).colorScheme.surface,
                        shape: const CircleBorder(),
                        elevation: 2,
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: _clearSelectedCommentImage,
                          child: const Padding(
                            padding: EdgeInsets.all(4),
                            child: Icon(Icons.close_rounded, size: 16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: _showIdentitySwitcher,
                    child: UserAvatarWithFrame(
                      key: ValueKey('comment_input_$_currentAuthorId'),
                      userId: _currentAuthorId == FirebaseAuth.instance.currentUser?.uid ? _currentAuthorId : '',
                      socialCache: true,
                      frameScale: 1.10,
                      avatarImage:
                      getAvatarImageProvider(_currentAuthorAvatar),
                      size: 42,
                      avatarRadius: 18,
                      backgroundColor: Colors.grey[200],
                    ),
                  ),
                  const SizedBox(width: 6),
                  IconButton(
                    tooltip: l10n.comment_add_photo,
                    onPressed: _isPostingComment ? null : _pickCommentImage,
                    icon: Image.asset(
                      'assets/images/chat/chat_tool_photo_mask.png',
                      width: 24,
                      height: 24,
                      fit: BoxFit.contain,
                      color: _selectedCommentImageBytes != null
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.onSurfaceVariant,
                      colorBlendMode: BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(width: 2),

                  Expanded(
                    child: TextField(
                      controller: _commentController,
                      decoration: InputDecoration(
                        hintText: l10n.comment_input_hint(safeAuthorName), // ✨ 輸入框提示
                        border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(20.0)),
                            borderSide: BorderSide.none
                        ),
                        filled: true,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      ),
                      minLines: 1,
                      maxLines: 4,
                    ),
                  ),
                  IconButton(
                    icon: Image.asset(
                      'assets/images/chat/chat_send_plane_mask.webp',
                      width: 24,
                      height: 24,
                      fit: BoxFit.contain,
                      color: _isPostingComment
                          ? Colors.grey
                          : Theme.of(context).colorScheme.primary,
                      colorBlendMode: BlendMode.srcIn,
                    ),
                    onPressed: _isPostingComment ? null : _postComment,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

}

class _CommentIdentity {
  final String id;
  final String name;
  final String avatarPath;
  const _CommentIdentity(this.id, this.name, this.avatarPath);
}
