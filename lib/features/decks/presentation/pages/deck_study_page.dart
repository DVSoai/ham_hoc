import '../../../../app/router/app_router.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/domain/entities/study_word.dart';
import '../bloc/deck_study_cubit.dart';
import '../bloc/deck_study_state.dart';

@RoutePage()
class DeckStudyPage extends StatelessWidget {
  const DeckStudyPage({super.key, required this.title, required this.words});
  final String title;
  final List<StudyWord> words;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => DeckStudyCubit(),
    child: BlocBuilder<DeckStudyCubit, DeckStudyState>(
      builder: (context, state) {
        final cubit = context.read<DeckStudyCubit>();
        final complete = words.isNotEmpty && state.index >= words.length;
        final word = words.isEmpty || complete ? null : words[state.index];
        return AppBackground(
          gradient: AppTheme.learningBackground,
          backgroundPainter: const LearningWaves(),
          child: BaseScaffold(
            configs: BaseScaffoldConfigs(
              appBar: BaseAppBar(title: title),
              useSafeArea: true,
              body: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  if (complete) ...[
                    const LearningArt('trophy', height: 140),
                    const LearningHeading(
                      'Đã hoàn thành bộ thẻ',
                      centered: true,
                    ),
                    const SizedBox(height: 16),
                    LearningPrimaryButton(
                      label: 'Hoàn thành',
                      onPressed: () => context.router.pop(true),
                    ),
                    LearningSecondaryButton(
                      label: 'Luyện tập với bộ thẻ',
                      onPressed: () => context.router.push(
                        LessonSessionRoute(words: words, deckTitle: title),
                      ),
                    ),
                  ] else if (word == null)
                    const LearningHeading('Danh sách chưa có từ.')
                  else ...[
                    LearningChip('${state.index + 1} / ${words.length}'),
                    const SizedBox(height: 12),
                    LearningCard(
                      child: Column(
                        spacing: 12,
                        children: [
                          LearningHeading(word.word, centered: true),
                          if (state.flipped) ...[
                            Text(word.reading),
                            Text(word.meaning),
                          ],
                          PronunciationButton(
                            text: word.word,
                            locale: word.course.locale,
                          ),
                          TextButton(
                            onPressed: cubit.flip,
                            child: Text(
                              state.flipped ? 'Xem mặt trước' : 'Lật thẻ',
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    LearningButtonRow(
                      secondary: LearningSecondaryButton(
                        label: 'Chưa nhớ',
                        onPressed: state.flipped ? cubit.next : null,
                      ),
                      primary: LearningPrimaryButton(
                        label: 'Đã nhớ',
                        onPressed: state.flipped ? cubit.next : null,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}
