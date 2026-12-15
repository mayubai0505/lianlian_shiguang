/// A rolling seven-day publication window, independent of labels and locale.
const encounterRecentWindow = Duration(days: 7);

DateTime? encounterPublicationDate(DateTime? publishedAt, DateTime? createdAt) =>
    publishedAt ?? createdAt;

bool isEncounterRecentPublication(DateTime? date, DateTime now) {
  if (date == null) return false;
  final age = now.difference(date);
  return !age.isNegative && age < encounterRecentWindow;
}
