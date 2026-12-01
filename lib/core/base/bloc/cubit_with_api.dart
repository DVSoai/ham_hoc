import 'package:flutter_bloc/flutter_bloc.dart';

import 'api_caller_mixin.dart';

/// Cubit có sẵn [callApi]; [emit] tự bỏ qua khi cubit đã close.
abstract class CubitWithApi<S> extends Cubit<S> with ApiCallerMixin<S> {
  CubitWithApi(super.initialState);

  @override
  void emit(S state) {
    if (isClosed) return;
    super.emit(state);
  }
}
