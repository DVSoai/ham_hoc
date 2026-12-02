// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:ham_hoc/app/di/register_module.dart' as _i715;
import 'package:ham_hoc/app/router/app_router.dart' as _i785;
import 'package:ham_hoc/core/network/auth/auth_session_events.dart' as _i721;
import 'package:ham_hoc/core/network/auth/auth_token_storage.dart' as _i226;
import 'package:ham_hoc/core/network/network_module.dart' as _i939;
import 'package:ham_hoc/features/daily_goal/domain/entities/daily_goal_content.dart'
    as _i946;
import 'package:ham_hoc/features/decks/data/datasources/fake_deck_library_repository.dart'
    as _i172;
import 'package:ham_hoc/features/decks/domain/repositories/deck_library_repository.dart'
    as _i811;
import 'package:ham_hoc/features/flashcard/domain/entities/flashcard_content.dart'
    as _i78;
import 'package:ham_hoc/features/grammar/domain/entities/grammar_content.dart'
    as _i976;
import 'package:ham_hoc/features/hangul/domain/entities/hangul_content.dart'
    as _i610;
import 'package:ham_hoc/features/home/domain/entities/home_content.dart'
    as _i462;
import 'package:ham_hoc/features/ipa/domain/entities/ipa_content.dart' as _i357;
import 'package:ham_hoc/features/learning_path/domain/entities/learning_path_content.dart'
    as _i884;
import 'package:ham_hoc/features/lesson_engine/domain/lesson.dart' as _i810;
import 'package:ham_hoc/features/lesson_player/domain/entities/lesson_player_content.dart'
    as _i196;
import 'package:ham_hoc/features/lesson_result/domain/entities/lesson_result_content.dart'
    as _i377;
import 'package:ham_hoc/features/onboarding/domain/entities/onboarding_content.dart'
    as _i1023;
import 'package:ham_hoc/features/pinyin/domain/entities/pinyin_content.dart'
    as _i512;
import 'package:ham_hoc/features/placement/domain/entities/placement_assessment.dart'
    as _i841;
import 'package:ham_hoc/features/placement/domain/entities/placement_content.dart'
    as _i321;
import 'package:ham_hoc/features/profile/domain/entities/profile_content.dart'
    as _i949;
import 'package:ham_hoc/features/settings/domain/entities/settings_content.dart'
    as _i602;
import 'package:ham_hoc/features/splash/domain/entities/splash_content.dart'
    as _i876;
import 'package:ham_hoc/features/story/domain/entities/story_content.dart'
    as _i164;
import 'package:ham_hoc/features/vocabulary/domain/entities/vocabulary_content.dart'
    as _i930;
import 'package:ham_hoc/features/wordbook/domain/repositories/wordbook_repository.dart'
    as _i0;
import 'package:ham_hoc/features/wordbook/domain/usecases/get_wordbook_page.dart'
    as _i338;
import 'package:ham_hoc/features/writing/domain/entities/writing_content.dart'
    as _i457;
import 'package:ham_hoc/shared/data/datasources/device_pronunciation_service.dart'
    as _i188;
import 'package:ham_hoc/shared/data/datasources/fake_learning_statistics_datasource.dart'
    as _i390;
import 'package:ham_hoc/shared/data/datasources/local_learning_preferences.dart'
    as _i1037;
import 'package:ham_hoc/shared/data/repositories/preview_learning_preferences_repository.dart'
    as _i840;
import 'package:ham_hoc/shared/domain/repositories/learning_preferences_repository.dart'
    as _i191;
import 'package:ham_hoc/shared/domain/repositories/learning_preview_repository.dart'
    as _i571;
import 'package:ham_hoc/shared/domain/repositories/learning_resources_repository.dart'
    as _i631;
import 'package:ham_hoc/shared/domain/usecases/load_learning_preview.dart'
    as _i219;
import 'package:ham_hoc/shared/domain/usecases/manage_learning_preferences.dart'
    as _i901;
