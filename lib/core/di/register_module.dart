import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
import '../../features/lesson_player/data/datasources/fake_lesson_player_datasource.dart';
import '../../features/lesson_player/domain/entities/lesson_player_content.dart';
import '../../features/story/data/datasources/fake_story_datasource.dart';
import '../../features/story/domain/entities/story_content.dart';
import '../../features/lesson_result/data/datasources/fake_lesson_result_datasource.dart';
import '../../features/lesson_result/domain/entities/lesson_result_content.dart';
import '../../features/profile/data/datasources/fake_profile_datasource.dart';
import '../../features/profile/domain/entities/profile_content.dart';
import '../../features/home/data/datasources/fake_home_datasource.dart';
import '../../features/home/domain/entities/home_content.dart';
import '../../features/writing/data/datasources/fake_writing_datasource.dart';
import '../../features/writing/domain/entities/writing_content.dart';
import '../../features/wordbook/data/datasources/fake_wordbook_datasource.dart';
import '../../features/wordbook/domain/repositories/wordbook_repository.dart';
import '../../features/wordbook/data/repositories/preview_wordbook_repository.dart';
import '../../features/wordbook/domain/usecases/get_wordbook_page.dart';
import '../../shared/data/repositories/sample_learning_preview_repository.dart';
import '../../shared/domain/repositories/learning_preview_repository.dart';
import '../../shared/domain/usecases/load_learning_preview.dart';
import '../router/app_router.dart';

@module
abstract class RegisterModule {
  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();

  @lazySingleton
  WordbookRepository get wordbookRepository =>
      const PreviewWordbookRepository(FakeWordbookDatasource());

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
  LearningPreviewRepository<PlacementContent> get placementRepository =>
      const SampleLearningPreviewRepository<PlacementContent>(
        FakePlacementDatasource(),
      );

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
  LearningPreviewRepository<FlashcardContent> get flashcardRepository =>
      const SampleLearningPreviewRepository<FlashcardContent>(
        FakeFlashcardDatasource(),
      );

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
      const SampleLearningPreviewRepository<HangulContent>(
        FakeHangulDatasource(),
      );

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
  LearningPreviewRepository<LessonPlayerContent> get lessonPlayerRepository =>
      const SampleLearningPreviewRepository<LessonPlayerContent>(
        FakeLessonPlayerDatasource(),
      );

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
  LearningPreviewRepository<ProfileContent> get profileRepository =>
      const SampleLearningPreviewRepository<ProfileContent>(
        FakeProfileDatasource(),
      );

  @lazySingleton
  LoadLearningPreview<ProfileContent> profileContent(
    LearningPreviewRepository<ProfileContent> repository,
  ) => LoadLearningPreview(repository);

  @lazySingleton
  LearningPreviewRepository<HomeContent> get homeRepository =>
      const SampleLearningPreviewRepository<HomeContent>(FakeHomeDatasource());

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
  AppRouter get appRouter => AppRouter();
}
