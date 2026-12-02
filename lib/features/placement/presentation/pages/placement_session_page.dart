import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/router/app_router.dart';
import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/domain/entities/learning_level.dart';
import '../../../../shared/presentation/bloc/learning_preview_cubit.dart';
import '../../../../shared/presentation/course/active_course_cubit.dart';
import '../../domain/entities/placement_assessment.dart';
import '../bloc/placement_session_cubit.dart';
import '../bloc/placement_session_state.dart';

void continueFromPlacement(BuildContext context, LearningLevel level) {
  context.read<ActiveCourseCubit>().chooseStartingLevel(level);
  context.router.replace(DailyGoalRoute());
}

@RoutePage()
class PlacementSessionPage extends StatelessWidget {
  const PlacementSessionPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => PlacementSessionCubit(),
    child: LearningPreview<PlacementAssessment>(
      child: BlocConsumer<PlacementSessionCubit, PlacementSessionState>(
        listenWhen: (_, after) => after.result != null,
        listener: (context, state) => context.router.replace(
          PlacementOutcomeRoute(result: state.result!),
        ),
        builder: (context, state) {
          final cubit = context.read<PlacementSessionCubit>();
          return AppBackground(
            gradient: AppTheme.learningBackground,
            backgroundPainter: const LearningWaves(),
            child: BaseScaffold(
              configs: BaseScaffoldConfigs(
                appBar: BaseAppBar(
                  title: 'Kiểm tra trình độ',
                  actions: [
                    TextButton(
                      onPressed: () =>
                          continueFromPlacement(context, LearningLevel.l0),
                      child: const Text('Bỏ qua'),
                    ),
                  ],
                ),
                useSafeArea: true,
                body: LearningContent<PlacementAssessment>.preview(
                  const [
                    SkeletonBlock.progress,
                    SkeletonBlock.heading,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                  ],
                  (data) {
                    final questions = data.questions;
                    final index = state.answers.length.clamp(
                      0,
                      questions.length - 1,
                    );
                    final question = questions[index];
                    return [
                      const Text('Câu hỏi mẫu tiếng Hàn'),
                      LearningProgress(
                        value: (index + 1) / questions.length,
                        label: 'Tiến độ kiểm tra',
                      ),
                      LearningChip('Câu ${index + 1} / ${questions.length}'),
                      LearningHeading(question.prompt),
                      for (final (choiceIndex, choice)
                          in question.choices.indexed)
                        LearningChoice(
                          label: choice,
                          icon: LucideIcons.circle,
                          selected: state.selected == choiceIndex,
                          onTap: () => cubit.select(choiceIndex),
                        ),
                    ];
                  },
                ),
                bottomNavigationBar: LearningFooter<PlacementAssessment>(
                  child: LearningPrimaryButton(
                    label: 'Tiếp tục',
                    onPressed: state.selected == null
                        ? null
                        : () {
                            final data = context
                                .read<
                                  LearningPreviewCubit<PlacementAssessment>
                                >()
                                .state
                                .data;
                            if (data != null) cubit.submit(data);
                          },
                  ),
                ),
              ),
            ),
          );
        },
      ),
    ),
  );
}
