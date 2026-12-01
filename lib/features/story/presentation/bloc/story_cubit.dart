import 'package:flutter_bloc/flutter_bloc.dart';

class StoryCubit extends Cubit<int?> {
  StoryCubit() : super(null);

  void select(int answer) => emit(answer);
}
