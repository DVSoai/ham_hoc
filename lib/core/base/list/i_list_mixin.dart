import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../error/failures.dart';
import 'i_list_state.dart';

/// Phân trang + pull-to-refresh cho Bloc/Cubit, điều khiển [IListView] qua
/// [refreshController] (easy_refresh).
///
/// Cubit:
/// ```dart
/// class WordListCubit extends CubitWithApi<WordListState>
///     with IListMixin<Word, WordListState> {
///   @override
///   Future<Either<Failure, List<Word>>> fetchPage(int page) =>
///       _getWords(GetWordsParams(page: page, size: pageSize));
///
///   Future<void> refresh() => handleRefresh(
///     emit: emit,
///     loadingState: () => state.copyWith(isLoading: true),
///     successState: (items, reachedMax) => state.copyWith(
///       items: items, hasReachedMax: reachedMax, isLoading: false),
///     errorState: (message) => state.copyWith(error: message, isLoading: false),
///   );
///
///   Future<void> loadMore() => handleLoadMore(
///     emit: emit,
///     successState: (items, reachedMax) =>
///         state.copyWith(items: items, hasReachedMax: reachedMax),
///   );
/// }
/// ```
///
/// Bloc: truyền `emit` của event handler, ví dụ
/// `on<WordsRefreshed>((_, emit) => handleRefresh(emit: emit.call, ...))`.
mixin IListMixin<T, S extends IListState<T>> on BlocBase<S> {
  final EasyRefreshController refreshController = EasyRefreshController(
    controlFinishRefresh: true,
    controlFinishLoad: true,
  );

  /// Trang cuối cùng đã tải xong.
  late int page = firstPage;

  /// Trang đầu tiên của API (override thành 0 nếu API đếm từ 0).
  int get firstPage => 1;

  int get pageSize => 20;

  bool _isLoadingMore = false;

  Future<Either<Failure, List<T>>> fetchPage(int page);

  Future<void> handleRefresh({
    required void Function(S state) emit,
    S Function()? loadingState,
    required S Function(List<T> items, bool hasReachedMax) successState,
    required S Function(String errorMessage) errorState,
    S Function()? unavailableState,
  }) async {
    if (loadingState != null) emit(loadingState());

    final result = await _safeFetch(firstPage);
    if (isClosed) return;

    result.fold(
      (failure) {
        if (failure is ContentUnavailableFailure && unavailableState != null) {
          emit(unavailableState());
          refreshController
            ..finishRefresh()
            ..finishLoad(IndicatorResult.noMore);
          return;
        }
        emit(errorState(_messageOf(failure)));
        refreshController.finishRefresh(IndicatorResult.fail);
      },
      (items) {
        page = firstPage;
        final reachedMax = items.length < pageSize;
        emit(successState(items, reachedMax));
        refreshController
          ..finishRefresh()
          ..resetFooter();
        if (reachedMax) refreshController.finishLoad(IndicatorResult.noMore);
      },
    );
  }

  /// Lỗi khi load more không xoá danh sách đang có: mặc định chỉ báo footer
  /// thất bại; truyền [errorState] nếu muốn lưu thông báo lỗi vào state.
  Future<void> handleLoadMore({
    required void Function(S state) emit,
    required S Function(List<T> allItems, bool hasReachedMax) successState,
    S Function(String errorMessage)? errorState,
  }) async {
    if (_isLoadingMore) return;
    if (state.hasReachedMax) {
      refreshController.finishLoad(IndicatorResult.noMore);
      return;
    }

    _isLoadingMore = true;
    final nextPage = page + 1;
    final result = await _safeFetch(nextPage);
    _isLoadingMore = false;
    if (isClosed) return;

    result.fold(
      (failure) {
        if (errorState != null) emit(errorState(_messageOf(failure)));
        refreshController.finishLoad(IndicatorResult.fail);
      },
      (newItems) {
        page = nextPage;
        final reachedMax = newItems.length < pageSize;
        emit(successState([...state.items, ...newItems], reachedMax));
        refreshController.finishLoad(
          reachedMax ? IndicatorResult.noMore : IndicatorResult.success,
        );
      },
    );
  }

  Future<Either<Failure, List<T>>> _safeFetch(int page) async {
    try {
      return await fetchPage(page);
    } catch (e) {
      return Left(UnexpectedFailure(message: e.toString()));
    }
  }

  String _messageOf(Failure failure) => (failure.message?.isNotEmpty ?? false)
      ? failure.message!
      : 'common_unexpected_error'.tr();

  @override
  Future<void> close() {
    refreshController.dispose();
    return super.close();
  }
}
