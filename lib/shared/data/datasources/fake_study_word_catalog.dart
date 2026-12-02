import '../../domain/entities/course.dart';
import '../../domain/entities/study_word.dart';

const sampleApple = StudyWord(
  id: 'ko-사과-1',
  word: '사과',
  meaning: 'Quả táo',
  reading: 'sa-gwa',
  course: Course.korean,
);
const sampleRice = StudyWord(
  id: 'ko-밥-1',
  word: '밥',
  meaning: 'Cơm',
  reading: 'bap',
  course: Course.korean,
);
const sampleLike = StudyWord(
  id: 'ko-좋아해요-1',
  word: '좋아해요',
  meaning: 'Thích',
  reading: 'joahaeyo',
  course: Course.korean,
);
const samplePear = StudyWord(
  id: 'ko-배-1',
  word: '배',
  meaning: 'Quả lê',
  reading: 'bae',
  course: Course.korean,
);
const sampleBoat = StudyWord(
  id: 'ko-배-2',
  word: '배',
  meaning: 'Con thuyền',
  reading: 'bae',
  course: Course.korean,
);
const sampleKoreanWords = [
  sampleApple,
  sampleRice,
  sampleLike,
  samplePear,
  sampleBoat,
];
