import 'package:equatable/equatable.dart';

final class StoryState extends Equatable {
  const StoryState({this.selectedAnswer});

  final int? selectedAnswer;

  StoryState copyWith({int? selectedAnswer, bool clearSelection = false}) =>
      StoryState(
        selectedAnswer: clearSelection
            ? null
            : selectedAnswer ?? this.selectedAnswer,
      );

  @override
  List<Object?> get props => [selectedAnswer];
}
