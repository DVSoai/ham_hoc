import 'dart:convert';

/// Lỗi nghiệp vụ BE trả về: `{"error": {"code": "...", "message": "..."}}`.
final class ApiError {
  const ApiError({required this.code, this.message});

  final String code;
  final String? message;

  /// Đọc lỗi từ body response; trả `null` nếu body không đúng định dạng.
  static ApiError? tryParse(Object? data) {
    var body = data;
    if (body is String && body.isNotEmpty) {
      try {
        body = jsonDecode(body);
      } on FormatException {
        return null;
      }
    }
    if (body is! Map) return null;
    final error = body['error'];
    if (error is! Map) return null;
    final code = error['code'];
    if (code is! String || code.isEmpty) return null;
    final message = error['message'];
    return ApiError(
      code: code,
      message: message is String && message.isNotEmpty ? message : null,
    );
  }
}
