final class HomeContent {
  const HomeContent({
    required this.greeting,

    required this.unit,
    required this.unitName,

    required this.unitTotal,

    required this.hearts,

    required this.gems,
    required this.todayXp,

    required this.path,
  });

  final String greeting;

  final int unit;
  final String unitName;

  final int unitTotal;

  final int hearts;

  final int gems;
  final int todayXp;

  final List<LearningPathEntry> path;
}

final class LearningPathEntry {
  const LearningPathEntry({
    required this.title,
    required this.status,
    this.destination,
  });

  final String title;
  final LessonStatus status;
  final LearningPathDestination? destination;
}

enum LessonStatus { completed, current, available, locked }

enum LearningPathDestination {
  alphabet,
  vocabulary,
  grammar,
  practice,
  story,
  review,
}
