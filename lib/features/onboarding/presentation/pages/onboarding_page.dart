import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/router/app_router.dart';
import '../bloc/onboarding_cubit.dart';
import '../bloc/onboarding_state.dart';
import '../models/learning_language.dart';
import '../../domain/entities/onboarding_content.dart';

@RoutePage()
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => OnboardingCubit(),
    child: BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        final cubit = context.read<OnboardingCubit>();
        return LearningPreview<OnboardingContent>(
          child: AppBackground(
            gradient: AppTheme.learningBackground,
            backgroundPainter: const LearningWaves(),
            child: BaseScaffold(
              configs: BaseScaffoldConfigs(
                appBar: const BaseAppBar(showLeading: true),
                useSafeArea: true,
                body: LearningContent<OnboardingContent>.preview(
                  const [
                    SkeletonBlock.logo,
                    SkeletonBlock.heading,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                  ],
                  (data) => [
                    const Center(child: BookLogo(size: 100)),
                    const Center(
                      child: Text(
                        'Ham Học',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 23,
                          color: AppColors.indigoDark,
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 6,
                      children: [
                        for (var step = 1; step <= data.totalSteps; step++)
                          Icon(
                            Icons.circle,
                            size: 7,
                            color: step == data.step
                                ? AppColors.indigo
                                : AppColors.indigoSoft,
                          ),
                      ],
                    ),
                    Center(
                      child: LearningChip(
                        'Bước ${data.step}/${data.totalSteps}',
                      ),
                    ),
                    const LearningHeading(
                      'Bạn muốn học ngôn ngữ nào?',
                      centered: true,
                    ),
                    const Text(
                      'Chọn một ngôn ngữ để bắt đầu hành trình học tập của bạn nhé!',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                    for (final option in LearningLanguage.values)
                      LearningChoice(
                        label: option.label,
                        icon: Icons.language_rounded,
                        iconColor: option.color,
                        subtitle: option.englishLabel,
                        leading: LearningFlag(option.flag),
                        minHeight: 61,
                        selected: state.selectedLanguage == option,
                        onTap: () => cubit.select(option),
                      ),
                  ],
                ),
                bottomNavigationBar: LearningFooter<OnboardingContent>(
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
