// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [AlphabetHubPage]
class AlphabetHubRoute extends PageRouteInfo<void> {
  const AlphabetHubRoute({List<PageRouteInfo>? children})
    : super(AlphabetHubRoute.name, initialChildren: children);

  static const String name = 'AlphabetHubRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AlphabetHubPage();
    },
  );
}

/// generated route for
/// [DailyGoalPage]
class DailyGoalRoute extends PageRouteInfo<DailyGoalRouteArgs> {
  DailyGoalRoute({
    Key? key,
    bool showXpSettings = false,
    List<PageRouteInfo>? children,
  }) : super(
         DailyGoalRoute.name,
         args: DailyGoalRouteArgs(key: key, showXpSettings: showXpSettings),
         initialChildren: children,
       );

  static const String name = 'DailyGoalRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DailyGoalRouteArgs>(
        orElse: () => const DailyGoalRouteArgs(),
      );
      return DailyGoalPage(key: args.key, showXpSettings: args.showXpSettings);
    },
  );
}

class DailyGoalRouteArgs {
  const DailyGoalRouteArgs({this.key, this.showXpSettings = false});

  final Key? key;

  final bool showXpSettings;

  @override
  String toString() {
    return 'DailyGoalRouteArgs{key: $key, showXpSettings: $showXpSettings}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DailyGoalRouteArgs) return false;
    return key == other.key && showXpSettings == other.showXpSettings;
  }

  @override
  int get hashCode => key.hashCode ^ showXpSettings.hashCode;
}

/// generated route for
/// [DeckLibraryPage]
class DeckLibraryRoute extends PageRouteInfo<DeckLibraryRouteArgs> {
  DeckLibraryRoute({
    Key? key,
    required Course course,
    required List<StudyWord> words,
    List<PageRouteInfo>? children,
  }) : super(
         DeckLibraryRoute.name,
         args: DeckLibraryRouteArgs(key: key, course: course, words: words),
         initialChildren: children,
       );

  static const String name = 'DeckLibraryRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DeckLibraryRouteArgs>();
      return DeckLibraryPage(
        key: args.key,
        course: args.course,
        words: args.words,
      );
    },
  );
}

class DeckLibraryRouteArgs {
  const DeckLibraryRouteArgs({
    this.key,
    required this.course,
    required this.words,
  });

  final Key? key;

  final Course course;

  final List<StudyWord> words;

  @override
  String toString() {
    return 'DeckLibraryRouteArgs{key: $key, course: $course, words: $words}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DeckLibraryRouteArgs) return false;
    return key == other.key &&
        course == other.course &&
        const ListEquality<StudyWord>().equals(words, other.words);
  }

  @override
  int get hashCode =>
      key.hashCode ^
      course.hashCode ^
      const ListEquality<StudyWord>().hash(words);
}

/// generated route for
/// [DeckStudyPage]
class DeckStudyRoute extends PageRouteInfo<DeckStudyRouteArgs> {
  DeckStudyRoute({
    Key? key,
    required String title,
    required List<StudyWord> words,
    List<PageRouteInfo>? children,
  }) : super(
         DeckStudyRoute.name,
         args: DeckStudyRouteArgs(key: key, title: title, words: words),
         initialChildren: children,
       );

  static const String name = 'DeckStudyRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DeckStudyRouteArgs>();
      return DeckStudyPage(key: args.key, title: args.title, words: args.words);
    },
  );
}

class DeckStudyRouteArgs {
  const DeckStudyRouteArgs({
    this.key,
    required this.title,
    required this.words,
  });

  final Key? key;

  final String title;

  final List<StudyWord> words;

  @override
  String toString() {
    return 'DeckStudyRouteArgs{key: $key, title: $title, words: $words}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DeckStudyRouteArgs) return false;
    return key == other.key &&
        title == other.title &&
        const ListEquality<StudyWord>().equals(words, other.words);
  }

  @override
  int get hashCode =>
      key.hashCode ^
      title.hashCode ^
      const ListEquality<StudyWord>().hash(words);
}

/// generated route for
/// [FlashcardPage]
class FlashcardRoute extends PageRouteInfo<void> {
  const FlashcardRoute({List<PageRouteInfo>? children})
    : super(FlashcardRoute.name, initialChildren: children);

  static const String name = 'FlashcardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const FlashcardPage();
    },
  );
}

/// generated route for
/// [GrammarPage]
class GrammarRoute extends PageRouteInfo<void> {
  const GrammarRoute({List<PageRouteInfo>? children})
    : super(GrammarRoute.name, initialChildren: children);

  static const String name = 'GrammarRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const GrammarPage();
    },
  );
}

