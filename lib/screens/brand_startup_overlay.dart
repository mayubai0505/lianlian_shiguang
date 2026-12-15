import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

/// One cold-start overlay, independent of Firebase and the in-game loaders.
/// Flight runs once; a slow bootstrap holds the brand pose without restarting.
class BrandStartupOverlay extends StatefulWidget {
  const BrandStartupOverlay({super.key, required this.coreReady,
    required this.landingReady, required this.onFinished});

  final bool coreReady;
  final bool landingReady;
  final VoidCallback onFinished;

  @override
  State<BrandStartupOverlay> createState() => _BrandStartupOverlayState();
}

class _BrandStartupOverlayState extends State<BrandStartupOverlay>
    with TickerProviderStateMixin {
  static const _background = 'assets/images/splash_bg_only.png';
  static const _front = 'assets/splash/butterfly_front_wing.png';
  static const _back = 'assets/splash/butterfly_back_wing.png';
  static const _body = 'assets/splash/butterfly_body.png';
  static const _pivot = Alignment(0.234375, 0.328125);
  late final AnimationController _flight;
  late final AnimationController _idle;
  late final AnimationController _exit;
  late final Listenable _ticks;
  Timer? _landingTimeout;
  bool _preloadStarted = false;
  bool _landingFallback = false;
  bool _reducedMotion = false;

  @override
  void initState() {
    super.initState();
    _flight = AnimationController(vsync: this,
      duration: const Duration(milliseconds: kIsWeb ? 1600 : 3200));
    _idle = AnimationController(vsync: this,
      duration: const Duration(milliseconds: 950));
    _exit = AnimationController(vsync: this,
      duration: const Duration(milliseconds: kIsWeb ? 200 : 420));
    _ticks = Listenable.merge([_flight, _idle, _exit]);
    _flight.addStatusListener((status) {
      if (status != AnimationStatus.completed) return;
      if (!_reducedMotion) _idle.repeat();
      _maybeFinish();
    });
    _exit.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) widget.onFinished();
    });
    _armLandingTimeout();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_preloadStarted) return;
    _preloadStarted = true;
    _reducedMotion = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    unawaited(_preloadAndPlay());
  }

  Future<void> _preloadAndPlay() async {
    try {
      await Future.wait([
        for (final name in [_background, _front, _back, _body])
          precacheImage(AssetImage(name), context,
            onError: (error, stack) => debugPrint('Startup asset: $error')),
      ]).timeout(const Duration(seconds: 2));
    } catch (error) {
      debugPrint('Startup asset preload: $error');
    }
    if (!mounted) return;
    if (_reducedMotion) {
      _flight.value = 1;
    } else {
      _flight.forward();
    }
  }

  @override
  void didUpdateWidget(covariant BrandStartupOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    _armLandingTimeout();
    _maybeFinish();
  }

  void _armLandingTimeout() {
    if (widget.landingReady) {
      _landingTimeout?.cancel();
      return;
    }
    if (!widget.coreReady || _landingTimeout != null) return;
    // If auth/route restoration stalls, reveal the existing app's own waiting
    // or error UI instead of trapping the player behind decorative animation.
    _landingTimeout = Timer(const Duration(seconds: 18), () {
      if (!mounted) return;
      _landingFallback = true;
      debugPrint('Startup landing still pending; revealing existing app UI');
      _maybeFinish();
    });
  }

  void _maybeFinish() {
    if (!mounted || !widget.coreReady ||
        !(widget.landingReady || _landingFallback) || !_flight.isCompleted ||
        _exit.isAnimating || _exit.isCompleted) return;
    _exit.forward();
  }

  @override
  void dispose() {
    _landingTimeout?.cancel();
    _flight.dispose();
    _idle.dispose();
    _exit.dispose();
    super.dispose();
  }

  // Curved path. The entire asset starts outside the left edge, not invisible
  // in the center. All coordinates are relative to available screen size.
  static Offset _flightPoint(
      Size size, double extent, double progress, Offset landing) {
    final t = progress.clamp(0.0, 1.0).toDouble();
    final a = Offset(-extent * .65 - 12, size.height * .82);
    final b = Offset(size.width * .20, size.height * .78);
    final c = Offset(size.width * .20, size.height * .26);
    final d = landing;
    final u = 1 - t;
    return a * (u*u*u) + b * (3*u*u*t) + c * (3*u*t*t) + d * (t*t*t);
  }

  static double _unit(double x) => x.clamp(0.0, 1.0).toDouble();

  Widget _asset(String name) => Image.asset(name, fit: BoxFit.contain,
    filterQuality: FilterQuality.medium, excludeFromSemantics: true,
    errorBuilder: (_, error, stack) => const SizedBox.expand());

  Widget _wing(String name, double squeeze) => Transform(
    alignment: _pivot,
    // Compress perpendicular to the slanted body axis, not about the center
    // of each layer. This keeps the same attachment point on both wings.
    transform: Matrix4.identity()
      ..rotateZ(.48)
      ..scale(squeeze, 1.0, 1.0)
      ..rotateZ(-.48),
    child: _asset(name),
  );

  static TextStyle _brandStyle(double fontSize) => TextStyle(
    inherit: false, fontFamily: 'LianlianSerifTC',
    fontWeight: FontWeight.w600, fontSize: fontSize,
    height: 1.35, color: const Color(0xFF4B4057));

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: RepaintBoundary(
        child: LayoutBuilder(builder: (context, constraints) {
          final size = constraints.biggest;
          if (!size.width.isFinite || !size.height.isFinite || size.isEmpty) {
            return const SizedBox.shrink();
          }
          final layout = _StartupBrandLayout.forSize(size);
          final extent = layout.extent;
          final fontSize = layout.fontSize;
          return AnimatedBuilder(animation: _ticks, builder: (context, _) {
            final seconds = _flight.value * 3.2;
            final p = Curves.easeOutCubic.transform(_unit(seconds / 2.35));
            final motion = _reducedMotion ? 0.0 : 1.0;
            final settle = 1 - Curves.easeOut.transform(_unit((seconds-1.8)/.55));
            final amplitude = _flight.isCompleted ? .08 : .28*settle + .08;
            final phase = _flight.isCompleted ? _idle.value*math.pi*2 : seconds*math.pi*2*3.2;
            final bob = _flight.isCompleted
                ? math.sin(_idle.value*math.pi*2)*1.6
                : math.sin(seconds*math.pi*2*1.6)*5*settle;
            final center = _flightPoint(size, extent, p, layout.landing) + Offset(0, bob*motion);
            final frontScale = 1 - motion*amplitude*(.5+.5*math.sin(phase));
            final backScale = 1 - motion*amplitude*.76*(.5+.5*math.sin(phase-.65));
            final opacity = 1 - Curves.easeInOut.transform(_exit.value);
            return Opacity(opacity: opacity, child: Stack(fit: StackFit.expand,
              clipBehavior: Clip.hardEdge, children: [
                // The native launch screen uses this same asset on iOS and
                // older Android. Android 12+ requires a solid color.
                const DecoratedBox(
                  decoration: BoxDecoration(
                    color: Color(0xFFD1DAFB),
                    gradient: LinearGradient(
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                      colors: [Color(0xFFC4E4F4), Color(0xFFDCC7F1)],
                    ),
                  ),
                ),
                Image.asset(_background, fit: BoxFit.cover, excludeFromSemantics: true,
                  errorBuilder: (_, error, stack) => const DecoratedBox(decoration: BoxDecoration(
                    gradient: LinearGradient(begin: Alignment.bottomLeft,
                      end: Alignment.topRight, colors: [Color(0xFFC4E4F4), Color(0xFFDCC7F1)])))),
                if (!_reducedMotion)
                  CustomPaint(painter: _StartupTrailPainter(size, extent, seconds, layout.landing)),
                Positioned(left: center.dx-extent/2, top: center.dy-extent/2,
                  width: extent, height: extent,
                  child: Transform.rotate(angle: motion*settle*(.14*math.sin(p*math.pi*2)-.12),
                    child: Transform.scale(scale: .68+.32*p,
                      child: Stack(fit: StackFit.expand, clipBehavior: Clip.none, children: [
                        _wing(_back, backScale),
                        _wing(_front, frontScale),
                        _asset(_body),
                      ])))),
                Positioned(left: 0, right: 0, top: layout.textTop,
                  child: Center(child: Row(mainAxisSize: MainAxisSize.min,
                    children: List.generate(4, (i) {
                      final appear = _reducedMotion ? 1.0 : Curves.easeOutCubic.transform(
                        _unit((seconds-1.65-i*.20)/.65));
                      return Opacity(opacity: appear, child: Transform.translate(
                        offset: Offset(0, (1-appear)*7),
                        child: Padding(padding: EdgeInsets.symmetric(horizontal: fontSize*.045),
                          child: Text('戀戀拾光'[i], textScaler: TextScaler.noScaling,
                            style: _brandStyle(fontSize)))));
                    }),
                  ))),
              ],
            ));
          });
        }),
      ),
    );
  }
}

