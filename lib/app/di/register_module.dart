import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';

import '../../features/lesson_engine/data/asset_lesson_repository.dart';
import '../../features/lesson_engine/data/device_lesson_audio_service.dart';
import '../../features/lesson_engine/data/fake_lesson_progress_repository.dart';
import '../../features/lesson_engine/domain/lesson.dart';
import '../../shared/services/pronunciation_service.dart';
import '../../shared/data/datasources/fake_learning_statistics_datasource.dart';
import '../../shared/domain/repositories/learning_resources_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/placement/domain/entities/placement_assessment.dart';
import '../../features/placement/data/datasources/fake_placement_assessment_datasource.dart';
import '../../features/splash/data/datasources/fake_splash_datasource.dart';
import '../../features/splash/domain/entities/splash_content.dart';
import '../../features/learning_path/data/datasources/fake_learning_path_datasource.dart';
import '../../features/learning_path/domain/entities/learning_path_content.dart';
import '../../features/settings/data/datasources/fake_settings_datasource.dart';
import '../../features/settings/domain/entities/settings_content.dart';
import '../../features/onboarding/data/datasources/fake_onboarding_datasource.dart';
import '../../features/onboarding/domain/entities/onboarding_content.dart';
import '../../features/daily_goal/data/datasources/fake_daily_goal_datasource.dart';
import '../../features/daily_goal/domain/entities/daily_goal_content.dart';
import '../../features/placement/data/datasources/fake_placement_datasource.dart';
import '../../features/placement/domain/entities/placement_content.dart';
import '../../features/vocabulary/data/datasources/fake_vocabulary_datasource.dart';
import '../../features/vocabulary/domain/entities/vocabulary_content.dart';
import '../../features/flashcard/data/datasources/fake_flashcard_datasource.dart';
import '../../features/flashcard/domain/entities/flashcard_content.dart';
import '../../features/grammar/data/datasources/fake_grammar_datasource.dart';
import '../../features/grammar/domain/entities/grammar_content.dart';
import '../../features/hangul/data/datasources/fake_hangul_datasource.dart';
import '../../features/hangul/domain/entities/hangul_content.dart';
import '../../features/pinyin/data/datasources/fake_pinyin_datasource.dart';
import '../../features/pinyin/domain/entities/pinyin_content.dart';
import '../../features/ipa/data/datasources/fake_ipa_datasource.dart';
import '../../features/ipa/domain/entities/ipa_content.dart';
import '../../features/lesson_player/data/datasources/fake_lesson_player_datasource.dart';
import '../../features/lesson_player/domain/entities/lesson_player_content.dart';
import '../../features/story/data/datasources/fake_story_datasource.dart';
import '../../features/story/domain/entities/story_content.dart';
import '../../features/lesson_result/data/datasources/fake_lesson_result_datasource.dart';
import '../../features/lesson_result/domain/entities/lesson_result_content.dart';
import '../../features/profile/data/datasources/fake_profile_datasource.dart';
import '../../features/profile/domain/entities/profile_content.dart';
import '../../features/home/data/datasources/fake_home_datasource.dart';
import '../../features/home/data/datasources/fake_chinese_home_datasource.dart';
import '../../features/home/data/datasources/fake_english_home_datasource.dart';
import '../../features/home/domain/entities/home_content.dart';
import '../../features/writing/data/datasources/fake_writing_datasource.dart';
import '../../features/writing/domain/entities/writing_content.dart';
import '../../features/wordbook/data/datasources/fake_wordbook_datasource.dart';
import '../../features/wordbook/domain/repositories/wordbook_repository.dart';
import '../../features/wordbook/data/repositories/preview_wordbook_repository.dart';
import '../../features/wordbook/domain/usecases/get_wordbook_page.dart';
import '../../shared/data/repositories/sample_learning_preview_repository.dart';
import '../../shared/data/repositories/course_learning_preview_repository.dart';
import '../../shared/domain/entities/course.dart';
import '../../shared/domain/repositories/learning_preview_repository.dart';
import '../../shared/domain/usecases/load_learning_preview.dart';
import '../router/app_router.dart';
import '../../shared/domain/repositories/learning_preferences_repository.dart';
import '../../shared/domain/usecases/manage_learning_preferences.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  LessonRepository get assetLessons => AssetLessonRepository(rootBundle);

  @lazySingleton
  LessonAudioService lessonAudio(
    PronunciationService speech,
    LearningPreferencesRepository preferences,
  ) => DeviceLessonAudioService(speech, preferences, AudioPlayer());

  @lazySingleton
  LessonProgressRepository lessonProgress(
    LearningResourcesRepository resources,
  ) => FakeLessonProgressRepository(resources);

  @lazySingleton
  LearningResourcesRepository learningResources(
    FakeLearningStatisticsDatasource statistics,
  ) => statistics;

  @lazySingleton
  LearningPreviewRepository<PlacementAssessment> placementAssessmentRepository(
    LearningPreferencesRepository preferences,
  ) => CourseLearningPreviewRepository(preferences, const {
    Course.korean: FakePlacementAssessmentDatasource(),
  });

  @lazySingleton
  LoadLearningPreview<PlacementAssessment> placementAssessment(
    LearningPreviewRepository<PlacementAssessment> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  LearningPreviewRepository<IpaContent> get ipaRepository =>
      const SampleLearningPreviewRepository(FakeIpaDatasource());

  @lazySingleton
  LoadLearningPreview<IpaContent> ipaContent(
    LearningPreviewRepository<IpaContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  ManageLearningPreferences learningPreferences(
    LearningPreferencesRepository repository,
  ) => ManageLearningPreferences(repository);

  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();

  @lazySingleton
  WordbookRepository wordbookRepository(
    LearningPreferencesRepository preferences,
  ) => PreviewWordbookRepository(preferences, const {
    Course.korean: FakeWordbookDatasource(),
  });

  @lazySingleton
  GetWordbookPage wordbookPage(WordbookRepository repository) =>
      GetWordbookPage(repository);

  @lazySingleton
  LearningPreviewRepository<OnboardingContent> get onboardingRepository =>
      const SampleLearningPreviewRepository<OnboardingContent>(
        FakeOnboardingDatasource(),
      );

  @lazySingleton
  LoadLearningPreview<OnboardingContent> onboardingContent(
    LearningPreviewRepository<OnboardingContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  LearningPreviewRepository<DailyGoalContent> get dailyGoalRepository =>
      const SampleLearningPreviewRepository<DailyGoalContent>(
        FakeDailyGoalDatasource(),
      );

  @lazySingleton
  LoadLearningPreview<DailyGoalContent> dailyGoalContent(
    LearningPreviewRepository<DailyGoalContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  LearningPreviewRepository<PlacementContent> placementRepository(
    LearningPreferencesRepository preferences,
  ) => CourseLearningPreviewRepository(preferences, const {
    Course.korean: FakePlacementDatasource(),
  });

  @lazySingleton
  LoadLearningPreview<PlacementContent> placementContent(
    LearningPreviewRepository<PlacementContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  LearningPreviewRepository<VocabularyContent> get vocabularyRepository =>
      const SampleLearningPreviewRepository<VocabularyContent>(
        FakeVocabularyDatasource(),
      );

  @lazySingleton
  LoadLearningPreview<VocabularyContent> vocabularyContent(
    LearningPreviewRepository<VocabularyContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  LearningPreviewRepository<FlashcardContent> flashcardRepository(
    LearningPreferencesRepository preferences,
  ) => CourseLearningPreviewRepository(preferences, const {
    Course.korean: FakeFlashcardDatasource(),
  });

  @lazySingleton
  LoadLearningPreview<FlashcardContent> flashcardContent(
    LearningPreviewRepository<FlashcardContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  LearningPreviewRepository<GrammarContent> get grammarRepository =>
      const SampleLearningPreviewRepository<GrammarContent>(
        FakeGrammarDatasource(),
      );

  @lazySingleton
  LoadLearningPreview<GrammarContent> grammarContent(
    LearningPreviewRepository<GrammarContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  LearningPreviewRepository<HangulContent> get hangulRepository =>
      const SampleLearningPreviewRepository(FakeHangulDatasource());

  @lazySingleton
  LoadLearningPreview<HangulContent> hangulContent(
    LearningPreviewRepository<HangulContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  LearningPreviewRepository<PinyinContent> get pinyinRepository =>
      const SampleLearningPreviewRepository<PinyinContent>(
        FakePinyinDatasource(),
      );

  @lazySingleton
  LoadLearningPreview<PinyinContent> pinyinContent(
    LearningPreviewRepository<PinyinContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  LearningPreviewRepository<LessonPlayerContent> lessonPlayerRepository(
    LearningPreferencesRepository preferences,
  ) => CourseLearningPreviewRepository(preferences, const {
    Course.korean: FakeLessonPlayerDatasource(),
  });

  @lazySingleton
  LoadLearningPreview<LessonPlayerContent> lessonPlayerContent(
    LearningPreviewRepository<LessonPlayerContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  LearningPreviewRepository<StoryContent> get storyRepository =>
      const SampleLearningPreviewRepository<StoryContent>(
        FakeStoryDatasource(),
      );

  @lazySingleton
  LoadLearningPreview<StoryContent> storyContent(
    LearningPreviewRepository<StoryContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  LearningPreviewRepository<LessonResultContent> get lessonResultRepository =>
      const SampleLearningPreviewRepository<LessonResultContent>(
        FakeLessonResultDatasource(),
      );

  @lazySingleton
  LoadLearningPreview<LessonResultContent> lessonResultContent(
    LearningPreviewRepository<LessonResultContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  LearningPreviewRepository<ProfileContent> profileRepository(
    LearningPreferencesRepository preferences,
  ) => CourseLearningPreviewRepository(preferences, const {
    Course.korean: FakeProfileDatasource(),
  });

  @lazySingleton
  LoadLearningPreview<ProfileContent> profileContent(
    LearningPreviewRepository<ProfileContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  LearningPreviewRepository<HomeContent> homeRepository(
    LearningPreferencesRepository preferences,
    LessonRepository lessons,
  ) => CourseLearningPreviewRepository(preferences, {
    Course.korean: FakeHomeDatasource(lessons, preferences),
    Course.chinese: const FakeChineseHomeDatasource(),
    Course.english: const FakeEnglishHomeDatasource(),
  });

  @lazySingleton
  LoadLearningPreview<HomeContent> homeContent(
    LearningPreviewRepository<HomeContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  LearningPreviewRepository<WritingContent> get writingRepository =>
      const SampleLearningPreviewRepository<WritingContent>(
        FakeWritingDatasource(),
      );

  @lazySingleton
  LoadLearningPreview<WritingContent> writingContent(
    LearningPreviewRepository<WritingContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  LearningPreviewRepository<SplashContent> get splashRepository =>
      const SampleLearningPreviewRepository<SplashContent>(
        FakeSplashDatasource(),
      );

  @lazySingleton
  LoadLearningPreview<SplashContent> splashContent(
    LearningPreviewRepository<SplashContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  LearningPreviewRepository<LearningPathContent> learningPathRepository(
    LearningPreferencesRepository preferences,
    LessonRepository lessons,
  ) => CourseLearningPreviewRepository(preferences, {
    Course.korean: FakeLearningPathDatasource(lessons, preferences),
  });

  @lazySingleton
  LoadLearningPreview<LearningPathContent> learningPathContent(
    LearningPreviewRepository<LearningPathContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  LearningPreviewRepository<SettingsContent> get settingsRepository =>
      const SampleLearningPreviewRepository<SettingsContent>(
        FakeSettingsDatasource(),
      );

  @lazySingleton
  LoadLearningPreview<SettingsContent> settingsContent(
    LearningPreviewRepository<SettingsContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  AppRouter get appRouter => AppRouter();
}
