import 'package:equatable/equatable.dart';

/// Lỗi trả về từ tầng data/domain (bên trái của `Either<Failure, T>`).
abstract class Failure extends Equatable {
  /// Thông điệp hiển thị cho người dùng (nếu có).
  final String? message;

  /// Mã lỗi từ server hoặc nội bộ (nếu có).
  final String? code;

  const Failure({this.message, this.code});

  @override
  List<Object?> get props => [message, code];
}

class ServerFailure extends Failure {
  final int? statusCode;

  const ServerFailure({super.message, super.code, this.statusCode});

  @override
  List<Object?> get props => [...super.props, statusCode];
}

class NetworkFailure extends Failure {
  const NetworkFailure({super.message, super.code});
}

class CacheFailure extends Failure {
  const CacheFailure({super.message, super.code});
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({super.message, super.code});
}

/// Dữ liệu xung đột với trạng thái trên server (HTTP 409),
/// vd tài khoản Google đã thuộc thành viên khác.
class ConflictFailure extends Failure {
  const ConflictFailure({super.message, super.code});
}

/// Phiên bản app thấp hơn `min_app_version` của server (HTTP 426).
class UpgradeRequiredFailure extends Failure {
  const UpgradeRequiredFailure({super.message, super.code});
}

class ValidationFailure extends Failure {
  const ValidationFailure({required String super.message, super.code});
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure({super.message, super.code});
}

/// The selected course has no published content for this section.
class ContentUnavailableFailure extends Failure {
  const ContentUnavailableFailure();
}
