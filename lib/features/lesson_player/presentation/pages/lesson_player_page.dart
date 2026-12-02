import '../../../../app/di/injector.dart';
import '../../../../shared/domain/repositories/learning_resources_repository.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/router/app_router.dart';
import '../../../../common/widgets/app_toast.dart';
import '../../../../common/widgets/course_reference.dart';
import '../../../../common/widgets/content_loading.dart'
    show ContentUnavailable;
import '../../../../common/widgets/exercise_progress.dart';
import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_answer_option.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/bloc/learning_preview_cubit.dart';
import '../../domain/entities/lesson_player_content.dart';
import '../bloc/lesson_player_cubit.dart';
import '../bloc/lesson_player_state.dart';
import '../widgets/lesson_consequences.dart';

@RoutePage()
class LessonPlayerPage extends StatelessWidget {
  const LessonPlayerPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => LessonPlayerCubit(sl<LearningResourcesRepository>()),
    child: LearningPreview<LessonPlayerContent>(
      child: BlocConsumer<LessonPlayerCubit, LessonPlayerState>(
        listenWhen: (before, after) => before.phase != after.phase,
        listener: (context, state) async {
          if (state.result case final result?) {
            context.router.replace(UnitPracticeResultRoute(result: result));
            return;
          }
          if (state.phase != LessonPhase.feedback) return;
          final data = context
              .read<LearningPreviewCubit<LessonPlayerContent>>()
              .state
              .data!;
          final question = LessonPlayerCubit.questionAt(data, state.index);
          await showLessonFeedback(
            context,
            correct: state.wasCorrect,
            answer: question.answers[question.correctIndex].label,
            explanation: question.explanation,
          );
          if (context.mounted) {
            context.read<LessonPlayerCubit>().continueAfterFeedback(data);
          }
        },
        builder: (context, state) {
          final cubit = context.read<LessonPlayerCubit>();
          Future<void> exit() async {
            if (await confirmLeavingLesson(context) && context.mounted) {
              if (context.router.canPop()) {
                context.router.pop();
              } else {
                context.router.replaceAll([const LearningShellRoute()]);
              }
            }
          }

          return PopScope(
            canPop: false,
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
                  body: LearningContent<LessonPlayerContent>.preview(
                    const [
                      SkeletonBlock.progress,
                      SkeletonBlock.heading,
                      SkeletonBlock.card,
                      SkeletonBlock.row,
                    ],
                    (data) {
                      final total = 1 + data.practiceQuestions.length;
                      final position = (state.index + 1).clamp(1, total);
                      if (state.phase == LessonPhase.outOfHearts) {
                        return [
                          CourseFlagChip(data.language),
                          LearningSessionBar(
                            value: state.index / total,
                            hearts: 0,
                            onClose: exit,
                          ),
                          OutOfHeartsPanel(
                            gems: state.gems,
                            cost: LessonPlayerCubit.refillCost,
                            buy: () {
                              if (!cubit.purchaseHearts(data)) {
                                AppToast.warning('Bạn chưa có đủ gem.');
                              }
                            },
                            review: () async {
                              if (data.reviewWords.isEmpty) {
                                AppToast.info('Chưa có từ để ôn tập.');
                                return;
                              }
                              final finished = await context.router.push<bool>(
                                DeckStudyRoute(
                                  title: 'Ôn tập để hồi tim',
                                  words: data.reviewWords,
                                ),
                              );
                              if (context.mounted && finished == true) {
                                cubit.refillAfterReview(data);
                              }
                            },
                            exit: exit,
                          ),
                        ];
                      }
                      final question = LessonPlayerCubit.questionAt(
                        data,
                        state.index.clamp(0, total - 1),
                      );
                      return [
                        CourseFlagChip(data.language),
                        LearningHeading(
                          'Unit ${data.unitNumber} • ${data.unitTitle}',
                          centered: true,
                        ),
                        LearningSessionBar(
                          value: position / total,
                          hearts: state.hearts,
                          onClose: exit,
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: LearningChip('Câu $position / $total'),
                        ),
                        LearningHeading(question.prompt, centered: true),
                        if (state.index == 0)
                          Center(
                            child: LearningCard(
                              highlight: true,
                              child: Column(
                                children: [
                                  LearningArt(
                                    data.illustration,
                                    width: 174,
                                    height: 142,
                                  ),
                                  PronunciationButton(
                                    locale: data.language.locale,
                                    text: data.word,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        for (final (index, answer) in question.answers.indexed)
                          LearningChoice(
                            label: answer.label,
                            icon: answer.icon,
                            leading: state.index == 0
                                ? LearningArt(answer.art, width: 40, height: 39)
                                : null,
                            minHeight: 50,
                            selected: state.selectedAnswer == index,
                            feedbackColor: state.phase == LessonPhase.feedback
                                ? (state.wasCorrect
                                      ? AppColors.success
                                      : AppColors.error)
                                : null,
                            onTap: state.phase == LessonPhase.answering
                                ? () => cubit.select(index)
                                : null,
                          ),
                      ];
                    },
                    unavailable: ContentUnavailable(
                      progress: ExerciseProgress(
                        question: 10,
                        total: 10,
                        hearts: state.hearts,
                      ),
                      onChooseCourse: () =>
                          context.router.root.push(const OnboardingRoute()),
                    ),
                  ),
                  bottomNavigationBar: state.phase == LessonPhase.answering
                      ? LearningFooter<LessonPlayerContent>(
                          child: LearningPrimaryButton(
                            onPressed: state.selectedAnswer == null
                                ? null
                                : () {
                                    final data = context
                                        .read<
                                          LearningPreviewCubit<
                                            LessonPlayerContent
                                          >
                                        >()
                                        .state
                                        .data;
                                    if (data != null) cubit.check(data);
                                  },
                            label: 'Kiểm tra',
                            showArrow: false,
                          ),
                        )
                      : state.phase == LessonPhase.feedback
                      ? const LearningPrimaryButton(
                          label: 'Kiểm tra',
                          showArrow: false,
                          onPressed: null,
                        )
                      : null,
                ),
              ),
            ),
          );
        },
      ),
    ),
  );
}
