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
          syllableNote:
              'Cấu trúc âm tiết: Phụ âm đầu + Nguyên âm (+ Phụ âm cuối).',
          doubleConsonants: [
            HangulConsonant(
              letter: 'ㄲ',
              sound: 'kk',
              example: '까',
              romanization: 'kka',
            ),
            HangulConsonant(
              letter: 'ㄸ',
              sound: 'tt',
              example: '따',
              romanization: 'tta',
            ),
            HangulConsonant(
              letter: 'ㅃ',
              sound: 'pp',
              example: '빠',
              romanization: 'ppa',
            ),
            HangulConsonant(
              letter: 'ㅆ',
              sound: 'ss',
              example: '싸',
              romanization: 'ssa',
            ),
            HangulConsonant(
              letter: 'ㅉ',
              sound: 'jj',
              example: '짜',
              romanization: 'jja',
            ),
          ],
          compoundVowels: [
            HangulVowel(letter: 'ㅐ', romanization: 'ae', example: '애'),
            HangulVowel(letter: 'ㅒ', romanization: 'yae', example: '얘'),
            HangulVowel(letter: 'ㅔ', romanization: 'e', example: '에'),
            HangulVowel(letter: 'ㅖ', romanization: 'ye', example: '예'),
            HangulVowel(letter: 'ㅘ', romanization: 'wa', example: '와'),
            HangulVowel(letter: 'ㅙ', romanization: 'wae', example: '왜'),
            HangulVowel(letter: 'ㅚ', romanization: 'oe', example: '외'),
            HangulVowel(letter: 'ㅝ', romanization: 'wo', example: '워'),
            HangulVowel(letter: 'ㅞ', romanization: 'we', example: '웨'),
            HangulVowel(letter: 'ㅟ', romanization: 'wi', example: '위'),
            HangulVowel(letter: 'ㅢ', romanization: 'ui', example: '의'),
          ],
          vowels: [
            HangulVowel(letter: 'ㅏ', romanization: 'a', example: '아'),
            HangulVowel(letter: 'ㅑ', romanization: 'ya', example: '야'),
            HangulVowel(letter: 'ㅓ', romanization: 'eo', example: '어'),
            HangulVowel(letter: 'ㅕ', romanization: 'yeo', example: '여'),
            HangulVowel(letter: 'ㅗ', romanization: 'o', example: '오'),
            HangulVowel(letter: 'ㅛ', romanization: 'yo', example: '요'),
            HangulVowel(letter: 'ㅜ', romanization: 'u', example: '우'),
            HangulVowel(letter: 'ㅠ', romanization: 'yu', example: '유'),
            HangulVowel(letter: 'ㅡ', romanization: 'eu', example: '으'),
            HangulVowel(letter: 'ㅣ', romanization: 'i', example: '이'),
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
