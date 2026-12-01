import 'package:equatable/equatable.dart';

import '../../error/failures.dart';

/// Cấu hình retry cho [ApiCallerMixin.callApi].
class RetryConfig extends Equatable {
  /// Số lần thử lại (không tính lần gọi đầu tiên).
  final int count;

  /// Thời gian chờ giữa các lần thử.
  final Duration delay;

  /// Chỉ retry khi hàm này trả về `true`. `null` → luôn retry.
  final bool Function(Failure failure)? retryIf;

  const RetryConfig({
    this.count = 0,
    this.delay = const Duration(milliseconds: 300),
    this.retryIf,
  });

  static const none = RetryConfig();

  RetryConfig copyWith({
    int? count,
    Duration? delay,
    bool Function(Failure failure)? retryIf,
  }) => RetryConfig(
    count: count ?? this.count,
    delay: delay ?? this.delay,
    retryIf: retryIf ?? this.retryIf,
  );

  @override
  List<Object?> get props => [count, delay, retryIf];
}
