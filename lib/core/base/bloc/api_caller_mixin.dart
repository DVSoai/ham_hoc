import 'dart:async';
import 'dart:developer' as developer;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../error/failures.dart';
import '../../usecase/usecase.dart';
import 'retry_config.dart';

/// Logic gọi [UseCase] dùng chung cho [BlocWithApi] và [CubitWithApi]:
/// kiểm tra param, cache trong bộ nhớ, retry, và bỏ qua kết quả khi bloc đã đóng.
mixin ApiCallerMixin<S> on BlocBase<S> {
  static final Map<String, Object?> _cache = {};

  /// Xoá cache của [callApi]. Truyền [key] để xoá một mục, bỏ trống để xoá hết.
  static void clearCache([String? key]) =>
      key == null ? _cache.clear() : _cache.remove(key);

  Future<void> callApi<T, P>({
    required UseCase<T, P> useCase,
    P? param,
    required FutureOr<void> Function(T data) onSuccess,
    required void Function(String errorMessage) onFailure,
    void Function(Failure failure)? onFailureDetail,
    bool useCache = false,
    String? cacheKey,
    RetryConfig retry = RetryConfig.none,
  }) async {
    if (param == null && P != NoParams) {
      _log('Params is required but not provided for ${useCase.runtimeType}.');
      if (isClosed) return;
      onFailure('common_unexpected_error'.tr());
      return;
    }
    final checkedParam = param ?? const NoParams() as P;
    final key = cacheKey ?? '${useCase.runtimeType}-$T';

    if (useCache && _cache.containsKey(key)) {
      if (isClosed) return;
      await onSuccess(_cache[key] as T);
      return;
    }

    Failure? lastFailure;
    for (var attempt = 0; attempt <= retry.count; attempt++) {
      if (attempt > 0) await Future<void>.delayed(retry.delay);
      if (isClosed) return;

      var succeeded = false;
      late T data;
      try {
        final result = await useCase(checkedParam);
        result.fold((failure) => lastFailure = failure, (value) {
          data = value;
          succeeded = true;
        });
      } catch (e, stackTrace) {
        _log('Unexpected error in ${useCase.runtimeType}', e, stackTrace);
        lastFailure = UnexpectedFailure(message: e.toString());
      }

      if (isClosed) return;
      if (succeeded) {
        if (useCache) _cache[key] = data;
        await onSuccess(data);
        return;
      }

      final shouldRetry = retry.retryIf?.call(lastFailure!) ?? true;
      if (!shouldRetry) break;
    }

    if (isClosed) return;
    final failure = lastFailure ?? const UnexpectedFailure();
    final message = (failure.message?.isNotEmpty ?? false)
        ? failure.message!
        : 'common_unexpected_error'.tr();
    _log('[API FAILED] ${useCase.runtimeType}: $message');
    onFailureDetail?.call(failure);
    onFailure(message);
  }

  void _log(String message, [Object? error, StackTrace? stackTrace]) =>
      developer.log(
        message,
        name: runtimeType.toString(),
        error: error,
        stackTrace: stackTrace,
      );
}
