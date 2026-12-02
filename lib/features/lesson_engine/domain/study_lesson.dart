import '../../../shared/domain/entities/study_word.dart';
import 'exercise.dart';
import 'lesson.dart';

Lesson? buildStudyLesson(List<StudyWord> words, String title) {
  if (words.isEmpty) return null;
  final course = words.first.course;
  final distinct = {
    for (final word in words)
      if (word.course == course) word.id: word,
  }.values.toList();
  ExerciseDisplay term(StudyWord word) => ExerciseDisplay(
    word.word,
    reading: word.reading,
    translation: word.meaning,
    audio: ExerciseAudio(text: word.word, locale: word.course.locale),
  );
  return Lesson(LessonAddress(course, level: 'l0'), title, title, 'review', [
    for (final word in distinct)
      TeachingExercise(
        ExerciseMetadata('intro-${word.id}', ExerciseKind.wordIntro),
        term(word),
      ),
    for (final word in distinct)
      ChoiceExercise(
        ExerciseMetadata(
          'choice-${word.id}',
          ExerciseKind.chooseMeaning,
          practices: [word.id],
        ),
        [
          for (final option in [
            word,
            ...distinct.where((other) => other.meaning != word.meaning).take(3),
          ])
            ExerciseOption(option.id, ExerciseDisplay(option.meaning)),
        ],
        word.id,
        stem: term(word),
      ),
    for (var start = 0; start < distinct.length; start += 5)
      if (distinct.skip(start).take(5).length > 1)
        PairExercise(
          ExerciseMetadata(
            'match-$start',
            ExerciseKind.matchPairs,
            practices: distinct
                .skip(start)
                .take(5)
                .map((word) => word.id)
                .toList(),
          ),
          [
            for (final word in distinct.skip(start).take(5))
              ExercisePair(word.id, term(word), ExerciseDisplay(word.meaning)),
          ],
        ),
  ]);
}
