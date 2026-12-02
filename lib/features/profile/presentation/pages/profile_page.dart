import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../shared/presentation/course/active_course_cubit.dart';
import '../../../../shared/presentation/course/active_course_state.dart';
import '../../../../shared/presentation/course/course_style.dart';

import '../../../../common/widgets/content_loading.dart';
import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../app/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/profile_content.dart';
import '../../../../shared/presentation/bloc/learning_preview_cubit.dart';
import '../../../../shared/presentation/bloc/learning_preview_state.dart';

class _ProfileStat extends StatelessWidget {
  const _ProfileStat(this.label, this.icon, this.color, {this.subtitle});

  final String label;
  final IconData icon;
  final Color color;
  final String? subtitle;

  @override
  Widget build(BuildContext context) => Flexible(
    child: Column(
      children: [
        LearningArt(_profileArt(icon), width: 38, height: 38),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: color,
            fontSize: 19,
            fontWeight: FontWeight.w800,
          ),
        ),
        if (subtitle case final text?) Text(text, textAlign: TextAlign.center),
      ],
    ),
  );
}

class _Settings extends StatelessWidget {
  const _Settings();

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<ActiveCourseCubit, ActiveCourseState>(
        builder: (context, state) {
          final preferences = state.preferences!;
          final time = TimeOfDay(
            hour: preferences.settings.reminderMinutes ~/ 60,
            minute: preferences.settings.reminderMinutes % 60,
          );
          return LearningCard(
            child: Column(
              children: [
                LearningActionTile(
                  icon: LucideIcons.target,
                  label: 'Mục tiêu ngày',
                  subtitle: '${preferences.settings.goalXp} XP',
                  onTap: () => context.router.root.push(
                    DailyGoalRoute(showXpSettings: true),
                  ),
                ),
                LearningActionTile(
                  icon: LucideIcons.bell,
                  label: 'Nhắc nhở',
                  subtitle: preferences.settings.reminders
                      ? MaterialLocalizations.of(
                          context,
                        ).formatTimeOfDay(time, alwaysUse24HourFormat: true)
                      : 'Đã tắt',
                  onTap: () => context.router.root.push(
                    DailyGoalRoute(showXpSettings: true),
                  ),
                ),
                LearningActionTile(
                  icon: LucideIcons.languages,
                  label: 'Ngôn ngữ',
                  subtitle:
                      preferences.courseSelection.activeCourse.course.label,
                  onTap: () =>
                      context.router.root.push(const OnboardingRoute()),
                ),
              ],
            ),
          );
        },
      );
}

@RoutePage()
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) => LearningPreview<ProfileContent>(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      backgroundPainter: const LearningWaves(),
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: BaseAppBar(
            customTitle: const LearningBrand(),
            actions: [
              IconButton(
                tooltip: 'Cài đặt',
                icon: const Icon(
                  LucideIcons.settings,
                  color: AppColors.indigoDark,
                ),
                onPressed: () =>
                    context.router.root.push(const SettingsRoute()),
              ),
            ],
          ),
          useSafeArea: true,
          body: const _ProfileBody(),
        ),
      ),
    ),
  );
}

class _ProfileBody extends StatelessWidget {
  const _ProfileBody();

  @override
  Widget build(BuildContext context) {
    final statistics = context.select(
      (ActiveCourseCubit cubit) => cubit.preferences.statistics,
    );
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        const LearningHeading('Hồ sơ cá nhân', centered: true),
        const SizedBox(height: 12),
        const Row(
          children: [
            ClipOval(
              child: LearningArt(
                'profile',
                width: 87,
                height: 87,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LearningHeading('Bạn học'),
                  SizedBox(height: 5),
                  LearningChip('Người học tích cực'),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        LearningCard(
          child: Row(
            children: [
              _ProfileStat(
                '${statistics.accountXp} XP',
                LucideIcons.zap,
                AppColors.xp,
              ),
              _ProfileStat(
                '${statistics.streakDays} ngày',
                LucideIcons.flame,
                AppColors.streak,
                subtitle: 'Streak học',
              ),
              const _CourseWords(),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const _CourseStatistics(),
        const SizedBox(height: 12),
        const LearningHeading('Cài đặt'),
        const SizedBox(height: 12),
        const _Settings(),
      ],
    );
  }
}

class _CourseWords extends StatelessWidget {
  const _CourseWords();

  @override
  Widget build(BuildContext context) {
    final available = context.select(
      (LearningPreviewCubit<ProfileContent> cubit) => cubit.state.isSuccess,
    );
    if (!available) return const SizedBox.shrink();
    final learnedWords = context.select(
      (ActiveCourseCubit cubit) => cubit
          .preferences
          .courseSelection
          .activeCourse
          .enrollment
          .learnedWords,
    );
    return _ProfileStat('$learnedWords từ', LucideIcons.book, AppColors.indigo);
  }
}

class _CourseStatistics extends StatelessWidget {
  const _CourseStatistics();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<
      LearningPreviewCubit<ProfileContent>,
      LearningPreviewState<ProfileContent>
    >(
      builder: (context, state) {
        if (state.isUnavailable) return const ContentUnavailable();
        if (state.isFailure) {
          return ContentLoadError(
            message: state.error!,
            onRetry: context.read<LearningPreviewCubit<ProfileContent>>().load,
          );
        }
        if (state.data case final data? when state.isSuccess) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 12,
            children: [
              const LearningHeading('Huy hiệu đã đạt'),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 12,
                children: [
                  Expanded(
                    child: _Badge(
                      icon: LucideIcons.flame,
                      color: AppColors.streak,
                      title: data.streakBadge,
                    ),
                  ),
                  Expanded(
                    child: _Badge(
                      icon: LucideIcons.award,
                      color: AppColors.indigo,
                      title: data.unitBadge,
                    ),
                  ),
                ],
              ),
            ],
          );
        }
        return const ContentSkeleton(
          blocks: [SkeletonBlock.heading, SkeletonBlock.pair],
        );
      },
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.icon, required this.color, required this.title});
  final IconData icon;
  final Color color;
  final String title;

  @override
  Widget build(BuildContext context) => LearningCard(
    child: Column(
      children: [
        LearningArt(
          icon == LucideIcons.flame ? 'badge_streak' : 'badge_unit',
          height: 70,
        ),
        const SizedBox(height: 8),
        Text(title, textAlign: TextAlign.center),
      ],
    ),
  );
}

String _profileArt(IconData icon) => icon == LucideIcons.zap
    ? 'star'
    : icon == LucideIcons.flame
    ? 'streak'
    : 'book_open';
