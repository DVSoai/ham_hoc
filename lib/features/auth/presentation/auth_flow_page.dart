import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../app/di/injector.dart';
import '../../../common/widgets/app_toast.dart';
import '../../../common/widgets/auth_fields.dart';
import '../../../common/widgets/content_loading.dart' show ContentSkeleton;
import '../../../common/widgets/learning_actions.dart';
import '../../../common/widgets/learning_widgets.dart';
import '../../../core/theme/app_colors.dart';
import '../domain/auth_repository.dart';
import '../domain/manage_auth.dart';
import 'auth_cubit.dart';
import 'auth_state.dart';

class AuthFlowPage extends StatelessWidget {
  const AuthFlowPage({super.key, required this.initial, this.reward});
  final AuthStep initial;
  final AuthLessonReward? reward;

  static Future<void> open(
    BuildContext context,
    AuthStep step, {
    AuthLessonReward? reward,
  }) => Navigator.of(context).push<void>(
    MaterialPageRoute(
      builder: (_) => AuthFlowPage(initial: step, reward: reward),
    ),
  );

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => AuthCubit(sl<ManageAuth>(), initial: initial),
    child: _AuthView(reward: reward),
  );
}

class _AuthView extends StatefulWidget {
  const _AuthView({this.reward});
  final AuthLessonReward? reward;

  @override
  State<_AuthView> createState() => _AuthViewState();
}

