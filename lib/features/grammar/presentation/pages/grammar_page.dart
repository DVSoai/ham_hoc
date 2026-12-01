import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_example_card.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/router/app_router.dart';
import '../../domain/entities/grammar_content.dart';

@RoutePage()
class GrammarPage extends StatelessWidget {
  const GrammarPage({super.key});

  @override
  Widget build(BuildContext context) => LearningPreview<GrammarContent>(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      backgroundPainter: const LearningWaves(),
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: const BaseAppBar(customTitle: LearningBrand()),
          useSafeArea: true,
          body: LearningContent<GrammarContent>.preview(
            const [
              SkeletonBlock.caption,
              SkeletonBlock.heading,
              SkeletonBlock.card,
              SkeletonBlock.card,
              SkeletonBlock.card,
              SkeletonBlock.card,
            ],
            (data) => [
              LearningSessionBar(onClose: () => context.router.maybePop()),
              Align(
                alignment: Alignment.centerLeft,
                child: LearningChip('Ngữ pháp'),
              ),
              LearningIntro(
                title: data.topic,
                art: 'sov',
                subtitle: data.pattern,
              ),
              LearningCard(
                highlight: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.pattern,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(data.explanation),
                  ],
                ),
              ),
              LearningCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cấu trúc câu',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final part in data.parts)
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 3),
                              padding: const EdgeInsets.symmetric(
                                vertical: 8,
                                horizontal: 3,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.indigoSoft,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: _SentencePart(part.label, part.role),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              LearningCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const LearningHeading('Ví dụ cấu trúc'),
                    const SizedBox(height: 8),
                    Table(
                      defaultVerticalAlignment:
                          TableCellVerticalAlignment.middle,
                      border: TableBorder.all(color: AppColors.indigoSoft),
                      children: [
                        TableRow(
                          decoration: const BoxDecoration(
                            color: AppColors.indigoSoft,
                          ),
                          children: [
                            for (final part in data.parts)
                              Padding(
                                padding: const EdgeInsets.all(6),
                                child: Text(
                                  part.label,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                          ],
                        ),
                        TableRow(
                          children: [
                            for (final part in data.parts)
                              Padding(
                                padding: const EdgeInsets.all(6),
                                child: _SentencePart(
                                  part.korean,
                                  '(${part.example})',
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const LearningHeading('Ví dụ cụ thể'),
              for (final example in data.examples)
                LearningExampleCard(
                  locale: coursePronunciationLocale,
                  sentence: example.sentence,
                  illustration: example.illustration,
                  romanization: example.romanization,
                  translation: example.translation,
                ),
            ],
          ),
          bottomNavigationBar: LearningFooter<GrammarContent>(
            child: LearningPrimaryButton(
              onPressed: () => context.router.push(LessonPlayerRoute()),
              label: 'Luyện tập ngay',
            ),
          ),
        ),
      ),
    ),
  );
}

class _SentencePart extends StatelessWidget {
  const _SentencePart(this.label, this.example);

  final String label;
  final String example;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(
        label,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.labelLarge,
      ),
      Text(example, textAlign: TextAlign.center),
    ],
  );
}
