import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/placement_assessment.dart';
import 'placement_session_state.dart';

class PlacementSessionCubit extends Cubit<PlacementSessionState> {
  PlacementSessionCubit() : super(const PlacementSessionState());

  void select(int index) {
    if (state.result == null) {
      emit(PlacementSessionState(answers: state.answers, selected: index));
    }
  }

  void submit(PlacementAssessment assessment) {
    final selected = state.selected;
    if (selected == null || state.result != null) return;
    final answers = List<int>.unmodifiable([...state.answers, selected]);
    emit(
      PlacementSessionState(
        answers: answers,
        result: answers.length == assessment.questions.length
            ? assessment.score(answers)
            : null,
      ),
    );
  }
}
