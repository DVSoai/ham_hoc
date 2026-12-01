import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

enum HangulTab { consonants, vowels, syllables }

@injectable
class HangulCubit extends Cubit<HangulTab> {
  HangulCubit() : super(HangulTab.consonants);

  void select(HangulTab tab) => emit(tab);
}
