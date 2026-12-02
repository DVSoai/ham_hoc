class MatchPairsState {
  const MatchPairsState({this.active, this.pairs = const {}});

  final String? active;
  final Map<String, String> pairs;
}
