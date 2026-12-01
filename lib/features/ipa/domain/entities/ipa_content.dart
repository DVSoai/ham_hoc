final class IpaContent {
  const IpaContent(this.groups);
  final List<IpaGroup> groups;
}

final class IpaGroup {
  const IpaGroup(this.label, this.sounds);
  final String label;
  final List<IpaSound> sounds;
}

final class IpaSound {
  const IpaSound(this.symbol, this.example);
  final String symbol;
  final String example;
}
