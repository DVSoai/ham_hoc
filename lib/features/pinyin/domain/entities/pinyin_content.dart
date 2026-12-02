final class PinyinContent {
  const PinyinContent({
    required this.tones,
    required this.toneNote,
    required this.initialGroups,
    required this.semivowels,
    required this.finalGroups,
  });

  final List<PinyinTone> tones;
  final String toneNote;
  final List<PinyinGroup> initialGroups;
  final List<PinyinSound> semivowels;
  final List<PinyinGroup> finalGroups;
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

final class PinyinGroup {
  const PinyinGroup({required this.label, required this.entries});
  final String label;
  final List<PinyinSound> entries;
}

final class PinyinSound {
  const PinyinSound({required this.symbol, required this.sample});

  final String symbol;
  final String sample;
}
