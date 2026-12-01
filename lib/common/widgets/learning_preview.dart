import 'package:dartz/dartz.dart' show Unit;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/base/state/section_state.dart';
import '../../core/di/injector.dart';
import '../../shared/domain/usecases/load_learning_preview.dart';
import '../../shared/presentation/bloc/learning_preview_cubit.dart';
import 'content_loading.dart';

class LearningPreview extends StatelessWidget {
  const LearningPreview({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => LearningPreviewCubit(sl<LoadLearningPreview>())..load(),
    child: child,
  );
}

class LearningPreviewBody extends StatelessWidget {
  const LearningPreviewBody({
    super.key,
    required this.blocks,
    required this.child,
  });

  final List<SkeletonBlock> blocks;
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<LearningPreviewCubit, SectionState<Unit>>(
        builder: (context, state) {
          if (state.isSuccess) return child;
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            child: state.isFailure
                ? ContentLoadError(
                    message: state.error!,
                    onRetry: context.read<LearningPreviewCubit>().load,
                  )
                : ContentSkeleton(blocks: blocks),
          );
        },
      );
}
