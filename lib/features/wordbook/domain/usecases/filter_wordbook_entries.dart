import '../entities/wordbook_entry.dart';

List<WordbookEntry> filterWordbookEntries(
  List<WordbookEntry> entries, {
  required String query,
  int? unit,
}) {
  final search = query.trim().toLowerCase();
  return entries.where((entry) {
    if (unit != null && entry.unit != unit) return false;
    return [
      entry.word,
      entry.romanization,
      entry.meaning,
    ].any((value) => value.toLowerCase().contains(search));
  }).toList();
}
