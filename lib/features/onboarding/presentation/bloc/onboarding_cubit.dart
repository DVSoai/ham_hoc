import 'package:flutter_bloc/flutter_bloc.dart';

enum LearningLanguage { english, korean, chinese }

class OnboardingCubit extends Cubit<LearningLanguage> {
  OnboardingCubit() : super(LearningLanguage.korean);

  void select(LearningLanguage language) => emit(language);
}
