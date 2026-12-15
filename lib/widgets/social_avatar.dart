import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'web_catalog_image.dart';

bool _isNetworkAvatar(ImageProvider? image) =>
    image is CachedNetworkImageProvider || image is NetworkImage;

/// Social feed avatars retain recently painted web images, including frames.
/// Keep the existing provider identity (also used by feed precaching), and
/// preserve the native/asset CircleAvatar rendering unchanged.
class SocialAvatar extends StatelessWidget {
  const SocialAvatar({super.key, required this.radius, this.backgroundImage,
    this.backgroundColor, this.child});
  final double radius;
  final ImageProvider? backgroundImage;
  final Color? backgroundColor;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final provider = backgroundImage;
    if (!kIsWeb || !_isNetworkAvatar(provider) || provider == null) {
      return CircleAvatar(radius: radius, backgroundImage: provider,
        backgroundColor: backgroundColor, child: child);
    }
    return CircleAvatar(radius: radius, backgroundColor: backgroundColor,
      child: SizedBox.square(dimension: radius * 2,
        child: ClipOval(child: SocialAvatarImage(image: provider, fit: BoxFit.cover,
          placeholder: child))));
  }
}

/// Never pins unpublished media eagerly. Only the avatar/frame already being
/// displayed is retained, in a separate, viewer-scoped, bounded web lane.
class SocialAvatarImage extends StatefulWidget {
  const SocialAvatarImage({super.key, required this.image, required this.fit,
    this.placeholder});
  final ImageProvider image;
  final BoxFit fit;
  final Widget? placeholder;

  @override
  State<SocialAvatarImage> createState() => _SocialAvatarImageState();
}

class _SocialAvatarImageState extends State<SocialAvatarImage> {
  ImageProvider? _scheduledProvider;
  String? _scheduledUid;

  @override
  Widget build(BuildContext context) {
    final provider = widget.image;
    return Image(key: ValueKey(provider), image: provider, fit: widget.fit,
      filterQuality: FilterQuality.high, gaplessPlayback: false,
      excludeFromSemantics: true,
      frameBuilder: (context, child, frame, sync) {
        if (sync || frame != null) {
          if (kIsWeb && _isNetworkAvatar(provider)) {
            final uid = FirebaseAuth.instance.currentUser?.uid;
            if (uid != null && (_scheduledProvider != provider || _scheduledUid != uid)) {
              _scheduledProvider = provider;
              _scheduledUid = uid;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!mounted || widget.image != provider ||
                    FirebaseAuth.instance.currentUser?.uid != uid) return;
                WebCatalogImageCache.retainSocial(provider,
                    createLocalImageConfiguration(this.context));
              });
            }
          }
          return child;
        }
        return widget.placeholder ?? const SizedBox.expand();
      },
      errorBuilder: (_, __, ___) {
        _scheduledProvider = null;
        _scheduledUid = null;
        return widget.placeholder ?? const SizedBox.expand();
      });
  }
}
