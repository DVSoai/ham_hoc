import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/hangul_tab.dart';
import 'hangul_state.dart';

class HangulCubit extends Cubit<HangulState> {
  HangulCubit() : super(const HangulState());

  void select(HangulTab tab) => emit(state.copyWith(activeTab: tab));
}
