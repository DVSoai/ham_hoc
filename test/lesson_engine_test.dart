import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham_hoc/features/exercise_renderers/data/datasources/fake_exercise_renderer_datasource.dart';
import 'package:ham_hoc/features/lesson_engine/data/asset_lesson_repository.dart';
import 'package:ham_hoc/features/lesson_engine/data/fake_lesson_progress_repository.dart';
import 'package:ham_hoc/features/lesson_engine/data/lesson_json.dart';
import 'package:ham_hoc/features/lesson_engine/domain/answer_tolerance.dart';
import 'package:ham_hoc/features/lesson_engine/domain/exercise.dart';
import 'package:ham_hoc/features/lesson_engine/domain/lesson.dart';
import 'package:ham_hoc/features/lesson_engine/domain/study_lesson.dart';
import 'package:ham_hoc/features/lesson_engine/presentation/bloc/lesson_session_cubit.dart';
import 'package:ham_hoc/features/lesson_engine/presentation/bloc/lesson_session_state.dart';
import 'package:ham_hoc/features/lesson_engine/presentation/widgets/exercise_renderer_registry.dart';
import 'package:ham_hoc/shared/data/datasources/fake_learning_statistics_datasource.dart';
import 'package:ham_hoc/shared/data/datasources/fake_study_word_catalog.dart';
import 'package:ham_hoc/shared/domain/entities/course.dart';

final class _Audio implements LessonAudioService {
  @override
  Future<bool> play(ExerciseAudio audio, {bool slow = false}) async => true;
}

final repository = AssetLessonRepository(rootBundle);

LessonSessionCubit session([FakeLearningStatisticsDatasource? data]) {
  final resources = data ?? FakeLearningStatisticsDatasource();
  final cubit = LessonSessionCubit(
    repository,
    resources,
    _Audio(),
    FakeLessonProgressRepository(resources),
  );
  addTearDown(cubit.close);
  return cubit;
}

Object? correctResponse(Exercise exercise) => switch (exercise) {
  ChoiceExercise(:final answer) => answer,
  TokenExercise(:final tokens) => tokens,
  PairExercise(:final pairs) => {for (final pair in pairs) pair.id: pair.id},
  TextExercise(:final accepted) => accepted.first,
  _ => null,
};

