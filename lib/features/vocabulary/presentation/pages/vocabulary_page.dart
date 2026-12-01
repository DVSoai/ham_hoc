import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/app_toast.dart';
import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_example_card.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/router/app_router.dart';
import '../bloc/vocabulary_cubit.dart';
import '../bloc/vocabulary_state.dart';
import '../../domain/entities/vocabulary_content.dart';

@RoutePage()
class VocabularyPage extends StatelessWidget {
  const VocabularyPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => VocabularyCubit(),
    child: BlocBuilder<VocabularyCubit, VocabularyState>(
      builder: (context, state) {
        final cubit = context.read<VocabularyCubit>();
        return LearningPreview<VocabularyContent>(
          child: AppBackground(
            gradient: AppTheme.learningBackground,
            backgroundPainter: const LearningWaves(),
            child: BaseScaffold(
              configs: BaseScaffoldConfigs(
                appBar: const BaseAppBar(customTitle: LearningBrand()),
                useSafeArea: true,
                body: LearningContent<VocabularyContent>.preview(
                  const [
                    SkeletonBlock.progress,
                    SkeletonBlock.caption,
                    SkeletonBlock.largeCard,
                    SkeletonBlock.card,
                  ],
                  (data) => [
                    LearningSessionBar(
                      value: data.position / data.total,
                      onClose: () => context.router.maybePop(),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        LearningChip('Từ mới ${data.position}/${data.total}'),
                        const Flexible(
                          child: LearningChip(
                            'Unit 1 · L0: Làm quen với Hangul',
                          ),
                        ),
                      ],
                    ),
                    LearningCard(
                      child: Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.korean.withAlpha(19),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            width: double.infinity,
                            child: LearningArt(data.illustration, height: 172),
                          ),
                          const SizedBox(height: 9),
                          Text(
                            data.word,
                            style: const TextStyle(
                              fontSize: 54,
                              fontWeight: FontWeight.w900,
                              height: 1.1,
                            ),
                          ),
                          Text(
                            '[${data.romanization}]',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 9),
                          LearningChip(data.meaning),
                          const SizedBox(height: 10),
                          PronunciationButton(
                            locale: coursePronunciationLocale,
                            text: data.word,
                            size: 46,
                          ),
                          const SizedBox(height: 8),
                          const Divider(color: AppColors.indigoSoft),
                          LearningExampleCard(
                            locale: coursePronunciationLocale,
                            title: 'Câu ví dụ',
                            sentence: data.sentence,
                            translation: data.translation,
                            romanization: data.sentenceRomanization,
                            playAudio: false,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                bottomNavigationBar: LearningFooter<VocabularyContent>(
                  child: LearningButtonRow(
                    secondary: LearningSecondaryButton(
                      onPressed: state.remembered
                          ? null
                          : () {
                              cubit.remember();
                              AppToast.success('Đã đánh dấu nhớ.');
                            },
                      label: state.remembered ? 'Đã đánh dấu nhớ' : 'Đã nhớ',
                    ),
                    primary: LearningPrimaryButton(
                      onPressed: () =>
                          context.router.push(const GrammarRoute()),
                      label: 'Tiếp theo',
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}
