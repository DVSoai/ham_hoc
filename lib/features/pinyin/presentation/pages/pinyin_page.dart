import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/pinyin_content.dart';

@RoutePage()
class PinyinPage extends StatelessWidget {
  const PinyinPage({super.key});

  @override
  Widget build(BuildContext context) => LearningPreview<PinyinContent>(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      backgroundPainter: const LearningWaves(),
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: const BaseAppBar(customTitle: LearningBrand()),
          useSafeArea: true,
          body: LearningContent<PinyinContent>.preview(
            const [
              SkeletonBlock.heading,
              SkeletonBlock.tiles,
              SkeletonBlock.row,
              SkeletonBlock.card,
            ],
            (data) => [
              LearningSessionBar(onClose: () => context.router.maybePop()),
              const LearningIntro(
                title: 'Bảng Pinyin & Thanh điệu',
                art: 'pinyin',
                tag: 'Tiếng Trung',
                subtitle:
                    'Làm quen với cách phát âm Pinyin và 4 thanh điệu trong tiếng Trung.',
              ),
              const LearningHeading('4 thanh điệu cơ bản'),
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
                      for (final (index, tone) in data.tones.indexed)
                        SizedBox(
                          width: width,
                          child: LearningCard(
                            tint: _toneTint(index),
                            padding: const EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 3,
                            ),
                            child: Column(
                              children: [
                                Icon(
                                  _toneMark(index),
                                  color: AppColors.error,
                                  size: 18,
                                ),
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
                                LearningArt(
                                  _toneArt(index),
                                  width: 45,
                                  height: 44,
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
              LearningCard(
                child: Column(
                  children: [
                    for (final group in data.initialGroups)
                      _PinyinRow(label: group.label, values: group.entries),
                    _PinyinRow(label: 'Bán nguyên âm', values: data.semivowels),
                  ],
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

IconData _toneMark(int index) => switch (index) {
  0 => LucideIcons.minus,
  1 => LucideIcons.arrowUpRight,
  2 => LucideIcons.chevronDown,
  _ => LucideIcons.arrowDownRight,
};
String _toneArt(int index) => switch (index) {
  0 => 'mother',
  1 => 'hemp',
  2 => 'horse',
  _ => 'anger',
};
Color _toneTint(int index) => switch (index) {
  0 => AppColors.english.withAlpha(25),
  1 => AppColors.korean.withAlpha(26),
  2 => AppColors.xp.withAlpha(23),
  _ => AppColors.success.withAlpha(24),
};

class _PinyinRow extends StatelessWidget {
  const _PinyinRow({required this.label, required this.values});
  final String label;
  final List<PinyinInitial> values;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      children: [
        SizedBox(width: 96, child: LearningChip(label)),
        for (final value in values)
          Expanded(
            child: Column(
              children: [
                Text(
                  value.symbol,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                PronunciationButton(
                  text: value.sample,
                  locale: 'zh-CN',
                  size: 34,
                  tooltip: 'Nghe âm tiết mẫu cho ${value.symbol}',
                ),
              ],
            ),
          ),
      ],
    ),
  );
}
