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

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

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
                  child: Icon(
                    Icons.notifications_none_rounded,
                    color: AppColors.indigoDark,
                  ),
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
            (data) => [
              LearningHeading(data.greeting),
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
                            child: LearningChip(data.language),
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
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                              ),
                              IconButton(
                                tooltip: 'Mở lộ trình học',
                                icon: const Icon(
                                  Icons.play_circle_fill,
                                  color: AppColors.indigo,
                                  size: 37,
                                ),
                                onPressed: () => context.router.root.push(
                                  const LearningPathRoute(),
                                ),
                              ),
                            ],
                          ),
                          Text('Bài ${data.unitCompleted}/${data.unitTotal}'),
                          const SizedBox(height: 6),
                          LearningProgress(
                            value: data.unitCompleted / data.unitTotal,
                            label: 'Tiến độ bài học',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              for (final (index, entry) in data.path.take(3).indexed)
                LearningCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const LearningArt('star', width: 44, height: 44),
                    title: Text(
                      'Bài ${index + 1}',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    subtitle: Text(
                      entry.title,
                      style: const TextStyle(
                        color: AppColors.text,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.play_circle_outline_rounded,
                      color: AppColors.indigo,
                    ),
                    onTap: () => _openStep(context, entry.destination),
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
                            .skip(3)
                            .where((entry) => entry.destination != null))
                      LearningActionTile(
                        label: entry.title,
                        icon: _pathIcon(entry.destination),
                        onTap: () => context.router.root.push(
                          _pathRoute(entry.destination)!,
                        ),
                      ),
                    LearningActionTile(
                      label: 'Bảng Pinyin',
                      icon: Icons.translate,
                      onTap: () =>
                          context.router.root.push(const PinyinRoute()),
                    ),
                    LearningActionTile(
                      label: 'Luyện viết',
                      icon: Icons.draw_outlined,
                      onTap: () =>
                          context.router.root.push(const WritingRoute()),
                    ),
                    LearningActionTile(
                      label: 'Bảng Hangul',
                      icon: Icons.translate_rounded,
                      onTap: () => context.tabsRouter.setActiveIndex(1),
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

void _openStep(BuildContext context, LearningPathDestination? destination) {
  if (destination == LearningPathDestination.alphabet) {
    context.tabsRouter.setActiveIndex(1);
    return;
  }
  final route = _pathRoute(destination);
  if (route != null) context.router.root.push(route);
}
