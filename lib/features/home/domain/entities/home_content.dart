final class HomeContent {
  const HomeContent({
    required this.language,
    required this.greeting,
    required this.level,
    required this.unit,
    required this.unitName,
    required this.unitCompleted,
    required this.unitTotal,
    required this.streakDays,
    required this.hearts,
    required this.xp,
    required this.gems,
    required this.todayXp,
    required this.goalXp,
    required this.path,
  });

  final String language;
  final String greeting;
  final String level;
  final int unit;
  final String unitName;
  final int unitCompleted;
  final int unitTotal;
  final int streakDays;
  final int hearts;
  final int xp;
  final int gems;
  final int todayXp;
  final int goalXp;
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
