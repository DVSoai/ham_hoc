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
  const _ProfileStat(this.value, this.art, this.label);

  final String value;
  final String art;
  final String label;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 4,
      children: [
        LearningArt(art, width: 38, height: 38),
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.indigoDark,
            fontSize: 19,
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.textSecondary),
        ),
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
        const _ProfileStats(),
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

class _ProfileStats extends StatelessWidget {
  const _ProfileStats();

  @override
  Widget build(BuildContext context) {
    final statistics = context.select(
      (ActiveCourseCubit cubit) => cubit.preferences.statistics,
    );
    final available = context.select(
      (LearningPreviewCubit<ProfileContent> cubit) => cubit.state.isSuccess,
    );
    final learnedWords = context.select(
      (ActiveCourseCubit cubit) => cubit
          .preferences
          .courseSelection
          .activeCourse
          .enrollment
          .learnedWords,
    );
    return LearningCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _ProfileStat(
              '${statistics.accountXp} XP',
              'star',
              'Tổng XP',
            ),
          ),
          Expanded(
            child: _ProfileStat(
              '${statistics.streakDays} ngày',
              'streak',
              'Streak học',
            ),
          ),
          if (available)
            Expanded(
              child: _ProfileStat(
                '$learnedWords từ',
                'book_open',
                'Số từ đã học',
              ),
            ),
        ],
      ),
    );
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
                    child: _Badge(art: 'badge_streak', title: data.streakBadge),
                  ),
                  Expanded(
                    child: _Badge(art: 'badge_unit', title: data.unitBadge),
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
  const _Badge({required this.art, required this.title});
  final String art;
  final String title;

  @override
  Widget build(BuildContext context) => LearningCard(
    tint: AppColors.indigoSoft,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        SizedBox(
          height: 96,
          child: LearningArt(
            art,
            placeholder: const TickerMode(
              enabled: false,
              child: ContentSkeleton(blocks: [SkeletonBlock.row]),
            ),
          ),
        ),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ],
    ),
  );
}
