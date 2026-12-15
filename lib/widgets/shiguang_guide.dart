import 'dart:async';
import 'dart:math' as math;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderBox;
import '../services/guide_progress.dart';
import '../l10n/generated/app_localizations.dart';

AppLocalizations _l(BuildContext c) => AppLocalizations.of(c)!;
String guideTitle(BuildContext c) => _l(c).shiguang_guide_title;

enum GuideTopic { home, chat, chatSettings, world, agreement, affection, moments, event, shop, character, worldCreate, profile }

/// Manual guides are one-shot, scoped to the current account and never modify gameplay.
class GuideJourney {
  static final changes = ValueNotifier<int>(0);
  static Future<bool> Function(BuildContext, GuideTopic)? navigate;
  static GuideTopic? _topic;
  static String? _uid;
  static DateTime? _expires;
  static final Set<String> _hints = {};
  static int _serial = 0;
  static Timer? _expiryTimer;
  static StreamSubscription<User?>? _auth;
  static int tabIndex(GuideTopic topic) => switch (topic) {
    GuideTopic.chat || GuideTopic.chatSettings || GuideTopic.affection || GuideTopic.agreement => 2,
    GuideTopic.moments => 3,
    GuideTopic.profile || GuideTopic.character || GuideTopic.worldCreate => 4,
    _ => 0,
  };
  static GuideTopic? get pending {
    if (_topic == null || _uid != FirebaseAuth.instance.currentUser?.uid ||
        _expires == null || !DateTime.now().isBefore(_expires!)) return null;
    return _topic;
  }
  static int get serial => _serial;
  static void begin(GuideTopic topic, String uid) {
    _topic = topic; _uid = uid; _expires = DateTime.now().add(const Duration(minutes: 5));
    _hints.clear(); _serial++;
    final serial = _serial;
    _expiryTimer?.cancel();
    _auth?.cancel();
    _expiryTimer = Timer(const Duration(minutes: 5), () => clear(serial));
    _auth = FirebaseAuth.instance.authStateChanges().listen((user) {
      if (user?.uid != uid) clear(serial);
    });
    changes.value++;
  }
  static void clear(int serial) {
    if (serial != _serial || _topic == null) return;
    _expiryTimer?.cancel(); _expiryTimer = null;
    _auth?.cancel(); _auth = null;
    _topic = null; _uid = null; _expires = null; _hints.clear(); changes.value++;
  }
  static bool hinted(String stage) => _hints.contains(stage);
  static void markHint(String stage) => _hints.add(stage);
  static Future<void> open(BuildContext context, GuideTopic topic) async {
    final handler = navigate;
    if (handler != null && await handler(context, topic)) return;
    // No live main navigator (e.g. a standalone route): retain manual replay.
    if (context.mounted) await ShiguangGuide.show(context, topic);
  }
}

