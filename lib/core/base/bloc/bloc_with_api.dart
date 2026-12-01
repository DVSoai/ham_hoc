import 'package:flutter_bloc/flutter_bloc.dart';

import 'api_caller_mixin.dart';

/// Bloc có sẵn [callApi] (retry, cache, bỏ qua khi đã close).
///
/// ```dart
/// on<WordsStarted>((event, emit) => callApi(
///   useCase: _getWords,
///   param: event.lessonId,
///   onSuccess: (words) async => emit(state.success(words)),
///   onFailure: (message) => emit(state.failure(message)),
/// ));
/// ```
abstract class BlocWithApi<E, S> extends Bloc<E, S> with ApiCallerMixin<S> {
  BlocWithApi(super.initialState);
}
