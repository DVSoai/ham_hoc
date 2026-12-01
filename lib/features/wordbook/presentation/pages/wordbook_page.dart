import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/app_toast.dart';
import '../../../../common/widgets/content_loading.dart';
import '../../../../common/widgets/i_list_view.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/di/injector.dart';
import '../../../../core/router/app_router.dart';
import '../../domain/usecases/get_wordbook_page.dart';
import '../bloc/wordbook_cubit.dart';
import '../bloc/wordbook_state.dart';

@RoutePage()
class WordbookPage extends StatelessWidget {
  const WordbookPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => WordbookCubit(sl<GetWordbookPage>())..refresh(),
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: BaseAppBar(
            title: 'Sổ từ của tôi',
            actions: [
              IconButton(
                tooltip: 'Ôn tập flashcard',
                icon: const Icon(Icons.style_outlined),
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
          final cubit = context.read<WordbookCubit>();
          final entries = state.visibleItems;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      onChanged: cubit.search,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        labelText: 'Tìm từ đã học...',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      children: [
                        ChoiceChip(
                          label: const Text('Unit 1'),
                          selected: state.unitOne,
                          onSelected: (_) => cubit.filter(unitOne: true),
                        ),
                        ChoiceChip(
                          label: const Text('Tất cả'),
                          selected: !state.unitOne,
                          onSelected: (_) => cubit.filter(unitOne: false),
                        ),
                      ],
                    ),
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
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text('${entry.word} [${entry.romanization}]'),
                        subtitle: Text(entry.meaning),
                        trailing: PronunciationButton(text: entry.word),
                      ),
                    );
                  },
                ),
              ),
              if (state.items.isNotEmpty &&
                  MediaQuery.viewInsetsOf(context).bottom == 0)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: LearningCard(
                    highlight: true,
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.auto_stories_outlined),
                      title: Text('Bạn đã học được ${state.items.length} từ'),
                    ),
                  ),
                ),
            ],
          );
        },
      );
}
