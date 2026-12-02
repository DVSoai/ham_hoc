// Approved sample content for renderer previews and tests.
abstract final class FakeExerciseRendererDatasource {
  static const fruitIds = ['apple', 'banana', 'orange', 'grapes'];
  static const fruitWords = ['사과', '바나나', '오렌지', '포도'];
  static const fruitMeanings = ['Quả táo', 'Quả chuối', 'Quả cam', 'Quả nho'];
  static const fruitArt = [
    'apple',
    'exercise_banana',
    'exercise_orange',
    'exercise_grapes',
  ];

  static const arrangePrompt = 'Tôi là học sinh.';
  static const arrangeWords = ['저는', '학생이에요.'];
  static const arrangeDistractors = ['학생예요.'];
  static const arrangeArt = 'exercise_student';

  static const translatePrompt = 'Tôi thích tiếng Hàn.';
  static const translateWords = ['저는', '한국어를', '좋아해요'];
  static const translateArt = 'exercise_korean_learner';

  static const particleSentence = '저___ 학생이에요.';
  static const particles = ['는', '은', '이', '가'];
  static const particleRule =
      'Quy tắc: Danh từ không có patchim dùng 는 (저는); có patchim dùng 은 (학생은).';
  static const particleArt = 'exercise_student';

  static const conjugateInstruction =
      'Chọn dạng đúng của động từ “좋아하다” (thích) ở thì hiện tại, dạng lịch sự -아요/어요, để hoàn thành câu.';
  static const conjugateSentence = '저는 한국어를 ______.';
  static const conjugations = ['좋아해요', '좋아하요', '좋아했어요', '좋아할 거예요'];
  static const conjugateHint =
      'Gợi ý: Thì hiện tại, dạng lịch sự kết thúc bằng -아요/-어요 (tùy nguyên âm).';
  static const conjugateArt = 'exercise_conjugation_learner';

  static const jamo = ['ㄱ', 'ㅏ', 'ㄴ'];
  static const syllable = '간';
  static const jamoInstruction =
      'Hãy kéo các chữ cái dưới đây để ghép thành khối âm tiết.';
  static const jamoExample = 'ㄱ + ㅏ → 가';
  static const jamoLayoutExamples = [
    'Trên–Dưới: ㄱ ở trên + ㅗ ở dưới → 고',
    'Trái–Phải: ㄱ ở trái + ㅏ ở phải → 가',
  ];
  static const jamoArt = 'exercise_jamo_learner';
}
