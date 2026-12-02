enum CourseStatus { draft, comingSoon, published }

enum AlphabetSection { consonants, vowels, batchim, pinyin, tones, ipa }

final class CourseConfig {
  const CourseConfig({
    required this.accent,
    required this.hasTones,
    required this.alphabetSections,
    this.hasFlashcards = false,
  });

  final int accent;
  final bool hasTones;
  final bool hasFlashcards;
  final List<AlphabetSection> alphabetSections;
}

enum Course {
  english(
    'vi-en',
    'en',
    'en-GB',
    CourseStatus.comingSoon,
    CourseConfig(
      accent: 0xFF3478DB,
      hasTones: false,
      alphabetSections: [AlphabetSection.ipa],
    ),
  ),
  korean(
    'vi-ko',
    'ko',
    'ko-KR',
    CourseStatus.published,
    CourseConfig(
      accent: 0xFFD85B87,
      hasFlashcards: true,
      hasTones: false,
      alphabetSections: [
        AlphabetSection.consonants,
        AlphabetSection.vowels,
        AlphabetSection.batchim,
      ],
    ),
  ),
  chinese(
    'vi-zh',
    'zh',
    'zh-CN',
    CourseStatus.comingSoon,
    CourseConfig(
      accent: 0xFFD94C42,
      hasTones: true,
      alphabetSections: [AlphabetSection.pinyin, AlphabetSection.tones],
    ),
  );

  const Course(
    this.code,
    this.targetLang,
    this.locale,
    this.status,
    this.config,
  );

  final String code;
  final String sourceLang = 'vi';
  final String targetLang;
  final String locale;
  final CourseStatus status;
  final CourseConfig config;

  bool get isAvailable => status == CourseStatus.published;
}