import 'package:ham_hoc/shared/services/pronunciation_service.dart' as _i344;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    final networkModule = _$NetworkModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i810.LessonRepository>(() => registerModule.assetLessons);
    gh.lazySingleton<_i571.LearningPreviewRepository<_i357.IpaContent>>(
      () => registerModule.ipaRepository,
    );
    gh.lazySingleton<_i571.LearningPreviewRepository<_i1023.OnboardingContent>>(
      () => registerModule.onboardingRepository,
    );
    gh.lazySingleton<_i571.LearningPreviewRepository<_i946.DailyGoalContent>>(
      () => registerModule.dailyGoalRepository,
    );
    gh.lazySingleton<_i571.LearningPreviewRepository<_i930.VocabularyContent>>(
      () => registerModule.vocabularyRepository,
    );
    gh.lazySingleton<_i571.LearningPreviewRepository<_i976.GrammarContent>>(
      () => registerModule.grammarRepository,
    );
    gh.lazySingleton<_i571.LearningPreviewRepository<_i610.HangulContent>>(
      () => registerModule.hangulRepository,
    );
    gh.lazySingleton<_i571.LearningPreviewRepository<_i512.PinyinContent>>(
      () => registerModule.pinyinRepository,
    );
    gh.lazySingleton<_i571.LearningPreviewRepository<_i164.StoryContent>>(
      () => registerModule.storyRepository,
    );
    gh.lazySingleton<
      _i571.LearningPreviewRepository<_i377.LessonResultContent>
    >(() => registerModule.lessonResultRepository);
    gh.lazySingleton<_i571.LearningPreviewRepository<_i457.WritingContent>>(
      () => registerModule.writingRepository,
    );
    gh.lazySingleton<_i571.LearningPreviewRepository<_i876.SplashContent>>(
      () => registerModule.splashRepository,
    );
    gh.lazySingleton<_i571.LearningPreviewRepository<_i602.SettingsContent>>(
      () => registerModule.settingsRepository,
    );
    gh.lazySingleton<_i785.AppRouter>(() => registerModule.appRouter);
    gh.lazySingleton<_i721.AuthSessionEvents>(
      () => _i721.AuthSessionEvents(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => networkModule.secureStorage,
    );
    gh.lazySingleton<_i390.FakeLearningStatisticsDatasource>(
      () => _i390.FakeLearningStatisticsDatasource(),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i457.WritingContent>>(
      () => registerModule.writingContent(
        gh<_i571.LearningPreviewRepository<_i457.WritingContent>>(),
      ),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i602.SettingsContent>>(
      () => registerModule.settingsContent(
        gh<_i571.LearningPreviewRepository<_i602.SettingsContent>>(),
      ),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i164.StoryContent>>(
      () => registerModule.storyContent(
        gh<_i571.LearningPreviewRepository<_i164.StoryContent>>(),
      ),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i930.VocabularyContent>>(
      () => registerModule.vocabularyContent(
        gh<_i571.LearningPreviewRepository<_i930.VocabularyContent>>(),
      ),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i512.PinyinContent>>(
      () => registerModule.pinyinContent(
        gh<_i571.LearningPreviewRepository<_i512.PinyinContent>>(),
      ),
    );
    gh.lazySingleton<_i1037.LocalLearningPreferences>(
      () => _i1037.LocalLearningPreferences(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i226.AuthTokenStorage>(
      () => _i226.SecureAuthTokenStorage(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i631.LearningResourcesRepository>(
      () => registerModule.learningResources(
        gh<_i390.FakeLearningStatisticsDatasource>(),
      ),
    );
    gh.lazySingleton<_i811.DeckLibraryRepository>(
      () => _i172.FakeDeckLibraryRepository(),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i876.SplashContent>>(
      () => registerModule.splashContent(
        gh<_i571.LearningPreviewRepository<_i876.SplashContent>>(),
      ),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i377.LessonResultContent>>(
      () => registerModule.lessonResultContent(
        gh<_i571.LearningPreviewRepository<_i377.LessonResultContent>>(),
      ),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i946.DailyGoalContent>>(
      () => registerModule.dailyGoalContent(
        gh<_i571.LearningPreviewRepository<_i946.DailyGoalContent>>(),
      ),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i1023.OnboardingContent>>(
      () => registerModule.onboardingContent(
        gh<_i571.LearningPreviewRepository<_i1023.OnboardingContent>>(),
      ),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.dio(
        gh<_i226.AuthTokenStorage>(),
        gh<_i721.AuthSessionEvents>(),
      ),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i976.GrammarContent>>(
      () => registerModule.grammarContent(
        gh<_i571.LearningPreviewRepository<_i976.GrammarContent>>(),
      ),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i610.HangulContent>>(
      () => registerModule.hangulContent(
        gh<_i571.LearningPreviewRepository<_i610.HangulContent>>(),
      ),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i357.IpaContent>>(
      () => registerModule.ipaContent(
        gh<_i571.LearningPreviewRepository<_i357.IpaContent>>(),
      ),
    );
    gh.lazySingleton<_i810.LessonProgressRepository>(
      () => registerModule.lessonProgress(
        gh<_i631.LearningResourcesRepository>(),
      ),
    );
    gh.lazySingleton<_i191.LearningPreferencesRepository>(
      () => _i840.PreviewLearningPreferencesRepository(
        gh<_i1037.LocalLearningPreferences>(),
        gh<_i390.FakeLearningStatisticsDatasource>(),
      ),
    );
    gh.lazySingleton<_i571.LearningPreviewRepository<_i462.HomeContent>>(
      () => registerModule.homeRepository(
        gh<_i191.LearningPreferencesRepository>(),
        gh<_i810.LessonRepository>(),
      ),
    );
    gh.lazySingleton<
      _i571.LearningPreviewRepository<_i884.LearningPathContent>
    >(
      () => registerModule.learningPathRepository(
        gh<_i191.LearningPreferencesRepository>(),
        gh<_i810.LessonRepository>(),
      ),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i884.LearningPathContent>>(
      () => registerModule.learningPathContent(
        gh<_i571.LearningPreviewRepository<_i884.LearningPathContent>>(),
      ),
    );
    gh.lazySingleton<
      _i571.LearningPreviewRepository<_i841.PlacementAssessment>
    >(
      () => registerModule.placementAssessmentRepository(
        gh<_i191.LearningPreferencesRepository>(),
      ),
    );
    gh.lazySingleton<_i0.WordbookRepository>(
      () => registerModule.wordbookRepository(
        gh<_i191.LearningPreferencesRepository>(),
      ),
    );
    gh.lazySingleton<_i571.LearningPreviewRepository<_i321.PlacementContent>>(
      () => registerModule.placementRepository(
        gh<_i191.LearningPreferencesRepository>(),
      ),
    );
    gh.lazySingleton<_i571.LearningPreviewRepository<_i78.FlashcardContent>>(
      () => registerModule.flashcardRepository(
        gh<_i191.LearningPreferencesRepository>(),
      ),
    );
    gh.lazySingleton<
      _i571.LearningPreviewRepository<_i196.LessonPlayerContent>
    >(
      () => registerModule.lessonPlayerRepository(
        gh<_i191.LearningPreferencesRepository>(),
      ),
    );
    gh.lazySingleton<_i571.LearningPreviewRepository<_i949.ProfileContent>>(
      () => registerModule.profileRepository(
        gh<_i191.LearningPreferencesRepository>(),
      ),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i841.PlacementAssessment>>(
      () => registerModule.placementAssessment(
        gh<_i571.LearningPreviewRepository<_i841.PlacementAssessment>>(),
      ),
    );
    gh.lazySingleton<_i901.ManageLearningPreferences>(
      () => registerModule.learningPreferences(
        gh<_i191.LearningPreferencesRepository>(),
      ),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i462.HomeContent>>(
      () => registerModule.homeContent(
        gh<_i571.LearningPreviewRepository<_i462.HomeContent>>(),
      ),
    );
    gh.lazySingleton<_i344.PronunciationService>(
      () => _i188.DevicePronunciationService(
        gh<_i191.LearningPreferencesRepository>(),
      ),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i949.ProfileContent>>(
      () => registerModule.profileContent(
        gh<_i571.LearningPreviewRepository<_i949.ProfileContent>>(),
      ),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i78.FlashcardContent>>(
      () => registerModule.flashcardContent(
        gh<_i571.LearningPreviewRepository<_i78.FlashcardContent>>(),
      ),
    );
    gh.lazySingleton<_i810.LessonAudioService>(
      () => registerModule.lessonAudio(
        gh<_i344.PronunciationService>(),
        gh<_i191.LearningPreferencesRepository>(),
      ),
    );
    gh.lazySingleton<_i338.GetWordbookPage>(
      () => registerModule.wordbookPage(gh<_i0.WordbookRepository>()),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i321.PlacementContent>>(
      () => registerModule.placementContent(
        gh<_i571.LearningPreviewRepository<_i321.PlacementContent>>(),
      ),
    );
    gh.lazySingleton<_i219.LoadLearningPreview<_i196.LessonPlayerContent>>(
      () => registerModule.lessonPlayerContent(
        gh<_i571.LearningPreviewRepository<_i196.LessonPlayerContent>>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i715.RegisterModule {}

class _$NetworkModule extends _i939.NetworkModule {}
