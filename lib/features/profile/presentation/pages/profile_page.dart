import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/profile_content.dart';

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
  const _Settings(this.data);

  final ProfileContent data;

  @override
  Widget build(BuildContext context) => LearningCard(
    child: Column(
      children: [
        LearningActionTile(
          icon: Icons.track_changes,
          label: 'Mục tiêu ngày',
          subtitle: '${data.goalXp} XP',
          onTap: () =>
              context.router.root.push(DailyGoalRoute(showXpSettings: true)),
        ),
        LearningActionTile(
          icon: Icons.notifications_outlined,
          label: 'Nhắc nhở',
          subtitle: data.reminderTime,
          onTap: () =>
              context.router.root.push(DailyGoalRoute(showXpSettings: true)),
        ),
        LearningActionTile(
          icon: Icons.translate,
          label: 'Ngôn ngữ',
          subtitle: data.language,
          onTap: () => context.router.root.push(const OnboardingRoute()),
        ),
      ],
    ),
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
                  Icons.settings_outlined,
                  color: AppColors.indigoDark,
                ),
                onPressed: () =>
                    context.router.root.push(const SettingsRoute()),
              ),
            ],
          ),
          useSafeArea: true,
          body: LearningContent<ProfileContent>.preview(
            const [
              SkeletonBlock.row,
              SkeletonBlock.tiles,
              SkeletonBlock.heading,
              SkeletonBlock.pair,
              SkeletonBlock.heading,
              SkeletonBlock.card,
            ],
            (data) => [
              const LearningHeading('Hồ sơ cá nhân', centered: true),
              Row(
                children: [
                  const ClipOval(
                    child: LearningArt(
                      'profile',
                      width: 87,
                      height: 87,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        LearningHeading(data.name),
                        const SizedBox(height: 5),
                        const LearningChip('Người học tích cực'),
                      ],
                    ),
                  ),
                ],
              ),
              LearningCard(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _ProfileStat('${data.xp} XP', Icons.bolt, AppColors.xp),
                    _ProfileStat(
                      '${data.streakDays} ngày',
                      Icons.local_fire_department,
                      AppColors.streak,
                      subtitle: 'Streak học',
                    ),
                    _ProfileStat(
                      '${data.words} từ',
                      Icons.book_outlined,
                      AppColors.indigo,
                    ),
                  ],
                ),
              ),
              LearningHeading('Huy hiệu đã đạt'),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _Badge(
                      icon: Icons.local_fire_department,
                      color: AppColors.streak,
                      title: data.streakBadge,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _Badge(
                      icon: Icons.workspace_premium,
                      color: AppColors.indigo,
                      title: data.unitBadge,
                    ),
                  ),
                ],
              ),
              LearningHeading('Cài đặt'),
              _Settings(data),
            ],
          ),
        ),
      ),
    ),
  );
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
          icon == Icons.local_fire_department ? 'badge_streak' : 'badge_unit',
          height: 70,
        ),
        const SizedBox(height: 8),
        Text(title, textAlign: TextAlign.center),
      ],
    ),
  );
}

String _profileArt(IconData icon) => icon == Icons.bolt
    ? 'star'
    : icon == Icons.local_fire_department
    ? 'streak'
    : 'book_open';
