import 'package:flutter_test/flutter_test.dart';
import 'package:lianlian_shiguang/services/encounter_recent_characters.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';

void main() {
  final now = DateTime.utc(2026, 12, 15, 4);
  test('seven days is exclusive, publication instant is inclusive', () {
    expect(isEncounterRecentPublication(now, now), isTrue);
    expect(isEncounterRecentPublication(now.subtract(const Duration(days: 7) - const Duration(milliseconds: 1)), now), isTrue);
    expect(isEncounterRecentPublication(now.subtract(const Duration(days: 7)), now), isFalse);
    expect(isEncounterRecentPublication(now.subtract(const Duration(days: 8)), now), isFalse);
  });
  test('unknown and future dates are not new', () {
    expect(isEncounterRecentPublication(null, now), isFalse);
    expect(isEncounterRecentPublication(now.add(const Duration(seconds: 1)), now), isFalse);
  });
  test('prefer first publication, fallback to actual stored creation', () {
    final old = now.subtract(const Duration(days: 60));
    expect(encounterPublicationDate(now, old), now);
    expect(encounterPublicationDate(null, old), old);
    expect(encounterPublicationDate(null, null), isNull);
    expect(isEncounterRecentPublication(encounterPublicationDate(now, old), now), isTrue);
  });
  test('absolute duration unaffected by timezone', () {
    expect(isEncounterRecentPublication(now.toLocal(), now), isTrue);
  });
  for (final locale in AppLocalizations.supportedLocales) {
    test('translated new category $locale', () {
      expect(lookupAppLocalizations(locale).encounter_category_new_characters, isNotEmpty);
    });
  }
}
