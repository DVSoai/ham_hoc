import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../common/widgets/exercise_layout.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/exercise_order.dart';
import '../bloc/match_pairs_cubit.dart';
import '../bloc/match_pairs_state.dart';
import 'exercise_items.dart';

class MatchPairsRenderer extends StatelessWidget {
  const MatchPairsRenderer({
    super.key,
    required this.sources,
    required this.targets,
    required this.onCheck,
    this.random,
    this.sourceAudio = const {},
    this.targetAudio = const {},
  }) : assert(sources.length == targets.length);

  final List<ExerciseItem> sources;
  final List<ExerciseItem> targets;
  final ValueChanged<Map<String, String>> onCheck;
  final Random? random;
  final Map<String, VoidCallback> sourceAudio;
  final Map<String, VoidCallback> targetAudio;

  static const _gap = 8.0;

  @override
  Widget build(BuildContext context) => RepositoryProvider<List<ExerciseItem>>(
    create: (_) => shuffledExerciseItems(targets, random),
    child: BlocProvider(
      create: (_) => MatchPairsCubit(),
      child: BlocBuilder<MatchPairsCubit, MatchPairsState>(
        builder: (context, state) {
          final shuffled = context.read<List<ExerciseItem>>();
          final cubit = context.read<MatchPairsCubit>();
          final rowHeight =
              64.0 * MediaQuery.textScalerOf(context).scale(16) / 16;
          return ExerciseLayout(
            title: 'Ghép cặp',
            onCheck: sources.isNotEmpty && state.pairs.length == sources.length
                ? () => onCheck(state.pairs)
                : null,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      spacing: _gap,
                      children: [
                        for (final item in sources)
                          _PairTile(
                            item: item,
                            height: rowHeight,
                            selected:
                                state.active == item.id ||
                                state.pairs.containsKey(item.id),
                            locked: state.pairs.containsKey(item.id),
                            onListen: sourceAudio[item.id],
                            onTap: state.pairs.containsKey(item.id)
                                ? null
                                : () => cubit.selectSource(item.id),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 40,
                    height:
                        sources.length * (rowHeight + _gap) -
                        (sources.isEmpty ? 0 : _gap),
                    child: CustomPaint(
                      painter: _PairLinks(
                        sources,
                        shuffled,
                        state.pairs,
                        rowHeight,
                        _gap,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      spacing: _gap,
                      children: [
                        for (final item in shuffled)
                          _PairTile(
                            item: item,
                            height: rowHeight,
                            selected: state.pairs.containsValue(item.id),
                            locked: state.pairs.containsValue(item.id),
                            onListen: targetAudio[item.id],
                            rejected: state.rejected == item.id,
                            onTap:
                                state.active == null ||
                                    state.pairs.containsValue(item.id)
                                ? null
                                : () => cubit.connect(item.id),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    ),
  );
}

class _PairTile extends StatelessWidget {
  const _PairTile({
    required this.item,
    required this.height,
    required this.selected,
    required this.onTap,
    this.locked = false,
    this.rejected = false,
    this.onListen,
  });

  final ExerciseItem item;
  final double height;
  final bool selected;
  final VoidCallback? onTap;
  final bool locked;
  final bool rejected;
  final VoidCallback? onListen;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    child: Opacity(
      opacity: locked ? .5 : 1,
      child: Material(
        color: rejected
            ? AppColors.error.withAlpha(45)
            : selected
            ? AppColors.indigoSoft
            : AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: selected ? AppColors.indigo : AppColors.locked,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: height,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 5,
                children: [
                  if (item.art case final art?)
                    LearningArt(art, width: 29, height: 29),
                  Flexible(
                    child: Text(item.label, textAlign: TextAlign.center),
                  ),
                  if (onListen != null)
                    IconButton(
                      tooltip: 'Nghe ${item.label}',
                      onPressed: onListen,
                      icon: const Icon(LucideIcons.volume2, size: 17),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints.tightFor(
                        width: 36,
                        height: 44,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _PairLinks extends CustomPainter {
  const _PairLinks(
    this.sources,
    this.targets,
    this.pairs,
    this.rowHeight,
    this.gap,
  );

  final List<ExerciseItem> sources;
  final List<ExerciseItem> targets;
  final Map<String, String> pairs;
  final double rowHeight;
  final double gap;

  double _y(int index) => index * (rowHeight + gap) + rowHeight / 2;

  @override
  void paint(Canvas canvas, Size size) {
    final dots = Paint()..color = AppColors.indigo.withAlpha(155);
    final line = Paint()
      ..color = AppColors.indigo
      ..strokeWidth = 2;
    for (var index = 0; index < sources.length; index++) {
      final source = Offset(6, _y(index));
      canvas.drawCircle(source, 3, dots);
      canvas.drawCircle(Offset(size.width - 6, _y(index)), 3, dots);
      final targetId = pairs[sources[index].id];
      final targetIndex = targets.indexWhere((item) => item.id == targetId);
      if (targetIndex >= 0) {
        canvas.drawLine(source, Offset(size.width - 6, _y(targetIndex)), line);
      }
    }
  }

  @override
  bool shouldRepaint(_PairLinks oldDelegate) =>
      oldDelegate.pairs != pairs ||
      oldDelegate.sources != sources ||
      oldDelegate.targets != targets ||
      oldDelegate.rowHeight != rowHeight ||
      oldDelegate.gap != gap;
}
