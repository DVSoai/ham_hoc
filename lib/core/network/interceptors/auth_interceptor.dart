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
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required this._storage,
    required this._events,
    required this._plainClient,
    this._refreshPath = ApiConfig.refreshPath,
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

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.extra[skipAuth] != true) {
      final tokens = await _storage.read();
      if (tokens != null) options.headers[_header] = _bearer(tokens);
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

    final current = await _storage.read();
    if (current == null) {
      _events.notifySessionExpired();
      return handler.next(err);
    }

    var fresh = current;
    // Request này dùng token đang lưu -> token đó đã hết hạn, cần refresh.
    // Nếu khác, một request trước đã refresh xong; chỉ cần gửi lại.
    if (options.headers[_header] == _bearer(current)) {
      final AuthTokens? refreshed;
      try {
        refreshed = await _refresh(current.refreshToken);
      } on DioException {
        // Mất mạng / server lỗi khi refresh: giữ token, trả lỗi gốc.
        return handler.next(err);
      }
      if (refreshed == null) {
        await _storage.clear();
        _events.notifySessionExpired();
        return handler.next(err);
      }
      fresh = refreshed;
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
    }
  }

  /// Trả `null` khi server từ chối refresh token (hết hạn / bị thu hồi).
  Future<AuthTokens?> _refresh(String refreshToken) async {
    try {
      final response = await _plainClient.post<Map<String, dynamic>>(
        _refreshPath,
        data: {'refresh_token': refreshToken},
        options: Options(extra: {skipAuth: true}),
      );
      final tokens = AuthTokens.fromJson(response.data!);
      await _storage.save(tokens);
      return tokens;
    } on DioException catch (error) {
      final status = error.response?.statusCode;
      if (status == 400 || status == 401 || status == 403) return null;
      rethrow;
    }
  }

  static const _header = 'Authorization';
  static String _bearer(AuthTokens tokens) => 'Bearer ${tokens.accessToken}';
}
