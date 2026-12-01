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
class LessonPlayerRoute extends PageRouteInfo<LessonPlayerRouteArgs> {
  LessonPlayerRoute({
    Key? key,
    bool isPlacement = false,
    List<PageRouteInfo>? children,
  }) : super(
         LessonPlayerRoute.name,
         args: LessonPlayerRouteArgs(key: key, isPlacement: isPlacement),
         initialChildren: children,
       );

  static const String name = 'LessonPlayerRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<LessonPlayerRouteArgs>(
        orElse: () => const LessonPlayerRouteArgs(),
      );
      return LessonPlayerPage(key: args.key, isPlacement: args.isPlacement);
    },
  );
}

class LessonPlayerRouteArgs {
  const LessonPlayerRouteArgs({this.key, this.isPlacement = false});

  final Key? key;

  final bool isPlacement;

  @override
  String toString() {
    return 'LessonPlayerRouteArgs{key: $key, isPlacement: $isPlacement}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! LessonPlayerRouteArgs) return false;
    return key == other.key && isPlacement == other.isPlacement;
  }

  @override
  int get hashCode => key.hashCode ^ isPlacement.hashCode;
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
class PinyinRoute extends PageRouteInfo<PinyinRouteArgs> {
  PinyinRoute({
    Key? key,
    bool inAlphabetHub = false,
    List<PageRouteInfo>? children,
  }) : super(
         PinyinRoute.name,
         args: PinyinRouteArgs(key: key, inAlphabetHub: inAlphabetHub),
         initialChildren: children,
       );

  static const String name = 'PinyinRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PinyinRouteArgs>(
        orElse: () => const PinyinRouteArgs(),
      );
      return PinyinPage(key: args.key, inAlphabetHub: args.inAlphabetHub);
    },
  );
}

class PinyinRouteArgs {
  const PinyinRouteArgs({this.key, this.inAlphabetHub = false});

  final Key? key;

  final bool inAlphabetHub;

  @override
  String toString() {
    return 'PinyinRouteArgs{key: $key, inAlphabetHub: $inAlphabetHub}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PinyinRouteArgs) return false;
    return key == other.key && inAlphabetHub == other.inAlphabetHub;
  }

  @override
  int get hashCode => key.hashCode ^ inAlphabetHub.hashCode;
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
