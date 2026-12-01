import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/di/injector.dart';
import '../../../../core/router/app_router.dart';
import '../bloc/hangul_cubit.dart';

const _tabs = [
  (HangulTab.consonants, 'Phụ âm (14)'),
  (HangulTab.vowels, 'Nguyên âm (10)'),
  (HangulTab.syllables, 'Ghép âm tiết'),
];

const _consonants = [
  ('ㄱ', 'g/k', '가', 'ga'),
  ('ㄴ', 'n', '나', 'na'),
  ('ㄷ', 'd/t', '다', 'da'),
  ('ㄹ', 'r/l', '라', 'ra'),
  ('ㅁ', 'm', '마', 'ma'),
  ('ㅂ', 'b/p', '바', 'ba'),
  ('ㅅ', 's', '사', 'sa'),
  ('ㅇ', 'ng', '아', 'a'),
  ('ㅈ', 'j', '자', 'ja'),
  ('ㅊ', 'ch', '차', 'cha'),
  ('ㅋ', 'k', '카', 'ka'),
  ('ㅌ', 't', '타', 'ta'),
  ('ㅍ', 'p', '파', 'pa'),
  ('ㅎ', 'h', '하', 'ha'),
];

const _vowels = [
  ('ㅏ', 'a'),
  ('ㅑ', 'ya'),
  ('ㅓ', 'eo'),
  ('ㅕ', 'yeo'),
  ('ㅗ', 'o'),
  ('ㅛ', 'yo'),
  ('ㅜ', 'u'),
  ('ㅠ', 'yu'),
  ('ㅡ', 'eu'),
  ('ㅣ', 'i'),
];

class _Consonant extends StatelessWidget {
  const _Consonant({required this.entry});

  final (String, String, String, String) entry;

  @override
  Widget build(BuildContext context) {
    final (letter, sound, example, romanization) = entry;
    return LearningCard(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: Column(
        children: [
          Text(letter, style: Theme.of(context).textTheme.headlineMedium),
          Text('[$sound]'),
          Text('$example ($romanization)', textAlign: TextAlign.center),
          PronunciationButton(text: example),
        ],
      ),
    );
  }
}

@RoutePage()
class HangulPage extends StatelessWidget {
  const HangulPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<HangulCubit>(),
    child: BlocBuilder<HangulCubit, HangulTab>(
      builder: (context, state) {
        final cubit = context.read<HangulCubit>();
        return LearningPreview(
          child: AppBackground(
            gradient: AppTheme.learningBackground,
            child: BaseScaffold(
              configs: BaseScaffoldConfigs(
                appBar: BaseAppBar(
                  title: 'Bảng Hangul (Tiếng Hàn)',
                  actions: [
                    IconButton(
                      tooltip: 'Bảng Pinyin',
                      icon: const Icon(Icons.translate),
                      onPressed: () =>
                          context.router.root.push(const PinyinRoute()),
                    ),
                  ],
                ),
                useSafeArea: true,
                body: LearningContent.preview(
                  const [
                    SkeletonBlock.caption,
                    SkeletonBlock.row,
                    SkeletonBlock.heading,
                    SkeletonBlock.tiles,
                    SkeletonBlock.tiles,
                    SkeletonBlock.tiles,
                    SkeletonBlock.tiles,
                  ],
                  [
                    const Text('Âm Hàn khác âm Việt, nghe audio để bắt chước.'),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        for (final (tab, name) in _tabs)
                          ChoiceChip(
                            label: Text(name),
                            selected: state == tab,
                            onSelected: (_) => cubit.select(tab),
                          ),
                      ],
                    ),
                    ...switch (state) {
                      HangulTab.consonants => [
                        const LearningHeading('14 Phụ âm cơ bản'),
                        const LearningCard(
                          child: Text(
                            'ㅇ không phát âm khi đứng đầu âm tiết, chỉ đọc là “ng” khi đứng cuối âm tiết.',
                          ),
                        ),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final columns =
                                constraints.maxWidth >= 320 &&
                                    MediaQuery.textScalerOf(
                                          context,
                                        ).scale(14) <=
                                        18
                                ? 4
                                : 2;
                            const gap = 8.0;
                            final width =
                                (constraints.maxWidth - gap * (columns - 1)) /
                                columns;
                            return Wrap(
                              spacing: gap,
                              runSpacing: gap,
                              children: [
                                for (final entry in _consonants)
                                  SizedBox(
                                    width: width,
                                    child: _Consonant(entry: entry),
                                  ),
                              ],
                            );
                          },
                        ),
                      ],
                      HangulTab.vowels => [
                        const LearningHeading('10 Nguyên âm cơ bản'),
                        LearningCard(
                          child: Wrap(
                            spacing: 16,
                            runSpacing: 12,
                            children: [
                              for (final (letter, romanization) in _vowels)
                                Text(
                                  '$letter [$romanization]',
                                  style: const TextStyle(fontSize: 18),
                                ),
                            ],
                          ),
                        ),
                      ],
                      HangulTab.syllables => const [
                        LearningHeading('Ghép âm tiết'),
                        LearningCard(
                          child: Column(
                            children: [
                              Text(
                                'ㄱ + ㅏ → 가 (ga)',
                                style: TextStyle(fontSize: 22),
                              ),
                              PronunciationButton(text: '가'),
                              Text('Phụ âm đứng đầu, nguyên âm đứng sau.'),
                            ],
                          ),
                        ),
                        LearningCard(
                          child: Column(
                            children: [
                              Text(
                                'ㅇ + ㅏ → 아 (a)',
                                style: TextStyle(fontSize: 22),
                              ),
                              PronunciationButton(text: '아'),
                              Text('ㅇ đứng đầu âm tiết không phát âm.'),
                            ],
                          ),
                        ),
                      ],
                    },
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