class _AuthViewState extends State<_AuthView> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _code = TextEditingController();
  final _newPassword = TextEditingController();
  final _confirmation = TextEditingController();
  AuthStep? _lastStep;

  @override
  void dispose() {
    for (final controller in [
      _email,
      _password,
      _code,
      _newPassword,
      _confirmation,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocConsumer<AuthCubit, AuthState>(
    listenWhen: (previous, current) =>
        previous.status != current.status || previous.step != current.step,
    listener: (context, state) async {
      if (_lastStep != state.step &&
          (state.step == AuthStep.otp || state.step == AuthStep.resetOtp)) {
        _code.clear();
      }
      _lastStep = state.step;
      final cubit = context.read<AuthCubit>();
      if (state.status == AuthStatus.dismissed ||
          state.status == AuthStatus.completed) {
        Navigator.of(context).pop();
        if (state.status == AuthStatus.completed) {
          AppToast.success('Đã cập nhật tài khoản.');
        }
      } else if (state.status == AuthStatus.conflict) {
        FocusScope.of(context).unfocus();
        final confirmed = await showAuthConflict(context, cubit.progress);
        if (!context.mounted) return;
        if (confirmed) {
          await cubit.confirmConflict();
        } else {
          cubit.declineConflict();
          _email.clear();
          _password.clear();
        }
      } else if (state.status == AuthStatus.failed &&
          state.failure != AuthFailure.wrongPassword &&
          state.failure != AuthFailure.invalidInput) {
        AppToast.error(_errorMessage(state.failure));
      }
    },
    builder: (context, state) {
      final cubit = context.read<AuthCubit>();
      final step = state.step;
      return PopScope(
        canPop:
            state.status == AuthStatus.completed ||
            state.status == AuthStatus.dismissed,
        onPopInvokedWithResult: (popped, _) {
          if (!popped) cubit.back();
        },
        child: Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.background,
            automaticallyImplyLeading: false,
            leading: IconButton(
              onPressed: state.status == AuthStatus.loading ? null : cubit.back,
              tooltip: 'Quay lại',
              icon: const Icon(
                LucideIcons.chevronLeft,
                color: AppColors.indigoDark,
              ),
            ),
            centerTitle: true,
            title: const LearningBrand(),
          ),
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 15, 20, 24),
                  children: [
                    SizedBox(
                      height: step == AuthStep.prompt ? 205 : 176,
                      width: double.infinity,
                      child: LearningArt(
                        step.illustration,
                        key: ValueKey(step.illustration),
                        placeholder: const Center(
                          child: TickerMode(
                            enabled: false,
                            child: ContentSkeleton(
                              blocks: [SkeletonBlock.card],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 13),
                    Text(
                      step.title,
                      textAlign: TextAlign.center,
                      style: _title(context),
                    ),
                    if (step != AuthStep.reset) ...[
                      const SizedBox(height: 8),
                      Text(
                        step == AuthStep.otp
                            ? 'Mã đã gửi tới ${state.email}, hết hạn sau 10 phút.'
                            : step.caption,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                    ],
                    const SizedBox(height: 24),
                    if (state.status == AuthStatus.loading)
                      const ContentSkeleton(
                        blocks: [SkeletonBlock.row, SkeletonBlock.row],
                      )
                    else
                      AutofillGroup(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          spacing: 12,
                          children: _form(context, cubit, state),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );

  List<Widget> _form(BuildContext context, AuthCubit cubit, AuthState state) {
    final step = state.step;
    if (step == AuthStep.prompt) {
      final reward = widget.reward;
      return [
        if (reward != null)
          Row(
            spacing: 12,
            children: [
              Expanded(child: _RewardCard('star', '+${reward.xp} XP')),
              Expanded(
                child: _RewardCard('streak', 'Streak\n${reward.streak} ngày'),
              ),
            ],
          ),
        const SizedBox(height: 8),
        _primary(
          'Tạo tài khoản',
          cubit.createAccount,
          icon: LucideIcons.userPlus,
        ),
        _muted('Để sau', cubit.dismiss),
      ];
    }

    final failure = state.failure;
    final invalidPassword = failure == AuthFailure.wrongPassword;
    final error = state.status == AuthStatus.failed
        ? _InlineError(
            message: _errorMessage(failure),
            retry: failure == AuthFailure.unavailable ? cubit.retry : null,
          )
        : null;
    final email = AuthFormField(
      controller: _email,
      label: 'Email',
      onChanged: cubit.clearFailure,
    );
    Widget password(
      AuthPasswordField field,
      TextEditingController controller,
      String label,
    ) => AuthFormField(
      controller: controller,
      label: label,
      password: true,
      hidden: !state.visible.contains(field),
      invalid: field == AuthPasswordField.password && invalidPassword,
      newPassword:
          field != AuthPasswordField.password || step != AuthStep.login,
      onVisibility: () => cubit.togglePassword(field),
      onChanged: cubit.clearFailure,
    );
    final otp = AuthOtpField(controller: _code, onChanged: cubit.clearFailure);
    switch (step) {
      case AuthStep.forgot:
        return [
          email,
          ?error,
          _primary('Gửi mã', () => cubit.requestReset(_email.text)),
          const Text(
            'Mã 6 số sẽ gửi tới email của bạn, hết hạn sau 10 phút.',
            textAlign: TextAlign.center,
          ),
        ];
      case AuthStep.otp:
      case AuthStep.resetOtp:
        return [
          otp,
          ?error,
          _codeAction(
            'Xác nhận',
            () => step == AuthStep.resetOtp
                ? cubit.verifyResetCode(_code.text)
                : cubit.verify(_code.text),
          ),
          Center(
            child: TextButton(
              onPressed: state.resendSeconds == 0 ? cubit.resend : null,
              child: Text(
                state.resendSeconds == 0
                    ? 'Chưa nhận được mã? Gửi lại'
                    : 'Chưa nhận được mã? Gửi lại sau ${state.resendSeconds} giây',
              ),
            ),
          ),
        ];
      case AuthStep.reset:
        return [
          password(AuthPasswordField.newPassword, _newPassword, 'Mật khẩu mới'),
          password(
            AuthPasswordField.confirmation,
            _confirmation,
            'Nhập lại mật khẩu mới',
          ),
          ?error,
          _primary(
            'Đổi mật khẩu',
            () => cubit.reset(_newPassword.text, _confirmation.text),
          ),
        ];
      case AuthStep.login:
      case AuthStep.link:
      case AuthStep.signup:
        final isLogin = step == AuthStep.login;
        return [
          if (step == AuthStep.link) ...[
            const Text(
              'Lưu tiến độ của tôi',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: cubit.existingAccount,
                child: const Text('Tôi đã có tài khoản'),
              ),
            ),
          ],
          email,
          password(AuthPasswordField.password, _password, 'Mật khẩu'),
          ?error,
          if (isLogin)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: cubit.forgotPassword,
                child: const Text('Quên mật khẩu?'),
              ),
            ),
          _primary(
            isLogin
                ? 'Đăng nhập'
                : step == AuthStep.link
                ? 'Lưu tiến độ'
                : 'Tạo tài khoản',
            () => cubit.submitEmail(_email.text, _password.text),
          ),
          if (googleAuthAvailable) ...[
            const Row(
              spacing: 12,
              children: [
                Expanded(child: Divider()),
                Text('Hoặc'),
                Expanded(child: Divider()),
              ],
            ),
            OutlinedButton.icon(
              onPressed: cubit.submitGoogle,
              icon: const LearningArt('auth_google', width: 25, height: 25),
              label: const Text('Tiếp tục với Google'),
            ),
          ],
          if (step == AuthStep.signup)
            TextButton(
              onPressed: cubit.existingAccount,
              child: const Text('Tôi đã có tài khoản'),
            ),
          TextButton(
            onPressed: cubit.dismiss,
            child: Text(
              isLogin ? 'Tiếp tục không cần đăng nhập' : 'Bỏ qua, để sau',
            ),
          ),
        ];
      case AuthStep.prompt:
        return const [];
    }
  }

  Widget _codeAction(String label, VoidCallback onPressed) =>
      ValueListenableBuilder(
        valueListenable: _code,
        builder: (context, value, _) =>
            _primary(label, value.text.length == 6 ? onPressed : null),
      );
}

bool get googleAuthAvailable => defaultTargetPlatform != TargetPlatform.iOS;

extension on AuthStep {
  String get illustration => switch (this) {
    AuthStep.login => 'auth_login',
    AuthStep.link || AuthStep.signup => 'auth_link',
    AuthStep.forgot => 'auth_forgot',
    AuthStep.reset => 'auth_reset',
    AuthStep.resetOtp => 'auth_reset_otp',
    AuthStep.otp => 'auth_otp',
    AuthStep.prompt => 'auth_prompt',
  };

  String get title => switch (this) {
    AuthStep.login => 'Đăng nhập',
    AuthStep.link => 'Lưu tiến độ của bạn',
    AuthStep.signup => 'Tạo tài khoản',
    AuthStep.forgot => 'Quên mật khẩu',
    AuthStep.reset => 'Đặt lại mật khẩu',
    AuthStep.otp || AuthStep.resetOtp => 'Nhập mã xác nhận',
    AuthStep.prompt => 'Tạo tài khoản để lưu tiến độ',
  };

  String get caption => switch (this) {
    AuthStep.login => 'Tiếp tục học và lưu tiến độ của bạn',
    AuthStep.link || AuthStep.signup =>
      'Liên kết email hoặc Google để giữ tiến độ và học trên nhiều máy.',
    AuthStep.forgot => 'Nhập email của bạn để nhận mã đặt lại mật khẩu.',
    AuthStep.resetOtp => 'Mã đã gửi tới email của bạn, hết hạn sau 10 phút.',
    AuthStep.prompt =>
      'Tiến độ được lưu vào tài khoản và vẫn giữ nguyên khi đổi máy.',
    AuthStep.otp || AuthStep.reset => '',
  };
}

TextStyle _title(BuildContext context) => Theme.of(context)
    .textTheme
    .headlineSmall!
    .copyWith(color: AppColors.text, fontWeight: FontWeight.w900);

Widget _primary(String label, VoidCallback? action, {IconData? icon}) =>
    LearningPrimaryButton(
      label: label,
      onPressed: action,
      icon: icon,
      showArrow: false,
    );

Widget _muted(String label, VoidCallback action) => FilledButton(
  onPressed: action,
  style: FilledButton.styleFrom(
    backgroundColor: AppColors.indigoSoft,
    foregroundColor: AppColors.text,
  ),
  child: Text(label),
);

String _errorMessage(AuthFailure? failure) => switch (failure) {
  AuthFailure.wrongPassword => 'Mật khẩu chưa đúng, vui lòng thử lại.',
  AuthFailure.notFound => 'Chưa tìm thấy tài khoản.',
  AuthFailure.identityInUse => 'Tài khoản đã được sử dụng.',
  AuthFailure.invalidCode => 'Mã xác nhận không đúng.',
  AuthFailure.expiredCode => 'Mã xác nhận đã hết hạn.',
  AuthFailure.invalidInput =>
    'Kiểm tra lại email hoặc mật khẩu. Mật khẩu mới cần ít nhất 8 ký tự.',
  _ => 'Không thể thực hiện lúc này. Vui lòng thử lại.',
};

class _InlineError extends StatelessWidget {
  const _InlineError({required this.message, this.retry});
  final String message;
  final VoidCallback? retry;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        spacing: 8,
        children: [
          const Icon(LucideIcons.circleAlert, color: AppColors.error, size: 17),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
      if (retry != null)
        TextButton(onPressed: retry, child: const Text('Thử lại')),
    ],
  );
}

class _RewardCard extends StatelessWidget {
  const _RewardCard(this.asset, this.label);
  final String asset;
  final String label;
  @override
  Widget build(BuildContext context) => LearningCard(
    tint: AppColors.indigoSoft,
    child: Column(
      spacing: 5,
      children: [
        LearningArt(asset, height: 53),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
      ],
    ),
  );
}

Future<bool> showAuthConflict(
  BuildContext context,
  GuestProgress progress,
) async =>
    await showModalBottomSheet<bool>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      builder: (context) => _AuthSheet(
        children: [
          const LearningArt('auth_conflict', height: 91),
          Text(
            'Đăng nhập vào tài khoản đã có?',
            textAlign: TextAlign.center,
            style: _title(context),
          ),
          Text(
            'Email/Google này đã thuộc một tài khoản khác. Tiến độ khách trên máy này '
            '(${progress.lessons} bài, ${progress.xp} XP) sẽ không được gộp.',
            textAlign: TextAlign.center,
          ),
          _AuthSheetActions(
            secondary: _muted(
              'Dùng email khác',
              () => Navigator.pop(context, false),
            ),
            primary: _primary('Đăng nhập', () => Navigator.pop(context, true)),
          ),
        ],
      ),
    ) ??
    false;

Future<void> showAuthDanger(BuildContext context, AuthDanger action) async {
  final create = await showModalBottomSheet<bool>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => BlocProvider(
      create: (_) => AuthCubit(sl<ManageAuth>())..requestDanger(action),
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStatus.completed) {
            Navigator.pop(context, false);
            AppToast.success(
              action == AuthDanger.signOut
                  ? 'Đã đăng xuất.'
                  : 'Đã xóa dữ liệu tài khoản mẫu.',
            );
          }
          if (state.status == AuthStatus.failed) {
            AppToast.error(_errorMessage(state.failure));
          }
        },
        builder: (context, state) {
          final cubit = context.read<AuthCubit>();
          final guest = cubit.progress.isGuest;
          return _AuthSheet(
            children: [
              Text(
                action == AuthDanger.signOut ? 'Đăng xuất?' : 'Xóa dữ liệu?',
                textAlign: TextAlign.center,
                style: _title(context),
              ),
              Text(
                guest
                    ? 'Bạn đang dùng tài khoản khách. Tiến độ sẽ mất và không khôi phục được. Tạo tài khoản để giữ lại?'
                    : 'Bạn có muốn tiếp tục thao tác này trên tài khoản mẫu?',
                textAlign: TextAlign.center,
              ),
              if (state.status == AuthStatus.loading)
                const ContentSkeleton(blocks: [SkeletonBlock.row])
              else ...[
                if (state.status == AuthStatus.failed)
                  _InlineError(
                    message: _errorMessage(state.failure),
                    retry: cubit.retry,
                  ),
                _AuthSheetActions(
                  secondary: _muted(
                    guest ? 'Tạo tài khoản' : 'Hủy',
                    () => Navigator.pop(context, guest),
                  ),
                  primary: _primary('Vẫn tiếp tục', cubit.confirmDanger),
                ),
              ],
            ],
          );
        },
      ),
    ),
  );
  if (create == true && context.mounted) {
    await AuthFlowPage.open(context, AuthStep.link);
  }
}

class _AuthSheet extends StatelessWidget {
  const _AuthSheet({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 13,
        children: children,
      ),
    ),
  );
}

class _AuthSheetActions extends StatelessWidget {
  const _AuthSheetActions({required this.primary, required this.secondary});
  final Widget primary;
  final Widget secondary;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, limits) {
      if (limits.maxWidth < 315 ||
          MediaQuery.textScalerOf(context).scale(14) > 20) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [secondary, primary],
        );
      }
      return Row(
        spacing: 10,
        children: [
          Expanded(child: secondary),
          Expanded(child: primary),
        ],
      );
    },
  );
}
