import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/auth_repository.dart';
import '../domain/manage_auth.dart';
import 'auth_state.dart';

final class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._auth, {AuthStep initial = AuthStep.login})
    : _entry = initial,
      _intent = initial == AuthStep.login
          ? AuthIntent.existingAccount
          : AuthIntent.preserveProgress,
      super(AuthState(step: initial));

  final ManageAuth _auth;
  final AuthStep _entry;
  AuthIntent _intent;
  AuthStep _beforeOtp = AuthStep.login;
  AuthStep _beforeForgot = AuthStep.login;
  Future<void> Function()? _retry;
  AuthCredentials? _pending;
  Timer? _timer;
  String? _verifiedResetCode;

  GuestProgress get progress => _auth.progress;

  void existingAccount() {
    _intent = AuthIntent.existingAccount;
    _navigate(AuthStep.login);
  }

  void createAccount() {
    _intent = AuthIntent.preserveProgress;
    _navigate(AuthStep.signup);
  }

  void forgotPassword() {
    _beforeForgot = state.step;
    _navigate(AuthStep.forgot);
  }

  void dismiss() {
    if (state.status != AuthStatus.loading) {
      emit(state.copyWith(status: AuthStatus.dismissed));
    }
  }

  void back() {
    if (state.status == AuthStatus.loading) return;
    final previous = switch (state.step) {
      AuthStep.otp => _beforeOtp,
      AuthStep.reset => AuthStep.resetOtp,
      AuthStep.resetOtp => AuthStep.forgot,
      AuthStep.forgot => _beforeForgot,
      AuthStep.signup => _entry,
      AuthStep.login
          when _entry == AuthStep.link || _entry == AuthStep.prompt =>
        _entry,
      _ => null,
    };
    if (previous == null) {
      dismiss();
    } else {
      if (previous == AuthStep.link || previous == AuthStep.signup) {
        _intent = AuthIntent.preserveProgress;
      }
      _verifiedResetCode = null;
      _navigate(previous, keepCountdown: previous == AuthStep.resetOtp);
    }
  }

  void togglePassword(AuthPasswordField field) {
    final visible = {...state.visible};
    if (!visible.add(field)) visible.remove(field);
    emit(state.copyWith(visible: visible));
  }

  void clearFailure() {
    if (state.status == AuthStatus.failed) {
      emit(state.copyWith(status: AuthStatus.ready));
    }
  }

  Future<void> submitEmail(String email, String password) {
    final address = email.trim().toLowerCase();
    if (!_validEmail(address) ||
        password.isEmpty ||
        (state.step != AuthStep.login && password.length < 8)) {
      _invalid();
      return Future.value();
    }
    return _begin(AuthCredentials.email(address, password));
  }

  Future<void> submitGoogle() => _begin(const AuthCredentials.google());

  Future<void> _begin(AuthCredentials credentials) {
    if (state.status == AuthStatus.loading) return Future.value();
    _pending = credentials;
    return _run(() async {
      if (await _auth.begin(credentials, _intent)) {
        if (isClosed) return;
        _beforeOtp = state.step;
        emit(state.copyWith(email: credentials.email));
        _navigate(AuthStep.otp);
        _startCountdown();
      } else {
        _complete();
      }
    }, conflict: true);
  }

  Future<void> confirmConflict() async {
    final credentials = _pending;
    if (state.status != AuthStatus.conflict || credentials == null) return;
    await _run(() async {
      await _auth.login(credentials);
      _complete();
    });
  }

  void declineConflict() {
    _pending = null;
    if (state.step == AuthStep.otp) {
      _navigate(_beforeOtp);
    } else {
      emit(state.copyWith(status: AuthStatus.ready));
    }
  }

  Future<void> requestReset(String email) {
    final address = email.trim().toLowerCase();
    if (!_validEmail(address)) {
      _invalid();
      return Future.value();
    }
    return _run(() async {
      await _auth.forgot(address);
      if (isClosed) return;
      emit(state.copyWith(email: address));
      _verifiedResetCode = null;
      _navigate(AuthStep.resetOtp);
      _startCountdown();
    });
  }

  Future<void> verify(String code) => _run(() async {
    await _auth.verify(state.email, code);
    _complete();
  }, conflict: true);

  Future<void> resend() async {
    final step = state.step;
    if (state.resendSeconds > 0 ||
        (step != AuthStep.otp && step != AuthStep.resetOtp)) {
      return;
    }
    await _run(() async {
      if (step == AuthStep.resetOtp) {
        _verifiedResetCode = null;
        await _auth.forgot(state.email);
      } else {
        await _auth.resend(state.email);
      }
      if (isClosed) return;
      emit(state.copyWith(status: AuthStatus.ready));
      _startCountdown();
    });
  }

  Future<void> verifyResetCode(String code) async {
    if (state.step != AuthStep.resetOtp || code.length != 6) return;
    await _run(() async {
      await _auth.verifyResetCode(state.email, code);
      if (isClosed) return;
      _verifiedResetCode = code;
      _navigate(AuthStep.reset, keepCountdown: true);
    });
  }

  Future<void> reset(String password, String confirmation) {
    final code = _verifiedResetCode;
    if (state.step != AuthStep.reset || code == null) return Future.value();
    if (password.length < 8 || password != confirmation) {
      _invalid();
      return Future.value();
    }
    return _run(() async {
      await _auth.reset(state.email, code, password);
      if (isClosed) return;
      _verifiedResetCode = null;
      _intent = AuthIntent.existingAccount;
      _navigate(AuthStep.login);
    });
  }

  void requestDanger(AuthDanger action) =>
      emit(state.copyWith(danger: action, status: AuthStatus.ready));

  Future<void> confirmDanger() async {
    final action = state.danger;
    if (action == null) return;
    await _run(() async {
      await _auth.endSession(action);
      _complete();
    });
  }

  Future<void> retry() async => _retry?.call();

  Future<void> _run(
    Future<void> Function() task, {
    bool conflict = false,
  }) async {
    if (state.status == AuthStatus.loading) return;
    _retry = () => _run(task, conflict: conflict);
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      await task();
    } on AuthException catch (error) {
      if (isClosed) return;
      emit(
        state.copyWith(
          status: conflict && error.failure == AuthFailure.identityInUse
              ? AuthStatus.conflict
              : AuthStatus.failed,
          failure: error.failure,
        ),
      );
    } catch (_) {
      if (!isClosed) {
        emit(
          state.copyWith(
            status: AuthStatus.failed,
            failure: AuthFailure.unavailable,
          ),
        );
      }
    }
  }

  void _navigate(AuthStep step, {bool keepCountdown = false}) {
    if (!keepCountdown) _timer?.cancel();
    _retry = null;
    emit(
      state.copyWith(
        step: step,
        status: AuthStatus.ready,
        resendSeconds: keepCountdown ? state.resendSeconds : 0,
        visible: {},
      ),
    );
  }

  void _startCountdown() {
    _timer?.cancel();
    emit(state.copyWith(resendSeconds: 45));
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final remaining = state.resendSeconds - 1;
      if (remaining <= 0) timer.cancel();
      emit(state.copyWith(resendSeconds: remaining));
    });
  }

  void _invalid() => emit(
    state.copyWith(
      status: AuthStatus.failed,
      failure: AuthFailure.invalidInput,
    ),
  );

  void _complete() {
    if (!isClosed) emit(state.copyWith(status: AuthStatus.completed));
  }

  bool _validEmail(String email) =>
      RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email);

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
