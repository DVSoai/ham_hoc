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
        Icon(icon, color: color),
        Text(label, textAlign: TextAlign.center),
        if (subtitle case final text?) Text(text, textAlign: TextAlign.center),
      ],
    ),
  );
}

class _Settings extends StatelessWidget {
  const _Settings();

  @override
  Widget build(BuildContext context) => LearningCard(
    child: Column(
      children: [
        LearningActionTile(
          icon: Icons.track_changes,
          label: 'Mục tiêu ngày',
          subtitle: '20 XP',
          onTap: () => context.router.root.push(const DailyGoalRoute()),
        ),
        LearningActionTile(
          icon: Icons.notifications_outlined,
          label: 'Nhắc nhở',
          subtitle: '20:00',
          onTap: () => context.router.root.push(const DailyGoalRoute()),
        ),
        LearningActionTile(
          icon: Icons.translate,
          label: 'Ngôn ngữ',
          subtitle: 'Tiếng Hàn',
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
  Widget build(BuildContext context) => LearningPreview(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: const BaseAppBar(title: 'Hồ sơ cá nhân'),
          useSafeArea: true,
          body: const LearningContent.preview(
            [
              SkeletonBlock.row,
              SkeletonBlock.tiles,
              SkeletonBlock.heading,
              SkeletonBlock.pair,
              SkeletonBlock.heading,
              SkeletonBlock.card,
            ],
            [
              Row(
                children: [
                  CircleAvatar(
                    radius: 38,
                    backgroundColor: AppColors.indigoSoft,
                    child: Icon(
                      Icons.person,
                      size: 38,
                      color: AppColors.indigo,
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(child: LearningHeading('Bạn học')),
                ],
              ),
              LearningCard(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _ProfileStat('120 XP', Icons.bolt, AppColors.xp),
                    _ProfileStat(
                      '3 ngày',
                      Icons.local_fire_department,
                      AppColors.streak,
                      subtitle: 'Streak',
                    ),
                    _ProfileStat(
                      '12 từ',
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
                      title: 'Chăm chỉ 3 ngày',
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _Badge(
                      icon: Icons.workspace_premium,
                      color: AppColors.indigo,
                      title: 'Hoàn thành Unit 1',
                    ),
                  ),
                ],
              ),
              LearningHeading('Cài đặt'),
              _Settings(),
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
        Icon(icon, color: color, size: 42),
        const SizedBox(height: 8),
        Text(title, textAlign: TextAlign.center),
      ],
    ),
  );
}
