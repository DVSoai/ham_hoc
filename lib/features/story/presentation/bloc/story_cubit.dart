import 'package:flutter_bloc/flutter_bloc.dart';

import 'story_state.dart';

class StoryCubit extends Cubit<StoryState> {
  StoryCubit() : super(const StoryState());

  void select(int answer) => emit(state.copyWith(selectedAnswer: answer));
}
