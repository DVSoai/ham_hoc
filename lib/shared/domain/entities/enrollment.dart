final class Enrollment {
  const Enrollment({
    required this.courseCode,
    required this.completedLessons,
    required this.learnedWords,
    this.goal,
  });

  final String courseCode;
  final int completedLessons;
  final int learnedWords;
  final String? goal;
}
