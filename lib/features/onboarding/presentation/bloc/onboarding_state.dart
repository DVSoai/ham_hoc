import 'package:equatable/equatable.dart';

import '../models/learning_language.dart';

final class OnboardingState extends Equatable {
  const OnboardingState({this.selectedLanguage = LearningLanguage.korean});

  final LearningLanguage selectedLanguage;

  OnboardingState copyWith({LearningLanguage? selectedLanguage}) =>
      OnboardingState(
        selectedLanguage: selectedLanguage ?? this.selectedLanguage,
      );

  @override
  List<Object?> get props => [selectedLanguage];
}
