final class PinyinContent {
  const PinyinContent({
    required this.tones,
    required this.toneNote,
    required this.initialGroups,
    required this.semivowels,
    required this.simpleFinals,
  });

  final List<PinyinTone> tones;
  final String toneNote;
  final List<PinyinInitialGroup> initialGroups;
  final List<PinyinInitial> semivowels;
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

final class PinyinInitialGroup {
  const PinyinInitialGroup({required this.label, required this.entries});
  final String label;
  final List<PinyinInitial> entries;
}

final class PinyinInitial {
  const PinyinInitial({required this.symbol, required this.sample});

  final String symbol;
  final String sample;
}
