import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/router/app_router.dart';
import '../../../../common/widgets/app_toast.dart';
import '../../../../common/widgets/course_reference.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/domain/repositories/learning_preferences_repository.dart';
import '../../../../shared/presentation/course/course_style.dart';
import '../../domain/entities/home_content.dart';

class RegionalHome extends StatelessWidget {
  const RegionalHome(this.preferences, {super.key});

  final LearningPreferences preferences;

  @override
  Widget build(BuildContext context) {
    final course = preferences.activeCourse.course;
    return LearningPreview<HomeContent>(
      child: AppBackground(
        gradient: AppTheme.learningBackground,
        backgroundPainter: const LearningWaves(),
        child: BaseScaffold(
          configs: BaseScaffoldConfigs(
            appBar: const CourseReferenceAppBar(),
            useSafeArea: true,
            body: LearningContent<HomeContent>.preview(
              const [
                SkeletonBlock.heading,
                SkeletonBlock.row,
                SkeletonBlock.largeCard,
                SkeletonBlock.row,
                SkeletonBlock.row,
              ],
              (data) {
                final regional = data.regional!;
                return [
                  CourseFlagChip(
                    course,
                    onTap: () =>
                        context.router.root.push(const OnboardingRoute()),
                  ),
                  LearningHeading(data.greeting),
                  LearningCard(
                    child: Column(
                      spacing: 9,
                      children: [
                        Row(
                          children: [
                            _Stat(
                              'Chuỗi học',
                              '${preferences.streakDays} ngày',
                              'streak',
                            ),
                            _Stat('Hôm nay', '${data.todayXp} XP', 'star'),
                            _Stat('Gem', '${data.gems}', 'gem'),
                          ],
                        ),
                        Row(
                          children: [
                            const Icon(
                              LucideIcons.target,
                              color: AppColors.indigo,
                            ),
                            const SizedBox(width: 8),
                            const Expanded(child: Text('Mục tiêu hôm nay')),
                            Text('${data.todayXp}/${preferences.goalXp} XP'),
                          ],
                        ),
                        LearningProgress(
                          value: (data.todayXp / preferences.goalXp).clamp(
                            0.0,
                            1.0,
                          ),
                          label: 'Tiến độ mục tiêu hôm nay',
                        ),
                      ],
                    ),
                  ),
                  LearningCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CourseBanner(course),
                        Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  spacing: 6,
                                  children: [
                                    Text(
                                      regional.level,
                                      style: TextStyle(
                                        color: course.color,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    LearningHeading(
                                      'Unit ${data.unit} • ${data.unitName}',
                                    ),
                                    Text(
                                      'Bài ${regional.currentLesson}/${data.unitTotal}',
                                    ),
                                    LearningProgress(
                                      value:
                                          regional.currentLesson /
                                          data.unitTotal,
                                      label: 'Tiến độ bài học',
                                    ),
                                  ],
                                ),
                              ),
                              _PlayButton(
                                onPressed: () => _openLesson(
                                  context,
                                  regional.currentLesson,
                                  data.path[regional.currentLesson - 1],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  for (final (index, entry) in data.path.indexed)
                    LearningCard(
                      tint: entry.status == LessonStatus.locked
                          ? null
                          : course.color.withAlpha(22),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          _lessonIcons[index % _lessonIcons.length],
                          color: course.color,
                        ),
                        title: Text(
                          'Bài ${index + 1}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          [
                            entry.title,
                            if (entry.romanization case final reading?)
                              '($reading)',
                            ?entry.description,
                          ].join('\n'),
                        ),
                        trailing: entry.status == LessonStatus.locked
                            ? const Icon(LucideIcons.lock)
                            : _PlayButton(
                                onPressed: () =>
                                    _openLesson(context, index + 1, entry),
                              ),
                        onTap: () => _openLesson(context, index + 1, entry),
                      ),
                    ),
                  LearningCard(
                    tint: AppColors.indigoSoft,
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(
                        LucideIcons.target,
                        color: AppColors.indigo,
                      ),
                      title: const Text('Ôn tập hôm nay'),
                      trailing: const Icon(LucideIcons.chevronRight),
                      onTap: () => AppToast.info(
                        '${regional.reviewDue} từ đến hạn ôn tập. Bộ thẻ của khóa đang được chuẩn bị.',
                      ),
                      subtitle: Text('${regional.reviewDue} từ đến hạn ôn tập'),
                    ),
                  ),
                  LearningCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 8,
                      children: [
                        const Row(
                          spacing: 8,
                          children: [
                            Icon(LucideIcons.bookOpen, color: AppColors.streak),
                            Expanded(child: Text('Học thêm chủ đề')),
                          ],
                        ),
                        Wrap(
                          spacing: 8,
                          children: [
                            for (final topic in regional.topics)
                              ActionChip(
                                label: Text(topic),
                                onPressed: () =>
                                    AppToast.info('Gói $topic sắp ra mắt.'),
                              ),
                          ],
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

  void _openLesson(BuildContext context, int number, LearningPathEntry entry) {
    if (entry.status == LessonStatus.locked) {
      AppToast.info('Bài $number chưa mở khóa. Hãy hoàn thành bài trước.');
      return;
    }
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            spacing: 8,
            children: [
              LearningHeading('Bài $number • ${entry.title}'),
              if (entry.romanization case final reading?) Text(reading),
              if (entry.description case final description?) Text(description),
              PronunciationButton(
                text: entry.title,
                locale: preferences.activeCourse.course.locale,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

const _lessonIcons = [
  LucideIcons.smile,
  LucideIcons.messageCircle,
  LucideIcons.users,
  LucideIcons.contact,
  LucideIcons.bookOpen,
];

class _PlayButton extends StatelessWidget {
  const _PlayButton({required this.onPressed});
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => IconButton.filled(
    tooltip: 'Bắt đầu học',
    style: IconButton.styleFrom(
      backgroundColor: AppColors.indigo,
      foregroundColor: AppColors.white,
    ),
    onPressed: onPressed,
    icon: const Icon(LucideIcons.play),
  );
}

class _Stat extends StatelessWidget {
  const _Stat(this.label, this.value, this.art);
  final String label;
  final String value;
  final String art;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      children: [
        LearningArt(art, width: 28, height: 28),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(label, textAlign: TextAlign.center),
      ],
    ),
  );
}
