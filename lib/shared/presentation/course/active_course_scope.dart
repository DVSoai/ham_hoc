import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/learning_preferences_repository.dart';
import 'active_course_cubit.dart';

/// Recreates page-local loading and controls when the active course changes.
class ActiveCourseScope extends StatelessWidget {
  const ActiveCourseScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<ActiveCourseCubit, LearningPreferences>(
        buildWhen: (previous, current) =>
            previous.activeCourse.course != current.activeCourse.course,
        builder: (_, preferences) => KeyedSubtree(
          key: ValueKey(preferences.activeCourse.course.code),
          child: child,
        ),
      );
}
