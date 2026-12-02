import '../../domain/entities/placement_assessment.dart';

final class PlacementSessionState {
  const PlacementSessionState({
    this.answers = const [],
    this.selected,
    this.result,
  });

  final List<int> answers;
  final int? selected;
  final PlacementOutcome? result;
}