/// generated route for
/// [HomePage]
class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomePage();
    },
  );
}

/// generated route for
/// [IpaPage]
class IpaRoute extends PageRouteInfo<void> {
  const IpaRoute({List<PageRouteInfo>? children})
    : super(IpaRoute.name, initialChildren: children);

  static const String name = 'IpaRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const IpaPage();
    },
  );
}

/// generated route for
/// [LearningPathPage]
class LearningPathRoute extends PageRouteInfo<void> {
  const LearningPathRoute({List<PageRouteInfo>? children})
    : super(LearningPathRoute.name, initialChildren: children);

  static const String name = 'LearningPathRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LearningPathPage();
    },
  );
}

/// generated route for
/// [LearningShellPage]
class LearningShellRoute extends PageRouteInfo<void> {
  const LearningShellRoute({List<PageRouteInfo>? children})
    : super(LearningShellRoute.name, initialChildren: children);

  static const String name = 'LearningShellRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LearningShellPage();
    },
  );
}

/// generated route for
/// [LessonPlayerPage]
class LessonPlayerRoute extends PageRouteInfo<void> {
  const LessonPlayerRoute({List<PageRouteInfo>? children})
    : super(LessonPlayerRoute.name, initialChildren: children);

  static const String name = 'LessonPlayerRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LessonPlayerPage();
    },
  );
}

/// generated route for
/// [LessonResultPage]
class LessonResultRoute extends PageRouteInfo<void> {
  const LessonResultRoute({List<PageRouteInfo>? children})
    : super(LessonResultRoute.name, initialChildren: children);

  static const String name = 'LessonResultRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LessonResultPage();
    },
  );
}

/// generated route for
/// [LessonSessionPage]
class LessonSessionRoute extends PageRouteInfo<LessonSessionRouteArgs> {
  LessonSessionRoute({
    Key? key,
    String? level,
    int unit = 1,
    int lesson = 1,
    List<StudyWord>? words,
    String? deckTitle,
    List<PageRouteInfo>? children,
  }) : super(
         LessonSessionRoute.name,
         args: LessonSessionRouteArgs(
           key: key,
           level: level,
           unit: unit,
           lesson: lesson,
           words: words,
           deckTitle: deckTitle,
         ),
         rawQueryParams: {'level': level, 'unit': unit, 'lesson': lesson},
         initialChildren: children,
       );

  static const String name = 'LessonSessionRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final queryParams = data.queryParams;
      final args = data.argsAs<LessonSessionRouteArgs>(
        orElse: () => LessonSessionRouteArgs(
          level: queryParams.optString('level'),
          unit: queryParams.getInt('unit', 1),
          lesson: queryParams.getInt('lesson', 1),
        ),
      );
      return LessonSessionPage(
        key: args.key,
        level: args.level,
        unit: args.unit,
        lesson: args.lesson,
        words: args.words,
        deckTitle: args.deckTitle,
      );
    },
  );
}

class LessonSessionRouteArgs {
  const LessonSessionRouteArgs({
    this.key,
    this.level,
    this.unit = 1,
    this.lesson = 1,
    this.words,
    this.deckTitle,
  });

  final Key? key;

  final String? level;

  final int unit;

  final int lesson;

  final List<StudyWord>? words;

  final String? deckTitle;

  @override
  String toString() {
    return 'LessonSessionRouteArgs{key: $key, level: $level, unit: $unit, lesson: $lesson, words: $words, deckTitle: $deckTitle}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! LessonSessionRouteArgs) return false;
    return key == other.key &&
        level == other.level &&
        unit == other.unit &&
        lesson == other.lesson &&
        const ListEquality<StudyWord>().equals(words, other.words) &&
        deckTitle == other.deckTitle;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      level.hashCode ^
      unit.hashCode ^
      lesson.hashCode ^
      const ListEquality<StudyWord>().hash(words) ^
      deckTitle.hashCode;
}

/// generated route for
/// [OnboardingPage]
class OnboardingRoute extends PageRouteInfo<void> {
  const OnboardingRoute({List<PageRouteInfo>? children})
    : super(OnboardingRoute.name, initialChildren: children);

  static const String name = 'OnboardingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OnboardingPage();
    },
  );
}

/// generated route for
/// [PinyinPage]
class PinyinRoute extends PageRouteInfo<void> {
  const PinyinRoute({List<PageRouteInfo>? children})
    : super(PinyinRoute.name, initialChildren: children);

  static const String name = 'PinyinRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PinyinPage();
    },
  );
}

