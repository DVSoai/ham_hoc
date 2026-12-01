import 'package:flutter/material.dart';

import 'learning_widgets.dart';

class LearningExampleCard extends StatelessWidget {
  const LearningExampleCard({
    super.key,
    required this.sentence,
    required this.translation,
    required this.locale,
    this.title,
    this.romanization,
    this.playAudio = true,
    this.illustration,
  });

  final String sentence;
  final String translation;
  final String locale;
  final String? title;
  final String? romanization;
  final bool playAudio;
  final String? illustration;

  @override
  Widget build(BuildContext context) => LearningCard(
    child: Row(
      children: [
        if (illustration case final asset?) ...[
          LearningArt(asset, width: 62, height: 62),
          const SizedBox(width: 10),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (title case final label?) ...[
                Text(label, style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: 6),
              ],
              Text(sentence, style: Theme.of(context).textTheme.titleMedium),
              if (romanization case final reading?)
                Text(
                  '[$reading]',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              const SizedBox(height: 4),
              Text(translation),
            ],
          ),
        ),
        if (playAudio) PronunciationButton(text: sentence, locale: locale),
      ],
    ),
  );
}
