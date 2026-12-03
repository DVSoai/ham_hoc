import '../domain/exercise.dart';

typedef Json = Map<String, dynamic>;

String? localized(Object? value) => switch (value) {
  String text => text,
  Map<String, dynamic> translations => translations['vi'] as String?,
  _ => null,
};

Json object(dynamic value) => value as Json;
List<dynamic> array(dynamic value) => value as List<dynamic>? ?? const [];
List<String> strings(dynamic value) =>
    List.unmodifiable(array(value).cast<String>());
String _text(dynamic value) => localized(value) ?? '';

ExerciseAudio? audio(dynamic value) {
  if (value == null) return null;
  final json = object(value);
  final tts = json['tts'] as Json?;
  return ExerciseAudio(
    key: json['key'] as String?,
    text: tts?['text'] as String?,
    locale: tts?['locale'] as String?,
  );
}

ExerciseDisplay display(dynamic value, {String? speaker}) {
  final json = object(value);
  return ExerciseDisplay(
    json['text'] as String? ?? '',
    speaker: speaker,
    reading: json['reading'] as String?,
    translation: localized(json['translation']),
    image: json['image'] as String?,
    audio: audio(json['audio']),
  );
}

List<ExerciseDisplay> _displays(dynamic value) =>
    List.unmodifiable(array(value).map(display));

Map<String, Json> indexLexicon(Json lexicon, String field) => {
  for (final entry in array(lexicon[field]).map(object))
    entry['id'] as String: entry,
};

final class ExerciseDecoder {
  ExerciseDecoder(Json lexicon, {Iterable<String> otherWords = const []})
    : _senses = indexLexicon(lexicon, 'senses'),
      _symbols = indexLexicon(lexicon, 'symbols'),
      _otherWords = List.unmodifiable(otherWords);

  final Map<String, Json> _senses;
  final Map<String, Json> _symbols;
  final List<String> _otherWords;

