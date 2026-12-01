import 'package:flutter_bloc/flutter_bloc.dart';

class LessonPlayerCubit extends Cubit<int?> {
  LessonPlayerCubit() : super(null);

  void select(int answer) => emit(answer);
}
