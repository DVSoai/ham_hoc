import 'package:flutter_bloc/flutter_bloc.dart';

import 'match_pairs_state.dart';

class MatchPairsCubit extends Cubit<MatchPairsState> {
  MatchPairsCubit() : super(const MatchPairsState());

  void selectSource(String id) {
    if (state.pairs.containsKey(id)) return;
    emit(
      MatchPairsState(
        active: state.active == id ? null : id,
        pairs: state.pairs,
      ),
    );
  }

  Future<void> connect(String targetId) async {
    final sourceId = state.active;
    if (sourceId == null || state.pairs.containsKey(targetId)) return;
    if (sourceId != targetId) {
      final rejected = MatchPairsState(pairs: state.pairs, rejected: targetId);
      emit(rejected);
      await Future<void>.delayed(const Duration(milliseconds: 350));
      if (!isClosed && identical(state, rejected)) {
        emit(MatchPairsState(pairs: state.pairs));
      }
      return;
    }
    emit(
      MatchPairsState(
        pairs: Map.unmodifiable({...state.pairs, sourceId: targetId}),
      ),
    );
  }
}
