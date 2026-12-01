import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/base/list/i_list_mixin.dart';
import '../../../../core/base/list/i_list_state.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/wordbook_entry.dart';
import '../../domain/usecases/get_wordbook_page.dart';

class WordbookState implements IListState<WordbookEntry> {
  const WordbookState({
    this.items = const [],
    this.hasReachedMax = false,
    this.isLoading = false,
    this.error,
    this.unitOne = true,
    this.query = '',
  });

  @override
  final List<WordbookEntry> items;
  @override
  final bool hasReachedMax;
  final bool isLoading;
  final String? error;
  final bool unitOne;
  final String query;

  List<WordbookEntry> get visibleItems {
    final search = query.trim().toLowerCase();
    return items.where((entry) {
      if (unitOne && entry.unit != 1) return false;
      return [
        entry.word,
        entry.romanization,
        entry.meaning,
      ].any((value) => value.toLowerCase().contains(search));
    }).toList();
  }

  WordbookState copyWith({
    List<WordbookEntry>? items,
    bool? hasReachedMax,
    bool? isLoading,
    String? error,
    bool? unitOne,
    String? query,
  }) => WordbookState(
    items: items ?? this.items,
    hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    isLoading: isLoading ?? this.isLoading,
    error: error,
    unitOne: unitOne ?? this.unitOne,
    query: query ?? this.query,
  );
}

class WordbookCubit extends Cubit<WordbookState>
    with IListMixin<WordbookEntry, WordbookState> {
  WordbookCubit(this._getPage) : super(const WordbookState());

  final GetWordbookPage _getPage;

  @override
  Future<Either<Failure, List<WordbookEntry>>> fetchPage(int page) =>
      _getPage(page, pageSize);

  Future<void> refresh() => handleRefresh(
    emit: emit,
    loadingState: () => state.copyWith(isLoading: true),
    successState: (items, reachedMax) => state.copyWith(
      items: items,
      hasReachedMax: reachedMax,
      isLoading: false,
    ),
    errorState: (error) => state.copyWith(error: error, isLoading: false),
  );

  Future<void> loadMore() => handleLoadMore(
    emit: emit,
    successState: (items, reachedMax) =>
        state.copyWith(items: items, hasReachedMax: reachedMax),
  );

  void filter({required bool unitOne}) =>
      emit(state.copyWith(unitOne: unitOne));

  void search(String query) => emit(state.copyWith(query: query));
}
