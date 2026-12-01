import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart' show Key;

import '../../features/daily_goal/presentation/pages/daily_goal_page.dart';
import '../../features/flashcard/presentation/pages/flashcard_page.dart';
import '../../features/grammar/presentation/pages/grammar_page.dart';
import '../../features/hangul/presentation/pages/hangul_page.dart';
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

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(path: '/onboarding', page: OnboardingRoute.page),
    AutoRoute(path: '/placement', page: PlacementRoute.page),
    AutoRoute(path: '/daily-goal', page: DailyGoalRoute.page),
    AutoRoute(path: '/', page: HomeRoute.page, initial: true),
    AutoRoute(path: '/vocabulary', page: VocabularyRoute.page),
    AutoRoute(path: '/grammar', page: GrammarRoute.page),
    AutoRoute(path: '/lesson-player', page: LessonPlayerRoute.page),
    AutoRoute(path: '/lesson-result', page: LessonResultRoute.page),
    AutoRoute(path: '/hangul', page: HangulRoute.page),
    AutoRoute(path: '/pinyin', page: PinyinRoute.page),
    AutoRoute(path: '/writing', page: WritingRoute.page),
    AutoRoute(path: '/story', page: StoryRoute.page),
    AutoRoute(path: '/flashcard', page: FlashcardRoute.page),
    AutoRoute(path: '/wordbook', page: WordbookRoute.page),
    AutoRoute(path: '/profile', page: ProfileRoute.page),
  ];
}
