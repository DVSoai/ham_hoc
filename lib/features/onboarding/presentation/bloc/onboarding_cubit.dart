import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../shared/domain/entities/course_language.dart';

import '../../../../shared/data/datasources/local_learning_preferences.dart';

import '../models/learning_language.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(this._preferences)
    : super(
        OnboardingState(
          selectedLanguage: LearningLanguage.values.firstWhere(
            (option) => option.name == _preferences.language.name,
          ),
        ),
      );

  final LocalLearningPreferences _preferences;

  Future<void> save() => _preferences.setLanguage(
    CourseLanguage.values.byName(state.selectedLanguage.name),
  );

  void select(LearningLanguage language) {
    if (!language.isAvailable) return;
    emit(state.copyWith(selectedLanguage: language));
  }
}