  Exercise decode(Json json) {
    final type = json['type'] as String;
    final kind = switch (type) {
      'word_intro' => ExerciseKind.wordIntro,
      'symbol_intro' => ExerciseKind.symbolIntro,
      'choose_meaning' => ExerciseKind.chooseMeaning,
      'choose_word' => ExerciseKind.chooseWord,
      'listen_choose' => ExerciseKind.listenChoose,
      'match_pairs' => ExerciseKind.matchPairs,
      'arrange_sentence' => ExerciseKind.arrangeSentence,
      'fill_blank' => ExerciseKind.fillBlank,
      'translate_choose' => ExerciseKind.translateChoose,
      'syllable_build' => ExerciseKind.syllableBuild,
      'particle_choice' => ExerciseKind.particleChoice,
      'conjugate' => ExerciseKind.conjugate,
      'grammar_note' => ExerciseKind.grammarNote,
      'dialogue_step' => ExerciseKind.dialogueStep,
      'trace_character' => ExerciseKind.traceCharacter,
      'true_false' => ExerciseKind.trueFalse,
      'speak_repeat' => ExerciseKind.speakRepeat,
      'type_answer' => ExerciseKind.typeAnswer,
      'dictation' => ExerciseKind.dictation,
      _ => ExerciseKind.unsupported,
    };
    final meta = ExerciseMetadata(
      json['id'] as String,
      kind,
      prompt: localized(json['prompt']),
      explanation: localized(json['explanation']),
      practices: strings(json['practices']),
      answerAudio: switch (kind) {
        ExerciseKind.fillBlank ||
        ExerciseKind.arrangeSentence ||
        ExerciseKind.translateChoose ||
        ExerciseKind.syllableBuild => audio(json['answer_audio']),
        _ => null,
      },
    );
    final stem = kind == ExerciseKind.unsupported || json['stem'] == null
        ? null
        : display(json['stem']);
    switch (kind) {
      case ExerciseKind.wordIntro:
        final sense = _senses[json['sense']];
        if (sense == null) {
          throw FormatException('Unknown sense: ${json['sense']}');
        }
        return TeachingExercise(
          meta,
          ExerciseDisplay(
            sense['term'] as String,
            reading: sense['reading'] as String?,
            translation: localized(sense['meaning']),
            image: sense['image'] as String?,
            audio: audio(sense['audio']),
          ),
          body: [
            sense['hanja'],
            sense['hanviet'],
          ].whereType<String>().join(' · '),
          note: localized(sense['note']),
          examples: json['show_example'] == false
              ? const []
              : _displays(sense['examples']),
        );
      case ExerciseKind.symbolIntro:
      case ExerciseKind.traceCharacter:
        final symbol = _symbols[json['symbol']];
        if (symbol == null) {
          throw FormatException('Unknown symbol: ${json['symbol']}');
        }
        return TeachingExercise(
          meta,
          ExerciseDisplay(
            symbol['symbol'] as String,
            reading: symbol['reading'] as String?,
            audio: audio(symbol['audio']),
          ),
          body: localized(symbol['sound_hint']),
          note: localized(symbol['note']),
          examples: _displays(json['examples']),
          strokeCount: symbol['stroke_count'] as int?,
        );
      case ExerciseKind.speakRepeat:
        return TeachingExercise(meta, display(json['target']));
      case ExerciseKind.grammarNote:
        return TeachingExercise(
          meta,
          ExerciseDisplay(_text(json['title'])),
          body: localized(json['body']),
          pattern: List.unmodifiable([
            for (final part in array(json['pattern']).map(object))
              GrammarPatternPart(
                part['text'] as String,
                part['role'] as String?,
              ),
          ]),
          examples: _displays(json['examples']),
        );
      case ExerciseKind.matchPairs:
        return PairExercise(
          meta,
          List.unmodifiable([
            for (final (index, pair) in array(
              json['pairs'],
            ).map(object).indexed)
              ExercisePair(
                'pair-$index',
                display(pair['left']),
                display(pair['right']),
              ),
          ]),
        );
      case ExerciseKind.arrangeSentence:
      case ExerciseKind.translateChoose:
      case ExerciseKind.syllableBuild:
        final direction = json['direction'] as String?;
        if (kind == ExerciseKind.translateChoose &&
            direction != 'vi_to_target' &&
            direction != 'target_to_vi') {
          throw FormatException('Invalid translation direction: $direction');
        }
        // The schema supplies tokens in the destination language already.
        return TokenExercise(
          meta,
          strings(json['parts'] ?? json['tokens']),
          distractors: strings(json['distractors']),
          stem: stem,
          syllable: json['answer'] as String?,
          layout: json['layout'] as String?,
          direction: direction,
        );
      case ExerciseKind.typeAnswer:
      case ExerciseKind.dictation:
        return TextExercise(
          meta,
          strings(json['accepted'] ?? json['answers']),
          stem: stem,
          audio: audio(json['audio']),
          otherWords: List.unmodifiable([
            ..._otherWords,
            ..._senses.values.map((sense) => sense['term']).whereType<String>(),
            ...array(json['options']).map(display).map((value) => value.text),
          ]),
        );
      case ExerciseKind.trueFalse:
        return ChoiceExercise(
          meta,
          const [
            ExerciseOption('true', ExerciseDisplay('Đúng')),
            ExerciseOption('false', ExerciseDisplay('Sai')),
          ],
          (json['answer'] as bool).toString(),
          stem: stem,
          statement: localized(json['statement']),
        );
      case ExerciseKind.chooseMeaning:
      case ExerciseKind.chooseWord:
      case ExerciseKind.listenChoose:
      case ExerciseKind.fillBlank:
      case ExerciseKind.particleChoice:
      case ExerciseKind.conjugate:
      case ExerciseKind.dialogueStep:
        final options = List<ExerciseOption>.unmodifiable(
          array(json['options'])
              .map(object)
              .map(
                (option) =>
                    ExerciseOption(option['id'] as String, display(option)),
              ),
        );
        final answer = json['answer'] as String;
        if (!options.any((option) => option.id == answer)) {
          throw FormatException('Unknown answer ID: $answer');
        }
        final speakers = {
          for (final speaker in array(json['speakers']).map(object))
            speaker['id']: speaker['name'] as String,
        };
        return ChoiceExercise(
          meta,
          options,
          answer,
          // Translation is secondary context for blanks, never an answer.
          stem: json['sentence'] is String
              ? ExerciseDisplay(
                  json['sentence'] as String,
                  translation: localized(json['translation']),
                )
              : stem,
          instruction: kind == ExerciseKind.conjugate
              ? localized(json['prompt']) ??
                    (json['base_form'] as String? ?? '')
              : null,
          hint: localized(json['rule'] ?? json['hint']),
          dialogue: List.unmodifiable([
            for (final line in array(json['lines']).map(object))
              display(line, speaker: speakers[line['speaker']]),
          ]),
          learner: speakers[json['learner']],
          audio: audio(json['audio']),
          slowAudio: json['slow_audio'] as bool? ?? true,
        );
      case ExerciseKind.unsupported:
        return UnsupportedExercise(meta, type);
    }
  }
}
