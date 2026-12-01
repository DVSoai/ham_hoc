import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/onboarding_cubit.dart';

const _languages = [
  (LearningLanguage.english, 'Tiếng Anh', AppColors.english, 'EN'),
  (LearningLanguage.korean, 'Tiếng Hàn', AppColors.korean, 'KO'),
  (LearningLanguage.chinese, 'Tiếng Trung', AppColors.chinese, 'ZH'),
];

@RoutePage()
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => OnboardingCubit(),
    child: BlocBuilder<OnboardingCubit, LearningLanguage>(
      builder: (context, state) {
        final cubit = context.read<OnboardingCubit>();
        return AppBackground(
          child: BaseScaffold(
            configs: BaseScaffoldConfigs(
              appBar: const BaseAppBar(title: 'Bước 1/3'),
              useSafeArea: true,
              body: LearningContent([
                const LearningProgress(value: 1 / 3, label: 'Bước 1/3'),
                const SizedBox(height: 12),
                const BookLogo(size: 100),
                const LearningHeading('Bạn muốn học ngôn ngữ nào?'),
                for (final (language, label, color, code) in _languages)
                  LearningChoice(
                    label: label,
                    icon: Icons.language_rounded,
                    iconColor: color,
                    subtitle: code,
                    selected: state == language,
                    onTap: () => cubit.select(language),
                  ),
              ]),
              bottomNavigationBar: LearningFooter(
                child: FilledButton(
                  onPressed: () => context.router.push(const PlacementRoute()),
                  child: const Text('Tiếp tục'),
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}
