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
import '../../../../core/di/injector.dart';
import '../../../../core/router/app_router.dart';
import '../bloc/vocabulary_cubit.dart';

@RoutePage()
class VocabularyPage extends StatelessWidget {
  const VocabularyPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<VocabularyCubit>(),
    child: BlocBuilder<VocabularyCubit, bool>(
      builder: (context, state) {
        final cubit = context.read<VocabularyCubit>();
        return LearningPreview(
          child: AppBackground(
            gradient: AppTheme.learningBackground,
            child: BaseScaffold(
              configs: BaseScaffoldConfigs(
                appBar: const BaseAppBar(customTitle: LearningBrand()),
                useSafeArea: true,
                body: LearningContent.preview(
                  const [
                    SkeletonBlock.progress,
                    SkeletonBlock.caption,
                    SkeletonBlock.largeCard,
                    SkeletonBlock.card,
                  ],
                  [
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: LearningChip('Từ mới 1/5'),
                    ),
                    const LearningProgress(value: 1 / 5, label: 'Từ mới 1/5'),
                    LearningCard(
                      highlight: true,
                      child: Column(
                        children: [
                          const ExcludeSemantics(
                            child: Text('🍎', style: TextStyle(fontSize: 76)),
                          ),
                          Text(
                            '사과',
                            style: Theme.of(context).textTheme.displayMedium,
                          ),
                          const Text('[sa-gwa]'),
                          const LearningChip('Quả táo'),
                          const PronunciationButton(text: '사과'),
                        ],
                      ),
                    ),
                    const LearningExampleCard(
                      title: 'Ví dụ',
                      sentence: '저는 사과를 좋아해요.',
                      translation: 'Tôi thích ăn táo.',
                      playAudio: false,
                    ),
                  ],
                ),
                bottomNavigationBar: LearningFooter(
                  child: LearningButtonRow(
                    secondary: LearningSecondaryButton(
                      onPressed: state
                          ? null
                          : () {
                              cubit.remember();
                              AppToast.success('Đã đánh dấu nhớ.');
                            },
                      label: state ? 'Đã đánh dấu nhớ' : 'Đã nhớ',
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
