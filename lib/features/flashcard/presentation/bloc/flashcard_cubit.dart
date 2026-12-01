import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

enum FlashcardFeedback { pending, again, remembered }

typedef FlashcardState = ({bool flipped, FlashcardFeedback feedback});

@injectable
class FlashcardCubit extends Cubit<FlashcardState> {
  FlashcardCubit()
    : super((flipped: false, feedback: FlashcardFeedback.pending));

  void flip() => emit((flipped: !state.flipped, feedback: state.feedback));

  void rate(FlashcardFeedback feedback) =>
      emit((flipped: true, feedback: feedback));
}
