import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../shared/domain/entities/learning_answer.dart';

extension LearningAnswerIcon on LearningAnswer {
  String get art => switch (illustration) {
    AnswerIllustration.apple => 'apple',
    AnswerIllustration.orange => 'orange',
    AnswerIllustration.rice => 'rice',
    AnswerIllustration.book => 'book_open',
  };

  IconData get icon => switch (illustration) {
    AnswerIllustration.apple => LucideIcons.sprout,
    AnswerIllustration.orange => LucideIcons.circle,
    AnswerIllustration.rice => LucideIcons.soup,
    AnswerIllustration.book => LucideIcons.bookOpen,
  };
}
