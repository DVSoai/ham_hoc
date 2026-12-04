import 'package:auto_route/auto_route.dart';
import '../../../auth/domain/manage_auth.dart';
import '../../../auth/presentation/auth_flow_page.dart';
import '../../../auth/presentation/auth_state.dart';
import '../../../auth/presentation/first_lesson_prompt_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/di/injector.dart';
import '../../../../app/router/app_router.dart';
import '../../../../common/widgets/app_toast.dart';
import '../../../../common/widgets/content_loading.dart';
import '../../../../common/widgets/course_reference.dart';
import '../../../../common/widgets/exercise_progress.dart';
import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/domain/entities/study_word.dart';
import '../../../../shared/domain/repositories/learning_resources_repository.dart';
import '../../../../shared/presentation/course/active_course_cubit.dart';
import '../../../lesson_player/presentation/widgets/lesson_consequences.dart';
import '../../domain/answer_tolerance.dart';
import '../../domain/exercise.dart';
import '../../domain/lesson.dart';
import '../../domain/study_lesson.dart';
import '../bloc/lesson_session_cubit.dart';
import '../bloc/lesson_session_state.dart';
import '../widgets/exercise_renderer_registry.dart';

@RoutePage()
class LessonSessionPage extends StatelessWidget {
  const LessonSessionPage({
    super.key,
    @QueryParam('level') this.level,
    @QueryParam('unit') this.unit = 1,
    @QueryParam('lesson') this.lesson = 1,
    this.words,
    this.deckTitle,
  });

  final String? level;
  final int unit;
  final int lesson;
  final List<StudyWord>? words;
  final String? deckTitle;

  @override
  Widget build(BuildContext context) {
    final active = context
        .read<ActiveCourseCubit>()
        .preferences
        .courseSelection
        .activeCourse;
    final address = LessonAddress(
      active.course,
      level: level ?? active.enrollment.startingLevel.name,
      unit: unit,
      lesson: lesson,
    );
    final deckWords = words;
    void load(LessonSessionCubit cubit) {
      if (deckWords == null) {
        cubit.load(address);
      } else {
        cubit.start(buildStudyLesson(deckWords, deckTitle ?? 'Bộ thẻ học'));
      }
    }

    final session = BlocProvider(
      create: (_) {
        final cubit = LessonSessionCubit(
          sl<LessonRepository>(),
          sl<LearningResourcesRepository>(),
          sl<LessonAudioService>(),
          sl<LessonProgressRepository>(),
        );
        load(cubit);
        return cubit;
      },
      child: _SessionView(address: address, load: load),
    );
    if (!sl.isRegistered<ManageAuth>()) return session;
    return BlocProvider(
      create: (_) => FirstLessonPromptCubit(sl<ManageAuth>()),
      child: session,
    );
  }
}

class _SessionView extends StatelessWidget {
  const _SessionView({required this.address, required this.load});
  final LessonAddress address;
  final ValueChanged<LessonSessionCubit> load;

