import 'package:flutter/material.dart';

import 'learning_widgets.dart';

class LearningExampleCard extends StatelessWidget {
  const LearningExampleCard({
    super.key,
    required this.sentence,
    required this.translation,
    this.title,
    this.playAudio = true,
  });

  final String sentence;
  final String translation;
  final String? title;
  final bool playAudio;

  @override
  Widget build(BuildContext context) => LearningCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title case final label?) ...[
          Text(label, style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 8),
        ],
        Text(sentence, style: Theme.of(context).textTheme.titleMedium),
        Text(translation),
        if (playAudio) PronunciationButton(text: sentence),
      ],
    ),
  );
}
