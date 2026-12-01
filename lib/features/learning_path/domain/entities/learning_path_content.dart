final class LearningPathContent {
  const LearningPathContent({required this.units});

  final List<LearningUnit> units;
}

final class LearningUnit {
  const LearningUnit({
    required this.number,
    required this.title,
    required this.lessons,
    this.active = false,
  });

  final int number;
  final String title;
  final int lessons;
  final bool active;
}
