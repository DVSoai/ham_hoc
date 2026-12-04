import '../domain/auth_repository.dart';
import 'fake_auth_datasource.dart';

final class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository(
    this._data, {
    this.delay = const Duration(milliseconds: 280),
  });
  final FakeAuthDatasource _data;
  final Duration delay;

  Future<void> _wait() => Future<void>.delayed(delay);
  String _address(AuthCredentials credentials) =>
      credentials.method == AuthMethod.google
      ? FakeAuthDatasource.sampleEmail
      : credentials.email.trim().toLowerCase();

  @override
  GuestProgress get progress {
    final lessons = _data.lessons;
    return GuestProgress(
      isGuest: _data.session == null,
      lessons: lessons.length,
      xp: lessons.values.fold(0, (sum, xp) => sum + xp),
    );
  }

  @override
  Future<void> login(AuthCredentials credentials) async {
    await _wait();
    final email = _address(credentials);
    final google = credentials.method == AuthMethod.google;
    if ((google &&
            !_data.googleAccountExists &&
            !_data.accounts.containsKey('google:$email')) ||
        (!google && !_data.accounts.containsKey(email))) {
      throw const AuthException(AuthFailure.notFound);
    }
    if (!google && _data.accounts[email] != credentials.password) {
      throw const AuthException(AuthFailure.wrongPassword);
    }
    if (progress.isGuest && progress.lessons > 0) {
      await _data.saveLessons({});
      await _data.markPromptSeen();
    }
    await _data.setSession(email);
  }

  @override
  Future<void> upgrade(AuthCredentials credentials) async {
    await _wait();
    final email = _address(credentials);
    if (credentials.method == AuthMethod.google) {
      if (_data.googleAccountExists ||
          _data.accounts.containsKey('google:$email')) {
        throw const AuthException(AuthFailure.identityInUse);
      }
      _data.accounts['google:$email'] = '';
      await _data.setSession(email);
      return;
    }
    if (_data.accounts.containsKey(email)) {
      throw const AuthException(AuthFailure.identityInUse);
    }
    _data.pendingUpgrade = AuthCredentials.email(email, credentials.password);
    _newCode();
  }

  void _newCode() {
    _data.codeExpires = DateTime.now().add(const Duration(minutes: 10));
  }

  void _checkCode(String code) {
    if (_data.codeExpires == null ||
        !DateTime.now().isBefore(_data.codeExpires!)) {
      throw const AuthException(AuthFailure.expiredCode);
    }
    if (code != FakeAuthDatasource.sampleCode) {
      throw const AuthException(AuthFailure.invalidCode);
    }
  }

  @override
  Future<void> confirmEmail(String email, String code) async {
    await _wait();
    _checkCode(code);
    final pending = _data.pendingUpgrade;
    if (pending == null || pending.email != email) {
      throw const AuthException(AuthFailure.invalidCode);
    }
    if (_data.accounts.containsKey(email)) {
      throw const AuthException(AuthFailure.identityInUse);
    }
    _data.accounts[email] = pending.password;
    _data.pendingUpgrade = null;
    _data.codeExpires = null;
    await _data.setSession(email);
  }

  @override
  Future<void> resendCode(String email) async {
    await _wait();
    if (_data.pendingUpgrade?.email != email) {
      throw const AuthException(AuthFailure.invalidCode);
    }
    _newCode();
  }

  @override
  Future<void> forgotPassword(String email) async {
    await _wait();
    _data.pendingReset = email;
    _newCode();
  }

  @override
  Future<void> verifyResetCode(String email, String code) async {
    await _wait();
    _validateResetCode(email, code);
  }

  void _validateResetCode(String email, String code) {
    _checkCode(code);
    if (_data.pendingReset != email || !_data.accounts.containsKey(email)) {
      throw const AuthException(AuthFailure.invalidCode);
    }
  }

  @override
  Future<void> resetPassword(String email, String code, String password) async {
    await _wait();
    _validateResetCode(email, code);
    _data.accounts[email] = password;
    _data.pendingReset = null;
    _data.codeExpires = null;
  }

  @override
  Future<void> endSession(AuthDanger action) async {
    await _wait();
    final email = _data.session;
    if (action == AuthDanger.deleteData && email != null) {
      _data.accounts.remove(email);
      _data.accounts.remove('google:$email');
    }
    _data.pendingUpgrade = null;
    _data.pendingReset = null;
    _data.codeExpires = null;
    await _data.setSession(null);
    await _data.saveLessons({});
    await _data.markPromptSeen();
  }

  @override
  Future<void> recordLesson(String id, int xp) async {
    final lessons = _data.lessons;
    if (!lessons.containsKey(id)) {
      await _data.saveLessons({...lessons, id: xp});
    }
  }

  @override
  Future<AuthLessonReward?> takeFirstLessonPrompt(String id) async {
    final lessons = _data.lessons;
    if (_data.promptSeen ||
        !progress.isGuest ||
        lessons.length != 1 ||
        !lessons.containsKey(id)) {
      return null;
    }
    await _data.markPromptSeen();
    return AuthLessonReward(lessons[id]!, 1);
  }
}
