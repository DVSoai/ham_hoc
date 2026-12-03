import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../common/widgets/exercise_layout.dart';
import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/exercise.dart';

typedef PlayExerciseAudio = void Function(ExerciseAudio audio);

class ExerciseDisplayCard extends StatelessWidget {
  const ExerciseDisplayCard(
    this.display, {
    super.key,
    required this.onPlay,
    this.large = false,
    this.showTranslation = true,
  });

  final ExerciseDisplay display;
  final PlayExerciseAudio onPlay;
  final bool large;
  final bool showTranslation;

  @override
  Widget build(BuildContext context) => LearningCard(
    tint: AppColors.indigoSoft,
    child: Column(
      crossAxisAlignment: large
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      spacing: 6,
      children: [
        if (display.speaker case final speaker?) LearningChip(speaker),
        if (display.image case final art?)
          Center(child: LearningArt(art, height: large ? 118 : 50)),
        Row(
          mainAxisAlignment: large
              ? MainAxisAlignment.center
              : MainAxisAlignment.spaceBetween,
          spacing: 8,
          children: [
            Flexible(
              child: Text(
                display.text,
                textAlign: large ? TextAlign.center : TextAlign.start,
                style: large
                    ? Theme.of(context).textTheme.displaySmall
                    : Theme.of(context).textTheme.titleMedium,
              ),
            ),
            if (display.audio case final audio?)
              IconButton.filledTonal(
                tooltip: 'Nghe phát âm',
                onPressed: () => onPlay(audio),
                icon: const Icon(LucideIcons.volume2),
              ),
          ],
        ),
        if (display.reading case final reading?) Text('[$reading]'),
        if (showTranslation && display.translation != null)
          Text(
            display.translation!,
            style: const TextStyle(color: AppColors.textSecondary),
          ),
      ],
    ),
  );
}

class WordIntroRenderer extends StatelessWidget {
  const WordIntroRenderer({
    super.key,
    required this.exercise,
    required this.onPlay,
    required this.onContinue,
    required this.onRemember,
    required this.remembered,
  });
  final TeachingExercise exercise;
  final PlayExerciseAudio onPlay;
  final VoidCallback onContinue;
  final VoidCallback onRemember;
  final bool remembered;

  @override
  Widget build(BuildContext context) => ExerciseLayout(
    title: exercise.metadata.prompt ?? 'Từ mới',
    checkLabel: 'Tiếp theo',
    showCheckArrow: true,
    secondaryAction: LearningSecondaryButton(
      label: remembered ? 'Đã đánh dấu nhớ' : 'Đã nhớ',
      onPressed: remembered ? null : onRemember,
    ),
    onCheck: onContinue,
    children: [
      ExerciseDisplayCard(exercise.display, onPlay: onPlay, large: true),
      if (exercise.body?.isNotEmpty ?? false)
        Text(exercise.body!, textAlign: TextAlign.center),
      if (exercise.note case final note?) LearningCard(child: Text(note)),
      if (exercise.examples.isNotEmpty) const LearningHeading('Câu ví dụ'),
      for (final example in exercise.examples)
        ExerciseDisplayCard(example, onPlay: onPlay),
    ],
  );
}

class SymbolIntroRenderer extends StatelessWidget {
  const SymbolIntroRenderer({
    super.key,
    required this.exercise,
    required this.onPlay,
    required this.onContinue,
  });
  final TeachingExercise exercise;
  final PlayExerciseAudio onPlay;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) => ExerciseLayout(
    title: exercise.metadata.prompt ?? 'Làm quen ký hiệu',
    checkLabel: 'Tiếp theo',
    onCheck: onContinue,
    children: [
      ExerciseDisplayCard(exercise.display, onPlay: onPlay, large: true),
      if (exercise.body case final hint?) LearningCard(child: Text(hint)),
      if (exercise.note case final note?) LearningCard(child: Text(note)),
      for (final example in exercise.examples)
        ExerciseDisplayCard(example, onPlay: onPlay),
    ],
  );
}

class GrammarNoteRenderer extends StatelessWidget {
  const GrammarNoteRenderer({
    super.key,
    required this.exercise,
    required this.onPlay,
    required this.onContinue,
  });
  final TeachingExercise exercise;
  final PlayExerciseAudio onPlay;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) => ExerciseLayout(
    title: exercise.metadata.prompt ?? 'Ngữ pháp',
    checkLabel: 'Luyện tập ngay',
    onCheck: onContinue,
    children: [
      LearningCard(
        tint: AppColors.indigoSoft,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            const LearningArt('sov', width: 62, height: 62),
            LearningHeading(exercise.display.text),
            if (exercise.body case final note?) Text(note),
          ],
        ),
      ),
      if (exercise.pattern.isNotEmpty)
        LearningCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 9,
            children: [
              const Text(
                'Cấu trúc câu',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final part in exercise.pattern)
                    LearningChip(
                      part.text,
                      backgroundColor: switch (part.role) {
                        'subject' => AppColors.english.withAlpha(30),
                        'object' || 'noun' => AppColors.korean.withAlpha(30),
                        'verb' || 'ending' => AppColors.indigo.withAlpha(40),
                        _ => AppColors.indigoSoft,
                      },
                    ),
                ],
              ),
            ],
          ),
        ),
      if (exercise.examples.isNotEmpty) const LearningHeading('Ví dụ cụ thể'),
      for (final example in exercise.examples)
        ExerciseDisplayCard(example, onPlay: onPlay),
    ],
  );
}

