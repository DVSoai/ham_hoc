import 'package:dartz/dartz.dart';

import '../../../../core/base/bloc/cubit_with_api.dart';
import '../../../../core/base/list/i_list_mixin.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/wordbook_entry.dart';
import '../../domain/usecases/get_wordbook_page.dart';

import 'wordbook_state.dart';

class WordbookCubit extends CubitWithApi<WordbookState>
    with IListMixin<WordbookEntry, WordbookState> {
  WordbookCubit(this._getPage) : super(WordbookState());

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
        unavailable: false,
        loadMoreFailed: false,
        clearError: true,
      ),
      successState: (items, reachedMax) => state.copyWith(
        items: items,
        hasReachedMax: reachedMax,
        isLoading: false,
      ),
      unavailableState: () => state.copyWith(
        items: const [],
        hasReachedMax: true,
        isLoading: false,
        unavailable: true,
        clearError: true,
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