/// IndexedStack pages can remain mounted while invisible; do not show their guides.
class GuideVisibility extends InheritedWidget {
  const GuideVisibility({super.key, required this.active, required super.child});
  final bool active;
  static bool isActive(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<GuideVisibility>()?.active ?? true;
  @override bool updateShouldNotify(GuideVisibility oldWidget) => active != oldWidget.active;
}

enum GuideHint { chat, world, event, shop }
GuideStep _hintStep(AppLocalizations l, GuideTopic topic, GuideHint hint) {
  final body = switch (hint) {
    GuideHint.chat => l.shiguang_guide_choose_chat,
    GuideHint.world => l.shiguang_guide_choose_world,
    GuideHint.event => l.shiguang_guide_choose_event,
    GuideHint.shop => l.shiguang_guide_step_20_body,
  };
  return GuideStep(localizedTopicTitle(l, topic), body);
}

class GuideStep {
  final String title, body;
  const GuideStep(this.title, this.body);
}

const guideContent = <GuideTopic, List<int>>{
  GuideTopic.home: [1, 2],
  GuideTopic.chat: [3, 4, 5, 6],
  GuideTopic.chatSettings: [7, 8],
  GuideTopic.world: [9, 10, 11, 12],
  GuideTopic.agreement: [13, 14],
  GuideTopic.affection: [15],
  GuideTopic.moments: [16, 17],
  GuideTopic.event: [18, 19, 20],
  GuideTopic.shop: [21],
  GuideTopic.character: [22, 23, 24],
  GuideTopic.worldCreate: [25, 26, 27],
  GuideTopic.profile: [28, 29],
};

List<GuideStep> localizedGuideSteps(AppLocalizations l10n, GuideTopic topic) {
  final all = <GuideStep>[
    GuideStep(l10n.shiguang_guide_step_1_title, l10n.shiguang_guide_step_1_body),
    GuideStep(l10n.shiguang_guide_step_2_title, l10n.shiguang_guide_step_2_body),
    GuideStep(l10n.shiguang_guide_step_3_title, l10n.shiguang_guide_step_3_body),
    GuideStep(l10n.shiguang_guide_step_4_title, l10n.shiguang_guide_step_4_body),
    GuideStep(l10n.shiguang_guide_step_5_title, l10n.shiguang_guide_step_5_body),
    GuideStep(l10n.shiguang_guide_step_6_title, l10n.shiguang_guide_step_6_body),
    GuideStep(l10n.shiguang_guide_step_7_title, l10n.shiguang_guide_step_7_body),
    GuideStep(l10n.shiguang_guide_step_8_title, l10n.shiguang_guide_step_8_body),
    GuideStep(l10n.shiguang_guide_step_9_title, l10n.shiguang_guide_step_9_body),
    GuideStep(l10n.shiguang_guide_step_10_title, l10n.shiguang_guide_step_10_body),
    GuideStep(l10n.shiguang_guide_step_11_title, l10n.shiguang_guide_step_11_body),
    GuideStep(l10n.shiguang_guide_step_12_title, l10n.shiguang_guide_step_12_body),
    GuideStep(l10n.shiguang_guide_step_13_title, l10n.shiguang_guide_step_13_body),
    GuideStep(l10n.shiguang_guide_step_14_title, l10n.shiguang_guide_step_14_body),
    GuideStep(l10n.shiguang_guide_step_15_title, l10n.shiguang_guide_step_15_body),
    GuideStep(l10n.shiguang_guide_step_16_title, l10n.shiguang_guide_step_16_body),
    GuideStep(l10n.shiguang_guide_step_17_title, l10n.shiguang_guide_step_17_body),
    GuideStep(l10n.shiguang_guide_step_18_title, l10n.shiguang_guide_step_18_body),
    GuideStep(l10n.shiguang_guide_step_19_title, l10n.shiguang_guide_step_19_body),
    GuideStep(l10n.shiguang_guide_step_20_title, l10n.shiguang_guide_step_20_body),
    GuideStep(l10n.shiguang_guide_step_21_title, l10n.shiguang_guide_step_21_body),
    GuideStep(l10n.shiguang_guide_step_22_title, l10n.shiguang_guide_step_22_body),
    GuideStep(l10n.shiguang_guide_step_23_title, l10n.shiguang_guide_step_23_body),
    GuideStep(l10n.shiguang_guide_step_24_title, l10n.shiguang_guide_step_24_body),
    GuideStep(l10n.shiguang_guide_step_25_title, l10n.shiguang_guide_step_25_body),
    GuideStep(l10n.shiguang_guide_step_26_title, l10n.shiguang_guide_step_26_body),
    GuideStep(l10n.shiguang_guide_step_27_title, l10n.shiguang_guide_step_27_body),
    GuideStep(l10n.shiguang_guide_step_28_title, l10n.shiguang_guide_step_28_body),
    GuideStep(l10n.shiguang_guide_step_29_title, l10n.shiguang_guide_step_29_body),
  ];
  return [for (final index in guideContent[topic]!) all[index - 1]];
}

String localizedTopicTitle(AppLocalizations l10n, GuideTopic topic) {
  switch (topic) {
    case GuideTopic.home: return l10n.shiguang_guide_topic_home;
    case GuideTopic.chat: return l10n.shiguang_guide_topic_chat;
    case GuideTopic.chatSettings: return l10n.shiguang_guide_topic_chatSettings;
    case GuideTopic.world: return l10n.shiguang_guide_topic_world;
    case GuideTopic.agreement: return l10n.shiguang_guide_topic_agreement;
    case GuideTopic.affection: return l10n.shiguang_guide_topic_affection;
    case GuideTopic.moments: return l10n.shiguang_guide_topic_moments;
    case GuideTopic.event: return l10n.shiguang_guide_topic_event;
    case GuideTopic.shop: return l10n.shiguang_guide_topic_shop;
    case GuideTopic.character: return l10n.shiguang_guide_topic_character;
    case GuideTopic.worldCreate: return l10n.shiguang_guide_topic_worldCreate;
    case GuideTopic.profile: return l10n.shiguang_guide_topic_profile;
  }
}
String topicTitle(BuildContext c, GuideTopic topic) => localizedTopicTitle(_l(c), topic);

/// At most one new guide route at a time. Legacy tips are not reset.
class ShiguangGuide {
  static bool _open = false;
  static final Set<String> _shownThisSession = {};
  static Future<bool> show(BuildContext context, GuideTopic topic, {GlobalKey? anchor, Map<int, GlobalKey> stepAnchors = const {}, bool automatic = false, bool Function()? eligible, String? roomId, GuideHint? hint}) async {
    if (_open || !context.mounted || !GuideVisibility.isActive(context)) return false;
    if (automatic && GuideJourney.pending != null) return false;
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || ModalRoute.of(context)?.isCurrent != true) return false;
    final id = '$uid:${topic.name}';
    final journeySerial = GuideJourney.serial;
    if (automatic && _shownThisSession.contains(id)) return true;
    var acquired = false;
    try {
      if (automatic && !await GuideProgress.shouldAuto(uid, topic.name, roomId: roomId)) return true;
      if (_open || (automatic && GuideJourney.pending != null) || (eligible != null && !eligible()) || !context.mounted || FirebaseAuth.instance.currentUser?.uid != uid ||
          ModalRoute.of(context)?.isCurrent != true || !GuideVisibility.isActive(context) || !TickerMode.of(context) ||
          (automatic && MediaQuery.viewInsetsOf(context).bottom > 0)) return false;
      if (automatic && _shownThisSession.contains(id)) return true;
      _open = true; acquired = true;
      if (!automatic) FocusManager.instance.primaryFocus?.unfocus();
      if (automatic) _shownThisSession.add(id);
      final done = await showDialog<bool>(context: context, useSafeArea: false,
        barrierDismissible: false, barrierColor: Colors.transparent,
        builder: (_) => _GuideDialog(topic: topic, anchor: anchor, stepAnchors: stepAnchors, uid: uid, hint: hint));
      if (hint != null) {
        if (done != true) GuideJourney.clear(journeySerial);
        return true;
      }
      if (done == true) {
        _shownThisSession.add(id);
        // Do not keep the guide lock while waiting for a network write.
        unawaited(GuideProgress.mark(uid, topic.name).catchError((Object e) { debugPrint('Guide completion: $e'); }));
      }
      return true;
    } catch (e) { debugPrint('Guide display: $e'); return false; }
    finally { if (acquired) _open = false; }
  }
}

