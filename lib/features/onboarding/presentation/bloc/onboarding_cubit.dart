import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/learning_language.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(const OnboardingState());

  void select(LearningLanguage language) =>
      emit(state.copyWith(selectedLanguage: language));
}
