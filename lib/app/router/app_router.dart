import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart' show Key;

import '../../features/daily_goal/presentation/pages/daily_goal_page.dart';
import '../../features/flashcard/presentation/pages/flashcard_page.dart';
import '../../features/grammar/presentation/pages/grammar_page.dart';
import '../../features/hangul/presentation/pages/alphabet_hub_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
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
  static const alphabetTab = EmptyShellRoute('AlphabetTab');
  static const wordbookTab = EmptyShellRoute('WordbookTab');
  static const profileTab = EmptyShellRoute('ProfileTab');

  @override
  List<AutoRoute> get routes => [
    AutoRoute(path: '/splash', page: SplashRoute.page),
    AutoRoute(path: '/learning-path', page: LearningPathRoute.page),
    AutoRoute(path: '/settings', page: SettingsRoute.page),
    AutoRoute(path: '/onboarding', page: OnboardingRoute.page),
    AutoRoute(path: '/placement', page: PlacementRoute.page),
    AutoRoute(path: '/daily-goal', page: DailyGoalRoute.page),
    AutoRoute(
      path: '/',
      page: LearningShellRoute.page,
      initial: true,
      children: [
        AutoRoute(
          path: '',
          page: homeTab.page,
          children: [AutoRoute(path: '', page: HomeRoute.page)],
        ),
        AutoRoute(
          path: 'hangul',
          page: alphabetTab.page,
          children: [AutoRoute(path: '', page: AlphabetHubRoute.page)],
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
    AutoRoute(path: '/lesson-player', page: LessonPlayerRoute.page),
    AutoRoute(path: '/lesson-result', page: LessonResultRoute.page),
    AutoRoute(path: '/pinyin', page: PinyinRoute.page),
    AutoRoute(path: '/writing', page: WritingRoute.page),
    AutoRoute(path: '/story', page: StoryRoute.page),
    AutoRoute(path: '/flashcard', page: FlashcardRoute.page),
  ];
}
