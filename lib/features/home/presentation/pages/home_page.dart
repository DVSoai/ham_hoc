import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/router/app_router.dart';
import '../../../../common/widgets/app_toast.dart';
import '../../../../common/widgets/course_reference.dart';
import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/domain/repositories/learning_preferences_repository.dart';
import '../../../../shared/presentation/course/course_style.dart';
import '../../../../shared/presentation/course/active_course_cubit.dart';
import '../../../../shared/presentation/course/active_course_state.dart';
import '../../../../shared/presentation/course/active_course_scope.dart';
import '../../domain/entities/home_content.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => ActiveCourseScope(
    child: BlocBuilder<ActiveCourseCubit, ActiveCourseState>(
      buildWhen: (previous, current) {
        final before = previous.preferences!;
        final after = current.preferences!;
        final previousCourse = before.courseSelection.activeCourse;
        final currentCourse = after.courseSelection.activeCourse;
        return previousCourse.course != currentCourse.course ||
            previousCourse.enrollment.completedLessons !=
                currentCourse.enrollment.completedLessons ||
            before.settings.goalXp != after.settings.goalXp ||
            before.statistics.streakDays != after.statistics.streakDays;
      },
      builder: (context, state) => _buildHome(context, state.preferences!),
    ),
  );

  Widget _buildHome(BuildContext context, LearningPreferences preferences) {
    final course = preferences.courseSelection.activeCourse.course;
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
                              '${preferences.statistics.streakDays} ngày',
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
                            Text(
                              '${data.todayXp} / ${preferences.settings.goalXp} XP',
                            ),
                          ],
                        ),
                        LearningProgress(
                          value: (data.todayXp / preferences.settings.goalXp)
                              .clamp(0.0, 1.0),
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
                                      data.level,
                                      style: TextStyle(
                                        color: course.color,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    LearningHeading(
                                      'Unit ${data.unit} • ${data.unitName}',
                                    ),
                                    if (data.lessons.isNotEmpty) ...[
                                      Text(
                                        'Bài ${data.currentLesson}/${data.lessons.length}',
                                      ),
                                      LearningProgress(
                                        value:
                                            (preferences
                                                        .courseSelection
                                                        .activeCourse
                                                        .enrollment
                                                        .completedLessons /
                                                    data.lessons.length)
                                                .clamp(0.0, 1.0),
                                        label: 'Tiến độ bài học',
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              if (data.currentLesson > 0 &&
                                  data.currentLesson <= data.lessons.length)
                                _PlayButton(
                                  onPressed: () => _openLesson(
                                    context,
                                    course.locale,
                                    data.currentLesson,
                                    data.lessons[data.currentLesson - 1],
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  for (final (index, entry) in data.lessons.indexed)
                    LearningCard(
                      tint:
                          (entry.status == LessonStatus.locked ||
                              entry.status == LessonStatus.planned)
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
                        trailing:
                            (entry.status == LessonStatus.locked ||
                                entry.status == LessonStatus.planned)
                            ? const Icon(LucideIcons.lock)
                            : _PlayButton(
                                onPressed: () => _openLesson(
                                  context,
                                  course.locale,
                                  index + 1,
                                  entry,
                                ),
                              ),
                        onTap: () => _openLesson(
                          context,
                          course.locale,
                          index + 1,
                          entry,
                        ),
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
                      onTap: () {
                        if (data.reviewDestination case final destination?) {
                          _openDestination(context, destination);
                        } else {
                          AppToast.info(
                            '${data.reviewDue} từ đến hạn ôn tập. Bộ thẻ của khóa đang được chuẩn bị.',
                          );
                        }
                      },
                      subtitle: Text('${data.reviewDue} từ đến hạn ôn tập'),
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
                            for (final topic in data.topics)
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
                  LearningActionTile(
                    label: 'Bảng chữ',
                    icon: LucideIcons.languages,
                    onTap: () =>
                        context.router.push(AppRouter.alphabetFor(course)),
                  ),
                  if (data.shortcuts.isNotEmpty)
                    LearningCard(
                      child: Column(
                        children: [
                          for (final shortcut in data.shortcuts)
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(shortcut.label),
                              trailing: const Icon(LucideIcons.chevronRight),
                              onTap: () => _openDestination(
                                context,
                                shortcut.destination,
                              ),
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

  void _openLesson(
    BuildContext context,
    String locale,
    int number,
    LearningPathEntry entry,
  ) {
    if (entry.assetLesson case final lesson?) {
      context.router.root.push(LessonSessionRoute(lesson: lesson));
      return;
    }
    if (entry.status == LessonStatus.locked) {
      AppToast.info('Bài $number chưa mở khóa. Hãy hoàn thành bài trước.');
      return;
    }
    if (entry.destination case final destination?) {
      _openDestination(context, destination);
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
              PronunciationButton(text: entry.title, locale: locale),
            ],
          ),
        ),
      ),
    );
  }
}

void _openDestination(
  BuildContext context,
  LearningPathDestination destination,
) {
  if (destination == LearningPathDestination.alphabet) {
    final course = context
        .read<ActiveCourseCubit>()
        .preferences
        .courseSelection
        .activeCourse
        .course;
    context.router.push(AppRouter.alphabetFor(course));
    return;
  }
  context.router.root.push(switch (destination) {
    LearningPathDestination.alphabet => const AlphabetHubRoute(),
    LearningPathDestination.vocabulary => const VocabularyRoute(),
    LearningPathDestination.grammar => const GrammarRoute(),
    LearningPathDestination.practice => LessonSessionRoute(lesson: 0),
    LearningPathDestination.story => const StoryRoute(),
    LearningPathDestination.review => const FlashcardRoute(),
    LearningPathDestination.learningPath => const LearningPathRoute(),
  });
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
