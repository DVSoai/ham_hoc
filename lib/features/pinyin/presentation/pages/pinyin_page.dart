import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';

const _tones = [
  ('Thanh 1', 'mā', '妈', 'mẹ'),
  ('Thanh 2', 'má', '麻', 'cây gai dầu'),
  ('Thanh 3', 'mǎ', '马', 'ngựa'),
  ('Thanh 4', 'mà', '骂', 'mắng'),
];

const _initials = [
  'b',
  'p',
  'm',
  'f',
  'd',
  't',
  'n',
  'l',
  'g',
  'k',
  'h',
  'j',
  'q',
  'x',
  'zh',
  'ch',
  'sh',
  'r',
  'z',
  'c',
  's',
];

@RoutePage()
class PinyinPage extends StatelessWidget {
  const PinyinPage({super.key});

  @override
  Widget build(BuildContext context) => LearningPreview(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: const BaseAppBar(title: 'Bảng Pinyin & Thanh điệu'),
          useSafeArea: true,
          body: LearningContent.preview(
            const [
              SkeletonBlock.heading,
              SkeletonBlock.tiles,
              SkeletonBlock.row,
              SkeletonBlock.card,
            ],
            [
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
                      for (final (tone, pinyin, character, meaning) in _tones)
                        SizedBox(
                          width: width,
                          child: LearningCard(
                            padding: const EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 3,
                            ),
                            child: Column(
                              children: [
                                Text(tone),
                                Text(
                                  pinyin,
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                Text(
                                  character,
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                PronunciationButton(
                                  text: character,
                                  locale: 'zh-CN',
                                ),
                                Text(meaning, textAlign: TextAlign.center),
                              ],
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
              const LearningCard(child: Text('Thanh điệu đổi nghĩa của từ.')),
              const LearningHeading('Bảng Pinyin cơ bản'),
              const Text('Thanh mẫu'),
              LearningCard(
                child: Wrap(
                  spacing: 14,
                  runSpacing: 12,
                  children: [
                    for (final initial in _initials)
                      Text(initial, style: const TextStyle(fontSize: 18)),
                  ],
                ),
              ),
              const LearningHeading('Bán nguyên âm'),
              const LearningCard(
                child: Text('y / w', style: TextStyle(fontSize: 20)),
              ),
              const LearningHeading('Vận mẫu đơn'),
              const LearningCard(
                child: Text(
                  'a • o • e • i • u • ü',
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