  @override
  Widget build(
    BuildContext context,
  ) => BlocConsumer<LessonSessionCubit, LessonSessionState>(
    listenWhen: (before, after) =>
        before.status != after.status ||
        (before.audio != after.audio &&
            after.audio == LessonAudioStatus.failed),
    listener: (context, state) async {
      final cubit = context.read<LessonSessionCubit>();
      if (state.audio == LessonAudioStatus.failed) {
        AppToast.warning(
          state.status == LessonSessionStatus.feedback
              ? 'Không phát được âm thanh đáp án.'
              : 'Không phát được âm thanh. Hãy bấm loa để thử lại.',
        );
        return;
      }
      if (state.status == LessonSessionStatus.completed) {
        final completion = state.completion!;
        final prompt = context.read<FirstLessonPromptCubit?>();
        if (_countsForAuth(completion) && prompt != null) {
          try {
            await prompt.record(_authLessonId(completion), completion.xp);
          } catch (_) {
            AppToast.warning('Chưa lưu được tiến độ tài khoản mẫu.');
          }
        }
        if (!context.mounted) return;
        try {
          await context.read<ActiveCourseCubit>().refreshStatistics();
        } catch (_) {
          AppToast.warning('Chưa tải lại được số liệu học tập.');
        }
      }
      if (!context.mounted || state.status != LessonSessionStatus.feedback) {
        return;
      }
      final exercise = state.lesson!.exercises[state.exerciseIndex];
      await showLessonFeedback(
        context,
        correct: state.verdict != AnswerVerdict.wrong,
        nearCorrect: state.verdict == AnswerVerdict.nearCorrect,
        answer: exercise.answerLabel,
        explanation: exercise.metadata.explanation ?? '',
        awardPerAnswer: false,
      );
      if (context.mounted) cubit.continueAfterFeedback();
    },
    builder: (context, state) {
      final cubit = context.read<LessonSessionCubit>();
      final protectsProgress = switch (state.status) {
        LessonSessionStatus.running ||
        LessonSessionStatus.feedback ||
        LessonSessionStatus.outOfHearts => true,
        _ => false,
      };
      Future<void> exit() async {
        if (protectsProgress && !await confirmLeavingLesson(context)) return;
        if (!context.mounted) return;
        if (context.router.canPop()) {
          context.router.pop();
        } else {
          context.router.replaceAll([const LearningShellRoute()]);
        }
      }

      return PopScope(
        canPop: !protectsProgress,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) exit();
        },
        child: AppBackground(
          gradient: AppTheme.learningBackground,
          backgroundPainter: const LearningWaves(),
          child: BaseScaffold(
            configs: BaseScaffoldConfigs(
              appBar: const CourseReferenceAppBar(),
              useSafeArea: true,
              body: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      spacing: 8,
                      children: [
                        IconButton(
                          tooltip: 'Quay lại',
                          onPressed: exit,
                          icon: const Icon(LucideIcons.chevronLeft),
                        ),
                        CourseFlagChip(
                          state.lesson?.address.course ?? address.course,
                        ),
                        if ((state.lesson?.unitTitle ?? state.unit?.title)
                            case final title?)
                          Expanded(
                            child: Text(
                              title,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                      ],
                    ),
                  ),
                  Expanded(child: _body(context, state, cubit, exit)),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );

  Widget _body(
    BuildContext context,
    LessonSessionState state,
    LessonSessionCubit cubit,
    VoidCallback exit,
  ) {
    switch (state.status) {
      case LessonSessionStatus.loading:
        return const SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: ContentSkeleton(
            blocks: [
              SkeletonBlock.progress,
              SkeletonBlock.heading,
              SkeletonBlock.largeCard,
              SkeletonBlock.row,
            ],
          ),
        );
      case LessonSessionStatus.failed:
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ContentLoadError(
            message: 'Không tải được bài học.',
            onRetry: () => load(cubit),
          ),
        );
      case LessonSessionStatus.unavailable:
        return ContentUnavailable(
          progress: ExerciseProgress(
            question: 10,
            total: 10,
            hearts: state.hearts,
          ),
          onChooseCourse: () =>
              context.router.root.push(const OnboardingRoute()),
        );
      case LessonSessionStatus.catalog:
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (final entry in state.unit!.lessons)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: LearningCard(
                  child: ListTile(
                    title: Text('Bài ${entry.order} · ${entry.title}'),
                    subtitle: entry.available
                        ? null
                        : const Text('Đang cập nhật'),
                    trailing: Icon(
                      entry.available ? LucideIcons.play : LucideIcons.lock,
                    ),
                    onTap: () => context.router.push(
                      LessonSessionRoute(
                        level: address.level,
                        unit: address.unit,
                        lesson: entry.order,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      case LessonSessionStatus.running:
      case LessonSessionStatus.feedback:
        final lesson = state.lesson!;
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ExerciseProgress(
                question: state.attemptNumber.clamp(1, lesson.exercises.length),
                total: lesson.exercises.length,
                hearts: state.hearts,
              ),
            ),
            if (state.audio == LessonAudioStatus.playing)
              const LinearProgressIndicator(
                semanticsLabel: 'Đang phát âm thanh',
              ),
            Expanded(
              child: ExerciseRendererRegistry.render(
                lesson.exercises[state.exerciseIndex],
                state,
                cubit,
              ),
            ),
          ],
        );
      case LessonSessionStatus.outOfHearts:
        final lesson = state.lesson!;
        final reviewWords = [
          for (final entry in lesson.exercises.whereType<TeachingExercise>())
            if (entry.metadata.kind == ExerciseKind.wordIntro ||
                entry.metadata.kind == ExerciseKind.symbolIntro)
              StudyWord(
                id: entry.metadata.id,
                word: entry.display.text,
                reading: entry.display.reading ?? '',
                meaning: entry.display.translation ?? entry.body ?? '',
                course: lesson.address.course,
              ),
        ];
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            OutOfHeartsPanel(
              gems: state.gems,
              cost: 50,
              buy: () {
                if (!cubit.purchaseHearts()) {
                  AppToast.warning('Bạn chưa có đủ gem.');
                }
              },
              review: () async {
                if (reviewWords.isEmpty) {
                  AppToast.info('Chưa có từ để ôn tập.');
                  return;
                }
                final done = await context.router.push<bool>(
                  DeckStudyRoute(
                    title: 'Ôn tập để hồi tim',
                    words: reviewWords,
                  ),
                );
                if (context.mounted && done == true) cubit.refillAfterReview();
              },
              exit: exit,
            ),
          ],
        );
      case LessonSessionStatus.completed:
        return _LessonResult(
          completion: state.completion!,
          onReplay: () => load(cubit),
          onContinue: () async {
            final completion = state.completion!;
            final prompt = context.read<FirstLessonPromptCubit?>();
            if (prompt?.state == FirstLessonPromptState.loading) return;
            if (_countsForAuth(completion) && prompt != null) {
              try {
                final reward = await prompt.claim(
                  _authLessonId(completion),
                  completion.xp,
                );
                if (reward != null && context.mounted) {
                  await AuthFlowPage.open(
                    context,
                    AuthStep.prompt,
                    reward: reward,
                  );
                }
              } catch (_) {
                AppToast.warning('Chưa mở được lời nhắc tài khoản mẫu.');
              }
            }
            if (context.mounted &&
                (ModalRoute.of(context)?.isCurrent ?? true)) {
              exit();
            }
          },
        );
    }
  }
}

bool _countsForAuth(LessonCompletion completion) =>
    completion.lesson.kind != 'review' &&
    completion.lesson.kind != 'checkpoint';

String _authLessonId(LessonCompletion completion) {
  final address = completion.lesson.address;
  return '${address.course.code}/${address.level}/${address.unit}/${address.lesson}';
}

class _LessonResult extends StatelessWidget {
  const _LessonResult({
    required this.completion,
    required this.onReplay,
    required this.onContinue,
  });
  final LessonCompletion completion;
  final VoidCallback onReplay;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const LearningArt('trophy', height: 162),
      const LearningHeading('Hoàn thành bài học!', centered: true),
      Center(child: Text(completion.lesson.title)),
      const SizedBox(height: 16),
      LearningCard(
        child: Column(
          spacing: 8,
          children: [
            LearningHeading('+${completion.xp} XP', centered: true),
            if (completion.lesson.introduces.isNotEmpty)
              Text('${completion.lesson.introduces.length} từ và ký hiệu mới'),
          ],
        ),
      ),
      const SizedBox(height: 16),
      LearningPrimaryButton(label: 'Tiếp tục', onPressed: onContinue),
      LearningSecondaryButton(label: 'Ôn lại', onPressed: onReplay),
    ],
  );
}
