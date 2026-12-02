import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import 'exercise_progress.dart';
import 'learning_actions.dart';
import 'learning_art.dart';

enum SkeletonBlock {
  progress(8),
  caption(22, .46),
  heading(34, .74),
  logo(96, .26),
  row(64),
  card(110),
  largeCard(220),
  tiles(86, 1, 4),
  pair(86, 1, 2);

  const SkeletonBlock(this.height, [this.widthFactor = 1, this.columns = 1]);

  final double height;
  final double widthFactor;
  final int columns;
}

class ContentSkeleton extends StatefulWidget {
  const ContentSkeleton({super.key, required this.blocks});

  final List<SkeletonBlock> blocks;

  static const listRows = [
    SkeletonBlock.row,
    SkeletonBlock.row,
    SkeletonBlock.row,
  ];

  @override
  State<ContentSkeleton> createState() => _ContentSkeletonState();
}

class _ContentSkeletonState extends State<ContentSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shimmer = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _shimmer.stop();
    } else if (!_shimmer.isAnimating) {
      _shimmer.repeat();
    }
  }

  @override
  void dispose() {
    _shimmer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Đang tải nội dung',
    excludeSemantics: true,
    child: AnimatedBuilder(
      animation: _shimmer,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final block in widget.blocks)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: block.widthFactor,
                  child: Row(
                    spacing: 8,
                    children: [
                      for (var column = 0; column < block.columns; column++)
                        Expanded(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: AppColors.locked,
                              borderRadius: BorderRadius.circular(
                                AppTheme.smallRadius,
                              ),
                            ),
                            child: SizedBox(height: block.height),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
      builder: (context, child) {
        if (!_shimmer.isAnimating) return child!;
        final offset = _shimmer.value * 4 - 2;
        return ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) => LinearGradient(
            begin: Alignment(offset - 1, 0),
            end: Alignment(offset + 1, 0),
            colors: const [
              AppColors.locked,
              AppColors.indigoSoft,
              AppColors.locked,
            ],
          ).createShader(bounds),
          child: child,
        );
      },
    ),
  );
}

class ContentLoadError extends StatelessWidget {
  const ContentLoadError({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(LucideIcons.alertCircle, color: AppColors.error),
        const SizedBox(height: 8),
        Text(message, textAlign: TextAlign.center),
        const SizedBox(height: 8),
        OutlinedButton(onPressed: onRetry, child: const Text('Thử lại')),
      ],
    ),
  );
}

class ContentUnavailable extends StatelessWidget {
  const ContentUnavailable({super.key, this.onChooseCourse, this.progress});

  final VoidCallback? onChooseCourse;
  final ExerciseProgress? progress;

  @override
  Widget build(BuildContext context) {
    if (progress == null && onChooseCourse == null) {
      return Center(
        child: Text(
          'Đang cập nhật',
          style: Theme.of(context).textTheme.titleMedium,
        ),
      );
    }
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: (constraints.maxHeight - 32).clamp(0.0, double.infinity),
          ),
          child: Column(
            children: [
              ?progress,
              SizedBox(
                height: (constraints.maxHeight * .20).clamp(24.0, 130.0),
              ),
              const LearningArt(
                'exercise_unavailable',
                width: 255,
                height: 185,
              ),
              const SizedBox(height: 16),
              Text(
                'Đang cập nhật',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.indigoDark,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Nội dung này đang được bổ sung.\nVui lòng quay lại sau nhé!',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary),
              ),
              if (onChooseCourse case final chooseCourse?) ...[
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: LearningPrimaryButton(
                    label: 'Học khóa khác',
                    onPressed: chooseCourse,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
