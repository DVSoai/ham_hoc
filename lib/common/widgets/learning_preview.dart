import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app/di/injector.dart';
import '../../shared/domain/usecases/load_learning_preview.dart';
import '../../shared/presentation/bloc/learning_preview_cubit.dart';
import '../../shared/presentation/bloc/learning_preview_state.dart';
import 'content_loading.dart';

class LearningPreview<T> extends StatelessWidget {
  const LearningPreview({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) =>
        LearningPreviewCubit<T>(sl<LoadLearningPreview<T>>())..load(),
    child: child,
  );
}

class LearningPreviewBody<T> extends StatelessWidget {
  const LearningPreviewBody({
    super.key,
    required this.blocks,
    required this.builder,
    this.unavailable,
  });

  final List<SkeletonBlock> blocks;
  final Widget? unavailable;
  final Widget Function(T data) builder;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<LearningPreviewCubit<T>, LearningPreviewState<T>>(
        builder: (context, state) {
          if (state.data case final data? when state.isSuccess) {
            return builder(data);
          }
          if (state.isUnavailable) {
            return unavailable ?? const ContentUnavailable();
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            child: state.isFailure
                ? ContentLoadError(
                    message: state.error!,
                    onRetry: context.read<LearningPreviewCubit<T>>().load,
                  )
                : ContentSkeleton(blocks: blocks),
          );
        },
      );
}
