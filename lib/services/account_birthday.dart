import 'package:cloud_firestore/cloud_firestore.dart';

/// Civil birthday fields are dates, not instants. The account editor's
/// birthday field is authoritative; older Timestamp and ISO fields are fallbacks.
class AccountBirthday {
  static String? civilDay(dynamic raw) {
    if (raw is! String) return null;
    final match = RegExp(r'^(\d{4})-(\d{2})-(\d{2})(?:T\d{2}:\d{2}(?::\d{2}(?:\.\d{1,9})?)?(?:Z|[+-]\d{2}:?\d{2})?)?$').firstMatch(raw.trim());
    if (match == null) return null;
    final year = int.parse(match.group(1)!);
    final month = int.parse(match.group(2)!);
    final day = int.parse(match.group(3)!);
    if (year < 1000 || month < 1 || month > 12 || day < 1 || day > 31) return null;
    final check = DateTime.utc(year, month, day);
    if (check.year != year || check.month != month || check.day != day) return null;
    return '${match.group(1)}-${match.group(2)}-${match.group(3)}';
  }

  static String dayOf(DateTime value) =>
      '${value.year.toString().padLeft(4, '0')}-${value.month.toString().padLeft(2, '0')}-${value.day.toString().padLeft(2, '0')}';
  static String taipeiToday([DateTime? now]) => dayOf((now ?? DateTime.now()).toUtc().add(const Duration(hours: 8)));

  static String? fromAccount(Map<String, dynamic> data) {
    final raw = data['userBirthday'];
    final value = civilDay(data['birthday']) ??
        (raw is Timestamp ? dayOf(raw.toDate().toUtc().add(const Duration(hours: 8))) : null) ??
        civilDay(data['birthDate']);
    return value != null && value.compareTo(taipeiToday()) <= 0 ? value : null;
  }

  static bool isToday(String? value) => value != null &&
      value.substring(5) == taipeiToday().substring(5);

  static Map<String, dynamic> writeFields(DateTime value) {
    final day = dayOf(value);
    return <String, dynamic>{
      'birthday': day,
      'birthDate': value.toIso8601String(),
      'userBirthday': Timestamp.fromDate(DateTime.utc(value.year, value.month, value.day)),
      'birthdaySetTimestamp': FieldValue.serverTimestamp(),
    };
  }
}
