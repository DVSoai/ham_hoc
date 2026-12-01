import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../common/widgets/course_reference.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/domain/entities/course.dart';
import '../../../../shared/domain/repositories/learning_preferences_repository.dart';
import '../../../../shared/presentation/course/active_course_cubit.dart';
import '../../../../shared/presentation/course/course_style.dart';
import '../../../ipa/presentation/pages/ipa_page.dart';
import '../../../pinyin/presentation/pages/pinyin_page.dart';
import '../../domain/entities/hangul_content.dart';
import '../bloc/hangul_cubit.dart';
import '../bloc/hangul_state.dart';

@RoutePage()
class AlphabetHubPage extends StatelessWidget {
  const AlphabetHubPage({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<ActiveCourseCubit, LearningPreferences>(
        buildWhen: (previous, current) =>
            previous.activeCourse.course != current.activeCourse.course,
        builder: (context, state) => switch (state.activeCourse.course) {
          Course.english => const IpaPage(),
          Course.chinese => const PinyinPage(inAlphabetHub: true),
          Course.korean => const _HangulReference(),
        },
      );
}

class _HangulReference extends StatelessWidget {
  const _HangulReference();

  @override
  Widget build(BuildContext context) {
    const course = Course.korean;
    return BlocProvider(
      create: (_) => HangulCubit(),
      child: LearningPreview<HangulContent>(
        child: AppBackground(
          gradient: AppTheme.learningBackground,
          backgroundPainter: const LearningWaves(),
          child: BaseScaffold(
            configs: BaseScaffoldConfigs(
              appBar: const CourseReferenceAppBar(),
              useSafeArea: true,
              body: BlocBuilder<HangulCubit, HangulState>(
                builder: (context, state) =>
                    LearningContent<HangulContent>.preview(
                      const [
                        SkeletonBlock.heading,
                        SkeletonBlock.card,
                        SkeletonBlock.tiles,
                      ],
                      (data) => [
                        ReferenceHeader(
                          course,
                          'Bảng Hangul (${course.label})',
                          onBack: () => context.tabsRouter.setActiveIndex(0),
                        ),
                        Wrap(
                          spacing: 8,
                          children: [
                            for (final tab in course.config.alphabetSections)
                              ChoiceChip(
                                showCheckmark: false,
                                selectedColor: AppColors.indigo,
                                backgroundColor: AppColors.indigoSoft,
                                labelStyle: TextStyle(
                                  color: state.activeTab == tab
                                      ? AppColors.white
                                      : AppColors.indigoDark,
                                ),
                                label: Text(_sectionLabel(tab)),
                                selected: state.activeTab == tab,
                                onSelected: (_) =>
                                    context.read<HangulCubit>().select(tab),
                              ),
                          ],
                        ),
                        if (state.activeTab == AlphabetSection.batchim) ...[
                          const LearningHeading('Batchim (phụ âm cuối)'),
                          LearningCard(child: Text(data.batchimNote)),
                          const LearningHeading('Ghép âm tiết'),
                          for (final example in data.examples)
                            LearningCard(
                              child: Column(
                                children: [
                                  Text(
                                    example.expression,
                                    style: const TextStyle(fontSize: 22),
                                  ),
                                  PronunciationButton(
                                    locale: course.locale,
                                    text: example.audio,
                                  ),
                                  Text(example.note),
                                ],
                              ),
                            ),
                        ] else ...[
                          if (state.activeTab ==
                              AlphabetSection.consonants) ...[
                            _consonantGroup(
                              '14 Phụ âm cơ bản',
                              data.consonants,
                            ),
                            _consonantGroup(
                              'Phụ âm đôi (5)',
                              data.doubleConsonants,
                            ),
                          ],
                          _vowelGroup('10 Nguyên âm cơ bản', data.vowels),
                          _vowelGroup(
                            'Nguyên âm ghép (11)',
                            data.compoundVowels,
                          ),
                          LearningCard(
                            tint: AppColors.indigoSoft,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 6,
                              children: [
                                const Text(
                                  'Ghi chú',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(data.syllableNote),
                                Text(data.initialIeungNote),
                                Text(data.overviewNote),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget _consonantGroup(String title, List<HangulConsonant> entries) {
  const course = Course.korean;
  return SoundGroup(
    title: title,
    samples: entries.map((entry) => entry.example),
    locale: course.locale,
    accent: course.color,
    children: [
      SoundGrid(
        children: [
          for (final entry in entries)
            SoundCell(
              symbol: entry.letter,
              caption: entry.sound,
              audio: entry.example,
              locale: course.locale,
              accent: course.color,
              fontFamily: 'Noto Sans KR',
            ),
        ],
      ),
    ],
  );
}

Widget _vowelGroup(String title, List<HangulVowel> entries) {
  const course = Course.korean;
  return SoundGroup(
    title: title,
    icon: LucideIcons.audioWaveform,
    samples: entries.map((entry) => entry.example),
    locale: course.locale,
    accent: course.color,
    children: [
      SoundGrid(
        children: [
          for (final entry in entries)
            SoundCell(
              symbol: entry.letter,
              caption: entry.romanization,
              audio: entry.example,
              locale: course.locale,
              accent: course.color,
              fontFamily: 'Noto Sans KR',
            ),
        ],
      ),
    ],
  );
}

String _sectionLabel(AlphabetSection section) => switch (section) {
  AlphabetSection.consonants => 'Phụ âm (14)',
  AlphabetSection.vowels => 'Nguyên âm (10)',
  AlphabetSection.batchim => 'Batchim',
  AlphabetSection.pinyin => 'Pinyin',
  AlphabetSection.tones => 'Thanh điệu',
  AlphabetSection.ipa => 'IPA',
};