/// Auto guide anchored to a real control; no hit-test or layout changes to child.
class GuideAnchor extends StatefulWidget {
  const GuideAnchor({super.key, required this.topic, required this.child, this.enabled = true,
    this.automatic = true, this.stepAnchors = const {}, this.roomId,
    this.allowManual = true, this.manualTopics = const {}, this.hint, this.hintTopics = const {}});
  final GuideTopic topic;
  final Widget child;
  final bool enabled, automatic, allowManual;
  final String? roomId;
  final Map<int, GlobalKey> stepAnchors;
  final Set<GuideTopic> manualTopics, hintTopics;
  final GuideHint? hint;
  @override State<GuideAnchor> createState() => _GuideAnchorState();
}
class _GuideAnchorState extends State<GuideAnchor> {
  final GlobalKey _anchor = GlobalKey();
  Timer? _timer;
  int _attempts = 0, _generation = 0;
  bool _settled = false, _visible = true;
  String? _uid;
  StreamSubscription<User?>? _auth;
  @override void initState() {
    super.initState();
    _uid = FirebaseAuth.instance.currentUser?.uid;
    _auth = FirebaseAuth.instance.authStateChanges().listen((user) {
      if (!mounted || user?.uid == _uid) return;
      _uid = user?.uid; _reset();
    });
    GuideJourney.changes.addListener(_reset);
    _schedule();
  }
  @override void didChangeDependencies() {
    super.didChangeDependencies();
    final visible = GuideVisibility.isActive(context);
    if (visible != _visible) { _visible = visible; _reset(); }
  }
  void _reset() {
    _generation++; _timer?.cancel(); _attempts = 0; _settled = false; _schedule();
  }
  @override void didUpdateWidget(covariant GuideAnchor oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.topic != widget.topic || oldWidget.enabled != widget.enabled ||
        oldWidget.automatic != widget.automatic || oldWidget.roomId != widget.roomId) _reset();
  }
  bool _matches(GuideTopic topic) => widget.allowManual && (widget.topic == topic || widget.manualTopics.contains(topic));
  bool _isHint(GuideTopic topic) => widget.hint != null && widget.hintTopics.contains(topic);
  void _schedule() {
    if (_uid == null || !widget.enabled || !_visible || _settled) return;
    final pending = GuideJourney.pending;
    final isHint = pending != null && _isHint(pending);
    final manual = pending != null && (_matches(pending) || isHint);
    if (!manual && (!widget.automatic || pending != null)) return;
    if (_attempts >= (manual ? 12 : 4)) return;
    if (manual && isHint && GuideJourney.hinted(widget.hint!.name)) return;
    _timer?.cancel();
    final gen = _generation;
    final serial = GuideJourney.serial;
    _timer = Timer(Duration(milliseconds: manual && !isHint ? 700 : 1600), () async {
      if (!mounted || gen != _generation || !widget.enabled || !_visible) return;
      _attempts++;
      final box = _anchor.currentContext?.findRenderObject();
      if (box is RenderBox && box.attached && box.hasSize && !box.size.isEmpty && TickerMode.of(context)) {
        if (manual && pending != null && GuideJourney.serial == serial && GuideJourney.pending == pending) {
          final hint = isHint ? widget.hint : null;
          // Do not open the selection hint twice if another anchor already did.
          if (hint != null && GuideJourney.hinted(hint.name)) return;
          final shown = await ShiguangGuide.show(context, pending, anchor: _anchor,
            stepAnchors: pending == widget.topic ? widget.stepAnchors : const {}, hint: hint,
            eligible: () => mounted && gen == _generation && _visible && GuideJourney.pending == pending && GuideJourney.serial == serial);
          if (!mounted || gen != _generation || GuideJourney.serial != serial) return;
          if (shown) {
            if (hint == null) { GuideJourney.clear(serial); return; }
            GuideJourney.markHint(hint.name); _settled = true;
          }
        } else if (!manual && GuideJourney.pending == null && widget.automatic) {
          final topic = widget.topic, roomId = widget.roomId;
          final settled = await ShiguangGuide.show(context, topic, anchor: _anchor, stepAnchors: widget.stepAnchors,
            automatic: true, roomId: roomId,
            eligible: () => mounted && gen == _generation && widget.enabled && _visible && widget.automatic && widget.topic == topic && widget.roomId == roomId);
          if (!mounted || gen != _generation) return;
          _settled = settled;
        }
      }
      if (mounted && gen == _generation && !_settled) _schedule();
    });
  }
  @override void dispose() { GuideJourney.changes.removeListener(_reset); _generation++; _auth?.cancel(); _timer?.cancel(); super.dispose(); }
  @override Widget build(BuildContext context) => KeyedSubtree(key: _anchor, child: widget.child);
}

