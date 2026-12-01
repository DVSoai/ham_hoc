import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/learning_navigation.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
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
        ListTile(
          leading: const Icon(Icons.track_changes),
          title: const Text('Mục tiêu ngày'),
          subtitle: const Text('20 XP'),
          onTap: () => context.router.push(const DailyGoalRoute()),
        ),
        ListTile(
          leading: const Icon(Icons.notifications_outlined),
          title: const Text('Nhắc nhở'),
          subtitle: const Text('20:00'),
          onTap: () => context.router.push(const DailyGoalRoute()),
        ),
        ListTile(
          leading: const Icon(Icons.translate),
          title: const Text('Ngôn ngữ'),
          subtitle: const Text('Tiếng Hàn'),
          onTap: () => context.router.push(const OnboardingRoute()),
        ),
      ],
    ),
  );
}

@RoutePage()
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) => AppBackground(
    child: BaseScaffold(
      configs: BaseScaffoldConfigs(
        appBar: const BaseAppBar(title: 'Hồ sơ'),
        useSafeArea: true,
        body: const LearningContent([
          CircleAvatar(
            radius: 38,
            backgroundColor: AppColors.indigoSoft,
            child: Icon(Icons.person, size: 38, color: AppColors.indigo),
          ),
          Center(child: LearningHeading('Bạn học')),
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
                _ProfileStat('12 từ', Icons.book_outlined, AppColors.indigo),
              ],
            ),
          ),
          LearningHeading('Huy hiệu'),
          LearningCard(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(
                    Icons.local_fire_department,
                    color: AppColors.streak,
                  ),
                  title: Text('Chăm chỉ 3 ngày'),
                ),
                ListTile(
                  leading: Icon(Icons.workspace_premium, color: AppColors.xp),
                  title: Text('Hoàn thành Unit 1'),
                ),
              ],
            ),
          ),
          LearningHeading('Cài đặt'),
          _Settings(),
        ]),
        bottomNavigationBar: const LearningNavigation(
          activeTab: LearningTab.profile,
        ),
      ),
    ),
  );
}
