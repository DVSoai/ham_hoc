import 'package:equatable/equatable.dart';

final class LessonPlayerState extends Equatable {
  const LessonPlayerState({this.selectedAnswer});

  final int? selectedAnswer;

  LessonPlayerState copyWith({
    int? selectedAnswer,
    bool clearSelection = false,
  }) => LessonPlayerState(
    selectedAnswer: clearSelection
        ? null
        : selectedAnswer ?? this.selectedAnswer,
  );

  @override
  List<Object?> get props => [selectedAnswer];
}
