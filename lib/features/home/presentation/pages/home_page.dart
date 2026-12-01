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
import '../../domain/entities/home_content.dart';

class _Status extends StatelessWidget {
  const _Status(this.icon, this.value, this.color, this.description);

  final IconData icon;
  final String value;
  final Color color;
  final String description;

  @override
  Widget build(BuildContext context) => Semantics(
    label: description,
    excludeSemantics: true,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
      ],
    ),
  );
}

class _LessonStep extends StatelessWidget {
  const _LessonStep({
    required this.title,
    required this.icon,
    required this.route,
    required this.completed,
    required this.hasNext,
    required this.isCurrent,
  });

  final String title;
  final IconData icon;
  final PageRouteInfo? route;
  final bool completed;
  final bool hasNext;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    final destination = route;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 40,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 17,
                  backgroundColor: destination == null
                      ? AppColors.locked
                      : AppColors.indigoSoft,
                  child: Icon(
                    completed ? Icons.check_rounded : icon,
                    size: 18,
                    color: completed ? AppColors.success : AppColors.indigoDark,
                  ),
                ),
                if (hasNext)
                  const Expanded(
                    child: VerticalDivider(
                      width: 2,
                      thickness: 2,
                      color: AppColors.locked,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: LearningCard(
              highlight: isCurrent,
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(title),
                subtitle: completed ? const Text('Đã hoàn thành') : null,
                enabled: destination != null,
                trailing: destination == null
                    ? null
                    : const Icon(Icons.chevron_right),
                onTap: switch (destination) {
                  null => null,
                  HangulRoute() => () => context.tabsRouter.setActiveIndex(
                    context.tabsRouter.stack.indexWhere(
                      (page) =>
                          page.routeData.name == AppRouter.alphabetTab.name,
                    ),
                  ),
                  _ => () => context.router.root.push(destination),
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => LearningPreview<HomeContent>(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: BaseAppBar(
            showLeading: false,
            centerTitle: false,
            customTitle: const Row(
              children: [
                BookLogo(size: 38),
                SizedBox(width: 10),
                Text('Ham Học'),
              ],
            ),
            actions: [
              IconButton(
                tooltip: 'Thiết lập lộ trình',
                icon: const Icon(Icons.tune_rounded),
                onPressed: () =>
                    context.router.root.push(const OnboardingRoute()),
              ),
            ],
          ),
          useSafeArea: true,
          body: LearningContent<HomeContent>.preview(
            const [
              SkeletonBlock.heading,
              SkeletonBlock.tiles,
              SkeletonBlock.row,
              SkeletonBlock.card,
              SkeletonBlock.row,
              SkeletonBlock.row,
              SkeletonBlock.row,
            ],
            (data) => [
              LearningHeading(data.greeting),
              Wrap(
                spacing: 8,
                runSpacing: 10,
                children: [
                  _Status(
                    Icons.local_fire_department_rounded,
                    '${data.streakDays} ngày',
                    AppColors.streak,
                    'Streak ${data.streakDays} ngày',
                  ),
                  _Status(
                    Icons.favorite_rounded,
                    '${data.hearts} Tim',
                    AppColors.error,
                    '${data.hearts} Tim',
                  ),
                  _Status(
                    Icons.bolt_rounded,
                    '${data.xp} XP',
                    AppColors.xp,
                    '${data.xp} XP',
                  ),
                  _Status(
                    Icons.diamond_outlined,
                    '${data.gems} Gem',
                    AppColors.indigo,
                    '${data.gems} Gem',
                  ),
                ],
              ),
              LearningCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Mục tiêu hôm nay • ${data.todayXp}/${data.goalXp} XP',
                    ),
                    SizedBox(height: 10),
                    LearningProgress(
                      value: data.todayXp / data.goalXp,
                      label: 'Hôm nay ${data.todayXp}/${data.goalXp} XP',
                    ),
                  ],
                ),
              ),
              LearningCard(
                highlight: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.language,
                      style: TextStyle(
                        color: AppColors.korean,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    LearningHeading(data.level),
                    SizedBox(height: 8),
                    Text(
                      'Unit ${data.unit} • ${data.unitName} • ${data.unitCompleted}/${data.unitTotal}',
                    ),
                    SizedBox(height: 8),
                    LearningProgress(
                      value: data.unitCompleted / data.unitTotal,
                      label:
                          'Tiến độ Unit ${data.unit} ${data.unitName}: ${data.unitCompleted}/${data.unitTotal}',
                    ),
                  ],
                ),
              ),
              const LearningHeading('Lộ trình học'),
              for (final (index, entry) in data.path.indexed)
                _LessonStep(
                  title: entry.title,
                  icon: _pathIcon(entry.destination),
                  route: _pathRoute(entry.destination),
                  completed: index < data.unitCompleted,
                  isCurrent: index == data.unitCompleted,
                  hasNext: index < data.path.length - 1,
                ),
              const LearningHeading('Công cụ học'),
              LearningCard(
                child: Column(
                  children: [
                    LearningActionTile(
                      icon: Icons.translate,
                      label: 'Bảng Pinyin',
                      onTap: () =>
                          context.router.root.push(const PinyinRoute()),
                    ),
                    LearningActionTile(
                      icon: Icons.draw_outlined,
                      label: 'Luyện viết',
                      onTap: () =>
                          context.router.root.push(const WritingRoute()),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

IconData _pathIcon(LearningPathDestination? destination) =>
    switch (destination) {
      LearningPathDestination.alphabet => Icons.translate_rounded,
      LearningPathDestination.vocabulary => Icons.abc_rounded,
      LearningPathDestination.grammar => Icons.subject_rounded,
      LearningPathDestination.practice => Icons.quiz_outlined,
      LearningPathDestination.story => Icons.forum_outlined,
      LearningPathDestination.review => Icons.style_outlined,
      null => Icons.lock_outline,
    };

PageRouteInfo? _pathRoute(LearningPathDestination? destination) =>
    switch (destination) {
      LearningPathDestination.alphabet => const HangulRoute(),
      LearningPathDestination.vocabulary => const VocabularyRoute(),
      LearningPathDestination.grammar => const GrammarRoute(),
      LearningPathDestination.practice => LessonPlayerRoute(),
      LearningPathDestination.story => const StoryRoute(),
      LearningPathDestination.review => const FlashcardRoute(),
      null => null,
    };
