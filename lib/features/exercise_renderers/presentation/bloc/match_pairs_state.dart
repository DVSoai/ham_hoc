class MatchPairsState {
  const MatchPairsState({this.active, this.pairs = const {}, this.rejected});
  final String? active;
  final Map<String, String> pairs;
  final String? rejected;
}
