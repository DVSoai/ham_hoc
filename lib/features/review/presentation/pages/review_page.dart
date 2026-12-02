import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/router/app_router.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/course/active_course_cubit.dart';

@RoutePage()
class ReviewPage extends StatelessWidget {
  const ReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final hasFlashcards = context.select(
      (ActiveCourseCubit cubit) => cubit
          .preferences
          .courseSelection
          .activeCourse
          .course
          .config
          .hasFlashcards,
    );
    return AppBackground(
      gradient: AppTheme.learningBackground,
      backgroundPainter: const LearningWaves(),
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: const BaseAppBar(title: 'Ôn tập', showLeading: false),
          useSafeArea: true,
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const LearningHeading('Chọn chế độ ôn tập'),
              const SizedBox(height: 12),
              LearningCard(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: ListTile(
                  leading: const Icon(LucideIcons.layers),
                  title: const Text('Flashcard'),
                  subtitle: Text(
                    hasFlashcards ? 'Ôn tập từ vựng' : 'Sắp ra mắt',
                  ),
                  enabled: hasFlashcards,
                  trailing: Icon(
                    hasFlashcards ? LucideIcons.chevronRight : LucideIcons.lock,
                  ),
                  onTap: hasFlashcards
                      ? () => context.router.root.push(const FlashcardRoute())
                      : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
