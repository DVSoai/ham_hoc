import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../shared/presentation/course/active_course_cubit.dart';
import '../../../../shared/presentation/course/course_style.dart';
import '../../../../shared/domain/repositories/learning_preferences_repository.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/app_toast.dart';
import '../../../../shared/domain/entities/course.dart';
import 'regional_home.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../app/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/home_content.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<ActiveCourseCubit, LearningPreferences>(
        builder: (context, preferences) {
          final course = preferences.activeCourse.course;
          return course == Course.korean
              ? const _KoreanHome()
              : RegionalHome(preferences, key: ValueKey(course.code));
        },
      );
}

class _KoreanHome extends StatelessWidget {
  const _KoreanHome();

  @override
  Widget build(BuildContext context) => LearningPreview<HomeContent>(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      backgroundPainter: const LearningWaves(),
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: BaseAppBar(
            showLeading: false,
            centerTitle: false,
            customTitle: const LearningBrand(),
            actions: [
              IconButton(
                tooltip: 'Thiết lập lộ trình',
                icon: const Badge(
                  smallSize: 8,
                  child: Icon(LucideIcons.bell, color: AppColors.indigoDark),
                ),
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
            (data) {
              final enrollment = context
                  .watch<ActiveCourseCubit>()
                  .state
                  .activeCourse
                  .enrollment;
              return [
                LearningHeading(data.greeting),
                _HomeProgress(data),

                LearningCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 143,
                        width: double.infinity,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            const CustomPaint(painter: LearningLandscape()),
                            const Align(
                              alignment: Alignment.bottomRight,
                              child: LearningArt(
                                'korea',
                                width: 237,
                                height: 132,
                              ),
                            ),
                            Positioned(
                              top: 12,
                              left: 12,
                              child:
                                  BlocBuilder<
                                    ActiveCourseCubit,
                                    LearningPreferences
                                  >(
                                    builder: (_, preferences) => LearningChip(
                                      preferences.activeCourse.course.label,
                                    ),
                                  ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Unit ${data.unit} · ${data.unitName}',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge,
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Mở lộ trình học',
                                  icon: const Icon(
                                    LucideIcons.playCircle,
                                    color: AppColors.indigo,
                                    size: 37,
                                  ),
                                  onPressed: () => context.router.root.push(
                                    const LearningPathRoute(),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              'Bài ${enrollment.completedLessons}/${data.unitTotal}',
                            ),
                            const SizedBox(height: 6),
                            LearningProgress(
                              value:
                                  enrollment.completedLessons / data.unitTotal,
                              label: 'Tiến độ bài học',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                for (final (index, entry)
                    in data.path.take(data.unitTotal).indexed)
                  LearningCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    highlight: entry.status == LessonStatus.current,
                    tint: switch (entry.status) {
                      LessonStatus.completed => AppColors.success.withAlpha(17),
                      LessonStatus.locked => AppColors.locked.withAlpha(85),
                      _ => null,
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: switch (entry.status) {
                            LessonStatus.locked => const Icon(LucideIcons.lock),
                            LessonStatus.completed => const Icon(
                              LucideIcons.checkCircle2,
                              color: AppColors.success,
                            ),
                            _ => const LearningArt(
                              'star',
                              width: 38,
                              height: 38,
                            ),
                          },
                          title: Text('Bài ${index + 1} · ${entry.title}'),
                          subtitle: switch (entry.status) {
                            LessonStatus.completed => const Text('Hoàn thành'),
                            LessonStatus.locked => const Text('Chưa mở khóa'),
                            _ => null,
                          },
                          onTap: entry.status == LessonStatus.locked
                              ? () => AppToast.info(
                                  'Bài ${index + 1} chưa mở khóa. Hãy hoàn thành bài trước.',
                                )
                              : () => _openStep(context, entry.destination),
                          trailing: entry.status == LessonStatus.available
                              ? const Icon(
                                  LucideIcons.playCircle,
                                  color: AppColors.indigo,
                                )
                              : null,
                        ),
                        if (entry.status == LessonStatus.current) ...[
                          LearningPrimaryButton(
                            label: 'Bắt đầu học',
                            onPressed: () =>
                                _openStep(context, entry.destination),
                          ),
                          const SizedBox(height: 5),
                        ],
                      ],
                    ),
                  ),
                TextButton(
                  onPressed: () =>
                      context.router.root.push(const LearningPathRoute()),
                  child: const Text('Lộ trình học'),
                ),
                LearningCard(
                  child: Column(
                    children: [
                      for (final entry
                          in data.path
                              .skip(data.unitTotal)
                              .where((entry) => entry.destination != null))
                        LearningActionTile(
                          label: entry.title,
                          icon: _pathIcon(entry.destination),
                          onTap: () => context.router.root.push(
                            _pathRoute(entry.destination)!,
                          ),
                        ),
                      LearningActionTile(
                        label: 'Bảng Hangul',
                        icon: LucideIcons.languages,
                        onTap: () => context.tabsRouter.setActiveIndex(1),
                      ),
                    ],
                  ),
                ),
              ];
            },
          ),
        ),
      ),
    ),
  );
}

