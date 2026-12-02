import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/domain/entities/course.dart';
import '../../../../shared/presentation/course/active_course_cubit.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(this._active)
    : super(
        OnboardingState(
          selectedCourse:
              _active.preferences.courseSelection.activeCourse.course,
        ),
      );

  final ActiveCourseCubit _active;

  void proceed() => _active.chooseCourse(state.selectedCourse);

  void select(Course course) {
    if (course.isAvailable) emit(state.copyWith(selectedCourse: course));
  }
}
