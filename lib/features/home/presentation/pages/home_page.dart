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

final _path = [
  ('Bảng Hangul', Icons.translate_rounded, const HangulRoute()),
  ('Học từ mới', Icons.abc_rounded, const VocabularyRoute()),
  ('Ngữ pháp', Icons.subject_rounded, const GrammarRoute()),
  ('Luyện tập', Icons.quiz_outlined, LessonPlayerRoute()),
  ('Hội thoại', Icons.forum_outlined, const StoryRoute()),
  ('Ôn tập', Icons.style_outlined, const FlashcardRoute()),
  ('Luyện tập', Icons.lock_outline, null),
  ('Tổng kết Unit 1', Icons.lock_outline, null),
];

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
    required this.index,
    required this.route,
  });

  final String title;
  final IconData icon;
  final int index;
  final PageRouteInfo? route;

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
                    index < 2 ? Icons.check_rounded : icon,
                    size: 18,
                    color: index < 2 ? AppColors.success : AppColors.indigoDark,
                  ),
                ),
                if (index < _path.length - 1)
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
              highlight: index == 2,
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(title),
                subtitle: index < 2 ? const Text('Đã hoàn thành') : null,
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
  Widget build(BuildContext context) => LearningPreview(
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
          body: LearningContent.preview(
            const [
              SkeletonBlock.heading,
              SkeletonBlock.tiles,
              SkeletonBlock.row,
              SkeletonBlock.card,
              SkeletonBlock.row,
              SkeletonBlock.row,
              SkeletonBlock.row,
            ],
            [
              const LearningHeading('Tiếp tục học tiếng Hàn!'),
              const Wrap(
                spacing: 8,
                runSpacing: 10,
                children: [
                  _Status(
                    Icons.local_fire_department_rounded,
                    '3 ngày',
                    AppColors.streak,
                    'Streak 3 ngày',
                  ),
                  _Status(
                    Icons.favorite_rounded,
                    '5 Tim',
                    AppColors.error,
                    '5 Tim',
                  ),
                  _Status(Icons.bolt_rounded, '120 XP', AppColors.xp, '120 XP'),
                  _Status(
                    Icons.diamond_outlined,
                    '0 Gem',
                    AppColors.indigo,
                    '0 Gem',
                  ),
                ],
              ),
              const LearningCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Mục tiêu hôm nay • 10/20 XP'),
                    SizedBox(height: 10),
                    LearningProgress(value: 10 / 20, label: 'Hôm nay 10/20 XP'),
                  ],
                ),
              ),
              const LearningCard(
                highlight: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tiếng Hàn',
                      style: TextStyle(
                        color: AppColors.korean,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    LearningHeading('L0 — Nền tảng'),
                    SizedBox(height: 8),
                    Text('Unit 1 • Hangul • 2/8'),
                    SizedBox(height: 8),
                    LearningProgress(
                      value: 2 / 8,
                      label: 'Tiến độ Unit 1 Hangul: 2/8',
                    ),
                  ],
                ),
              ),
              const LearningHeading('Lộ trình học'),
              for (final (index, (title, icon, route)) in _path.indexed)
                _LessonStep(
                  title: title,
                  icon: icon,
                  index: index,
                  route: route,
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