/// Reuse the approved Xiao Lian portrait; the asset is bundled locally.
class GuideMascotAvatar extends StatelessWidget {
  const GuideMascotAvatar({super.key, this.size = 48});
  static const asset = 'assets/images/guide/xiaolian_guide_avatar.webp';
  final double size;
  @override Widget build(BuildContext context) => SizedBox(
    width: size, height: size,
    child: Image.asset(asset, fit: BoxFit.contain,
      excludeFromSemantics: true,
      errorBuilder: (_, __, ___) => const SizedBox.shrink()),
  );
}

class GuideLibraryPage extends StatelessWidget {
  const GuideLibraryPage({super.key});
  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(guideTitle(context))),
    body: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 680),
      child: ListView(padding: const EdgeInsets.all(16), children: [
        const Center(child: GuideMascotAvatar(size: 80)),
        const SizedBox(height: 12),
        Text(_l(context).shiguang_guide_library_intro, textAlign: TextAlign.center),
        const SizedBox(height: 20),
        for (final topic in GuideTopic.values) ...[
          ListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            title: Text(topicTitle(context, topic)),
            subtitle: Text(_l(context).shiguang_guide_step_count(guideContent[topic]!.length)),
            onTap: () => GuideJourney.open(context, topic)),
          if (topic != GuideTopic.values.last) const Divider(height: 1),
        ],
      ]),
    )));
}

