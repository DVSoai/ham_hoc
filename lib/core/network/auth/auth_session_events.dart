import 'dart:async';

import 'package:injectable/injectable.dart';

/// Sự kiện phiên đăng nhập mà tầng mạng phát ra cho tầng giao diện lắng nghe
/// (vd chuyển màn Đăng nhập, hiện màn yêu cầu cập nhật app).
@lazySingleton
class AuthSessionEvents {
  final _sessionExpired = StreamController<void>.broadcast();
  final _upgradeRequired = StreamController<void>.broadcast();

  /// Refresh token hết hạn hoặc bị thu hồi; token đã bị xóa khỏi máy.
  Stream<void> get sessionExpired => _sessionExpired.stream;

  /// Server trả 426: phiên bản app thấp hơn `min_app_version`.
  Stream<void> get upgradeRequired => _upgradeRequired.stream;

  void notifySessionExpired() => _sessionExpired.add(null);

  void notifyUpgradeRequired() => _upgradeRequired.add(null);

  @disposeMethod
  Future<void> dispose() async {
    await _sessionExpired.close();
    await _upgradeRequired.close();
  }
}
