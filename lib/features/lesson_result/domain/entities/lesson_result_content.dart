final class LessonResultContent {
  const LessonResultContent({
    required this.xp,
    required this.streakDays,
    required this.words,
    required this.tasks,
  });

  final int xp;
  final int streakDays;
  final int words;
  final List<String> tasks;
}
