final class PinyinContent {
  const PinyinContent({
    required this.tones,
    required this.toneNote,
    required this.initials,
    required this.semivowels,
    required this.simpleFinals,
  });

  final List<PinyinTone> tones;
  final String toneNote;
  final List<String> initials;
  final String semivowels;
  final String simpleFinals;
}

final class PinyinTone {
  const PinyinTone({
    required this.label,
    required this.pinyin,
    required this.character,
    required this.meaning,
  });

  final String label;
  final String pinyin;
  final String character;
  final String meaning;
}
