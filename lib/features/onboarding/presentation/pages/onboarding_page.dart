import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../shared/presentation/course/active_course_cubit.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../app/router/app_router.dart';
import '../bloc/onboarding_cubit.dart';
import '../bloc/onboarding_state.dart';
import '../../../../shared/presentation/course/course_style.dart';
import '../../../../shared/domain/entities/course.dart';
import '../../domain/entities/onboarding_content.dart';

@RoutePage()
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => OnboardingCubit(context.read<ActiveCourseCubit>()),
    child: BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        final cubit = context.read<OnboardingCubit>();
        return LearningPreview<OnboardingContent>(
          child: AppBackground(
            color: AppColors.background,
            backgroundPainter: const LearningWaves(),
            child: BaseScaffold(
              configs: BaseScaffoldConfigs(
                appBar: BaseAppBar(
                  leading: IconButton(
                    tooltip: 'Quay lại',
                    color: AppColors.indigo,
                    icon: const Icon(LucideIcons.chevronLeft, size: 24),
                    onPressed: () async {
                      final router = context.router;
                      if (!await router.maybePop() && context.mounted) {
                        router.replace(const SplashRoute());
                      }
                    },
                  ),
                ),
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
                    const Center(child: BookLogo(size: 112)),
                    const Center(
                      child: Text(
                        'Ham Học',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 23,
                          color: AppColors.indigo,
                        ),
                      ),
                    ),
                    Text(
                      data.tagline,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 6,
                      children: [
                        for (var step = 1; step <= data.totalSteps; step++)
                          DecoratedBox(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: step == data.step
                                  ? AppColors.indigo
                                  : AppColors.indigo.withAlpha(64),
                            ),
                            child: const SizedBox.square(dimension: 9),
                          ),
                      ],
                    ),
                    Center(
                      child: LearningChip(
                        'Bước ${data.step}/${data.totalSteps}',
                      ),
                    ),
                    const Center(
                      child: SizedBox(
                        width: 290,
                        child: LearningHeading(
                          'Bạn muốn học ngôn ngữ nào?',
                          color: AppColors.indigo,
                          centered: true,
                        ),
                      ),
                    ),
                    const Text(
                      'Chọn một ngôn ngữ để bắt đầu hành trình học tập của bạn nhé!',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                    for (final option in Course.values.where(
                      (course) => course.status != CourseStatus.draft,
                    ))
                      LearningChoice(
                        label: option.label,
                        icon: LucideIcons.languages,
                        iconColor: option.color,
                        subtitle: option.isAvailable
                            ? option.englishLabel
                            : 'Sắp ra mắt',
                        leading: LearningFlag(option.flag),
                        minHeight: 70,
                        selected: state.selectedCourse == option,
                        onTap: option.isAvailable
                            ? () => cubit.select(option)
                            : null,
                      ),
                  ],
                ),
                bottomNavigationBar: LearningFooter<OnboardingContent>(
                  child: LearningPrimaryButton(
                    onPressed: () {
                      cubit.proceed();
                      context.router.push(const PlacementRoute());
                    },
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
