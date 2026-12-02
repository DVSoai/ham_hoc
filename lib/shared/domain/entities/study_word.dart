import 'course.dart';

final class StudyWord {
  const StudyWord({
    required this.id,
    required this.word,
    required this.meaning,
    required this.reading,
    required this.course,
  });

  final String id;
  final String word;
  final String meaning;
  final String reading;
  final Course course;
}
