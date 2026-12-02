import 'dart:developer' as developer;

import 'package:dio/dio.dart';

import '../api_config.dart';
import '../auth/auth_session_events.dart';
import '../auth/auth_token_storage.dart';
import '../auth/auth_tokens.dart';

/// Gắn access token vào request; khi server trả 401 thì đổi refresh token lấy
/// cặp token mới **một lần** rồi gửi lại request.
///
/// Là [QueuedInterceptor]: nhiều request cùng gặp 401 sẽ được xử lý lần lượt,
/// request đến sau thấy token đã được làm mới thì chỉ gửi lại, không refresh
/// thêm lần nữa (refresh token đổi mới mỗi lần dùng, refresh hai lần sẽ hỏng).
///
/// Mọi nhánh đều gọi `handler`: lỗi bất ngờ (bộ nhớ an toàn lỗi, body refresh
/// sai định dạng) không được làm request treo mãi.
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required this._storage,
    required this._events,
    required this._plainClient,
    this._refreshPath = ApiConfig.refreshPath,
    this._refreshAttempts = 2,
  });

  /// Đặt `Options(extra: {AuthInterceptor.skipAuth: true})` cho request không
  /// cần token (vd tạo tài khoản khách, đăng nhập).
  static const skipAuth = 'skip_auth';
  static const _retried = 'auth_retried';

  final AuthTokenStorage _storage;
  final AuthSessionEvents _events;

  /// Dio không có interceptor này, dùng để refresh và gửi lại request.
  /// Gửi lại qua chính Dio đang chạy interceptor sẽ bị kẹt hàng đợi.
  final Dio _plainClient;
  final String _refreshPath;

  /// Số lần gọi refresh khi gặp lỗi mạng / 5xx. 400/401/403 không thử lại.
  final int _refreshAttempts;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.extra[skipAuth] != true) {
      try {
        final tokens = await _storage.read();
        if (tokens != null) options.headers[_header] = _bearer(tokens);
      } catch (error, stackTrace) {
        // Không đọc được token: vẫn gửi request, server sẽ trả 401.
        _log('Could not read tokens', error, stackTrace);
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    if (err.response?.statusCode != 401 ||
        options.extra[skipAuth] == true ||
        options.extra[_retried] == true) {
      return handler.next(err);
    }

    final AuthTokens fresh;
    try {
      final current = await _storage.read();
      if (current == null) {
        _events.notifySessionExpired();
        return handler.next(err);
      }

      // Request này dùng token đang lưu -> token đó đã hết hạn, cần refresh.
      // Nếu khác, một request trước đã refresh xong; chỉ cần gửi lại.
      if (options.headers[_header] != _bearer(current)) {
        fresh = current;
      } else {
        final refreshed = await _refresh(current.refreshToken);
        if (refreshed == null) {
          await _storage.clear();
          _events.notifySessionExpired();
          return handler.next(err);
        }
        fresh = refreshed;
      }
    } catch (error, stackTrace) {
      // Mất mạng, server lỗi, body refresh sai định dạng, bộ nhớ an toàn lỗi:
      // giữ nguyên token (không đăng xuất người dùng), trả lỗi gốc.
      _log('Token refresh failed', error, stackTrace);
      return handler.next(err);
    }

    try {
      final response = await _plainClient.fetch<dynamic>(
        options.copyWith(
          headers: {...options.headers, _header: _bearer(fresh)},
          extra: {...options.extra, _retried: true},
        ),
      );
      handler.resolve(response);
    } on DioException catch (retryError) {
      handler.next(retryError);
    } catch (error, stackTrace) {
      _log('Retry after refresh failed', error, stackTrace);
      handler.next(err);
    }
  }

  /// Trả `null` khi server từ chối refresh token (hết hạn / bị thu hồi).
  /// Ném lỗi khi không xác định được (mất mạng, 5xx, body sai định dạng).
  Future<AuthTokens?> _refresh(String refreshToken) async {
    for (var attempt = 1; ; attempt++) {
      try {
        final response = await _plainClient.post<dynamic>(
          _refreshPath,
          data: {'refresh_token': refreshToken},
          options: Options(extra: {skipAuth: true}),
        );
        final tokens = _parseTokens(response.data, refreshToken);
        await _storage.save(tokens);
        return tokens;
      } on DioException catch (error) {
        final status = error.response?.statusCode;
        if (status == 400 || status == 401 || status == 403) return null;
        if (attempt >= _refreshAttempts) rethrow;
      }
    }
  }

  /// Server nên trả refresh token mới (đổi mới mỗi lần dùng); nếu thiếu thì
  /// giữ refresh token cũ thay vì coi là lỗi.
  static AuthTokens _parseTokens(Object? data, String previousRefresh) {
    if (data is! Map) {
      throw const FormatException('Refresh response is not a JSON object');
    }
    final access = data['access_token'];
    if (access is! String || access.isEmpty) {
      throw const FormatException('Refresh response has no access_token');
    }
    final refresh = data['refresh_token'];
    return AuthTokens(
      accessToken: access,
      refreshToken: refresh is String && refresh.isNotEmpty
          ? refresh
          : previousRefresh,
    );
  }

  static void _log(String message, Object error, StackTrace stackTrace) =>
      developer.log(
        message,
        name: 'AuthInterceptor',
        error: error,
        stackTrace: stackTrace,
      );

  static const _header = 'Authorization';
  static String _bearer(AuthTokens tokens) => 'Bearer ${tokens.accessToken}';
}
