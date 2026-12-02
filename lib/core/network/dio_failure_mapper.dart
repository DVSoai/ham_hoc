import 'dart:io';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';

import '../error/failures.dart';
import 'api_error.dart';

typedef Translate = String Function(String key);

String _translate(String key) => key.tr();

/// Chuyển [DioException] thành [Failure] để repository trả `Left(failure)`.
///
/// Ưu tiên `message` BE gửi về (đã là câu cho người dùng). Khi không có,
/// dùng câu mặc định trong `assets/translations`.
Failure mapDioException(
  DioException error, {
  Translate translate = _translate,
}) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return NetworkFailure(
        message: translate('network_error_timeout'),
        code: 'timeout',
      );
    case DioExceptionType.connectionError:
      return NetworkFailure(
        message: translate('network_error_offline'),
        code: 'offline',
      );
    case DioExceptionType.badCertificate:
      return NetworkFailure(
        message: translate('network_error_offline'),
        code: 'bad_certificate',
      );
    case DioExceptionType.cancel:
      return const UnexpectedFailure(code: 'cancelled');
    case DioExceptionType.unknown:
      if (error.error is SocketException) {
        return NetworkFailure(
          message: translate('network_error_offline'),
          code: 'offline',
        );
      }
      return const UnexpectedFailure();
    case DioExceptionType.badResponse:
      return _mapResponse(error.response, translate);
  }
}

Failure _mapResponse(Response<dynamic>? response, Translate translate) {
  final status = response?.statusCode;
  final apiError = ApiError.tryParse(response?.data);
  final code = apiError?.code;
  final message = apiError?.message;

  return switch (status) {
    401 => UnauthorizedFailure(
      message: message ?? translate('network_error_session_expired'),
      code: code ?? 'unauthorized',
    ),
    403 => UnauthorizedFailure(
      message: message ?? translate('common_unexpected_error'),
      code: code ?? 'forbidden',
    ),
    409 => ConflictFailure(message: message, code: code),
    400 || 422 => ValidationFailure(
      message: message ?? translate('common_unexpected_error'),
      code: code,
    ),
    426 => UpgradeRequiredFailure(
      message: message ?? translate('network_error_upgrade_required'),
      code: code ?? 'upgrade_required',
    ),
    429 => ServerFailure(
      message: message ?? translate('network_error_busy'),
      code: code ?? 'too_many_requests',
      statusCode: status,
    ),
    final int s when s >= 500 => ServerFailure(
      message: translate('network_error_server'),
      code: code,
      statusCode: s,
    ),
    _ => ServerFailure(message: message, code: code, statusCode: status),
  };
}
