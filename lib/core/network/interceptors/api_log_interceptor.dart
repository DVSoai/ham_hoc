import 'dart:developer' as developer;

import 'package:dio/dio.dart';

/// Log ngắn cho bản debug: phương thức, đường dẫn, mã trả về, thời gian.
/// Không log header hay body để không lộ token và dữ liệu người dùng.
class ApiLogInterceptor extends Interceptor {
  static const _startedAt = 'log_started_at';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra[_startedAt] = DateTime.now();
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    _log(response.requestOptions, '${response.statusCode}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _log(err.requestOptions, '${err.response?.statusCode ?? err.type.name}');
    handler.next(err);
  }

  void _log(RequestOptions options, String result) {
    final started = options.extra[_startedAt];
    final elapsed = started is DateTime
        ? ' ${DateTime.now().difference(started).inMilliseconds} ms'
        : '';
    developer.log(
      '$result ${options.method} ${options.path}$elapsed',
      name: 'API',
    );
  }
}
