import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/presentation/course/active_course_scope.dart';

import '../../../../common/widgets/app_toast.dart';
import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/flashcard_cubit.dart';
import '../bloc/flashcard_state.dart';
import '../models/flashcard_feedback.dart';
import '../../domain/entities/flashcard_content.dart';

@RoutePage()
class FlashcardPage extends StatelessWidget {
  const FlashcardPage({super.key});

  @override
  Widget build(BuildContext context) =>
      const ActiveCourseScope(child: _CoursePage());
}

class _CoursePage extends StatelessWidget {
  const _CoursePage();

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => FlashcardCubit(),
    child: BlocBuilder<FlashcardCubit, FlashcardState>(
      builder: (context, state) {
        final cubit = context.read<FlashcardCubit>();
        return LearningPreview<FlashcardContent>(
          child: AppBackground(
            gradient: AppTheme.learningBackground,
            backgroundPainter: const LearningWaves(),
            child: BaseScaffold(
              configs: BaseScaffoldConfigs(
                appBar: const BaseAppBar(customTitle: LearningBrand()),
                useSafeArea: true,
                body: LearningContent<FlashcardContent>.preview(
                  const [
                    SkeletonBlock.heading,
                    SkeletonBlock.largeCard,
                    SkeletonBlock.progress,
                    SkeletonBlock.pair,
                  ],
                  (data) => [
                    const LearningHeading('Ôn tập từ vựng', centered: true),
                    Center(
                      child: LearningChip('${data.total} từ cần ôn hôm nay'),
                    ),
                    LearningProgress(
                      value: data.reviewed / data.total,
                      label: 'Đã ôn ${data.reviewed}/${data.total}',
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: LearningChip('${data.reviewed}/${data.total}'),
                    ),
                    LearningCard(
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: cubit.flip,
                            child: Column(
                              children: [
                                LearningArt(data.illustration, height: 142),
                                Text(
                                  state.flipped ? data.meaning : data.word,
                                  style: const TextStyle(
                                    fontSize: 46,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                if (!state.flipped)
                                  Text(
                                    '[${data.romanization}]',
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          PronunciationButton(
                            locale: data.language.locale,
                            text: data.word,
                          ),
                          TextButton(
                            onPressed: cubit.flip,
                            child: Text(
                              state.flipped
                                  ? 'Xem mặt trước'
                                  : 'Chạm để lật thẻ xem nghĩa',
                            ),
                          ),
                        ],
                      ),
                    ),
                    LearningButtonRow(
                      secondary: LearningSecondaryButton(
                        warning: true,
                        onPressed: () {
                          cubit.rate(FlashcardFeedback.again);
                          AppToast.info('Đã đánh dấu ôn lại.');
                        },
                        label: 'Chưa nhớ',
                      ),
                      primary: LearningPrimaryButton(
                        success: true,
                        onPressed: () {
                          cubit.rate(FlashcardFeedback.remembered);
                          AppToast.success('Đã đánh dấu nhớ.');
                        },
                        label: 'Đã nhớ',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}
