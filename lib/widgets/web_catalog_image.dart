import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

/// Bounded in-memory retention for web catalog and social images.
/// The separate social lane does not evict catalog pins.
/// Retain only images that have already painted; no eager catalog download.
class WebCatalogImageCache with WidgetsBindingObserver {
  WebCatalogImageCache._(this._maxBytes, this._maxEntries) {
    _uid = FirebaseAuth.instance.currentUser?.uid;
    WidgetsBinding.instance.addObserver(this);
    // App-lifetime singleton; release pins on account transitions.
    FirebaseAuth.instance.authStateChanges().listen((user) {
      if (_uid != user?.uid) {
        clear();
        _uid = user?.uid;
      }
    });
  }
  static const int maxBytes = 96 * 1024 * 1024;
  static const int maxEntries = 64;
  static const int socialMaxBytes = 24 * 1024 * 1024;
  static const int socialMaxEntries = 96;
  static final WebCatalogImageCache _instance = WebCatalogImageCache._(maxBytes, maxEntries);
  static final WebCatalogImageCache _social = WebCatalogImageCache._(socialMaxBytes, socialMaxEntries);
  final int _maxBytes, _maxEntries;
  final Map<ImageProvider, _CatalogPin> _pins = {};
  int _bytes = 0;
  String? _uid;

  static ImageProvider provider(String url) => NetworkImage(url.trim());

  static void retain(ImageProvider provider, ImageConfiguration config) {
    if (kIsWeb) _instance._retain(provider, config);
  }

  static void retainSocial(ImageProvider provider, ImageConfiguration config) {
    if (kIsWeb && FirebaseAuth.instance.currentUser != null) {
      _social._retain(provider, config);
    }
  }

  void _retain(ImageProvider provider, ImageConfiguration config) {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (_uid != uid) { clear(); _uid = uid; }
    final existing = _pins.remove(provider);
    if (existing != null) {
      _pins[provider] = existing;
      return;
    }
    final pin = _CatalogPin(provider.resolve(config));
    pin.listener = ImageStreamListener((info, _) {
      try {
        if (!identical(_pins[provider], pin)) return;
        final bytes = info.image.width * info.image.height * 4;
        _bytes += bytes - pin.bytes;
        pin.bytes = bytes;
        // A single very large source must not evict all recent thumbnails.
        if (bytes > _maxBytes) { _drop(provider); return; }
        _trim();
      } finally {
        info.dispose();
      }
    }, onError: (Object error, StackTrace? stack) {
      if (identical(_pins[provider], pin)) _drop(provider);
    });
    _pins[provider] = pin;
    pin.stream.addListener(pin.listener);
    _trim();
  }

  void _drop(ImageProvider provider) {
    final pin = _pins.remove(provider);
    if (pin == null) return;
    _bytes -= pin.bytes;
    pin.stream.removeListener(pin.listener);
  }

  void _trim() {
    while (_pins.isNotEmpty &&
        (_bytes > _maxBytes || _pins.length > _maxEntries)) {
      _drop(_pins.keys.first);
    }
  }

  void clear() {
    for (final provider in _pins.keys.toList()) { _drop(provider); }
  }

  @override
  void didHaveMemoryPressure() => clear();
}

class _CatalogPin {
  _CatalogPin(this.stream);
  final ImageStream stream;
  late final ImageStreamListener listener;
  int bytes = 0;
}

/// Only use this widget for public web images. Native callers keep their own
/// existing resized/disk-cache providers. No fade-in on a decoded cache hit.
class WebCatalogImage extends StatefulWidget {
  const WebCatalogImage({super.key, required this.url, required this.fit,
    this.alignment = Alignment.center, this.placeholder, this.errorWidget});
  final String url;
  final BoxFit fit;
  final AlignmentGeometry alignment;
  final Widget? placeholder, errorWidget;
  @override
  State<WebCatalogImage> createState() => _WebCatalogImageState();
}

class _WebCatalogImageState extends State<WebCatalogImage> {
  ImageProvider? _scheduledProvider;

  @override
  Widget build(BuildContext context) {
    final url = widget.url.trim();
    final fallback = ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: widget.errorWidget ?? const Center(child: Icon(Icons.broken_image_outlined)),
    );
    final uri = Uri.tryParse(url);
    if (uri == null || (uri.scheme != 'https' && uri.scheme != 'http')) {
      return fallback;
    }
    final provider = WebCatalogImageCache.provider(url);
    return Image(
      key: ValueKey(url), image: provider, fit: widget.fit,
      alignment: widget.alignment, filterQuality: FilterQuality.low,
      gaplessPlayback: false,
      frameBuilder: (context, child, frame, sync) {
        if (sync || frame != null) {
          if (_scheduledProvider != provider) {
            _scheduledProvider = provider;
            final uid = FirebaseAuth.instance.currentUser?.uid;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted || _scheduledProvider != provider ||
                  widget.url.trim() != url ||
                  FirebaseAuth.instance.currentUser?.uid != uid) return;
              WebCatalogImageCache.retain(provider,
                  createLocalImageConfiguration(this.context));
            });
          }
          return child;
        }
        return widget.placeholder ?? ColoredBox(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
        );
      },
      errorBuilder: (_, __, ___) {
        _scheduledProvider = null;
        return fallback;
      },
    );
  }
}
