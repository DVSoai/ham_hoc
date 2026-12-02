import 'learning_level.dart';

final class Enrollment {
  const Enrollment({
    required this.courseCode,
    required this.completedLessons,
    required this.learnedWords,
    this.goal,
    this.startingLevel = LearningLevel.l0,
  });

  final String courseCode;
  final int completedLessons;
  final int learnedWords;
  final String? goal;
  final LearningLevel startingLevel;
}
