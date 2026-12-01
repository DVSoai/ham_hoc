import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../common/widgets/course_reference.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/domain/entities/course.dart';
import '../../../../shared/presentation/course/course_style.dart';
import '../../domain/entities/pinyin_content.dart';

@RoutePage()
class PinyinPage extends StatelessWidget {
  const PinyinPage({super.key, this.inAlphabetHub = false});
  final bool inAlphabetHub;

  @override
  Widget build(BuildContext context) {
    const course = Course.chinese;
    final accent = course.color;
    return LearningPreview<PinyinContent>(
      child: AppBackground(
        gradient: AppTheme.learningBackground,
        backgroundPainter: const LearningWaves(),
        child: BaseScaffold(
          configs: BaseScaffoldConfigs(
            appBar: const CourseReferenceAppBar(),
            useSafeArea: true,
            body: LearningContent<PinyinContent>.preview(
              const [
                SkeletonBlock.heading,
                SkeletonBlock.card,
                SkeletonBlock.tiles,
                SkeletonBlock.tiles,
              ],
              (data) => [
                ReferenceHeader(
                  course,
                  'Bảng Pinyin',
                  onBack: inAlphabetHub
                      ? () => context.tabsRouter.setActiveIndex(0)
                      : () => context.router.maybePop(),
                ),
                SoundGroup(
                  title: '4 thanh điệu',
                  icon: LucideIcons.audioLines,
                  samples: data.tones.map((tone) => tone.character),
                  locale: course.locale,
                  accent: accent,
                  children: [
                    Text(data.toneNote),
                    SoundGrid(
                      children: [
                        for (final tone in data.tones)
                          SoundCell(
                            symbol: tone.pinyin,
                            caption: tone.meaning,
                            detail: tone.character,
                            audio: tone.character,
                            locale: course.locale,
                            accent: accent,
                          ),
                      ],
                    ),
                  ],
                ),
                _PinyinSection(
                  title: 'Thanh mẫu (phụ âm đầu)',
                  groups: [
                    ...data.initialGroups,
                    PinyinGroup(
                      label: 'Bán nguyên âm',
                      entries: data.semivowels,
                    ),
                  ],
                ),
                _PinyinSection(
                  title: 'Vận mẫu (phần vần)',
                  groups: data.finalGroups,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PinyinSection extends StatelessWidget {
  const _PinyinSection({required this.title, required this.groups});
  final String title;
  final List<PinyinGroup> groups;

  @override
  Widget build(BuildContext context) {
    const course = Course.chinese;
    return SoundGroup(
      title: title,
      samples: groups.expand(
        (group) => group.entries.map((sound) => sound.sample),
      ),
      locale: course.locale,
      accent: course.color,
      children: [
        for (final group in groups) ...[
          Row(
            children: [
              Expanded(
                child: Text(
                  group.label,
                  style: TextStyle(
                    color: course.color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              PronunciationButton(
                text: group.entries.map((sound) => sound.sample).join('。'),
                locale: course.locale,
                label: 'Nghe toàn bộ',
                tooltip: 'Nghe toàn bộ: ${group.label}',
              ),
            ],
          ),
          SoundGrid(
            children: [
              for (final sound in group.entries)
                SoundCell(
                  symbol: sound.symbol,
                  audio: sound.sample,
                  locale: course.locale,
                  accent: course.color,
                ),
            ],
          ),
        ],
      ],
    );
  }
}
