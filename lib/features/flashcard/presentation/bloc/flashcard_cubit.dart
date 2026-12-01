import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/flashcard_feedback.dart';
import 'flashcard_state.dart';

class FlashcardCubit extends Cubit<FlashcardState> {
  FlashcardCubit() : super(const FlashcardState());

  void flip() => emit(state.copyWith(flipped: !state.flipped));

  void rate(FlashcardFeedback feedback) =>
      emit(state.copyWith(flipped: true, feedback: feedback));
}
