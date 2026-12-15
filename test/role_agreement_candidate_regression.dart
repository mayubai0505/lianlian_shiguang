import '../lib/services/role_agreement_candidate.dart';

void main() {
  final now = DateTime(2026, 12, 7, 16, 0, 20);
  int count = 0;
  void check(bool ok, String label) {
    if (!ok) throw StateError('FAIL: $label');
    count++;
    print('PASS $label');
  }
  final exact = <String, int>{
    '小寶你過２分鐘再提醒我喝水': 2,
    '小寶，2分鐘後提醒我喝水': 2,
    '２分鐘後提醒我喝水': 2,
    '過2分鐘再提醒我喝水': 2,
    '過兩分鐘提醒我喝水': 2,
    '再過五分鐘打給我': 5,
    '五分鐘之後打給我': 5,
    '五分钟后打给我': 5,
    '2分後叫我起床': 2,
    '等兩分鐘就提醒我喝水': 2,
    '再過 ５ 分鐘，打給我': 5,
    '過2分鐘後提醒我': 2,
    '两分钟后打电话给我': 2,
    '再过半小时提醒我': 30,
    '一個小時後來電': 60,
    '過2分鐘，再提醒我': 2,
    '改到5分鐘後提醒我': 5,
    '十六分鐘後提醒我': 16,
    '我五分鐘後打給你': 5,
  };
  for (final e in exact.entries) {
    final c = RoleAgreementCandidateDetector.extractForConfirmation(e.key, 'test', now);
    check(c != null && !c.requiresManualTime && c.scheduledAt == now.add(Duration(minutes: e.value)) && c.content == e.key, e.key);
  }
  for (final t in ['等一下提醒我喝水', '待會兒打給我', '稍後通知我', '2到5分鐘後提醒我', '2分鐘後提醒我或5分鐘後提醒我']) {
    final c = RoleAgreementCandidateDetector.extractForConfirmation(t, 'test', now);
    check(c != null && c.requiresManualTime && RoleAgreementCandidateDetector.extract(t, 'test', now) == null, 'manual $t');
  }
  for (final t in ['我想喝水', '如果五分鐘後提醒我', '不要提醒我', '不要過2分鐘提醒我', '2分鐘後不用提醒我', '不要2分鐘後提醒我', '兩分鐘前你提醒我喝水', '經過2分鐘提醒我', '超過2分鐘提醒我', '過1分鐘再提醒我', '半分鐘後打給我', '0分鐘後提醒我', '99999小時後提醒我', '我喝水用了5分鐘']) {
    check(RoleAgreementCandidateDetector.extractForConfirmation(t, 'test', now) == null, 'reject $t');
  }
  final clock = RoleAgreementCandidateDetector.extract('明天的下午２點提醒我', 'test', now);
  check(clock?.scheduledAt == DateTime(2026, 12, 8, 14), 'absolute date and time');
  final original = DateTime(2026, 12, 8, 15);
  check(RoleAgreementCandidateDetector.rescheduledTime('改成再過５分鐘', original, now) == now.add(const Duration(minutes: 5)), 'relative reschedule');
  check(RoleAgreementCandidateDetector.rescheduledTime('改一點四十', original, now) == DateTime(2026, 12, 8, 13, 40), 'inherit original period');
  check(RoleAgreementCandidateDetector.isApproval('ＯＫ！'), 'fullwidth approval');
  check(RoleAgreementCandidateDetector.isRejection('拒绝！'), 'simplified rejection');
  check(RoleAgreementCandidateDetector.extractForConfirmation('小寶你過２分鐘再提醒我喝水', 'source-id', now)?.id == 'source-id', 'source request id');
  print('$count regression cases passed.');
}
