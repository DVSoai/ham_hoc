import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/course_reference.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/domain/entities/course.dart';
import '../../../../shared/presentation/course/course_style.dart';
import '../../domain/entities/ipa_content.dart';

@RoutePage()
class IpaPage extends StatelessWidget {
  const IpaPage({super.key});

  @override
  Widget build(BuildContext context) {
    const course = Course.english;
    return LearningPreview<IpaContent>(
      child: AppBackground(
        gradient: AppTheme.learningBackground,
        backgroundPainter: const LearningWaves(),
        child: BaseScaffold(
          configs: BaseScaffoldConfigs(
            appBar: const CourseReferenceAppBar(),
            useSafeArea: true,
            body: LearningContent<IpaContent>.preview(
              const [
                SkeletonBlock.heading,
                SkeletonBlock.card,
                SkeletonBlock.tiles,
                SkeletonBlock.tiles,
                SkeletonBlock.tiles,
              ],
              (data) => [
                ReferenceHeader(
                  course,
                  'Bảng IPA',
                  onBack: () => context.router.maybePop(),
                ),
                for (final group in data.groups)
                  SoundGroup(
                    title: '${group.label} (${group.sounds.length} âm)',
                    samples: group.sounds.map((sound) => sound.example),
                    locale: course.locale,
                    accent: course.color,
                    children: [
                      SoundGrid(
                        children: [
                          for (final sound in group.sounds)
                            SoundCell(
                              symbol: sound.symbol,
                              caption: sound.example,
                              audio: sound.example,
                              locale: course.locale,
                              accent: course.color,
                              fontFamily: 'Noto Sans',
                            ),
                        ],
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
