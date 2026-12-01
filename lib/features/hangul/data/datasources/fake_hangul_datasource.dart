import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/hangul_content.dart';

class FakeHangulDatasource extends SampleLearningPreviewSource<HangulContent> {
  const FakeHangulDatasource()
    : super(
        const HangulContent(
          overviewNote: 'Âm Hàn khác âm Việt, nghe audio để bắt chước.',
          consonants: [
            HangulConsonant(
              letter: 'ㄱ',
              sound: 'g/k',
              example: '가',
              romanization: 'ga',
            ),
            HangulConsonant(
              letter: 'ㄴ',
              sound: 'n',
              example: '나',
              romanization: 'na',
            ),
            HangulConsonant(
              letter: 'ㄷ',
              sound: 'd/t',
              example: '다',
              romanization: 'da',
            ),
            HangulConsonant(
              letter: 'ㄹ',
              sound: 'r/l',
              example: '라',
              romanization: 'ra',
            ),
            HangulConsonant(
              letter: 'ㅁ',
              sound: 'm',
              example: '마',
              romanization: 'ma',
            ),
            HangulConsonant(
              letter: 'ㅂ',
              sound: 'b/p',
              example: '바',
              romanization: 'ba',
            ),
            HangulConsonant(
              letter: 'ㅅ',
              sound: 's',
              example: '사',
              romanization: 'sa',
            ),
            HangulConsonant(
              letter: 'ㅇ',
              sound: 'ng',
              example: '아',
              romanization: 'a',
            ),
            HangulConsonant(
              letter: 'ㅈ',
              sound: 'j',
              example: '자',
              romanization: 'ja',
            ),
            HangulConsonant(
              letter: 'ㅊ',
              sound: 'ch',
              example: '차',
              romanization: 'cha',
            ),
            HangulConsonant(
              letter: 'ㅋ',
              sound: 'k',
              example: '카',
              romanization: 'ka',
            ),
            HangulConsonant(
              letter: 'ㅌ',
              sound: 't',
              example: '타',
              romanization: 'ta',
            ),
            HangulConsonant(
              letter: 'ㅍ',
              sound: 'p',
              example: '파',
              romanization: 'pa',
            ),
            HangulConsonant(
              letter: 'ㅎ',
              sound: 'h',
              example: '하',
              romanization: 'ha',
            ),
          ],
          vowels: [
            HangulVowel(letter: 'ㅏ', romanization: 'a'),
            HangulVowel(letter: 'ㅑ', romanization: 'ya'),
            HangulVowel(letter: 'ㅓ', romanization: 'eo'),
            HangulVowel(letter: 'ㅕ', romanization: 'yeo'),
            HangulVowel(letter: 'ㅗ', romanization: 'o'),
            HangulVowel(letter: 'ㅛ', romanization: 'yo'),
            HangulVowel(letter: 'ㅜ', romanization: 'u'),
            HangulVowel(letter: 'ㅠ', romanization: 'yu'),
            HangulVowel(letter: 'ㅡ', romanization: 'eu'),
            HangulVowel(letter: 'ㅣ', romanization: 'i'),
          ],
          batchimNote:
              'Batchim là phụ âm ở cuối âm tiết. Ví dụ: trong 강, ㅇ là batchim và đọc là “ng”.',
          initialIeungNote:
              'ㅇ không phát âm khi đứng đầu âm tiết, chỉ đọc là “ng” khi đứng cuối âm tiết.',
          examples: [
            HangulSyllable(
              expression: 'ㄱ + ㅏ → 가 (ga)',
              audio: '가',
              note: 'Phụ âm đứng đầu, nguyên âm đứng sau.',
            ),
            HangulSyllable(
              expression: 'ㅇ + ㅏ → 아 (a)',
              audio: '아',
              note: 'ㅇ đứng đầu âm tiết không phát âm.',
            ),
          ],
        ),
      );
}
