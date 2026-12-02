import 'package:equatable/equatable.dart';

import '../../../core/base/state/section_state.dart';

final class LearningPreviewState<T> extends Equatable {
  const LearningPreviewState({
    this.status = SectionStatus.initial,
    this.error,
    this.data,
  });

  final SectionStatus status;
  final String? error;
  final T? data;

  bool get isLoading => status == SectionStatus.loading;
  bool get isSuccess => status == SectionStatus.success;
  bool get isUnavailable => status == SectionStatus.unavailable;
  bool get isFailure => status == SectionStatus.failure;

  LearningPreviewState<T> copyWith({
    T? data,
    SectionStatus? status,
    String? error,
    bool clearError = false,
  }) => LearningPreviewState<T>(
    data: data ?? this.data,
    status: status ?? this.status,
    error: clearError ? null : error ?? this.error,
  );

  @override
  List<Object?> get props => [status, error, data];
}
