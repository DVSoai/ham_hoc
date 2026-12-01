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

@RoutePage()
class GrammarPage extends StatelessWidget {
  const GrammarPage({super.key});

  @override
  Widget build(BuildContext context) => LearningPreview(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: const BaseAppBar(customTitle: LearningBrand()),
          useSafeArea: true,
          body: const LearningContent.preview(
            [
              SkeletonBlock.caption,
              SkeletonBlock.heading,
              SkeletonBlock.card,
              SkeletonBlock.card,
              SkeletonBlock.card,
              SkeletonBlock.card,
            ],
            [
              Align(
                alignment: Alignment.centerLeft,
                child: LearningChip('Ngữ pháp'),
              ),
              LearningHeading('Cấu trúc SOV'),
              LearningCard(
                highlight: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Chủ ngữ → Tân ngữ → Động từ',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Trong câu tiếng Hàn, tân ngữ đứng trước động từ. Động từ đứng cuối câu.',
                    ),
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
                        Expanded(child: _SentencePart('Chủ ngữ', 'Tôi')),
                        Expanded(child: _SentencePart('Tân ngữ', 'táo')),
                        Expanded(child: _SentencePart('Động từ', 'thích ăn')),
                      ],
                    ),
                  ],
                ),
              ),
              LearningExampleCard(
                sentence: '저는 사과를 좋아해요.',
                translation: 'Tôi thích ăn táo.',
              ),
              LearningExampleCard(
                sentence: '저는 밥을 먹어요.',
                translation: 'Tôi ăn cơm.',
              ),
            ],
          ),
          bottomNavigationBar: LearningFooter(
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
