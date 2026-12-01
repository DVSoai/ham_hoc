final class PlacementContent {
  const PlacementContent({
    required this.step,
    required this.totalSteps,
    required this.questions,
    required this.minutes,
    required this.startingLevel,
  });

  final int step;
  final int totalSteps;
  final int questions;
  final int minutes;
  final String startingLevel;
}
