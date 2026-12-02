import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'active_course_cubit.dart';
import 'active_course_state.dart';

/// Recreates page-local loading and controls when the active course changes.
class ActiveCourseScope extends StatelessWidget {
  const ActiveCourseScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<ActiveCourseCubit, ActiveCourseState>(
        buildWhen: (previous, current) =>
            previous.preferences!.courseSelection.activeCourse.course !=
            current.preferences!.courseSelection.activeCourse.course,
        builder: (_, state) => KeyedSubtree(
          key: ValueKey(
            state.preferences!.courseSelection.activeCourse.course.code,
          ),
          child: child,
        ),
      );
}
