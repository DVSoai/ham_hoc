import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/di/injector.dart';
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
    create: (_) => sl<OnboardingCubit>(),
    child: BlocBuilder<OnboardingCubit, LearningLanguage>(
      builder: (context, state) {
        final cubit = context.read<OnboardingCubit>();
        return LearningPreview(
          child: AppBackground(
            gradient: AppTheme.learningBackground,
            child: BaseScaffold(
              configs: BaseScaffoldConfigs(
                appBar: const BaseAppBar(showLeading: true),
                useSafeArea: true,
                body: LearningContent.preview(
                  const [
                    SkeletonBlock.logo,
                    SkeletonBlock.heading,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                  ],
                  [
                    const SizedBox(height: 12),
                    const BookLogo(size: 96),
                    const Center(
                      child: Text(
                        'Ham Học',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                    const Center(child: LearningChip('Bước 1/3')),
                    const LearningHeading(
                      'Bạn muốn học ngôn ngữ nào?',
                      centered: true,
                    ),
                    for (final (language, label, color, code) in _languages)
                      LearningChoice(
                        label: label,
                        icon: Icons.language_rounded,
                        iconColor: color,
                        subtitle: code,
                        selected: state == language,
                        onTap: () => cubit.select(language),
                      ),
                  ],
                ),
                bottomNavigationBar: LearningFooter(
                  child: LearningPrimaryButton(
                    onPressed: () =>
                        context.router.push(const PlacementRoute()),
                    label: 'Tiếp tục',
                  ),
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}
