import '../../../../core/base/list/i_list_state.dart';
import '../../domain/entities/wordbook_entry.dart';
import '../../domain/usecases/filter_wordbook_entries.dart';

final class WordbookState implements IListState<WordbookEntry> {
  WordbookState({
    List<WordbookEntry> items = const [],
    this.hasReachedMax = false,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.loadMoreFailed = false,
    this.unavailable = false,
    this.error,
    this.unitOne = true,
    this.query = '',
  }) : items = List.unmodifiable(items);

  @override
  final List<WordbookEntry> items;
  @override
  final bool hasReachedMax;
  final bool isLoading;
  final bool isLoadingMore;
  final bool loadMoreFailed;
  final bool unavailable;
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
    bool? unavailable,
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
    unavailable: unavailable ?? this.unavailable,
    unitOne: unitOne ?? this.unitOne,
    query: query ?? this.query,
  );
}
