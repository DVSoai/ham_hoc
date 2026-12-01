import 'package:equatable/equatable.dart';

import '../../../../shared/domain/entities/course.dart';

final class OnboardingState extends Equatable {
  const OnboardingState({this.selectedCourse = Course.korean});

  final Course selectedCourse;

  OnboardingState copyWith({Course? selectedCourse}) =>
      OnboardingState(selectedCourse: selectedCourse ?? this.selectedCourse);

  @override
  List<Object?> get props => [selectedCourse];
}
