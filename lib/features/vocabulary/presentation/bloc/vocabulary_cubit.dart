import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class VocabularyCubit extends Cubit<bool> {
  VocabularyCubit() : super(false);

  void remember() => emit(true);
}
