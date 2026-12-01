import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class LessonPlayerCubit extends Cubit<int?> {
  LessonPlayerCubit() : super(null);

  void select(int answer) => emit(answer);
}
