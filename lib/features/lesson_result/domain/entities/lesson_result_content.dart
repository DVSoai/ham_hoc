final class LessonResultContent {
  const LessonResultContent({
    required this.xp,
    required this.perfectXp,
    required this.correct,
    required this.total,
    required this.streakDays,
    required this.unit,
    required this.completed,
    required this.unitTotal,
  });

  final int xp;
  final int perfectXp;
  final int correct;
  final int total;
  final int streakDays;
  final int unit;
  final int completed;
  final int unitTotal;
}
