enum AuthIntent { preserveProgress, existingAccount }

enum AuthMethod { email, google }

enum AuthFailure {
  wrongPassword,
  notFound,
  identityInUse,
  invalidCode,
  expiredCode,
  invalidInput,
  unavailable,
}

enum AuthDanger { signOut, deleteData }

final class AuthException implements Exception {
  const AuthException(this.failure);
  final AuthFailure failure;
}

final class AuthCredentials {
  const AuthCredentials.email(this.email, this.password)
    : method = AuthMethod.email;
  const AuthCredentials.google()
    : method = AuthMethod.google,
      email = '',
      password = '';

  final AuthMethod method;
  final String email;
  final String password;
}

final class GuestProgress {
  const GuestProgress({this.isGuest = true, this.lessons = 0, this.xp = 0});
  final bool isGuest;
  final int lessons;
  final int xp;
}

final class AuthLessonReward {
  const AuthLessonReward(this.xp, this.streak);
  final int xp;
  final int streak;
}

abstract interface class AuthRepository {
  GuestProgress get progress;
  Future<void> login(AuthCredentials credentials);
  Future<void> upgrade(AuthCredentials credentials);
  Future<void> confirmEmail(String email, String code);
  Future<void> resendCode(String email);
  Future<void> forgotPassword(String email);
  Future<void> verifyResetCode(String email, String code);
  Future<void> resetPassword(String email, String code, String password);
  Future<void> endSession(AuthDanger action);
  Future<void> recordLesson(String id, int xp);
  Future<AuthLessonReward?> takeFirstLessonPrompt(String id);
}
