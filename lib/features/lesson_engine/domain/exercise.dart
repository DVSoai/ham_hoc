import 'package:collection/collection.dart';

import 'answer_tolerance.dart';

enum ExerciseKind {
  wordIntro,
  symbolIntro,
  chooseMeaning,
  chooseWord,
  listenChoose,
  matchPairs,
  arrangeSentence,
  fillBlank,
  translateChoose,
  syllableBuild,
  particleChoice,
  conjugate,
  grammarNote,
  dialogueStep,
  traceCharacter,
  trueFalse,
  speakRepeat,
  typeAnswer,
  dictation,
  unsupported,
}

final class ExerciseAudio {
  const ExerciseAudio({this.key, this.text, this.locale});
  final String? key;
  final String? text;
  final String? locale;
}

final class ExerciseDisplay {
  const ExerciseDisplay(
    this.text, {
    this.reading,
    this.translation,
    this.image,
    this.audio,
    this.speaker,
  });
  final String text;
  final String? reading;
  final String? translation;
  final String? image;
  final String? speaker;
  final ExerciseAudio? audio;
}

final class ExerciseOption {
  const ExerciseOption(this.id, this.display);
  final String id;
  final ExerciseDisplay display;
}

final class ExercisePair {
  const ExercisePair(this.id, this.left, this.right);
  final String id;
  final ExerciseDisplay left;
  final ExerciseDisplay right;
}

final class ExerciseMetadata {
  const ExerciseMetadata(
    this.id,
    this.kind, {
    this.prompt,
    this.explanation,
    this.practices = const [],
    this.answerAudio,
  });
  final String id;
  final ExerciseKind kind;
  final String? prompt;
  final String? explanation;
  final List<String> practices;
  final ExerciseAudio? answerAudio;
}

sealed class Exercise {
  const Exercise(this.metadata);
  final ExerciseMetadata metadata;
  bool get graded => true;
  String get answerLabel;
  AnswerVerdict grade(Object? response, String language);
}

final class UnsupportedExercise extends Exercise {
  const UnsupportedExercise(super.metadata, this.type);
  final String type;
  @override
  bool get graded => false;
  @override
  String get answerLabel => '';
  @override
  AnswerVerdict grade(Object? response, String language) =>
      AnswerVerdict.correct;
}

final class GrammarPatternPart {
  const GrammarPatternPart(this.text, this.role);
  final String text;
  final String? role;
}

final class TeachingExercise extends Exercise {
  const TeachingExercise(
    super.metadata,
    this.display, {
    this.body,
    this.note,
    this.examples = const [],
    this.pattern = const [],
    this.strokeCount,
  });
  final ExerciseDisplay display;
  final String? body;
  final String? note;
  final List<ExerciseDisplay> examples;
  final List<GrammarPatternPart> pattern;
  final int? strokeCount;
  @override
  bool get graded => false;
  @override
  String get answerLabel => '';
  @override
  AnswerVerdict grade(Object? response, String language) =>
      AnswerVerdict.correct;
}

final class ChoiceExercise extends Exercise {
  const ChoiceExercise(
    super.metadata,
    this.options,
    this.answer, {
    this.stem,
    this.audio,
    this.slowAudio = true,
    this.hint,
    this.instruction,
    this.dialogue = const [],
    this.statement,
    this.learner,
  });
  final List<ExerciseOption> options;
  final String answer;
  final ExerciseDisplay? stem;
  final ExerciseAudio? audio;
  final bool slowAudio;
  final String? hint;
  final String? instruction;
  final List<ExerciseDisplay> dialogue;
  final String? statement;
  final String? learner;
  @override
  String get answerLabel =>
      options.firstWhere((option) => option.id == answer).display.text;
  @override
  AnswerVerdict grade(Object? response, String language) =>
      response == answer ? AnswerVerdict.correct : AnswerVerdict.wrong;
}

final class PairExercise extends Exercise {
  const PairExercise(super.metadata, this.pairs);
  final List<ExercisePair> pairs;
  @override
  String get answerLabel =>
      pairs.map((pair) => '${pair.left.text} ↔ ${pair.right.text}').join('\n');
  @override
  AnswerVerdict grade(Object? response, String language) =>
      response is Map<String, String> &&
          response.length == pairs.length &&
          pairs.every((pair) => response[pair.id] == pair.id)
      ? AnswerVerdict.correct
      : AnswerVerdict.wrong;
}

final class TokenExercise extends Exercise {
  const TokenExercise(
    super.metadata,
    this.tokens, {
    this.distractors = const [],
    this.stem,
    this.syllable,
    this.layout,
    this.direction,
  });
  final List<String> tokens;
  final List<String> distractors;
  final ExerciseDisplay? stem;
  final String? syllable;
  final String? layout;
  final String? direction;
  @override
  String get answerLabel => syllable ?? tokens.join(' ');
  @override
  AnswerVerdict grade(Object? response, String language) =>
      response is List<String> &&
          const ListEquality<String>().equals(tokens, response)
      ? AnswerVerdict.correct
      : AnswerVerdict.wrong;
}

final class TextExercise extends Exercise {
  const TextExercise(
    super.metadata,
    this.accepted, {
    this.stem,
    this.audio,
    this.otherWords = const [],
  });
  final List<String> accepted;
  final ExerciseDisplay? stem;
  final ExerciseAudio? audio;
  final List<String> otherWords;
  @override
  String get answerLabel => accepted.join(' / ');
  @override
  AnswerVerdict grade(Object? response, String language) => response is String
      ? gradeTextAnswer(
          response,
          accepted,
          language: language,
          otherWords: otherWords,
        )
      : AnswerVerdict.wrong;
}
