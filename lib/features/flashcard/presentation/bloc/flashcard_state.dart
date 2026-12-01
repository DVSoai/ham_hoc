import 'package:equatable/equatable.dart';

import '../models/flashcard_feedback.dart';

final class FlashcardState extends Equatable {
  const FlashcardState({
    this.flipped = false,
    this.feedback = FlashcardFeedback.pending,
  });

  final bool flipped;
  final FlashcardFeedback feedback;

  FlashcardState copyWith({bool? flipped, FlashcardFeedback? feedback}) =>
      FlashcardState(
        flipped: flipped ?? this.flipped,
        feedback: feedback ?? this.feedback,
      );

  @override
  List<Object?> get props => [flipped, feedback];
}
