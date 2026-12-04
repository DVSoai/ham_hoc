import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham_hoc/app/di/injector.dart';
import 'package:ham_hoc/features/auth/data/fake_auth_datasource.dart';
import 'package:ham_hoc/features/auth/data/fake_auth_repository.dart';
import 'package:ham_hoc/features/auth/domain/auth_repository.dart';
import 'package:ham_hoc/features/auth/domain/manage_auth.dart';
import 'package:ham_hoc/features/auth/presentation/auth_cubit.dart';
import 'package:ham_hoc/features/auth/presentation/auth_flow_page.dart';
import 'package:ham_hoc/features/auth/presentation/auth_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SharedPreferences preferences;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    preferences = await SharedPreferences.getInstance();
  });

  FakeAuthRepository repository({bool googleExists = true}) =>
      FakeAuthRepository(
        FakeAuthDatasource(preferences, googleAccountExists: googleExists),
        delay: Duration.zero,
      );

  test(
    'saved email is upgraded first and collision cannot sign in without confirmation',
    () async {
      final fake = repository();
      await fake.recordLesson('first', 10);
      final cubit = AuthCubit(ManageAuth(fake), initial: AuthStep.link);
      addTearDown(cubit.close);

      await cubit.submitEmail(
        FakeAuthDatasource.sampleEmail,
        FakeAuthDatasource.samplePassword,
      );
      expect(cubit.state.status, AuthStatus.conflict);
      expect(cubit.progress.lessons, 1);
      expect(cubit.progress.xp, 10);
      expect(cubit.progress.isGuest, isTrue);

      cubit.declineConflict();
      expect(cubit.state.status, AuthStatus.ready);
      expect(cubit.progress.isGuest, isTrue);
      await cubit.submitEmail(
        FakeAuthDatasource.sampleEmail,
        FakeAuthDatasource.samplePassword,
      );
      await cubit.confirmConflict();
      expect(cubit.state.status, AuthStatus.completed);
      expect(cubit.progress.isGuest, isFalse);
      expect(cubit.progress.lessons, 0);
    },
  );

  test(
    'Google collision also leaves the guest intact until confirmation',
    () async {
      final fake = repository();
      await fake.recordLesson('first', 15);
      final cubit = AuthCubit(ManageAuth(fake), initial: AuthStep.link);
      addTearDown(cubit.close);
      await cubit.submitGoogle();
      expect(cubit.state.status, AuthStatus.conflict);
      expect(cubit.progress.xp, 15);
      expect(cubit.progress.isGuest, isTrue);
      await cubit.confirmConflict();
      expect(cubit.state.status, AuthStatus.completed);
      expect(cubit.progress.isGuest, isFalse);
    },
  );

  test('no progress and explicit existing intent use login first', () async {
    final fake = repository();
    final cubit = AuthCubit(ManageAuth(fake), initial: AuthStep.link);
    addTearDown(cubit.close);
    await cubit.submitEmail(FakeAuthDatasource.sampleEmail, 'incorrect');
    expect(cubit.state.failure, AuthFailure.wrongPassword);
    await fake.recordLesson('first', 10);
    cubit.existingAccount();
    await cubit.submitEmail(
      FakeAuthDatasource.sampleEmail,
      FakeAuthDatasource.samplePassword,
    );
    expect(cubit.state.status, AuthStatus.completed);
  });

  test('email OTP and new Google identity preserve guest progress', () async {
    final fake = repository(googleExists: false);
    await fake.recordLesson('first', 10);
    final cubit = AuthCubit(ManageAuth(fake), initial: AuthStep.signup);
    addTearDown(cubit.close);
    await cubit.submitEmail('new@example.com', 'sample-password');
    expect(cubit.state.step, AuthStep.otp);
    expect(cubit.state.resendSeconds, 45);
    expect(cubit.progress.isGuest, isTrue);
    await cubit.verify('000000');
    expect(cubit.state.failure, AuthFailure.invalidCode);
    await cubit.verify(FakeAuthDatasource.sampleCode);
    expect(cubit.state.status, AuthStatus.completed);
    expect(cubit.progress.xp, 10);

    await fake.endSession(AuthDanger.signOut);
    await fake.recordLesson('google-first', 15);
    final google = AuthCubit(ManageAuth(fake), initial: AuthStep.link);
    addTearDown(google.close);
    await google.submitGoogle();
    expect(google.state.status, AuthStatus.completed);
    expect(google.progress.xp, 15);
  });

  test('reset code changes the fake password and returns to login', () async {
    final cubit = AuthCubit(ManageAuth(repository()));
    addTearDown(cubit.close);
    cubit.forgotPassword();
    await cubit.requestReset(FakeAuthDatasource.sampleEmail);
    expect(cubit.state.step, AuthStep.resetOtp);
    expect(cubit.state.resendSeconds, 45);
    await cubit.reset('newPassword123', 'newPassword123');
    await cubit.verifyResetCode('000000');
    expect(cubit.state.failure, AuthFailure.invalidCode);
    expect(cubit.state.step, AuthStep.resetOtp);
    await cubit.verifyResetCode(FakeAuthDatasource.sampleCode);
    expect(cubit.state.step, AuthStep.reset);
    cubit.back();
    expect(cubit.state.step, AuthStep.resetOtp);
    await cubit.verifyResetCode(FakeAuthDatasource.sampleCode);
    await cubit.reset('newPassword123', 'different123');
    expect(cubit.state.failure, AuthFailure.invalidInput);
    await cubit.reset('newPassword123', 'newPassword123');
    expect(cubit.state.step, AuthStep.login);
    await cubit.submitEmail(FakeAuthDatasource.sampleEmail, 'newPassword123');
    expect(cubit.state.status, AuthStatus.completed);
  });

  testWidgets('auth screens paint the matching bundled illustration', (
    tester,
  ) async {
    sl.registerSingleton(ManageAuth(repository()));
    addTearDown(() => sl.unregister<ManageAuth>());
    await tester.pumpWidget(const MaterialApp(home: Scaffold()));
    final context = tester.element(find.byType(Scaffold));
    const designs = {
      AuthStep.login: 'auth_login',
      AuthStep.otp: 'auth_otp',
      AuthStep.forgot: 'auth_forgot',
      AuthStep.prompt: 'auth_prompt',
      AuthStep.resetOtp: 'auth_reset_otp',
      AuthStep.reset: 'auth_reset',
    };
    for (final design in designs.entries) {
      final path = 'assets/images/design/${design.value}.webp';
      await tester.runAsync(() async {
        await precacheImage(
          AssetImage(path),
          context,
          onError: (error, _) => throw error,
        );
      });
    }
    for (final design in designs.entries) {
      await tester.pumpWidget(
        MaterialApp(
          home: AuthFlowPage(key: ValueKey(design.key), initial: design.key),
        ),
      );
      await tester.pumpAndSettle();
      final art = find.byKey(ValueKey(design.value));
      final pixels = find.descendant(of: art, matching: find.byType(RawImage));
      expect(
        tester.widget<RawImage>(pixels).image,
        isNotNull,
        reason: design.value,
      );
      expect(tester.getSize(art).height, greaterThanOrEqualTo(176));
    }
  });

  testWidgets('reset OTP has resend and opens a separate password-only form', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(430, 932);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    sl.registerSingleton(ManageAuth(repository()));
    addTearDown(() => sl.unregister<ManageAuth>());
    await tester.pumpWidget(
      const MaterialApp(home: AuthFlowPage(initial: AuthStep.forgot)),
    );
    await tester.enterText(
      find.byType(TextField),
      FakeAuthDatasource.sampleEmail,
    );
    await tester.tap(find.text('Gửi mã'));
    await tester.pumpAndSettle();
    expect(find.text('Nhập mã xác nhận'), findsOneWidget);
    expect(find.text('Mật khẩu mới'), findsNothing);
    expect(find.textContaining('Gửi lại sau 45 giây'), findsOneWidget);
    await tester.pump(const Duration(seconds: 45));
    await tester.tap(find.text('Chưa nhận được mã? Gửi lại'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Gửi lại sau 45 giây'), findsOneWidget);
    await tester.enterText(
      find.byType(TextField),
      FakeAuthDatasource.sampleCode,
    );
    await tester.pump();
    await tester.tap(find.text('Xác nhận'));
    await tester.pumpAndSettle();
    expect(find.text('Đặt lại mật khẩu'), findsOneWidget);
    expect(find.text('Nhập mã xác nhận'), findsNothing);
    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.byTooltip('Hiện mật khẩu'), findsNWidgets(2));
  });

  test(
    'requesting a dangerous action preserves guest progress until confirmation',
    () async {
      final fake = repository();
      await fake.recordLesson('first', 10);
      final cubit = AuthCubit(ManageAuth(fake));
      addTearDown(cubit.close);
      cubit.requestDanger(AuthDanger.signOut);
      expect(cubit.state.danger, AuthDanger.signOut);
      expect(cubit.progress.lessons, 1);
      await cubit.confirmDanger();
      expect(cubit.state.status, AuthStatus.completed);
      expect(cubit.progress.lessons, 0);
    },
  );

  testWidgets(
    'first lesson prompt shows reward and Later closes it permanently',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(430, 932);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final manage = ManageAuth(repository());
      await manage.recordLesson('first', 10);
      final reward = await manage.takePrompt('first');
      expect(reward, isNotNull);
      sl.registerSingleton(manage);
      addTearDown(() => sl.unregister<ManageAuth>());

      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () =>
                    AuthFlowPage.open(context, AuthStep.prompt, reward: reward),
                child: const Text('Kết quả bài học'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Kết quả bài học'));
      await tester.pumpAndSettle();
      expect(find.text('+10 XP'), findsOneWidget);
      expect(find.text('Streak\n1 ngày'), findsOneWidget);
      await tester.ensureVisible(find.text('Để sau'));
      await tester.tap(find.text('Để sau'));
      await tester.pumpAndSettle();
      expect(find.text('Kết quả bài học'), findsOneWidget);
      expect(find.text('Tạo tài khoản để lưu tiến độ'), findsNothing);
      await manage.recordLesson('second', 15);
      expect(await manage.takePrompt('second'), isNull);
    },
  );

  testWidgets(
    'Google conflict sheet shows guest totals and cancellation keeps progress',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(430, 932);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final manage = ManageAuth(repository());
      await manage.recordLesson('first', 15);
      sl.registerSingleton(manage);
      addTearDown(() => sl.unregister<ManageAuth>());
      await tester.pumpWidget(
        const MaterialApp(home: AuthFlowPage(initial: AuthStep.link)),
      );
      final google = find.text('Tiếp tục với Google');
      await tester.ensureVisible(google);
      await tester.pumpAndSettle();
      await tester.tap(google);
      await tester.pumpAndSettle();
      expect(find.text('Đăng nhập vào tài khoản đã có?'), findsOneWidget);
      expect(find.textContaining('1 bài, 15 XP'), findsOneWidget);
      await tester.tap(find.text('Dùng email khác'));
      await tester.pumpAndSettle();
      expect(find.text('Đăng nhập vào tài khoản đã có?'), findsNothing);
      expect(manage.progress.isGuest, isTrue);
      expect(manage.progress.xp, 15);
    },
  );

  testWidgets(
    'guest sign-out warning can be dismissed without changing progress',
    (tester) async {
      final manage = ManageAuth(repository());
      await manage.recordLesson('first', 10);
      sl.registerSingleton(manage);
      addTearDown(() => sl.unregister<ManageAuth>());
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => showAuthDanger(context, AuthDanger.signOut),
                child: const Text('Mở cảnh báo'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Mở cảnh báo'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Tiến độ sẽ mất'), findsOneWidget);
      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();
      expect(find.textContaining('Tiến độ sẽ mất'), findsNothing);
      expect(manage.progress.lessons, 1);
    },
  );
}
