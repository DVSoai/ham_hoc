import 'package:unorm_dart/unorm_dart.dart' as unicode;

enum AnswerVerdict { correct, nearCorrect, wrong }

String normalizeAnswer(String value, String language) {
  final normalized = unicode
      .nfc(value)
      .trim()
      .toLowerCase()
      .replaceFirst(RegExp(r'[.?!。？！]+$'), '')
      .trim();
  return language == 'ko'
      ? normalized
      : normalized.replaceAll(RegExp(r'\s+'), ' ');
}

AnswerVerdict gradeTextAnswer(
  String input,
  List<String> accepted, {
  required String language,
  Iterable<String> otherWords = const [],
}) {
  final answer = normalizeAnswer(input, language);
  final expected = accepted.map((value) => normalizeAnswer(value, language));
  if (answer.isEmpty) return AnswerVerdict.wrong;
  if (expected.contains(answer)) return AnswerVerdict.correct;
  if (language != 'en' ||
      otherWords.any((word) => normalizeAnswer(word, language) == answer)) {
    return AnswerVerdict.wrong;
  }
  return expected.any(
        (value) => value.runes.length >= 5 && _oneEdit(value, answer),
      )
      ? AnswerVerdict.nearCorrect
      : AnswerVerdict.wrong;
}

bool _oneEdit(String expected, String actual) {
  var a = expected.runes.toList();
  var b = actual.runes.toList();
  if (a.length > b.length) (a, b) = (b, a);
  if (b.length - a.length > 1) return false;
  var index = 0;
  while (index < a.length && a[index] == b[index]) {
    index++;
  }
  if (a.length == b.length) {
    return index < a.length &&
        Iterable<int>.generate(
          a.length - index - 1,
          (offset) => index + offset + 1,
        ).every((position) => a[position] == b[position]);
  }
  return Iterable<int>.generate(
    a.length - index,
    (offset) => index + offset,
  ).every((position) => a[position] == b[position + 1]);
}
