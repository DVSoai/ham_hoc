import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/router/app_router.dart';
import '../bloc/hangul_cubit.dart';
import '../bloc/hangul_state.dart';
import '../models/hangul_tab.dart';
import '../../domain/entities/hangul_content.dart';

class _Consonant extends StatelessWidget {
  const _Consonant({required this.entry});

  final HangulConsonant entry;

  @override
  Widget build(BuildContext context) {
    return LearningCard(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: Column(
        children: [
          Text(entry.letter, style: Theme.of(context).textTheme.headlineMedium),
          Text('[${entry.sound}]'),
          Text(
            '${entry.example} (${entry.romanization})',
            textAlign: TextAlign.center,
          ),
          PronunciationButton(text: entry.example),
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
    create: (_) => HangulCubit(),
    child: BlocBuilder<HangulCubit, HangulState>(
      builder: (context, state) {
        final cubit = context.read<HangulCubit>();
        return LearningPreview<HangulContent>(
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
                body: LearningContent<HangulContent>.preview(
                  const [
                    SkeletonBlock.caption,
                    SkeletonBlock.row,
                    SkeletonBlock.heading,
                    SkeletonBlock.tiles,
                    SkeletonBlock.tiles,
                    SkeletonBlock.tiles,
                    SkeletonBlock.tiles,
                  ],
                  (data) => [
                    Text(data.overviewNote),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        for (final tab in HangulTab.values)
                          ChoiceChip(
                            label: Text(tab.label),
                            selected: state.activeTab == tab,
                            onSelected: (_) => cubit.select(tab),
                          ),
                      ],
                    ),
                    ...switch (state.activeTab) {
                      HangulTab.consonants => [
                        const LearningHeading('14 Phụ âm cơ bản'),
                        LearningCard(child: Text(data.initialIeungNote)),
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
                                for (final entry in data.consonants)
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
                              for (final vowel in data.vowels)
                                Text(
                                  '${vowel.letter} [${vowel.romanization}]',
                                  style: const TextStyle(fontSize: 18),
                                ),
                            ],
                          ),
                        ),
                      ],
                      HangulTab.syllables => [
                        const LearningHeading('Ghép âm tiết'),
                        for (final example in data.examples)
                          LearningCard(
                            child: Column(
                              children: [
                                Text(
                                  example.expression,
                                  style: const TextStyle(fontSize: 22),
                                ),
                                PronunciationButton(text: example.audio),
                                Text(example.note),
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
