import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/exercise_layout.dart';
import '../../../exercise_renderers/presentation/widgets/choice_renderers.dart';
import '../../../exercise_renderers/presentation/widgets/exercise_items.dart';
import '../../../exercise_renderers/presentation/widgets/match_pairs_renderer.dart';
import '../../../exercise_renderers/presentation/widgets/sentence_renderers.dart';
import '../../../exercise_renderers/presentation/widgets/syllable_build_renderer.dart';
import '../../domain/answer_tolerance.dart';
import '../../domain/exercise.dart';
import '../bloc/lesson_session_cubit.dart';
import '../bloc/lesson_session_state.dart';
import 'additional_renderers.dart';

abstract final class ExerciseRendererRegistry {
  static Widget render(
    Exercise exercise,
    LessonSessionState state,
    LessonSessionCubit cubit,
  ) {
    final key = ValueKey(state.attemptNumber);
    void play(ExerciseAudio audio) => cubit.play(audio);
    switch (exercise) {
      case TeachingExercise():
        return switch (exercise.metadata.kind) {
          ExerciseKind.wordIntro => WordIntroRenderer(
            key: key,
            exercise: exercise,
            onPlay: play,
            onContinue: cubit.submit,
            onRemember: () => cubit.select(true),
            remembered: state.response == true,
          ),
          ExerciseKind.symbolIntro => SymbolIntroRenderer(
            key: key,
            exercise: exercise,
            onPlay: play,
            onContinue: cubit.submit,
          ),
          ExerciseKind.grammarNote => GrammarNoteRenderer(
            key: key,
            exercise: exercise,
            onPlay: play,
            onContinue: cubit.submit,
          ),
          ExerciseKind.traceCharacter => TraceCharacterRenderer(
            key: key,
            exercise: exercise,
            onPlay: play,
            onContinue: cubit.submit,
          ),
          ExerciseKind.speakRepeat => SpeakRepeatRenderer(
            key: key,
            exercise: exercise,
            onPlay: play,
            onContinue: cubit.submit,
          ),
          _ => throw StateError(
            'Invalid teaching renderer: ${exercise.metadata.kind}',
          ),
        };
      case ChoiceExercise():
        return RepositoryProvider<List<ExerciseOption>>(
          key: key,
          create: (_) => [...exercise.options]..shuffle(),
          child: Builder(
            builder: (context) => _choice(
              exercise,
              context.read<List<ExerciseOption>>(),
              state,
              cubit,
            ),
          ),
        );
      case PairExercise():
        return RepositoryProvider<List<ExerciseItem>>(
          key: key,
          create: (_) => [
            for (final pair in exercise.pairs)
              ExerciseItem(
                id: pair.id,
                label: pair.left.text,
                art: pair.left.image,
              ),
          ]..shuffle(),
          child: Builder(
            builder: (context) => MatchPairsRenderer(
              sources: context.read<List<ExerciseItem>>(),
              targets: [
                for (final pair in exercise.pairs)
                  ExerciseItem(
                    id: pair.id,
                    label: pair.right.text,
                    art: pair.right.image,
                  ),
              ],
              sourceAudio: {
                for (final pair in exercise.pairs)
                  if (pair.left.audio case final audio?)
                    pair.id: () => play(audio),
              },
              targetAudio: {
                for (final pair in exercise.pairs)
                  if (pair.right.audio case final audio?)
                    pair.id: () => play(audio),
              },
              onCheck: cubit.submit,
            ),
          ),
        );
      case TokenExercise():
        final tiles = [
          for (final (index, token) in [
            ...exercise.tokens,
            ...exercise.distractors,
          ].indexed)
            ExerciseItem(id: 'token-$index', label: token),
        ];
        final words = tiles
            .take(exercise.tokens.length)
            .toList(growable: false);
        final distractors = tiles
            .skip(exercise.tokens.length)
            .toList(growable: false);
        final labels = {for (final tile in tiles) tile.id: tile.label};
        void submit(List<String> ids) =>
            cubit.submit(ids.map((id) => labels[id]!).toList(growable: false));
        return switch (exercise.metadata.kind) {
          ExerciseKind.arrangeSentence => ArrangeSentenceRenderer(
            key: key,
            prompt:
                exercise.stem?.text ??
                exercise.metadata.prompt ??
                'Sắp xếp câu',
            words: words,
            distractors: distractors,
            onCheck: submit,
          ),
          ExerciseKind.translateChoose => TranslateChooseRenderer(
            key: key,
            prompt:
                exercise.stem?.text ??
                exercise.metadata.prompt ??
                (exercise.direction == 'target_to_vi'
                    ? 'Dịch sang tiếng Việt'
                    : 'Dịch sang ngôn ngữ đang học'),
            words: words,
            distractors: distractors,
            onCheck: submit,
          ),
          ExerciseKind.syllableBuild => SyllableBuildRenderer(
            key: key,
            instruction:
                exercise.metadata.prompt ?? 'Ghép các chữ cái thành âm tiết.',
            jamo: words,
            distractors: distractors,
            targetOrder: words.map((item) => item.id).toList(growable: false),
            composedSyllable: exercise.syllable!,
            layout: switch (exercise.layout) {
              'top_bottom' => JamoLayout.topBottom,
              'left_right_final' => JamoLayout.leftRightFinal,
              'top_bottom_final' => JamoLayout.topBottomFinal,
              _ => JamoLayout.leftRight,
            },
            showComposed:
                state.status == LessonSessionStatus.feedback &&
                state.verdict == AnswerVerdict.correct,
            onCheck: submit,
          ),
          _ => throw StateError(
            'Invalid token renderer: ${exercise.metadata.kind}',
          ),
        };
      case TextExercise():
        final response = state.response as String?;
        return ExerciseLayout(
          key: key,
          title: exercise.metadata.prompt ?? 'Nhập câu trả lời',
          onCheck: response == null || response.trim().isEmpty
              ? null
              : cubit.submit,
          children: [
            if (exercise.stem case final stem?)
              ExerciseDisplayCard(stem, onPlay: play),
            if (exercise.audio case final audio?)
              OutlinedButton(
                onPressed: () => play(audio),
                child: const Text('Nghe'),
              ),
            TextFormField(
              onChanged: cubit.select,
              decoration: const InputDecoration(labelText: 'Câu trả lời'),
            ),
          ],
        );
      case UnsupportedExercise():
        throw StateError('Unsupported exercises are removed while loading.');
    }
  }

