import 'package:flutter_bloc/flutter_bloc.dart';

class VocabularyCubit extends Cubit<bool> {
  VocabularyCubit() : super(false);

  void remember() => emit(true);
}
