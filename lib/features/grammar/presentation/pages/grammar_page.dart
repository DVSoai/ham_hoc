import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_example_card.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/router/app_router.dart';
import '../../domain/entities/grammar_content.dart';

@RoutePage()
class GrammarPage extends StatelessWidget {
  const GrammarPage({super.key});

  @override
  Widget build(BuildContext context) => LearningPreview<GrammarContent>(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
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
              Align(
                alignment: Alignment.centerLeft,
                child: LearningChip('Ngữ pháp'),
              ),
              LearningHeading(data.topic),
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
                            child: _SentencePart(part.label, part.example),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              for (final example in data.examples)
                LearningExampleCard(
                  sentence: example.sentence,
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
