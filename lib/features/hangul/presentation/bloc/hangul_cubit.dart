import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/domain/entities/course.dart';
import 'hangul_state.dart';

class HangulCubit extends Cubit<HangulState> {
  HangulCubit() : super(const HangulState());

  void select(AlphabetSection tab) => emit(state.copyWith(activeTab: tab));
}
