import 'package:auto_route/auto_route.dart';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart' show Key;

import '../../features/decks/presentation/pages/deck_library_page.dart';
import '../../features/decks/presentation/pages/deck_study_page.dart';
import '../../features/lesson_engine/presentation/pages/lesson_session_page.dart';
import '../../features/lesson_player/domain/entities/lesson_player_content.dart';
import '../../features/lesson_player/presentation/pages/unit_practice_result_page.dart';
import '../../features/placement/domain/entities/placement_assessment.dart';
import '../../features/placement/presentation/pages/placement_outcome_page.dart';
import '../../features/placement/presentation/pages/placement_session_page.dart';
import '../../shared/domain/entities/study_word.dart';
import '../../features/daily_goal/presentation/pages/daily_goal_page.dart';
import '../../features/flashcard/presentation/pages/flashcard_page.dart';
import '../../features/grammar/presentation/pages/grammar_page.dart';
import '../../features/hangul/presentation/pages/alphabet_hub_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/ipa/presentation/pages/ipa_page.dart';
import '../../features/review/presentation/pages/review_page.dart';
import '../../shared/domain/entities/course.dart';
import '../../features/lesson_player/presentation/pages/lesson_player_page.dart';
import '../../features/lesson_result/presentation/pages/lesson_result_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/pinyin/presentation/pages/pinyin_page.dart';
import '../../features/placement/presentation/pages/placement_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/story/presentation/pages/story_page.dart';
import '../../features/vocabulary/presentation/pages/vocabulary_page.dart';
import '../../features/wordbook/presentation/pages/wordbook_page.dart';
import '../../features/writing/presentation/pages/writing_page.dart';

import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/learning_path/presentation/pages/learning_path_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import 'learning_shell_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  static const homeTab = EmptyShellRoute('HomeTab');
  static const reviewTab = EmptyShellRoute('ReviewTab');
  static const wordbookTab = EmptyShellRoute('WordbookTab');
  static const profileTab = EmptyShellRoute('ProfileTab');

  static PageRouteInfo alphabetFor(Course course) => switch (course) {
    Course.korean => const AlphabetHubRoute(),
    Course.chinese => const PinyinRoute(),
    Course.english => const IpaRoute(),
  };

  static PageRouteInfo? alphabetAtPath(String path) => switch (path) {
    '/hangul' => const AlphabetHubRoute(),
    '/pinyin' => const PinyinRoute(),
    '/ipa' => const IpaRoute(),
    _ => null,
  };

  @override
  List<AutoRoute> get routes => [
    AutoRoute(path: '/splash', page: SplashRoute.page),
    AutoRoute(path: '/learning-path', page: LearningPathRoute.page),
    AutoRoute(path: '/settings', page: SettingsRoute.page),
    AutoRoute(path: '/onboarding', page: OnboardingRoute.page),
    AutoRoute(path: '/placement', page: PlacementRoute.page),
    AutoRoute(path: '/placement-test', page: PlacementSessionRoute.page),
    AutoRoute(path: '/placement-result', page: PlacementOutcomeRoute.page),
    AutoRoute(path: '/unit-result', page: UnitPracticeResultRoute.page),
    AutoRoute(path: '/study-decks', page: DeckLibraryRoute.page),
    AutoRoute(path: '/study-deck', page: DeckStudyRoute.page),
    AutoRoute(path: '/daily-goal', page: DailyGoalRoute.page),
    AutoRoute(
      path: '/',
      page: LearningShellRoute.page,
      initial: true,
      children: [
        AutoRoute(
          path: '',
          page: homeTab.page,
          children: [
            AutoRoute(path: '', page: HomeRoute.page, initial: true),
            AutoRoute(path: 'hangul', page: AlphabetHubRoute.page),
            AutoRoute(path: 'pinyin', page: PinyinRoute.page),
            AutoRoute(path: 'ipa', page: IpaRoute.page),
          ],
        ),
        AutoRoute(
          path: 'review',
          page: reviewTab.page,
          children: [AutoRoute(path: '', page: ReviewRoute.page)],
        ),
        AutoRoute(
          path: 'wordbook',
          page: wordbookTab.page,
          children: [AutoRoute(path: '', page: WordbookRoute.page)],
        ),
        AutoRoute(
          path: 'profile',
          page: profileTab.page,
          children: [AutoRoute(path: '', page: ProfileRoute.page)],
        ),
      ],
    ),
    AutoRoute(path: '/vocabulary', page: VocabularyRoute.page),
    AutoRoute(path: '/grammar', page: GrammarRoute.page),
    AutoRoute(path: '/lesson-player', page: LessonSessionRoute.page),
    AutoRoute(path: '/lesson-preview', page: LessonPlayerRoute.page),
    AutoRoute(path: '/lesson-result', page: LessonResultRoute.page),
    AutoRoute(path: '/writing', page: WritingRoute.page),
    AutoRoute(path: '/story', page: StoryRoute.page),
    AutoRoute(path: '/flashcard', page: FlashcardRoute.page),
  ];
}
