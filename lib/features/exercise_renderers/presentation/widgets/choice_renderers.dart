import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../common/widgets/exercise_layout.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/theme/app_colors.dart';
import 'exercise_items.dart';

class ChooseWordRenderer extends StatelessWidget {
  const ChooseWordRenderer({
    super.key,
    this.title,
    required this.meaning,
    required this.options,
    required this.selectedId,
    required this.onSelect,
    required this.onCheck,
    this.art,
  });

  final String meaning;
  final String? art;
  final List<ExerciseItem> options;
  final String? selectedId;
  final ValueChanged<String> onSelect;
  final VoidCallback onCheck;

  final String? title;

  @override
  Widget build(BuildContext context) => _ChoiceExercise(
    title: title ?? 'Chọn từ theo nghĩa',
    prompts: [
      LearningCard(
        child: Column(
          spacing: 10,
          children: [
            if (art case final name?) LearningArt(name, height: 106),
            LearningChip(meaning),
          ],
        ),
      ),
    ],
    options: options,
    selectedId: selectedId,
    onSelect: onSelect,
    onCheck: onCheck,
    columns: 1,
  );
}

class ListenChooseRenderer extends StatelessWidget {
  const ListenChooseRenderer({
    super.key,
    this.title,
    required this.options,
    required this.selectedId,
    required this.onSelect,
    required this.onListen,
    required this.onListenSlowly,
    required this.onCheck,
  });

  final List<ExerciseItem> options;
  final String? selectedId;
  final ValueChanged<String> onSelect;
  final VoidCallback onListen;
  final VoidCallback? onListenSlowly;
  final VoidCallback onCheck;

  final String? title;

  @override
  Widget build(BuildContext context) => _ChoiceExercise(
    title: title ?? 'Nghe và chọn',
    prompts: [
      Wrap(
        alignment: WrapAlignment.spaceEvenly,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 12,
        runSpacing: 8,
        children: [
          IconButton.filledTonal(
            tooltip: 'Nghe',
            icon: const Icon(LucideIcons.volume2, size: 32),
            style: IconButton.styleFrom(
              backgroundColor: AppColors.indigoSoft,
              foregroundColor: AppColors.indigoDark,
              minimumSize: const Size(112, 68),
            ),
            onPressed: onListen,
          ),
          if (onListenSlowly != null)
            OutlinedButton.icon(
              onPressed: onListenSlowly,
              icon: const Icon(LucideIcons.turtle),
              label: const Text('Nghe chậm'),
            ),
        ],
      ),
    ],
    options: options,
    selectedId: selectedId,
    onSelect: onSelect,
    onCheck: onCheck,
    showOptionArt: true,
  );
}

class FillBlankRenderer extends StatelessWidget {
  const FillBlankRenderer({
    super.key,
    this.title,
    required this.sentence,
    this.translation,
    required this.options,
    required this.selectedId,
    required this.onSelect,
    required this.onCheck,
  });

  final String sentence;
  final String? translation;
  final List<ExerciseItem> options;
  final String? selectedId;
  final ValueChanged<String> onSelect;
  final VoidCallback onCheck;

  final String? title;

  @override
  Widget build(BuildContext context) => _ChoiceExercise(
    title: title ?? 'Điền chỗ trống',
    prompts: [
      _SentencePrompt(sentence),
      if (translation case final text?) Text(text),
    ],
    options: options,
    selectedId: selectedId,
    onSelect: onSelect,
    onCheck: onCheck,
  );
}

class ParticleChoiceRenderer extends StatelessWidget {
  const ParticleChoiceRenderer({
    super.key,
    required this.sentence,
    required this.rule,
    required this.options,
    required this.selectedId,
    required this.onSelect,
    required this.onCheck,
    this.art,
  });

  final String sentence;
  final String rule;
  final String? art;
  final List<ExerciseItem> options;
  final String? selectedId;
  final ValueChanged<String> onSelect;
  final VoidCallback onCheck;

  @override
  Widget build(BuildContext context) => _ChoiceExercise(
    title: 'Chọn tiểu từ phù hợp',
    prompts: [_SentencePrompt(sentence, art: art)],
    options: options,
    selectedId: selectedId,
    onSelect: onSelect,
    onCheck: onCheck,
    hint: rule,
  );
}

