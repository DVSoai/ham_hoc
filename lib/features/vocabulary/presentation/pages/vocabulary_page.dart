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
                    Align(
                      alignment: Alignment.centerLeft,
                      child: LearningChip(
                        'Từ mới ${data.position}/${data.total}',
                      ),
                    ),
                    LearningProgress(
                      value: data.position / data.total,
                      label: 'Từ mới ${data.position}/${data.total}',
                    ),
                    LearningCard(
                      highlight: true,
                      child: Column(
                        children: [
                          ExcludeSemantics(
                            child: Text(
                              data.illustration,
                              style: const TextStyle(fontSize: 76),
                            ),
                          ),
                          Text(
                            data.word,
                            style: Theme.of(context).textTheme.displayMedium,
                          ),
                          Text('[${data.romanization}]'),
                          LearningChip(data.meaning),
                          PronunciationButton(text: data.word),
                        ],
                      ),
                    ),
                    LearningExampleCard(
                      title: 'Ví dụ',
                      sentence: data.sentence,
                      translation: data.translation,
                      playAudio: false,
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