class ChooseMeaningRenderer extends StatelessWidget {
  const ChooseMeaningRenderer({
    super.key,
    required this.exercise,
    required this.options,
    required this.selected,
    required this.onSelect,
    required this.onCheck,
    required this.onPlay,
  });
  final ChoiceExercise exercise;
  final List<ExerciseOption> options;
  final String? selected;
  final ValueChanged<String> onSelect;
  final VoidCallback onCheck;
  final PlayExerciseAudio onPlay;

  @override
  Widget build(BuildContext context) => ExerciseLayout(
    title: exercise.metadata.prompt ?? 'Chọn nghĩa đúng',
    onCheck: selected == null ? null : onCheck,
    children: [
      if (exercise.stem case final stem?)
        ExerciseDisplayCard(
          stem,
          onPlay: onPlay,
          large: true,
          showTranslation: false,
        ),
      for (final option in options)
        ExerciseChoiceTile(option, selected: selected, onSelect: onSelect),
    ],
  );
}

class DialogueStepRenderer extends StatelessWidget {
  const DialogueStepRenderer({
    super.key,
    required this.exercise,
    required this.options,
    required this.selected,
    required this.onSelect,
    required this.onCheck,
    required this.onPlay,
  });
  final ChoiceExercise exercise;
  final List<ExerciseOption> options;
  final String? selected;
  final ValueChanged<String> onSelect;
  final VoidCallback onCheck;
  final PlayExerciseAudio onPlay;

  @override
  Widget build(BuildContext context) => ExerciseLayout(
    title: 'Hội thoại',
    onCheck: selected == null ? null : onCheck,
    children: [
      for (final line in exercise.dialogue)
        ExerciseDisplayCard(line, onPlay: onPlay),
      LearningHeading(exercise.metadata.prompt ?? 'Chọn câu trả lời phù hợp'),
      if (exercise.learner case final learner?) Text(learner),
      for (final option in options)
        ExerciseChoiceTile(option, selected: selected, onSelect: onSelect),
    ],
  );
}

class TrueFalseRenderer extends StatelessWidget {
  const TrueFalseRenderer({
    super.key,
    required this.exercise,
    required this.selected,
    required this.onSelect,
    required this.onCheck,
    required this.onPlay,
  });
  final ChoiceExercise exercise;
  final String? selected;
  final ValueChanged<String> onSelect;
  final VoidCallback onCheck;
  final PlayExerciseAudio onPlay;

  @override
  Widget build(BuildContext context) => ExerciseLayout(
    title: exercise.metadata.prompt ?? 'Đúng hay sai?',
    onCheck: selected == null ? null : onCheck,
    children: [
      if (exercise.stem case final stem?)
        ExerciseDisplayCard(stem, onPlay: onPlay, large: true),
      if (exercise.statement case final text?) LearningCard(child: Text(text)),
      for (final option in exercise.options)
        ExerciseChoiceTile(option, selected: selected, onSelect: onSelect),
    ],
  );
}

class SpeakRepeatRenderer extends StatelessWidget {
  const SpeakRepeatRenderer({
    super.key,
    required this.exercise,
    required this.onPlay,
    required this.onContinue,
  });
  final TeachingExercise exercise;
  final PlayExerciseAudio onPlay;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) => ExerciseLayout(
    title: exercise.metadata.prompt ?? 'Nghe rồi nói lại',
    checkLabel: 'Tôi nói được',
    onCheck: onContinue,
    children: [
      ExerciseDisplayCard(exercise.display, onPlay: onPlay, large: true),
      const Text('Nghe, nói lại và tự đánh giá.', textAlign: TextAlign.center),
    ],
  );
}

class TraceCharacterRenderer extends StatelessWidget {
  const TraceCharacterRenderer({
    super.key,
    required this.exercise,
    required this.onPlay,
    required this.onContinue,
  });
  final TeachingExercise exercise;
  final PlayExerciseAudio onPlay;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) => ExerciseLayout(
    title: 'Luyện viết',
    checkLabel: 'Tiếp theo',
    onCheck: onContinue,
    children: [
      ExerciseDisplayCard(exercise.display, onPlay: onPlay, large: true),
      Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 250),
          child: AspectRatio(
            aspectRatio: 1,
            child: CustomPaint(
              painter: const _TraceGrid(),
              child: Center(
                child: Text(
                  exercise.display.text,
                  style: const TextStyle(
                    fontSize: 104,
                    color: AppColors.locked,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      if (exercise.strokeCount case final count?) LearningChip('$count nét'),
      const Text('Hoạt ảnh thứ tự nét đang được bổ sung.'),
    ],
  );
}

class _TraceGrid extends CustomPainter {
  const _TraceGrid();
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.indigo.withAlpha(110)
      ..style = PaintingStyle.stroke;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Offset.zero & size,
        const Radius.circular(AppTheme.smallRadius),
      ),
      paint,
    );
    canvas.drawLine(
      Offset(size.width / 2, 0),
      Offset(size.width / 2, size.height),
      paint,
    );
    canvas.drawLine(
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      paint,
    );
  }

  @override
  bool shouldRepaint(_TraceGrid oldDelegate) => false;
}

class ExerciseChoiceTile extends StatelessWidget {
  const ExerciseChoiceTile(
    this.option, {
    super.key,
    required this.selected,
    required this.onSelect,
  });
  final ExerciseOption option;
  final String? selected;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) => LearningChoice(
    label: option.display.text,
    icon: LucideIcons.circle,
    leading: option.display.image == null
        ? null
        : LearningArt(option.display.image!, width: 34, height: 34),
    selected: selected == option.id,
    onTap: () => onSelect(option.id),
  );
}
