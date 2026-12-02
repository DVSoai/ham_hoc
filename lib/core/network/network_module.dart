import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

import 'api_config.dart';
import 'auth/auth_session_events.dart';
import 'auth/auth_token_storage.dart';
import 'interceptors/api_log_interceptor.dart';
import 'interceptors/app_headers_interceptor.dart';
import 'interceptors/auth_interceptor.dart';

/// Đăng ký [Dio] dùng chung cho mọi Retrofit client:
///
/// ```dart
/// @RestApi()
/// abstract class LessonApi {
///   @factoryMethod
///   factory LessonApi(Dio dio) = _LessonApi;
///
///   @GET('/v1/lessons/{code}')
///   Future<LessonDto> getLesson(@Path() String code);
/// }
/// ```
@module
abstract class NetworkModule {
  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();

  @lazySingleton
  Dio dio(AuthTokenStorage storage, AuthSessionEvents events) =>
      createApiDio(storage: storage, events: events);
}

BaseOptions apiBaseOptions({String baseUrl = ApiConfig.baseUrl}) => BaseOptions(
  baseUrl: baseUrl,
  connectTimeout: ApiConfig.connectTimeout,
  sendTimeout: ApiConfig.sendTimeout,
  receiveTimeout: ApiConfig.receiveTimeout,
  contentType: Headers.jsonContentType,
  responseType: ResponseType.json,
);

/// Tạo Dio với đủ interceptor theo thứ tự: header app → token → log.
/// Tách ra hàm riêng để test truyền [BaseOptions] / [HttpClientAdapter] giả.
Dio createApiDio({
  required AuthTokenStorage storage,
  required AuthSessionEvents events,
  BaseOptions? options,
  HttpClientAdapter? adapter,
  Future<String> Function()? appVersion,
  bool log = kDebugMode,
}) {
  final baseOptions = options ?? apiBaseOptions();
  final plain = Dio(baseOptions);
  final dio = Dio(baseOptions);
  if (adapter != null) {
    plain.httpClientAdapter = adapter;
    dio.httpClientAdapter = adapter;
  }
  dio.interceptors.addAll([
    AppHeadersInterceptor(events: events, appVersion: appVersion),
    AuthInterceptor(storage: storage, events: events, plainClient: plain),
    if (log) ApiLogInterceptor(),
  ]);
  return dio;
}