/// Keep the visible butterfly and wordmark together, independent of aspect
/// ratio. The artwork uses a 768 x 768 transparent canvas; the visible resting
/// ink spans y=88..698 (including the original idle wing transform).
/// Slightly larger bounds reserve space for the wing motion and idle bob.
class _StartupBrandLayout {
  const _StartupBrandLayout({required this.extent, required this.fontSize,
    required this.landing, required this.textTop});

  final double extent;
  final double fontSize;
  final Offset landing;
  final double textTop;

  static const double _inkAbove = .40;
  static const double _inkBelow = .43;

  static Size _measureWordmark(double fontSize) {
    var width = 0.0;
    var height = 0.0;
    // Match the actual four Text widgets, including their horizontal padding.
    for (var i = 0; i < 4; i++) {
      final painter = TextPainter(
        text: TextSpan(text: '戀戀拾光'[i],
          style: _BrandStartupOverlayState._brandStyle(fontSize)),
        textDirection: TextDirection.ltr, textScaler: TextScaler.noScaling,
        maxLines: 1,
      )..layout();
      width += painter.width + fontSize * .09;
      height = math.max(height, painter.height);
      painter.dispose();
    }
    return Size(width, height);
  }

  static _StartupBrandLayout forSize(Size size) {
    final shortSide = math.min(size.width, size.height);
    var extent = (shortSide * .62).clamp(140.0, 330.0).toDouble();
    var fontSize = (shortSide * .088).clamp(22.0, 42.0).toDouble();
    var gap = (shortSide * .045).clamp(10.0, 36.0).toDouble();
    if (size.width > size.height * 1.2) {
      gap *= .80;
    }
    var textSize = _measureWordmark(fontSize);
    // Scale down as a unit in narrow windows and low-height landscape mode.
    // Reserve a little extra width for font metrics and animated wings.
    final availableWidth = size.width * .88;
    final availableHeight = size.height * .82;
    final naturalHeight = extent * (_inkAbove + _inkBelow) + gap + textSize.height;
    final scale = math.min(1.0, math.min(
      availableWidth / math.max(extent, textSize.width),
      availableHeight / naturalHeight));
    if (scale < 1.0) {
      extent *= scale;
      fontSize *= scale;
      gap *= scale;
      textSize = _measureWordmark(fontSize);
    }
    final groupHeight = extent * (_inkAbove + _inkBelow) + gap + textSize.height;
    final groupTop = (size.height - groupHeight) / 2;
    final landingY = groupTop + extent * _inkAbove;
    return _StartupBrandLayout(extent: extent, fontSize: fontSize,
      landing: Offset(size.width * .50, landingY),
      textTop: landingY + extent * _inkBelow + gap);
  }
}

