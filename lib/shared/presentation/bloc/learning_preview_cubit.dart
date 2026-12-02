import '../../../core/base/bloc/cubit_with_api.dart';
import '../../../core/base/state/section_state.dart';
import '../../../core/usecase/usecase.dart';
import '../../../core/error/failures.dart';
import '../../domain/usecases/load_learning_preview.dart';

import 'learning_preview_state.dart';

class LearningPreviewCubit<T> extends CubitWithApi<LearningPreviewState<T>> {
  LearningPreviewCubit(this._loadPreview) : super(LearningPreviewState<T>());

  final LoadLearningPreview<T> _loadPreview;

  Future<void> load() async {
    if (state.isLoading) return;
    emit(state.copyWith(status: SectionStatus.loading, clearError: true));
    await callApi<T, NoParams>(
      useCase: _loadPreview,
      onSuccess: (data) =>
          emit(state.copyWith(status: SectionStatus.success, data: data)),
      onFailure: (_) {},
      onFailureDetail: (failure) {
        if (failure is ContentUnavailableFailure) {
          emit(
            state.copyWith(status: SectionStatus.unavailable, clearError: true),
          );
        } else {
          emit(
            state.copyWith(
              status: SectionStatus.failure,
              error: 'Không tải được nội dung.',
            ),
          );
        }
      },
    );
  }
}
