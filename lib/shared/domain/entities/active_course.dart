import 'course.dart';
import 'enrollment.dart';

final class ActiveCourse {
  const ActiveCourse({required this.course, required this.enrollment});

  final Course course;
  final Enrollment enrollment;
}
