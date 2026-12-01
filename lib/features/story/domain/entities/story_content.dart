import '../../../../shared/domain/entities/course_language.dart';
import '../../../../shared/domain/entities/learning_answer.dart';

final class StoryContent {
  const StoryContent({
    required this.setting,
    required this.dialogue,
    required this.question,
    required this.answers,
  });

  final String setting;
  final List<DialogueLine> dialogue;
  final String question;
  final List<LearningAnswer> answers;
}

final class DialogueLine {
  const DialogueLine({
    required this.language,
    required this.speaker,
    required this.original,
    required this.romanization,
    required this.translation,
  });

  final CourseLanguage language;
  final String speaker;
  final String original;
  final String romanization;
  final String translation;
}
