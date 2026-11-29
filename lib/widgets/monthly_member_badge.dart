import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

final monthlyV2Start = DateTime.utc(2026, 11, 30, 16);
bool monthlyV2Active({bool preview = false}) => preview || !DateTime.now().toUtc().isBefore(monthlyV2Start);

DateTime? monthlyExpiry(dynamic value) => value is Timestamp ? value.toDate() :
    (value is DateTime ? value : DateTime.tryParse(value?.toString() ?? ''));

class MonthlyMemberBadge extends StatefulWidget {
  final DateTime? expiry;
  final double size;
  final bool preview;
  const MonthlyMemberBadge({super.key, required this.expiry, this.size = 25, this.preview = false});
  @override
  State<MonthlyMemberBadge> createState() => _MonthlyMemberBadgeState();
}
class _MonthlyMemberBadgeState extends State<MonthlyMemberBadge> with WidgetsBindingObserver {
  Timer? _timer;
  @override
  void initState() { super.initState(); WidgetsBinding.instance.addObserver(this); _schedule(); }
  @override
  void didUpdateWidget(covariant MonthlyMemberBadge oldWidget) {
    super.didUpdateWidget(oldWidget); if (oldWidget.expiry != widget.expiry || oldWidget.preview != widget.preview) _schedule();
  }
  void _schedule() {
    _timer?.cancel();
    final now = DateTime.now();
    final expiry = widget.expiry;
    final next = !monthlyV2Active(preview: widget.preview) && expiry != null && expiry.isAfter(monthlyV2Start) ? monthlyV2Start : expiry;
    final left = next?.difference(now);
    if (left != null && left > Duration.zero) {
      final delay = left > const Duration(hours: 12) ? const Duration(hours: 12) : left;
      _timer = Timer(delay, () { if (!mounted) return; setState(() {}); _schedule(); });
    }
  }
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) { setState(() {}); _schedule(); }
  }
  @override
  void dispose() { _timer?.cancel(); WidgetsBinding.instance.removeObserver(this); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    if (!monthlyV2Active(preview: widget.preview) || widget.expiry?.isAfter(DateTime.now()) != true) return const SizedBox.shrink();
    return SizedBox.square(
      dimension: widget.size,
      child: Tooltip(
        message: AppLocalizations.of(context)!.monthly_v2_badge_title,
        child: Image.asset(
          'assets/images/monthly_gifts_v1/badge.png',
          width: widget.size,
          height: widget.size,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const SizedBox.shrink(),
        ),
      ),
    );
  }
}
