import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../shared/domain/entities/course.dart';

import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/course/active_course_cubit.dart';
import '../../../../shared/presentation/course/course_style.dart';
import '../../../../shared/domain/repositories/learning_preferences_repository.dart';
import '../bloc/hangul_cubit.dart';
import '../bloc/hangul_state.dart';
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
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  entry.letter,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              PronunciationButton(
                locale: Course.korean.locale,
                text: entry.example,
                size: 28,
              ),
            ],
          ),
          Text(
            '[${entry.sound}]',
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 5),
          LearningChip('${entry.example} (${entry.romanization})'),
        ],
      ),
    );
  }
}

@RoutePage()
class AlphabetHubPage extends StatelessWidget {
  const AlphabetHubPage({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<ActiveCourseCubit, LearningPreferences>(
        buildWhen: (previous, current) =>
            previous.activeCourse.course != current.activeCourse.course,
        builder: (context, state) {
          final course = state.activeCourse.course;
          return _AlphabetSections(key: ValueKey(course.code), course: course);
        },
      );
}

class _AlphabetSections extends StatelessWidget {
  const _AlphabetSections({super.key, required this.course});

  final Course course;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => HangulCubit(),
    child: BlocBuilder<HangulCubit, HangulState>(
      builder: (context, state) {
        final cubit = context.read<HangulCubit>();
        return LearningPreview<HangulContent>(
          child: AppBackground(
            gradient: AppTheme.learningBackground,
            backgroundPainter: const LearningWaves(),
            child: BaseScaffold(
              configs: BaseScaffoldConfigs(
                appBar: BaseAppBar(
                  customTitle: LearningBrand(
                    title: 'Bảng Hangul (${course.label})',
                  ),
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
                    LearningCard(
                      tint: AppColors.indigoSoft,
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        children: [
                          const Icon(
                            LucideIcons.info,
                            color: AppColors.indigoDark,
                          ),
                          const SizedBox(width: 7),
                          Expanded(
                            child: Text(
                              data.overviewNote,
                              style: const TextStyle(
                                color: AppColors.indigoDark,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        for (final tab in course.config.alphabetSections)
                          ChoiceChip(
                            showCheckmark: false,
                            labelPadding: const EdgeInsets.symmetric(
                              horizontal: 2,
                            ),
                            selectedColor: course.color,
                            backgroundColor: AppColors.indigoSoft,
                            side: BorderSide.none,
                            shape: const StadiumBorder(),
                            labelStyle: TextStyle(
                              color: state.activeTab == tab
                                  ? AppColors.white
                                  : AppColors.indigoDark,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                            label: Text(_sectionLabel(tab)),
                            selected: state.activeTab == tab,
                            onSelected: (_) => cubit.select(tab),
                          ),
                      ],
                    ),
                    ...switch (course.config.alphabetSections.contains(
                          state.activeTab,
                        )
                        ? state.activeTab
                        : course.config.alphabetSections.first) {
                      AlphabetSection.consonants => [
                        const LearningHeading('14 Phụ âm cơ bản'),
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
                        LearningCard(child: Text(data.initialIeungNote)),
                      ],
                      AlphabetSection.vowels => [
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
                      AlphabetSection.batchim => [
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
                                  locale: Course.korean.locale,
                                  text: example.audio,
                                ),
                                Text(example.note),
                              ],
                            ),
                          ),
                      ],
                      AlphabetSection.pinyin ||
                      AlphabetSection.tones ||
                      AlphabetSection.ipa => [
                        const LearningHeading('Sắp ra mắt'),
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

String _sectionLabel(AlphabetSection section) => switch (section) {
  AlphabetSection.consonants => 'Phụ âm (14)',
  AlphabetSection.vowels => 'Nguyên âm (10)',
  AlphabetSection.batchim => 'Batchim',
  AlphabetSection.pinyin => 'Pinyin',
  AlphabetSection.tones => 'Thanh điệu',
  AlphabetSection.ipa => 'IPA',
};
