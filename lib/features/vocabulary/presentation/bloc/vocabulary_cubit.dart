import 'package:flutter_bloc/flutter_bloc.dart';

import 'vocabulary_state.dart';

class VocabularyCubit extends Cubit<VocabularyState> {
  VocabularyCubit() : super(const VocabularyState());

  void remember() => emit(state.copyWith(remembered: true));
}
