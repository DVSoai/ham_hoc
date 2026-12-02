import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/exercise_layout.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/exercise_order.dart';
import '../bloc/token_selection_cubit.dart';
import '../bloc/token_selection_state.dart';
import 'exercise_items.dart';

class ArrangeSentenceRenderer extends StatelessWidget {
  const ArrangeSentenceRenderer({
    super.key,
    required this.prompt,
    required this.words,
    this.distractors = const [],
    required this.onCheck,
    this.art,
    this.random,
  });

  final String prompt;
  final List<ExerciseItem> words;
  final List<ExerciseItem> distractors;
  final String? art;
  final ValueChanged<List<String>> onCheck;
  final Random? random;

  @override
  Widget build(BuildContext context) => _SentenceBuilder(
    title: 'Sắp xếp câu',
    prompt: prompt,
    words: [...words, ...distractors],
    art: art,
    onCheck: onCheck,
    random: random,
  );
}

class TranslateChooseRenderer extends StatelessWidget {
  const TranslateChooseRenderer({
    super.key,
    required this.prompt,
    required this.words,
    this.distractors = const [],
    required this.onCheck,
    this.art,
    this.random,
  });

  final String prompt;
  final List<ExerciseItem> words;
  final List<ExerciseItem> distractors;
  final String? art;
  final ValueChanged<List<String>> onCheck;
  final Random? random;

  @override
  Widget build(BuildContext context) => _SentenceBuilder(
    title: 'Dịch câu',
    prompt: prompt,
    words: [...words, ...distractors],
    art: art,
    onCheck: onCheck,
    random: random,
  );
}

class _SentenceBuilder extends StatelessWidget {
  const _SentenceBuilder({
    required this.title,
    required this.prompt,
    required this.words,
    required this.art,
    required this.onCheck,
    required this.random,
  });

  final String title;
  final String prompt;
  final List<ExerciseItem> words;
  final String? art;
  final ValueChanged<List<String>> onCheck;
  final Random? random;

  @override
  Widget build(BuildContext context) => RepositoryProvider<List<ExerciseItem>>(
    create: (_) => shuffledExerciseItems(words, random),
    child: BlocProvider(
      create: (_) => TokenSelectionCubit(),
      child: BlocBuilder<TokenSelectionCubit, TokenSelectionState>(
        builder: (context, state) {
          final cubit = context.read<TokenSelectionCubit>();
          final shuffled = context.read<List<ExerciseItem>>();
          final items = {for (final word in shuffled) word.id: word};
          final selected = state.selected;
          return ExerciseLayout(
            title: title,
            onCheck: state.complete ? () => onCheck(selected) : null,
            children: [
              LearningCard(
                tint: AppColors.indigoSoft,
                child: Row(
                  spacing: 12,
                  children: [
                    if (art case final name?)
                      LearningArt(name, width: 64, height: 64),
                    Expanded(
                      child: Text(
                        prompt,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                  ],
                ),
              ),
              LearningCard(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minHeight: 44,
                    minWidth: double.infinity,
                  ),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      for (final (index, id) in selected.indexed)
                        InputChip(
                          label: Text(items[id]!.label),
                          onDeleted: () => cubit.remove(index),
                          deleteButtonTooltipMessage: 'Bỏ ${items[id]!.label}',
                        ),
                    ],
                  ),
                ),
              ),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 6,
                children: [
                  for (final word in shuffled)
                    ActionChip(
                      key: ValueKey(word.id),
                      label: Text(word.label),
                      backgroundColor: AppColors.indigoSoft,
                      onPressed: selected.contains(word.id)
                          ? null
                          : () => cubit.add(word.id),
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