  static Widget _choice(
    ChoiceExercise exercise,
    List<ExerciseOption> options,
    LessonSessionState state,
    LessonSessionCubit cubit,
  ) {
    final selected = state.response as String?;
    final items = [
      for (final option in options)
        ExerciseItem(
          id: option.id,
          label: option.display.text,
          art: option.display.image,
        ),
    ];
    return switch (exercise.metadata.kind) {
      ExerciseKind.chooseMeaning => ChooseMeaningRenderer(
        exercise: exercise,
        options: options,
        selected: selected,
        onSelect: cubit.select,
        onCheck: cubit.submit,
        onPlay: cubit.play,
      ),
      ExerciseKind.chooseWord => ChooseWordRenderer(
        title: exercise.metadata.prompt,
        meaning:
            exercise.stem?.text ?? exercise.metadata.prompt ?? 'Chọn từ đúng',
        art: exercise.stem?.image,
        options: items,
        selectedId: selected,
        onSelect: cubit.select,
        onCheck: cubit.submit,
      ),
      ExerciseKind.listenChoose => ListenChooseRenderer(
        title: exercise.metadata.prompt,
        options: items,
        selectedId: selected,
        onSelect: cubit.select,
        onListen: () => cubit.play(exercise.audio!),
        onListenSlowly: exercise.slowAudio
            ? () => cubit.play(exercise.audio!, slow: true)
            : null,
        onCheck: cubit.submit,
      ),
      ExerciseKind.fillBlank => FillBlankRenderer(
        title: exercise.metadata.prompt,
        sentence: exercise.stem?.text ?? '',
        translation: exercise.stem?.translation,
        options: items,
        selectedId: selected,
        onSelect: cubit.select,
        onCheck: cubit.submit,
      ),
      ExerciseKind.particleChoice => ParticleChoiceRenderer(
        sentence: exercise.stem?.text ?? '',
        rule: exercise.hint ?? '',
        options: items,
        selectedId: selected,
        onSelect: cubit.select,
        onCheck: cubit.submit,
      ),
      ExerciseKind.conjugate => ConjugateRenderer(
        sentence: exercise.stem?.text ?? '',
        hint: exercise.hint ?? '',
        instruction: exercise.instruction ?? '',
        options: items,
        selectedId: selected,
        onSelect: cubit.select,
        onCheck: cubit.submit,
      ),
      ExerciseKind.dialogueStep => DialogueStepRenderer(
        exercise: exercise,
        options: options,
        selected: selected,
        onSelect: cubit.select,
        onCheck: cubit.submit,
        onPlay: cubit.play,
      ),
      ExerciseKind.trueFalse => TrueFalseRenderer(
        exercise: exercise,
        selected: selected,
        onSelect: cubit.select,
        onCheck: cubit.submit,
        onPlay: cubit.play,
      ),
      _ => throw StateError(
        'Invalid choice renderer: ${exercise.metadata.kind}',
      ),
    };
  }
}
