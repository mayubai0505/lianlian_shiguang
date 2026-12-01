import 'package:flutter/material.dart';

/// Overlay for reverse chat lists. Only the arrow rebuilds as scrolling changes.
/// The parent owns the controller and all existing automatic-scroll behavior.
class LatestMessageArrow extends StatefulWidget {
  const LatestMessageArrow({super.key, required this.controller,
    required this.child, this.enabled = true});

  final ScrollController controller;
  final Widget child;
  final bool enabled;

  @override
  State<LatestMessageArrow> createState() => _LatestMessageArrowState();
}

class _LatestMessageArrowState extends State<LatestMessageArrow> {
  bool _visible = false;
  bool _refreshQueued = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_scheduleRefresh);
    _scheduleRefresh();
  }

  @override
  void didUpdateWidget(covariant LatestMessageArrow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_scheduleRefresh);
      widget.controller.addListener(_scheduleRefresh);
      _visible = false;
    }
    _scheduleRefresh();
  }

  @override
  void dispose() {
    widget.controller.removeListener(_scheduleRefresh);
    super.dispose();
  }

  ScrollPosition? get _position {
    final controller = widget.controller;
    if (controller.positions.length != 1) return null;
    final position = controller.position;
    return position.hasContentDimensions ? position : null;
  }

  void _scheduleRefresh() {
    if (!mounted || _refreshQueued) return;
    _refreshQueued = true;
    // Metrics notifications may arrive during layout; never setState there.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _refreshQueued = false;
      if (!mounted) return;
      final position = _position;
      final distance = position == null ? 0.0 :
          position.pixels - position.minScrollExtent;
      // Small hysteresis avoids flicker at the threshold.
      final visible = widget.enabled && position != null &&
          distance > (_visible ? 120.0 : 180.0);
      if (visible != _visible) setState(() => _visible = visible);
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  Future<void> _goToLatest() async {
    final position = _position;
    if (!widget.enabled || position == null) return;
    await position.animateTo(position.minScrollExtent,
      duration: const Duration(milliseconds: 300), curve: Curves.easeOutCubic);
  }

  String _label(BuildContext context) {
    switch (Localizations.localeOf(context).languageCode) {
      case 'zh': return '回到最新訊息';
      case 'ja': return '最新のメッセージへ';
      case 'ko': return '최신 메시지로 이동';
      default: return 'Go to latest message';
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Stack(fit: StackFit.expand, children: [
      NotificationListener<ScrollMetricsNotification>(
        onNotification: (notification) {
          if (notification.depth == 0) _scheduleRefresh();
          return false;
        },
        child: widget.child,
      ),
      if (widget.enabled && _visible)
        Positioned(right: 12, bottom: 12,
          child: Material(
            color: colors.surface,
            elevation: 3,
            shape: CircleBorder(side: BorderSide(color: colors.outlineVariant)),
            clipBehavior: Clip.antiAlias,
            child: IconButton(
              tooltip: _label(context),
              color: colors.primary,
              icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 26),
              onPressed: _goToLatest,
            ),
          ),
        ),
    ]);
  }
}
