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
    this.regional,
  });

  final String greeting;

  final int unit;
  final String unitName;

  final int unitTotal;

  final int hearts;

  final int gems;
  final int todayXp;

  final List<LearningPathEntry> path;
  final RegionalHomeContent? regional;
}

final class LearningPathEntry {
  const LearningPathEntry({
    required this.title,
    required this.status,
    this.destination,
    this.romanization,
    this.description,
  });

  final String title;
  final LessonStatus status;
  final LearningPathDestination? destination;
  final String? romanization;
  final String? description;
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

final class RegionalHomeContent {
  const RegionalHomeContent({
    required this.level,
    required this.currentLesson,
    required this.reviewDue,
    required this.topics,
  });

  final String level;
  final int currentLesson;
  final int reviewDue;
  final List<String> topics;
}