void main() {
  const samples = [
    (LessonAddress(Course.korean, level: 'l0'), 11, 'Nguyên âm cơ bản'),
    (
      LessonAddress(Course.korean, level: 'l0', lesson: 2),
      11,
      'Nguyên âm cơ bản',
    ),
    (
      LessonAddress(Course.korean, level: 'l0', lesson: 7),
      12,
      'Nguyên âm cơ bản',
    ),
    (
      LessonAddress(Course.korean, level: 'l1', lesson: 2),
      14,
      'Xin chào, tôi là…',
    ),
    (
      LessonAddress(Course.korean, level: 'l1', lesson: 4),
      11,
      'Xin chào, tôi là…',
    ),
    (
      LessonAddress(Course.korean, level: 'l1', unit: 3, lesson: 2),
      10,
      'Một ngày của tôi',
    ),
  ];

  for (final (address, total, unit) in samples) {
    testWidgets(
      '${address.level} unit ${address.unit} lesson ${address.lesson} renders and awards perfect XP',
      (tester) async {
        final resources = FakeLearningStatisticsDatasource();
        final cubit = session(resources);
        await tester.runAsync(() => cubit.load(address));
        final lesson = cubit.state.lesson!;
        expect(lesson.unitTitle, unit);
        expect(lesson.exercises, hasLength(total));
        if (address.level == 'l1' && address.unit == 3) {
          expect(
            lesson.exercises.where(
              (exercise) => exercise.metadata.kind == ExerciseKind.conjugate,
            ),
            hasLength(3),
          );
        }
        if (address.level == 'l1' && address.unit == 1 && address.lesson == 4) {
          expect(
            lesson.exercises.where(
              (exercise) =>
                  exercise.metadata.kind == ExerciseKind.particleChoice,
            ),
            hasLength(3),
          );
        }
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: BlocBuilder<LessonSessionCubit, LessonSessionState>(
                bloc: cubit,
                builder: (context, state) =>
                    state.status == LessonSessionStatus.completed
                    ? const Text('Kết quả')
                    : ExerciseRendererRegistry.render(
                        lesson.exercises[state.exerciseIndex],
                        state,
                        cubit,
                      ),
              ),
            ),
          ),
        );
        for (var index = 0; index < total; index++) {
          expect(cubit.state.exerciseIndex, index);
          expect(
            tester.takeException(),
            isNull,
            reason: lesson.exercises[index].metadata.kind.name,
          );
          final exercise = lesson.exercises[index];
          if (exercise.metadata.kind == ExerciseKind.conjugate) {
            final expected = switch (exercise.metadata.id) {
              'e03' =>
                'Chọn dạng đúng của 먹다 ở thì hiện tại, đuôi lịch sự -아요/어요',
              'e05' =>
                'Chọn dạng đúng của 가다 ở thì hiện tại, đuôi lịch sự -아요/어요',
              'e07' =>
                'Chọn dạng đúng của 좋아하다 ở thì hiện tại, đuôi lịch sự -아요/어요',
              _ => throw StateError(
                'Unexpected conjugation: ${exercise.metadata.id}',
              ),
            };
            expect((exercise as ChoiceExercise).instruction, expected);
            expect(find.text(expected), findsOneWidget);
          }
          if (exercise.metadata.kind == ExerciseKind.particleChoice) {
            final expected = switch (exercise.metadata.id) {
              'e04' => '이름 kết thúc bằng patchim ㅁ (름) → dùng 은.',
              'e06' => '친구 kết thúc bằng nguyên âm ㅜ (구) → dùng 는.',
              'e07' => '선생님 kết thúc bằng patchim ㅁ (님) → dùng 은.',
              _ => throw StateError(
                'Unexpected particle choice: ${exercise.metadata.id}',
              ),
            };
            expect((exercise as ChoiceExercise).hint, expected);
            expect(find.text(expected), findsOneWidget);
          }
          cubit.submit(correctResponse(lesson.exercises[index]));
          if (cubit.state.status == LessonSessionStatus.feedback) {
            expect(cubit.state.verdict, AnswerVerdict.correct);
            cubit.continueAfterFeedback();
          }
          await tester.pump();
        }
        final result = cubit.state.completion!;
        expect(result.xp, 15);
        expect(resources.account.accountXp, 135);
        expect(resources.hearts, 5);
        expect(find.text('Kết quả'), findsOneWidget);
        if (lesson.exercises.any(
          (exercise) => exercise.metadata.kind == ExerciseKind.speakRepeat,
        )) {
          expect(
            result.attempts.where((attempt) => attempt.selfAssessed),
            isNotEmpty,
          );
        }
      },
    );
  }

  test('incorrect items return at the end and award standard XP', () async {
    final resources = FakeLearningStatisticsDatasource();
    final cubit = session(resources);
    await cubit.load(samples.first.$1);
    final lesson = cubit.state.lesson!;
    var wrongIndex = -1;
    while (cubit.state.status == LessonSessionStatus.running) {
      final index = cubit.state.exerciseIndex;
      final exercise = lesson.exercises[index];
      if (wrongIndex == -1 && exercise is ChoiceExercise) {
        wrongIndex = index;
        cubit.submit(
          exercise.options
              .firstWhere((option) => option.id != exercise.answer)
              .id,
        );
        expect(cubit.state.verdict, AnswerVerdict.wrong);
        expect(resources.hearts, 4);
      } else {
        if (cubit.state.attemptNumber > lesson.exercises.length) {
          expect(index, wrongIndex);
        }
        cubit.submit(correctResponse(exercise));
      }
      if (cubit.state.status == LessonSessionStatus.feedback) {
        cubit.continueAfterFeedback();
      }
    }
    expect(cubit.state.attemptNumber, lesson.exercises.length + 1);
    expect(cubit.state.completion?.xp, 10);
    expect(
      cubit.state.completion!.attempts.any(
        (attempt) => attempt.correct == false,
      ),
      isTrue,
    );
  });

  test(
    'planned lessons are unavailable; unsupported payloads are safe',
    () async {
      final cubit = session();
      await cubit.load(
        const LessonAddress(Course.korean, level: 'l0', lesson: 3),
      );
      expect(cubit.state.status, LessonSessionStatus.unavailable);
      expect(
        ExerciseDecoder({}).decode({'id': 'e01', 'type': 'future_kind'}),
        isA<UnsupportedExercise>(),
      );
    },
  );

  test('NFC, punctuation, Hangul spacing and restrained English typos', () {
    expect(
      gradeTextAnswer('  가 요！ ', ['가 요.'], language: 'ko'),
      AnswerVerdict.correct,
    );
    expect(
      gradeTextAnswer('가요!', ['가 요.'], language: 'ko'),
      AnswerVerdict.wrong,
    );
    expect(
      gradeTextAnswer('가  요!', ['가 요.'], language: 'ko'),
      AnswerVerdict.wrong,
    );
    expect(
      gradeTextAnswer('你好？！', ['你好'], language: 'zh'),
      AnswerVerdict.correct,
    );
    expect(
      gradeTextAnswer('ni hao', ['nǐ hǎo'], language: 'zh'),
      AnswerVerdict.wrong,
    );
    expect(
      gradeTextAnswer('HELLO!', ['hello'], language: 'en'),
      AnswerVerdict.correct,
    );
    expect(
      gradeTextAnswer('hellp', ['hello'], language: 'en'),
      AnswerVerdict.nearCorrect,
    );
    expect(
      gradeTextAnswer(
        'hallo',
        ['hello'],
        language: 'en',
        otherWords: ['hallo'],
      ),
      AnswerVerdict.wrong,
    );
    expect(
      gradeTextAnswer('lvoe', ['love'], language: 'en'),
      AnswerVerdict.wrong,
    );
    expect(
      gradeTextAnswer(
        'there',
        ['three'],
        language: 'en',
        otherWords: ['there'],
      ),
      AnswerVerdict.wrong,
    );
  });

  test(
    'typed answers accept either field and conjugation supports the approved sample',
    () {
      final decoder = ExerciseDecoder({});
      final raw = {
        'id': 'e01',
        'type': 'type_answer',
        'stem': {'text': 'Say hello'},
      };
      for (final field in ['accepted', 'answers']) {
        final exercise = decoder.decode({
          ...raw,
          field: ['hello'],
        });
        expect(exercise.grade('hello', 'en'), AnswerVerdict.correct);
      }
      final conjugation =
          decoder.decode({
                'id': 'e02',
                'type': 'conjugate',
                'base_form': '좋아하다',
                'prompt': {
                  'vi': FakeExerciseRendererDatasource.conjugateInstruction,
                },
                'sentence': FakeExerciseRendererDatasource.conjugateSentence,
                'hint': FakeExerciseRendererDatasource.conjugateHint,
                'options': [
                  for (final (index, option)
                      in FakeExerciseRendererDatasource.conjugations.indexed)
                    {'id': '$index', 'text': option},
                ],
                'answer': '0',
              })
              as ChoiceExercise;
      expect(
        conjugation.stem?.text,
        FakeExerciseRendererDatasource.conjugateSentence,
      );
      expect(conjugation.grade('0', 'ko'), AnswerVerdict.correct);
      expect(conjugation.grade('1', 'ko'), AnswerVerdict.wrong);
    },
  );

  test(
    'a deck generates a sequence of intro, choice and matching exercises',
    () {
      final cubit = session()
        ..start(buildStudyLesson([sampleApple, sampleBoat], 'Bộ thẻ'));
      final lesson = cubit.state.lesson!;
      expect(lesson.exercises.map((entry) => entry.metadata.kind), [
        ExerciseKind.wordIntro,
        ExerciseKind.wordIntro,
        ExerciseKind.chooseMeaning,
        ExerciseKind.chooseMeaning,
        ExerciseKind.matchPairs,
      ]);
      for (final exercise in lesson.exercises) {
        cubit.submit(correctResponse(exercise));
        if (cubit.state.status == LessonSessionStatus.feedback) {
          cubit.continueAfterFeedback();
        }
      }
      expect(cubit.state.completion?.xp, 2);
    },
  );
  testWidgets(
    'schema-only renderer kinds can mount without bundled lesson items',
    (tester) async {
      final decoder = ExerciseDecoder({
        'symbols': [
          {'id': 'ko-sym-ㅏ', 'symbol': 'ㅏ', 'stroke_count': 2},
        ],
      });
      const options = [
        {'id': 'a', 'text': '는'},
        {'id': 'b', 'text': '은'},
      ];
      final exercises = [
        decoder.decode({
          'id': 'e01',
          'type': 'trace_character',
          'symbol': 'ko-sym-ㅏ',
        }),
        decoder.decode({
          'id': 'e02',
          'type': 'particle_choice',
          'sentence': '저___ 학생이에요.',
          'rule': {'vi': FakeExerciseRendererDatasource.particleRule},
          'options': options,
          'answer': 'a',
        }),
        decoder.decode({
          'id': 'e03',
          'type': 'conjugate',
          'base_form': '좋아하다',
          'prompt': {'vi': FakeExerciseRendererDatasource.conjugateInstruction},
          'options': [
            for (final (index, option)
                in FakeExerciseRendererDatasource.conjugations.indexed)
              {'id': '$index', 'text': option},
          ],
          'answer': '0',
        }),
        decoder.decode({
          'id': 'e04',
          'type': 'type_answer',
          'stem': {'text': 'Chào'},
          'accepted': ['안녕하세요'],
        }),
        decoder.decode({
          'id': 'e05',
          'type': 'dictation',
          'audio': {
            'tts': {'text': 'Hi', 'locale': 'en-GB'},
          },
          'answers': ['Hi'],
        }),
      ];
      final cubit = session();
      for (final (index, exercise) in exercises.indexed) {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: ExerciseRendererRegistry.render(
                exercise,
                LessonSessionState(attemptNumber: index + 1),
                cubit,
              ),
            ),
          ),
        );
        expect(
          tester.takeException(),
          isNull,
          reason: exercise.metadata.kind.name,
        );
      }
      expect(find.byType(TextFormField), findsOneWidget);
    },
  );
  test('checkpoint awards 15 XP when perfect and 10 XP after a mistake', () {
    const question =
        ChoiceExercise(ExerciseMetadata('q', ExerciseKind.chooseMeaning), [
          ExerciseOption('a', ExerciseDisplay('Đúng')),
          ExerciseOption('b', ExerciseDisplay('Sai')),
        ], 'a');
    const lesson = Lesson(
      LessonAddress(Course.korean, level: 'l0'),
      'Unit',
      'Kiểm tra unit',
      'checkpoint',
      [question],
    );
    final cubit = session()..start(lesson);
    cubit.submit('a');
    cubit.continueAfterFeedback();
    expect(cubit.state.completion?.xp, 15);

    cubit.start(lesson);
    cubit.submit('b');
    cubit.continueAfterFeedback();
    cubit.submit('a');
    cubit.continueAfterFeedback();
    expect(cubit.state.completion?.xp, 10);
  });

  test(
    'review earns XP for distinct cards submitted across exercises and retries',
    () {
      const intro = TeachingExercise(
        ExerciseMetadata('intro', ExerciseKind.wordIntro),
        ExerciseDisplay('Từ giới thiệu'),
      );
      const first = ChoiceExercise(
        ExerciseMetadata(
          'first',
          ExerciseKind.chooseMeaning,
          practices: ['card-1'],
        ),
        [ExerciseOption('a', ExerciseDisplay('Đúng'))],
        'a',
      );
      const second = ChoiceExercise(
        ExerciseMetadata(
          'second',
          ExerciseKind.chooseMeaning,
          practices: ['card-1', 'card-2'],
        ),
        [ExerciseOption('a', ExerciseDisplay('Đúng'))],
        'a',
      );
      final cubit = session()
        ..start(
          const Lesson(
            LessonAddress(Course.korean, level: 'l0'),
            'Unit',
            'Ôn tập',
            'review',
            [intro, first, second],
          ),
        );
      cubit.submit();
      cubit.submit('wrong');
      cubit.continueAfterFeedback();
      cubit.submit('a');
      cubit.continueAfterFeedback();
      cubit.submit('a');
      cubit.continueAfterFeedback();

      expect(cubit.state.completion?.xp, 2);
    },
  );

  testWidgets('word intro marks remembered separately from continuing', (
    tester,
  ) async {
    final cubit = session()..start(buildStudyLesson([sampleApple], 'Bộ thẻ'));
    final intro = cubit.state.lesson!.exercises.first;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BlocBuilder<LessonSessionCubit, LessonSessionState>(
            bloc: cubit,
            builder: (context, state) => state.exerciseIndex == 0
                ? ExerciseRendererRegistry.render(intro, state, cubit)
                : const Text('Câu kế tiếp'),
          ),
        ),
      ),
    );
    expect(find.text('Đã nhớ'), findsOneWidget);
    expect(find.text('Tiếp theo'), findsOneWidget);
    await tester.tap(find.text('Đã nhớ'));
    await tester.pumpAndSettle();
    expect(find.text('Đã đánh dấu nhớ'), findsOneWidget);
    expect(cubit.state.exerciseIndex, 0);
    await tester.tap(find.text('Tiếp theo'));
    await tester.pumpAndSettle();
    expect(find.text('Câu kế tiếp'), findsOneWidget);
    expect(cubit.state.response, isNull);
  });
}