class _StartupTrailPainter extends CustomPainter {
  _StartupTrailPainter(this.viewport, this.extent, this.seconds, this.landing);
  final Size viewport;
  final double extent;
  final double seconds;
  final Offset landing;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    // Particles are generated from earlier positions along the same curve;
    // no separate star image and no randomness on each frame.
    for (var i = 0; i < 24; i++) {
      final born = i*.085;
      final age = seconds-born;
      if (age < 0 || age > .85) continue;
      final p = Curves.easeOutCubic.transform((born/2.35).clamp(0.0,1.0).toDouble());
      final base = _BrandStartupOverlayState._flightPoint(viewport, extent, p, landing);
      final point = base + Offset(-extent*.14 + math.sin(i*2.4)*10*age,
        math.cos(i*1.8)*11*age + 14*age);
      final alpha = (1-age/.85)*.72;
      paint.color = (i%3==0 ? const Color(0xFFFFFFFF) : const Color(0xFFB397D1))
          .withValues(alpha: alpha);
      final r = (i%4==0 ? 2.6 : 1.4)*(1-age*.55);
      if (i%4==0) {
        final star = Path()..moveTo(point.dx, point.dy-r*2)
          ..quadraticBezierTo(point.dx+r*.3,point.dy-r*.3,point.dx+r*1.4,point.dy)
          ..quadraticBezierTo(point.dx+r*.3,point.dy+r*.3,point.dx,point.dy+r*2)
          ..quadraticBezierTo(point.dx-r*.3,point.dy+r*.3,point.dx-r*1.4,point.dy)
          ..quadraticBezierTo(point.dx-r*.3,point.dy-r*.3,point.dx,point.dy-r*2)..close();
        canvas.drawPath(star, paint);
      } else {
        canvas.drawCircle(point, r, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _StartupTrailPainter oldDelegate) =>
      oldDelegate.seconds != seconds || oldDelegate.viewport != viewport ||
      oldDelegate.extent != extent || oldDelegate.landing != landing;
}
