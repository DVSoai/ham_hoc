final class ProfileContent {
  const ProfileContent({
    required this.name,
    required this.xp,
    required this.streakDays,
    required this.words,
    required this.streakBadge,
    required this.unitBadge,
    required this.goalXp,
    required this.reminderTime,
    required this.language,
  });

  final String name;
  final int xp;
  final int streakDays;
  final int words;
  final String streakBadge;
  final String unitBadge;
  final int goalXp;
  final String reminderTime;
  final String language;
}
