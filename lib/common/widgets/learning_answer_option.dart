import 'package:flutter/material.dart';

import '../../shared/domain/entities/learning_answer.dart';

extension LearningAnswerIcon on LearningAnswer {
  String get art => switch (illustration) {
    AnswerIllustration.apple => 'apple',
    AnswerIllustration.orange => 'orange',
    AnswerIllustration.rice => 'rice',
    AnswerIllustration.book => 'book_open',
  };

  IconData get icon => switch (illustration) {
    AnswerIllustration.apple => Icons.eco_outlined,
    AnswerIllustration.orange => Icons.circle_outlined,
    AnswerIllustration.rice => Icons.rice_bowl_outlined,
    AnswerIllustration.book => Icons.menu_book_outlined,
  };
}
