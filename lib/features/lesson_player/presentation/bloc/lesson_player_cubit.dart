import 'package:flutter_bloc/flutter_bloc.dart';

import 'lesson_player_state.dart';

class LessonPlayerCubit extends Cubit<LessonPlayerState> {
  LessonPlayerCubit() : super(const LessonPlayerState());

  void select(int answer) => emit(state.copyWith(selectedAnswer: answer));
}
