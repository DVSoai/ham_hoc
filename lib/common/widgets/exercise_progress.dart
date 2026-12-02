import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import 'learning_art.dart';

class ExerciseProgress extends StatelessWidget {
  const ExerciseProgress({
    super.key,
    required this.question,
    required this.total,
    required this.hearts,
  }) : assert(total > 0),
       assert(question >= 0 && question <= total),
       assert(hearts >= 0);

  final int question;
  final int total;
  final int hearts;

  @override
  Widget build(BuildContext context) => Column(
    spacing: 8,
    children: [
      Row(
        spacing: 12,
        children: [
          Expanded(
            child: LinearProgressIndicator(
              value: question / total,
              minHeight: 10,
              borderRadius: BorderRadius.circular(8),
              color: AppColors.success,
              backgroundColor: AppColors.indigoSoft,
              semanticsLabel: 'Tiến độ bài học',
            ),
          ),
          Text('Câu $question/$total'),
        ],
      ),
      if (hearts > 0)
        Semantics(
          label: '$hearts tim',
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var index = 0; index < hearts; index++)
                const Flexible(
                  child: LearningArt('heart', width: 24, height: 24),
                ),
            ],
          ),
        ),
    ],
  );
}
