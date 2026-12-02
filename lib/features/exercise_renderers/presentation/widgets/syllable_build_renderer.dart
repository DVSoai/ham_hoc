import '../bloc/exercise_order.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/exercise_layout.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/token_selection_cubit.dart';
import '../bloc/token_selection_state.dart';
import 'exercise_items.dart';

enum JamoLayout {
  leftRight,
  topBottom,
  leftRightFinal,
  topBottomFinal;

  bool get vertical => this == topBottom || this == topBottomFinal;

  String get example => vertical ? 'ㄱ + ㅗ → 고' : 'ㄱ + ㅏ → 가';

  List<String> get guidance => [
    vertical
        ? 'Trên–Dưới: phụ âm trên, nguyên âm dưới.'
        : 'Trái–Phải: phụ âm trái, nguyên âm phải.',
    if (this == leftRightFinal || this == topBottomFinal)
      'Patchim: đặt phụ âm cuối bên dưới.',
  ];
}

class SyllableBuildRenderer extends StatelessWidget {
  const SyllableBuildRenderer({
    super.key,
    required this.instruction,
    required this.jamo,
    required this.targetOrder,
    required this.composedSyllable,
    required this.onCheck,
    this.example,
    this.layoutExamples,
    this.distractors = const [],
    this.showComposed = false,
    this.layout = JamoLayout.leftRight,
    this.art,
  }) : assert(targetOrder.length == 2 || targetOrder.length == 3);

  final String instruction;
  final List<ExerciseItem> jamo;
  final List<String> targetOrder;
  final String composedSyllable;

  /// Set by the caller after checking a correct answer.
  final bool showComposed;
  final ValueChanged<List<String>> onCheck;
  final String? example;
  final List<ExerciseItem> distractors;
  final List<String>? layoutExamples;
  final JamoLayout layout;
  final String? art;

  @override
  Widget build(BuildContext context) => RepositoryProvider<List<ExerciseItem>>(
    create: (_) => shuffledExerciseItems([...jamo, ...distractors], null),
    child: BlocProvider(
      create: (_) => TokenSelectionCubit(slotCount: targetOrder.length),
      child: BlocBuilder<TokenSelectionCubit, TokenSelectionState>(
        builder: (context, state) {
          final cubit = context.read<TokenSelectionCubit>();
          final tiles = context.read<List<ExerciseItem>>();
          final items = {for (final item in tiles) item.id: item.label};
          Widget slot(int index) {
            final id = state.slots[index];
            return DragTarget<String>(
              onWillAcceptWithDetails: (details) =>
                  items.containsKey(details.data) &&
                  !state.slots.contains(details.data) &&
                  id == null,
              onAcceptWithDetails: (details) =>
                  cubit.place(index, details.data),
              builder: (context, candidates, _) => Semantics(
                label: 'Vị trí ${index + 1}',
                child: InkWell(
                  key: ValueKey('jamo-slot-$index'),
                  onTap: id == null ? null : () => cubit.remove(index),
                  child: Ink(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: candidates.isEmpty ? null : AppColors.indigoSoft,
                      border: Border.all(color: AppColors.indigo.withAlpha(46)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        items[id] ?? '',
                        style: const TextStyle(fontSize: 27),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }

          final firstSlots = [
            for (var index = 0; index < 2; index++)
              Expanded(child: slot(index)),
          ];
          return ExerciseLayout(
            title: 'Ghép khối âm tiết',
            onCheck: state.complete ? () => onCheck(state.selected) : null,
            children: [
              LearningCard(
                tint: AppColors.indigoSoft,
                child: Row(
                  spacing: 10,
                  children: [
                    if (art case final name?)
                      LearningArt(name, width: 64, height: 64),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 6,
                        children: [
                          Text(instruction),
                          LearningChip(composedSyllable),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Center(
                child: SizedBox.square(
                  key: const ValueKey('syllable-target'),
                  dimension: 132,
                  child: LearningCard(
                    padding: const EdgeInsets.all(5),
                    child: showComposed && state.complete
                        ? Center(
                            child: Text(
                              composedSyllable,
                              style: Theme.of(context).textTheme.displayMedium,
                            ),
                          )
                        : Column(
                            spacing: 4,
                            children: [
                              Expanded(
                                flex: 2,
                                child: !layout.vertical
                                    ? Row(spacing: 4, children: firstSlots)
                                    : Column(spacing: 4, children: firstSlots),
                              ),
                              if (targetOrder.length == 3)
                                Expanded(child: slot(2)),
                            ],
                          ),
                  ),
                ),
              ),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final item in tiles)
                    Draggable<String>(
                      data: item.id,
                      maxSimultaneousDrags: state.slots.contains(item.id)
                          ? 0
                          : 1,
                      feedback: Material(
                        color: AppColors.indigoSoft,
                        borderRadius: BorderRadius.circular(8),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(
                            item.label,
                            style: const TextStyle(fontSize: 28),
                          ),
                        ),
                      ),
                      child: OutlinedButton(
                        key: ValueKey('jamo-${item.id}'),
                        onPressed:
                            state.complete || state.slots.contains(item.id)
                            ? null
                            : () => cubit.place(
                                state.slots.indexOf(null),
                                item.id,
                              ),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(55, 55),
                        ),
                        child: Text(
                          item.label,
                          style: const TextStyle(fontSize: 27),
                        ),
                      ),
                    ),
                ],
              ),
              LearningCard(
                tint: AppColors.indigoSoft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 5,
                  children: [
                    Text(
                      'Ví dụ ghép: ${example ?? layout.example}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const Text(
                      'Cách ghép khối âm tiết:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    for (final example in layoutExamples ?? layout.guidance)
                      Text(example),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    ),
  );
}
