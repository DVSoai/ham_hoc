import 'package:equatable/equatable.dart';

enum SectionStatus {
  initial,
  loading,
  success,
  failure,
  loadingMore,
  loadMoreFailure,
  noMoreData,
  unavailable,
}

/// State cho một khối dữ liệu (một section/màn) tải từ API.
class SectionState<T> extends Equatable {
  final SectionStatus status;
  final T? data;
  final String? error;

  const SectionState({
    this.status = SectionStatus.initial,
    this.data,
    this.error,
  });

  bool get isInitial => status == SectionStatus.initial;
  bool get isLoading => status == SectionStatus.loading;
  bool get isSuccess => status == SectionStatus.success;
  bool get isFailure => status == SectionStatus.failure;
  bool get isLoadingMore => status == SectionStatus.loadingMore;
  bool get isLoadMoreFailure => status == SectionStatus.loadMoreFailure;
  bool get isNoMoreData => status == SectionStatus.noMoreData;
  bool get hasData => data != null;
  bool get hasError => error != null;

  SectionState<T> copyWith({
    SectionStatus? status,
    T? data,
    String? error,
    bool clearError = false,
  }) => SectionState<T>(
    status: status ?? this.status,
    data: data ?? this.data,
    error: clearError ? null : error ?? this.error,
  );

  SectionState<T> loading() =>
      copyWith(status: SectionStatus.loading, clearError: true);

  SectionState<T> success(T data) =>
      copyWith(status: SectionStatus.success, data: data, clearError: true);

  SectionState<T> failure(String error) =>
      copyWith(status: SectionStatus.failure, error: error);

  SectionState<T> startLoadMore() =>
      copyWith(status: SectionStatus.loadingMore, clearError: true);

  SectionState<T> noMoreData() => copyWith(status: SectionStatus.noMoreData);

  SectionState<T> loadMoreFailure(String error) =>
      copyWith(status: SectionStatus.loadMoreFailure, error: error);

  @override
  List<Object?> get props => [status, data, error];
}
