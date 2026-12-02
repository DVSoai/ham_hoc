final class HomeContent {
  const HomeContent({
    required this.greeting,
    required this.level,
    required this.unit,
    required this.unitName,
    required this.currentLesson,
    required this.lessons,
    required this.gems,
    required this.todayXp,
    required this.reviewDue,
    required this.topics,
    this.reviewDestination,
    this.shortcuts = const [],
  });

  final String greeting;
  final String level;
  final int unit;
  final String unitName;
  final int currentLesson;
  final List<LearningPathEntry> lessons;
  final int gems;
  final int todayXp;
  final int reviewDue;
  final List<String> topics;
  final LearningPathDestination? reviewDestination;
  final List<HomeShortcut> shortcuts;
}

final class LearningPathEntry {
  const LearningPathEntry({
    required this.title,
    required this.status,
    this.destination,
    this.assetLesson,
    this.romanization,
    this.description,
  });

  final String title;
  final LessonStatus status;
  final LearningPathDestination? destination;
  final int? assetLesson;
  final String? romanization;
  final String? description;
}

final class HomeShortcut {
  const HomeShortcut(this.label, this.destination);

  final String label;
  final LearningPathDestination destination;
}

enum LessonStatus { completed, current, available, locked, planned }

enum LearningPathDestination {
  alphabet,
  vocabulary,
  grammar,
  practice,
  story,
  review,
  learningPath,
}
