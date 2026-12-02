import 'package:flutter_bloc/flutter_bloc.dart';

import 'deck_study_state.dart';

class DeckStudyCubit extends Cubit<DeckStudyState> {
  DeckStudyCubit() : super(const DeckStudyState());

  void flip() =>
      emit(DeckStudyState(index: state.index, flipped: !state.flipped));
  void next() {
    if (state.flipped) emit(DeckStudyState(index: state.index + 1));
  }
}