class ConjugateRenderer extends StatelessWidget {
  const ConjugateRenderer({
    super.key,
    required this.instruction,
    required this.sentence,
    required this.hint,
    required this.options,
    required this.selectedId,
    required this.onSelect,
    required this.onCheck,
    this.art,
  });

  final String instruction;
  final String sentence;
  final String hint;
  final String? art;
  final List<ExerciseItem> options;
  final String? selectedId;
  final ValueChanged<String> onSelect;
  final VoidCallback onCheck;

  @override
  Widget build(BuildContext context) => _ChoiceExercise(
    title: 'Chia động từ (hiện tại)',
    prompts: [
      _SentencePrompt(instruction, art: art, compact: true),
      if (sentence.isNotEmpty) _SentencePrompt(sentence),
    ],
    options: options,
    selectedId: selectedId,
    onSelect: onSelect,
    onCheck: onCheck,
    hint: hint.isEmpty ? null : hint,
  );
}

class _SentencePrompt extends StatelessWidget {
  const _SentencePrompt(this.text, {this.art, this.compact = false});

  final String text;
  final String? art;
  final bool compact;

  @override
  Widget build(BuildContext context) => LearningCard(
    tint: AppColors.indigoSoft,
    child: Row(
      spacing: 12,
      children: [
        if (art case final name?) LearningArt(name, width: 64, height: 64),
        Expanded(
          child: Text(
            text,
            textAlign: art == null ? TextAlign.center : TextAlign.start,
            style: compact
                ? Theme.of(context).textTheme.titleMedium
                : Theme.of(context).textTheme.titleLarge,
          ),
        ),
      ],
    ),
  );
}

class _ChoiceExercise extends StatelessWidget {
  const _ChoiceExercise({
    required this.title,
    required this.prompts,
    required this.options,
    required this.selectedId,
    required this.onSelect,
    required this.onCheck,
    this.hint,
    this.columns = 2,
    this.showOptionArt = false,
  });

  final String title;
  final List<Widget> prompts;
  final List<ExerciseItem> options;
  final String? selectedId;
  final ValueChanged<String> onSelect;
  final VoidCallback onCheck;
  final String? hint;
  final int columns;
  final bool showOptionArt;

  @override
  Widget build(BuildContext context) => ExerciseLayout(
    title: title,
    onCheck: options.any((option) => option.id == selectedId) ? onCheck : null,
    children: [
      ...prompts,
      LayoutBuilder(
        builder: (context, constraints) {
          final effectiveColumns =
              constraints.maxWidth < 280 ||
                  MediaQuery.textScalerOf(context).scale(16) > 24
              ? 1
              : columns;
          const gap = 8.0;
          return Wrap(
            spacing: gap,
            runSpacing: gap,
            children: [
              for (final option in options)
                SizedBox(
                  width:
                      (constraints.maxWidth - gap * (effectiveColumns - 1)) /
                      effectiveColumns,
                  child: showOptionArt
                      ? _IllustratedChoice(
                          item: option,
                          selected: selectedId == option.id,
                          onTap: () => onSelect(option.id),
                        )
                      : LearningChoice(
                          label: option.label,
                          icon: LucideIcons.circle,
                          selected: selectedId == option.id,
                          onTap: () => onSelect(option.id),
                        ),
                ),
            ],
          );
        },
      ),
      if (hint case final text?)
        LearningCard(
          tint: AppColors.indigoSoft,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              const Icon(LucideIcons.lightbulb, color: AppColors.streak),
              Expanded(child: Text(text)),
            ],
          ),
        ),
    ],
  );
}

class _IllustratedChoice extends StatelessWidget {
  const _IllustratedChoice({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final ExerciseItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    inMutuallyExclusiveGroup: true,
    child: Material(
      color: selected ? AppColors.indigoSoft : AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: selected ? AppColors.indigo : AppColors.locked),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            spacing: 6,
            children: [
              if (item.art case final art?)
                LearningArt(art, width: 86, height: 68),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 7,
                children: [
                  Icon(
                    selected ? LucideIcons.circleDot : LucideIcons.circle,
                    size: 19,
                    color: selected
                        ? AppColors.indigo
                        : AppColors.textSecondary,
                  ),
                  Flexible(
                    child: Text(
                      item.label,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