/// generated route for
/// [PlacementOutcomePage]
class PlacementOutcomeRoute extends PageRouteInfo<PlacementOutcomeRouteArgs> {
  PlacementOutcomeRoute({
    Key? key,
    required PlacementOutcome result,
    List<PageRouteInfo>? children,
  }) : super(
         PlacementOutcomeRoute.name,
         args: PlacementOutcomeRouteArgs(key: key, result: result),
         initialChildren: children,
       );

  static const String name = 'PlacementOutcomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PlacementOutcomeRouteArgs>();
      return PlacementOutcomePage(key: args.key, result: args.result);
    },
  );
}

class PlacementOutcomeRouteArgs {
  const PlacementOutcomeRouteArgs({this.key, required this.result});

  final Key? key;

  final PlacementOutcome result;

  @override
  String toString() {
    return 'PlacementOutcomeRouteArgs{key: $key, result: $result}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PlacementOutcomeRouteArgs) return false;
    return key == other.key && result == other.result;
  }

  @override
  int get hashCode => key.hashCode ^ result.hashCode;
}

/// generated route for
/// [PlacementPage]
class PlacementRoute extends PageRouteInfo<void> {
  const PlacementRoute({List<PageRouteInfo>? children})
    : super(PlacementRoute.name, initialChildren: children);

  static const String name = 'PlacementRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PlacementPage();
    },
  );
}

/// generated route for
/// [PlacementSessionPage]
class PlacementSessionRoute extends PageRouteInfo<void> {
  const PlacementSessionRoute({List<PageRouteInfo>? children})
    : super(PlacementSessionRoute.name, initialChildren: children);

  static const String name = 'PlacementSessionRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PlacementSessionPage();
    },
  );
}

/// generated route for
/// [ProfilePage]
class ProfileRoute extends PageRouteInfo<void> {
  const ProfileRoute({List<PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfilePage();
    },
  );
}

/// generated route for
/// [ReviewPage]
class ReviewRoute extends PageRouteInfo<void> {
  const ReviewRoute({List<PageRouteInfo>? children})
    : super(ReviewRoute.name, initialChildren: children);

  static const String name = 'ReviewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ReviewPage();
    },
  );
}

/// generated route for
/// [SettingsPage]
class SettingsRoute extends PageRouteInfo<void> {
  const SettingsRoute({List<PageRouteInfo>? children})
    : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SettingsPage();
    },
  );
}

/// generated route for
/// [SplashPage]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashPage();
    },
  );
}

/// generated route for
/// [StoryPage]
class StoryRoute extends PageRouteInfo<void> {
  const StoryRoute({List<PageRouteInfo>? children})
    : super(StoryRoute.name, initialChildren: children);

  static const String name = 'StoryRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const StoryPage();
    },
  );
}

/// generated route for
/// [UnitPracticeResultPage]
class UnitPracticeResultRoute
    extends PageRouteInfo<UnitPracticeResultRouteArgs> {
  UnitPracticeResultRoute({
    Key? key,
    required UnitPracticeResult result,
    List<PageRouteInfo>? children,
  }) : super(
         UnitPracticeResultRoute.name,
         args: UnitPracticeResultRouteArgs(key: key, result: result),
         initialChildren: children,
       );

  static const String name = 'UnitPracticeResultRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<UnitPracticeResultRouteArgs>();
      return UnitPracticeResultPage(key: args.key, result: args.result);
    },
  );
}

class UnitPracticeResultRouteArgs {
  const UnitPracticeResultRouteArgs({this.key, required this.result});

  final Key? key;

  final UnitPracticeResult result;

  @override
  String toString() {
    return 'UnitPracticeResultRouteArgs{key: $key, result: $result}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! UnitPracticeResultRouteArgs) return false;
    return key == other.key && result == other.result;
  }

  @override
  int get hashCode => key.hashCode ^ result.hashCode;
}

/// generated route for
/// [VocabularyPage]
class VocabularyRoute extends PageRouteInfo<void> {
  const VocabularyRoute({List<PageRouteInfo>? children})
    : super(VocabularyRoute.name, initialChildren: children);

  static const String name = 'VocabularyRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const VocabularyPage();
    },
  );
}

/// generated route for
/// [WordbookPage]
class WordbookRoute extends PageRouteInfo<void> {
  const WordbookRoute({List<PageRouteInfo>? children})
    : super(WordbookRoute.name, initialChildren: children);

  static const String name = 'WordbookRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const WordbookPage();
    },
  );
}

/// generated route for
/// [WritingPage]
class WritingRoute extends PageRouteInfo<void> {
  const WritingRoute({List<PageRouteInfo>? children})
    : super(WritingRoute.name, initialChildren: children);

  static const String name = 'WritingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const WritingPage();
    },
  );
}
