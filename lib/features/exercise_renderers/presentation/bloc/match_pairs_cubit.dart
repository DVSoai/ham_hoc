import 'package:flutter_bloc/flutter_bloc.dart';

import 'match_pairs_state.dart';

class MatchPairsCubit extends Cubit<MatchPairsState> {
  MatchPairsCubit() : super(const MatchPairsState());

  void selectSource(String id) => emit(
    MatchPairsState(active: state.active == id ? null : id, pairs: state.pairs),
  );

  void connect(String targetId) {
    final sourceId = state.active;
    if (sourceId == null) return;
    final pairs = {...state.pairs}
      ..removeWhere((_, target) => target == targetId);
    pairs[sourceId] = targetId;
    emit(MatchPairsState(pairs: Map.unmodifiable(pairs)));
  }
}
