import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../auth/auth_session_events.dart';

/// Gắn thông tin app vào mọi request và báo khi server bắt cập nhật app (426).
class AppHeadersInterceptor extends Interceptor {
  AppHeadersInterceptor({
    required this._events,
    Future<String> Function()? appVersion,
    String Function()? languageCode,
  }) : _appVersion = appVersion ?? _platformVersion,
       _languageCode = languageCode ?? _defaultLanguage;

  final AuthSessionEvents _events;
  final Future<String> Function() _appVersion;
  final String Function() _languageCode;

  static Future<String>? _cachedVersion;
  static Future<String> _platformVersion() => _cachedVersion ??=
      PackageInfo.fromPlatform().then((info) => info.version);
  static String _defaultLanguage() => 'vi';

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    options.headers.addAll({
      'Accept': 'application/json',
      'Accept-Language': _languageCode(),
      'X-App-Version': await _appVersion(),
      'X-Platform': defaultTargetPlatform.name.toLowerCase(),
    });
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 426) _events.notifyUpgradeRequired();
    handler.next(err);
  }
}
