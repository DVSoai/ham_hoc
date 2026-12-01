import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

enum LearningLanguage { english, korean, chinese }

@injectable
class OnboardingCubit extends Cubit<LearningLanguage> {
  OnboardingCubit() : super(LearningLanguage.korean);

  void select(LearningLanguage language) => emit(language);
}
