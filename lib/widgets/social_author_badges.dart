import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/social_identity_cache.dart';
import 'monthly_member_badge.dart';

/// Only mount for a verified player identity, never for an owned character.
class SocialAuthorBadges extends StatefulWidget {
  final String userId;
  final double size;
  const SocialAuthorBadges({super.key, required this.userId, this.size = 18});
  @override
  State<SocialAuthorBadges> createState() => _SocialAuthorBadgesState();
}
class _SocialAuthorBadgesState extends State<SocialAuthorBadges> {
  late Future<Map<String, dynamic>?> _profile;
  bool _preview = false;
  int _version = 0;
  @override
  void initState() { super.initState(); _load(); }
  @override
  void didUpdateWidget(covariant SocialAuthorBadges oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.userId != widget.userId) _load();
  }
  void _load() {
    final version = ++_version;
    final uid = widget.userId;
    _preview = false;
    _profile = SocialIdentityCache.user(uid).catchError((Object _) => null);
    if (FirebaseAuth.instance.currentUser?.uid == uid) {
      SocialIdentityCache.preview(uid).then((flags) {
        if (mounted && version == _version && flags.monthly) {
          setState(() => _preview = true);
        }
      });
    }
  }
  @override
  Widget build(BuildContext context) => FutureBuilder<Map<String, dynamic>?>(
    key: ValueKey(widget.userId), future: _profile,
    builder: (context, snapshot) {
      final data = snapshot.data;
      if (data == null) return const SizedBox.shrink();
      final verified = data['creatorStatus'] == 'approved' &&
          data['creatorVerified'] == true && data['creatorDashboardEnabled'] == true;
      return Row(mainAxisSize: MainAxisSize.min, children: [
        if (verified) Padding(padding: const EdgeInsets.only(left: 4), child: Image.asset(
          'assets/images/creator/creator_verified_badge.png', width: widget.size, height: widget.size,
          fit: BoxFit.contain, errorBuilder: (_, __, ___) => const SizedBox.shrink(),
        )),
        MonthlyMemberBadge(expiry: monthlyExpiry(data['monthlySubEndDate']),
          size: widget.size + 3, preview: _preview),
      ]);
    },
  );
}