class _GuideDialog extends StatefulWidget {
  const _GuideDialog({required this.topic, required this.anchor, required this.stepAnchors, required this.uid, this.hint});
  final GuideTopic topic;
  final GlobalKey? anchor;
  final Map<int, GlobalKey> stepAnchors;
  final String uid;
  final GuideHint? hint;
  @override State<_GuideDialog> createState() => _GuideDialogState();
}
class _GuideDialogState extends State<_GuideDialog> with WidgetsBindingObserver {
  int _index = 0;
  StreamSubscription<User?>? _auth;
  @override void initState() {
    super.initState(); WidgetsBinding.instance.addObserver(this);
    _auth = FirebaseAuth.instance.authStateChanges().listen((user) {
      if (user?.uid != widget.uid && mounted && ModalRoute.of(context)?.isCurrent == true) Navigator.of(context).pop(false);
    });
  }
  @override void didChangeMetrics() {
    WidgetsBinding.instance.addPostFrameCallback((_) { if (mounted) setState(() {}); });
  }
  @override void dispose() { _auth?.cancel(); WidgetsBinding.instance.removeObserver(this); super.dispose(); }
  Rect? _target(Rect safe) {
    final key = _index == 0 ? widget.anchor : widget.stepAnchors[_index];
    final box = key?.currentContext?.findRenderObject();
    final overlay = Navigator.of(context, rootNavigator: true).overlay?.context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize || overlay is! RenderBox || !overlay.attached) return null;
    final point = box.localToGlobal(Offset.zero, ancestor: overlay);
    final r = (point & box.size).inflate(4);
    if (!r.overlaps(safe) || r.width > safe.width * .9 || r.height > safe.height * .6) return null;
    return r.intersect(safe);
  }
  @override Widget build(BuildContext context) {
    final steps = widget.hint == null ? localizedGuideSteps(_l(context), widget.topic) : [_hintStep(_l(context), widget.topic, widget.hint!)];
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final padding = MediaQuery.paddingOf(context);
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    return Material(type: MaterialType.transparency, child: LayoutBuilder(builder: (context, constraints) {
      final w = constraints.maxWidth, h = constraints.maxHeight;
      final safe = Rect.fromLTRB(padding.left + 10, padding.top + 10,
          math.max(padding.left + 11, w - padding.right - 10), math.max(padding.top + 11, h - math.max(padding.bottom, keyboard) - 10));
      final placement = GuidePlacement.calculate(safe, _target(safe));
      final target = placement.target;
      final below = placement.below;
      final rect = placement.card;
      return Stack(children: [
        Positioned.fill(child: CustomPaint(painter: _GuideShade(target, primary))),
        Positioned.fromRect(rect: rect,
          child: Align(alignment: target == null ? Alignment.center : below ? Alignment.topCenter : Alignment.bottomCenter,
            child: Material(color: theme.colorScheme.surface, elevation: 12, borderRadius: BorderRadius.circular(20), clipBehavior: Clip.antiAlias,
              child: SingleChildScrollView(padding: const EdgeInsets.all(18), child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [const GuideMascotAvatar(size: 44), const SizedBox(width: 10), Expanded(child: Text(guideTitle(context), style: theme.textTheme.labelLarge?.copyWith(color: primary))), Text('${_index + 1}/${steps.length}')]),
                const SizedBox(height: 14), Text(steps[_index].title, style: theme.textTheme.titleLarge),
                const SizedBox(height: 8), Text(steps[_index].body, style: theme.textTheme.bodyLarge?.copyWith(height: 1.45)),
                const SizedBox(height: 18), Wrap(alignment: WrapAlignment.end, spacing: 8, runSpacing: 6, children: [
                  TextButton(onPressed: () => Navigator.of(context).pop(widget.hint == null), child: Text(_l(context).shiguang_guide_skip)),
                  if (_index > 0) OutlinedButton(onPressed: () => setState(() => _index--), child: Text(_l(context).shiguang_guide_back)),
                  FilledButton(onPressed: () { if (_index == steps.length - 1) { Navigator.of(context).pop(true); } else { setState(() => _index++); } }, child: Text(_index == steps.length - 1 && widget.hint == null ? _l(context).shiguang_guide_done : _l(context).shiguang_guide_next)),
                ]),
              ]))))),
      ]);
    }));
  }
}
/// Geometry isolated for regression tests. Card uses a bounded scrolling viewport.
class GuidePlacement {
  final Rect card;
  final Rect? target;
  final bool below;
  const GuidePlacement(this.card, this.target, this.below);
  static GuidePlacement calculate(Rect safe, Rect? target) {
    final width = math.min(420.0, safe.width);
    if (target != null && (!safe.overlaps(target) || target.isEmpty)) target = null;
    if (target != null) target = target.intersect(safe);
    if (target != null && math.max(safe.bottom - target.bottom, target.top - safe.top) < 270) target = null;
    final below = target != null && safe.bottom - target.bottom >= target.top - safe.top;
    final height = target == null ? safe.height : (below ? safe.bottom - target.bottom - 12 : target.top - safe.top - 12);
    final left = target == null ? safe.left + (safe.width - width) / 2 : (target.center.dx - width / 2).clamp(safe.left, safe.right - width).toDouble();
    final top = target == null ? safe.top : (below ? target.bottom + 12 : safe.top);
    return GuidePlacement(Rect.fromLTWH(left, top, width, math.max(1.0, height)), target, below);
  }
}
class _GuideShade extends CustomPainter {
  final Rect? target; final Color accent;
  _GuideShade(this.target, this.accent);
  @override void paint(Canvas canvas, Size size) {
    final path = Path()..fillType = PathFillType.evenOdd..addRect(Offset.zero & size);
    if (target != null) path.addRRect(RRect.fromRectAndRadius(target!, const Radius.circular(10)));
    canvas.drawPath(path, Paint()..color = Colors.black.withValues(alpha: .55));
    if (target != null) canvas.drawRRect(RRect.fromRectAndRadius(target!, const Radius.circular(10)), Paint()..color = accent..style = PaintingStyle.stroke..strokeWidth = 2);
  }
  @override bool shouldRepaint(covariant _GuideShade old) => old.target != target || old.accent != accent;
}
