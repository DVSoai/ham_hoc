import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/pinyin_content.dart';

@RoutePage()
class PinyinPage extends StatelessWidget {
  const PinyinPage({super.key});

  @override
  Widget build(BuildContext context) => LearningPreview<PinyinContent>(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: const BaseAppBar(title: 'Bảng Pinyin & Thanh điệu'),
          useSafeArea: true,
          body: LearningContent<PinyinContent>.preview(
            const [
              SkeletonBlock.heading,
              SkeletonBlock.tiles,
              SkeletonBlock.row,
              SkeletonBlock.card,
            ],
            (data) => [
              const LearningHeading('4 thanh điệu'),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns =
                      constraints.maxWidth >= 320 &&
                          MediaQuery.textScalerOf(context).scale(14) <= 18
                      ? 4
                      : 2;
                  const gap = 6.0;
                  final width =
                      (constraints.maxWidth - gap * (columns - 1)) / columns;
                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: [
                      for (final tone in data.tones)
                        SizedBox(
                          width: width,
                          child: LearningCard(
                            padding: const EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 3,
                            ),
                            child: Column(
                              children: [
                                Text(tone.label),
                                Text(
                                  tone.pinyin,
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                Text(
                                  tone.character,
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                PronunciationButton(
                                  text: tone.character,
                                  locale: 'zh-CN',
                                ),
                                Text(tone.meaning, textAlign: TextAlign.center),
                              ],
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
              LearningCard(child: Text(data.toneNote)),
              const LearningHeading('Bảng Pinyin cơ bản'),
              const Text('Thanh mẫu'),
              LearningCard(
                child: Wrap(
                  spacing: 14,
                  runSpacing: 12,
                  children: [
                    for (final initial in data.initials)
                      Text(initial, style: const TextStyle(fontSize: 18)),
                  ],
                ),
              ),
              const LearningHeading('Bán nguyên âm'),
              LearningCard(
                child: Text(
                  data.semivowels,
                  style: const TextStyle(fontSize: 20),
                ),
              ),
              const LearningHeading('Vận mẫu đơn'),
              LearningCard(
                child: Text(
                  data.simpleFinals,
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
