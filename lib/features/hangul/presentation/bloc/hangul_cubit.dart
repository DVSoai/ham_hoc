import 'package:flutter_bloc/flutter_bloc.dart';

enum HangulTab { consonants, vowels, syllables }

class HangulCubit extends Cubit<HangulTab> {
  HangulCubit() : super(HangulTab.consonants);

  void select(HangulTab tab) => emit(tab);
}
