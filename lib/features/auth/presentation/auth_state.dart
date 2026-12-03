import '../domain/auth_repository.dart';

enum AuthStep { login, link, signup, otp, forgot, resetOtp, reset, prompt }

enum AuthStatus { ready, loading, failed, conflict, completed, dismissed }

enum AuthPasswordField { password, newPassword, confirmation }

final class AuthState {
  const AuthState({
    required this.step,
    this.status = AuthStatus.ready,
    this.failure,
    this.email = '',
    this.resendSeconds = 0,
    this.visible = const {},
    this.danger,
  });

  final AuthStep step;
  final AuthStatus status;
  final AuthFailure? failure;
  final String email;
  final int resendSeconds;
  final Set<AuthPasswordField> visible;
  final AuthDanger? danger;

  AuthState copyWith({
    AuthStep? step,
    AuthStatus? status,
    AuthFailure? failure,
    String? email,
    int? resendSeconds,
    Set<AuthPasswordField>? visible,
    AuthDanger? danger,
  }) => AuthState(
    step: step ?? this.step,
    status: status ?? this.status,
    failure: failure ?? (status == null ? this.failure : null),
    email: email ?? this.email,
    resendSeconds: resendSeconds ?? this.resendSeconds,
    visible: visible ?? this.visible,
    danger: danger ?? this.danger,
  );
}

enum FirstLessonPromptState { idle, loading }
