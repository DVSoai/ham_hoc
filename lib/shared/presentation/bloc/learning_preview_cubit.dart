import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../core/base/bloc/cubit_with_api.dart';
import '../../../core/base/state/section_state.dart';
import '../../../core/usecase/usecase.dart';
import '../../domain/usecases/load_learning_preview.dart';

@injectable
class LearningPreviewCubit extends CubitWithApi<SectionState<Unit>> {
  LearningPreviewCubit(this._loadPreview) : super(const SectionState());

  final LoadLearningPreview _loadPreview;

  Future<void> load() async {
    if (state.isLoading) return;
    emit(state.loading());
    await callApi<Unit, NoParams>(
      useCase: _loadPreview,
      onSuccess: (value) => emit(state.success(value)),
      onFailure: (_) => emit(state.failure('Không tải được nội dung.')),
    );
  }
}
