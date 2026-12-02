import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../shared/presentation/course/active_course_cubit.dart';
import '../../../../shared/presentation/course/active_course_scope.dart';

import '../../../../common/widgets/app_toast.dart';
import '../../../../common/widgets/content_loading.dart';
import '../../../../common/widgets/i_list_view.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../app/di/injector.dart';
import '../../../../app/router/app_router.dart';
import '../../domain/usecases/get_wordbook_page.dart';
import '../bloc/wordbook_cubit.dart';
import '../bloc/wordbook_state.dart';

@RoutePage()
class WordbookPage extends StatelessWidget {
  const WordbookPage({super.key});

  @override
  Widget build(BuildContext context) =>
      const ActiveCourseScope(child: _CoursePage());
}

class _CoursePage extends StatelessWidget {
  const _CoursePage();

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => WordbookCubit(sl<GetWordbookPage>())..refresh(),
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      backgroundPainter: const LearningWaves(),
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: BaseAppBar(
            customTitle: const LearningBrand(),
            actions: [
              Builder(
                builder: (context) => IconButton(
                  tooltip: 'Bộ thẻ và ghi chú',
                  icon: const Icon(LucideIcons.notebookPen),
                  onPressed: () {
                    final state = context.read<WordbookCubit>().state;
                    final course = context
                        .read<ActiveCourseCubit>()
                        .preferences
                        .courseSelection
                        .activeCourse
                        .course;
                    context.router.root.push(
                      DeckLibraryRoute(
                        course: course,
                        words: state.visibleItems
                            .map((entry) => entry.toStudyWord())
                            .toList(),
                        collection: state.items
                            .map((entry) => entry.toStudyWord())
                            .toList(),
                      ),
                    );
                  },
                ),
              ),
              IconButton(
                tooltip: 'Ôn tập flashcard',
                icon: const Icon(LucideIcons.layers),
                onPressed: () =>
                    context.router.root.push(const FlashcardRoute()),
              ),
            ],
          ),
          useSafeArea: true,
          body: const _WordbookBody(),
        ),
      ),
    ),
  );
}

class _WordbookBody extends StatelessWidget {
  const _WordbookBody();

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<WordbookCubit, WordbookState>(
        listenWhen: (previous, current) =>
            current.error != null && current.error != previous.error,
        listener: (context, state) {
          if (state.error case final message?) AppToast.error(message);
        },
        builder: (context, state) {
          if (state.unavailable) return const ContentUnavailable();
          final cubit = context.read<WordbookCubit>();
          final entries = state.visibleItems;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: LearningHeading('Sổ từ của tôi', centered: true),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      onChanged: cubit.search,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(LucideIcons.search),
                        labelText: 'Tìm từ đã học...',
                        filled: true,
                        fillColor: AppColors.indigoSoft,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(16)),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      spacing: 10,
                      children: [
                        Expanded(
                          child: _WordbookFilter(
                            label: 'Unit 1',
                            selected: state.unitOne,
                            onTap: () => cubit.filter(unitOne: true),
                          ),
                        ),
                        Expanded(
                          child: _WordbookFilter(
                            label: 'Tất cả',
                            selected: !state.unitOne,
                            onTap: () => cubit.filter(unitOne: false),
                          ),
                        ),
                      ],
                    ),
                    if (entries.isNotEmpty && state.unitOne) ...[
                      const SizedBox(height: 12),
                      LearningCard(
                        tint: AppColors.indigoSoft,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        child: Text(
                          'Unit 1 · Làm quen (${entries.length} từ)',
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Expanded(
                child: IListView(
                  controller: cubit.refreshController,
                  onRefresh: cubit.refresh,
                  onLoad: cubit.loadMore,
                  enableLoadMore:
                      !state.hasReachedMax &&
                      state.error == null &&
                      !state.isLoading,
                  isLoading: state.isLoading,
                  emptyWidget: state.error == null
                      ? const Center(child: Text('Không tìm thấy từ phù hợp.'))
                      : ContentLoadError(
                          message: state.error!,
                          onRetry: state.loadMoreFailed
                              ? cubit.loadMore
                              : cubit.refresh,
                        ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: state.isLoading
                      ? 0
                      : entries.length +
                            (state.isLoadingMore ||
                                    state.error != null && entries.isNotEmpty
                                ? 1
                                : 0),
                  separator: const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    if (index == entries.length) {
                      if (state.isLoadingMore) {
                        return const ContentSkeleton(
                          blocks: [SkeletonBlock.row],
                        );
                      }
                      return ContentLoadError(
                        message: state.error!,
                        onRetry: state.loadMoreFailed
                            ? cubit.loadMore
                            : cubit.refresh,
                      );
                    }
                    final entry = entries[index];
                    return LearningCard(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        children: [
                          if (entry.illustration case final illustration?) ...[
                            LearningArt(illustration, width: 54, height: 58),
                            const SizedBox(width: 10),
                          ],
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  entry.word,
                                  style: const TextStyle(
                                    fontSize: 21,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  '[${entry.romanization}]',
                                  style: const TextStyle(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                Text(
                                  entry.meaning,
                                  style: const TextStyle(
                                    color: AppColors.indigoDark,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          PronunciationButton(
                            locale: entry.language.locale,
                            text: entry.word,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      );
}

class _WordbookFilter extends StatelessWidget {
  const _WordbookFilter({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ChoiceChip(
    label: SizedBox(
      width: double.infinity,
      child: Text(label, textAlign: TextAlign.center),
    ),
    showCheckmark: false,
    selectedColor: AppColors.indigo,
    backgroundColor: AppColors.indigoSoft,
    labelStyle: TextStyle(
      color: selected ? AppColors.white : AppColors.indigoDark,
      fontWeight: FontWeight.w700,
    ),
    shape: const StadiumBorder(),
    side: BorderSide.none,
    selected: selected,
    onSelected: (_) => onTap(),
  );
}