IconData _pathIcon(LearningPathDestination? destination) =>
    switch (destination) {
      LearningPathDestination.alphabet => LucideIcons.languages,
      LearningPathDestination.vocabulary => LucideIcons.caseSensitive,
      LearningPathDestination.grammar => LucideIcons.alignLeft,
      LearningPathDestination.practice => LucideIcons.listChecks,
      LearningPathDestination.story => LucideIcons.messagesSquare,
      LearningPathDestination.review => LucideIcons.layers,
      null => LucideIcons.lock,
    };

PageRouteInfo? _pathRoute(LearningPathDestination? destination) =>
    switch (destination) {
      LearningPathDestination.alphabet => const AlphabetHubRoute(),
      LearningPathDestination.vocabulary => const VocabularyRoute(),
      LearningPathDestination.grammar => const GrammarRoute(),
      LearningPathDestination.practice => LessonPlayerRoute(),
      LearningPathDestination.story => const StoryRoute(),
      LearningPathDestination.review => const FlashcardRoute(),
      null => null,
    };

void _openStep(BuildContext context, LearningPathDestination? destination) {
  if (destination == LearningPathDestination.alphabet) {
    context.tabsRouter.setActiveIndex(1);
    return;
  }
  final route = _pathRoute(destination);
  if (route != null) context.router.root.push(route);
}

class _HomeProgress extends StatelessWidget {
  const _HomeProgress(this.data);

  final HomeContent data;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<ActiveCourseCubit, LearningPreferences>(
        builder: (context, preferences) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final columns =
                    constraints.maxWidth >= 330 &&
                        MediaQuery.textScalerOf(context).scale(14) <= 17
                    ? 4
                    : 2;
                const gap = 6.0;
                return GridView.count(
                  crossAxisCount: columns,
                  crossAxisSpacing: gap,
                  mainAxisSpacing: gap,
                  mainAxisExtent: 88,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    _HomeStat(
                      label: 'Streak',
                      value: '${preferences.streakDays} ngày',
                      art: 'streak',
                    ),
                    _HomeStat(
                      label: 'Tim',
                      value: '${data.hearts}',
                      art: 'heart',
                    ),
                    _HomeStat(
                      label: 'XP',
                      value: '${preferences.accountXp}',
                      art: 'star',
                    ),
                    _HomeStat(label: 'Gem', value: '${data.gems}', art: 'gem'),
                  ],
                );
              },
            ),
            LearningCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 8,
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    spacing: 12,
                    children: [
                      Text(
                        'Mục tiêu hôm nay',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text('${data.todayXp} / ${preferences.goalXp} XP'),
                    ],
                  ),
                  LearningProgress(
                    value: (data.todayXp / preferences.goalXp).clamp(0.0, 1.0),
                    label: 'Tiến độ mục tiêu hôm nay',
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}

class _HomeStat extends StatelessWidget {
  const _HomeStat({
    required this.label,
    required this.value,
    required this.art,
  });

  final String label;
  final String value;
  final String art;

  @override
  Widget build(BuildContext context) => LearningCard(
    padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 4),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        LearningArt(art, width: 26, height: 26),
        Text(
          value,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.labelMedium,
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    ),
  );
}
