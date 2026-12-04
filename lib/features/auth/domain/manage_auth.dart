import 'auth_repository.dart';

final class ManageAuth {
  const ManageAuth(this._repository);
  final AuthRepository _repository;

  GuestProgress get progress => _repository.progress;

  bool upgradesFirst(AuthIntent intent) =>
      intent == AuthIntent.preserveProgress &&
      progress.isGuest &&
      progress.lessons > 0;

  Future<bool> begin(AuthCredentials credentials, AuthIntent intent) async {
    if (!upgradesFirst(intent)) {
      try {
        await _repository.login(credentials);
        return false;
      } on AuthException catch (error) {
        if (error.failure != AuthFailure.notFound || !progress.isGuest) {
          rethrow;
        }
      }
    }
    await _repository.upgrade(credentials);
    return credentials.method == AuthMethod.email;
  }

  Future<void> login(AuthCredentials credentials) =>
      _repository.login(credentials);
  Future<void> verify(String email, String code) =>
      _repository.confirmEmail(email, code);
  Future<void> resend(String email) => _repository.resendCode(email);
  Future<void> forgot(String email) => _repository.forgotPassword(email);
  Future<void> verifyResetCode(String email, String code) =>
      _repository.verifyResetCode(email, code);
  Future<void> reset(String email, String code, String password) =>
      _repository.resetPassword(email, code, password);
  Future<void> endSession(AuthDanger action) => _repository.endSession(action);
  Future<void> recordLesson(String id, int xp) =>
      _repository.recordLesson(id, xp);
  Future<AuthLessonReward?> takePrompt(String id) =>
      _repository.takeFirstLessonPrompt(id);
}
