import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/base/bloc/cubit_with_api.dart';
import '../../../../core/base/list/i_list_mixin.dart';
import '../../../../core/base/list/i_list_state.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/wordbook_entry.dart';
import '../../domain/usecases/get_wordbook_page.dart';
import '../../domain/usecases/filter_wordbook_entries.dart';

class WordbookState implements IListState<WordbookEntry> {
  const WordbookState({
    this.items = const [],
    this.hasReachedMax = false,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.loadMoreFailed = false,
    this.error,
    this.unitOne = true,
    this.query = '',
  });

  @override
  final List<WordbookEntry> items;
  @override
  final bool hasReachedMax;
  final bool isLoading;
  final bool isLoadingMore;
  final bool loadMoreFailed;
  final String? error;
  final bool unitOne;
  final String query;

  List<WordbookEntry> get visibleItems =>
      filterWordbookEntries(items, query: query, unit: unitOne ? 1 : null);

  WordbookState copyWith({
    List<WordbookEntry>? items,
    bool? hasReachedMax,
    bool? isLoading,
    bool? isLoadingMore,
    bool? loadMoreFailed,
    bool clearError = false,
    String? error,
    bool? unitOne,
    String? query,
  }) => WordbookState(
    items: items ?? this.items,
    hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    isLoading: isLoading ?? this.isLoading,
    error: clearError ? null : error ?? this.error,
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    loadMoreFailed: loadMoreFailed ?? this.loadMoreFailed,
    unitOne: unitOne ?? this.unitOne,
    query: query ?? this.query,
  );
}

@injectable
class WordbookCubit extends CubitWithApi<WordbookState>
    with IListMixin<WordbookEntry, WordbookState> {
  WordbookCubit(this._getPage) : super(const WordbookState());

  final GetWordbookPage _getPage;

  @override
  Future<Either<Failure, List<WordbookEntry>>> fetchPage(int page) =>
      _getPage(page, pageSize).timeout(
        const Duration(seconds: 10),
        onTimeout: () => const Left(UnexpectedFailure()),
      );

  Future<void> refresh() async {
    if (state.isLoading || state.isLoadingMore) return;
    await handleRefresh(
      emit: emit,
      loadingState: () => state.copyWith(
        isLoading: true,
        loadMoreFailed: false,
        clearError: true,
      ),
      successState: (items, reachedMax) => state.copyWith(
        items: items,
        hasReachedMax: reachedMax,
        isLoading: false,
      ),
      errorState: (_) =>
          state.copyWith(error: 'Không tải được sổ từ.', isLoading: false),
    );
  }

  Future<void> loadMore() async {
    if (state.isLoading || state.isLoadingMore || state.hasReachedMax) return;
    emit(
      state.copyWith(
        isLoadingMore: true,
        loadMoreFailed: false,
        clearError: true,
      ),
    );
    await handleLoadMore(
      emit: emit,
      successState: (items, reachedMax) => state.copyWith(
        items: items,
        hasReachedMax: reachedMax,
        isLoadingMore: false,
      ),
      errorState: (_) => state.copyWith(
        isLoadingMore: false,
        loadMoreFailed: true,
        error: 'Không tải được thêm từ.',
      ),
    );
  }

  void filter({required bool unitOne}) =>
      emit(state.copyWith(unitOne: unitOne));

  void search(String query) => emit(state.copyWith(query: query));
}
