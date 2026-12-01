import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/splash_content.dart';

@RoutePage()
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) => LearningPreview<SplashContent>(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      backgroundPainter: const LearningWaves(),
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: const BaseAppBar(showLeading: false),
          useSafeArea: true,
          body: LearningContent<SplashContent>.preview(
            const [
              SkeletonBlock.logo,
              SkeletonBlock.heading,
              SkeletonBlock.largeCard,
            ],
            (data) => [
              const Center(child: BookLogo(size: 110)),
              const LearningHeading('Ham Học', centered: true),
              Text(
                data.tagline,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const AspectRatio(
                aspectRatio: .85,
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(24)),
                  child: CustomPaint(
                    painter: LearningLandscape(),
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: LearningArt('boy', width: 225, height: 240),
                    ),
                  ),
                ),
              ),
            ],
          ),
          bottomNavigationBar: LearningFooter<SplashContent>(
            child: LearningPrimaryButton(
              label: 'Bắt đầu học',
              onPressed: () => context.router.push(const OnboardingRoute()),
            ),
          ),
        ),
      ),
    ),
  );
}
