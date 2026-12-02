import 'package:flutter_bloc/flutter_bloc.dart';

import 'token_selection_state.dart';

class TokenSelectionCubit extends Cubit<TokenSelectionState> {
  TokenSelectionCubit({int? slotCount})
    : _fixedSlots = slotCount != null,
      super(
        TokenSelectionState(
          List.unmodifiable(List<String?>.filled(slotCount ?? 0, null)),
        ),
      );

  final bool _fixedSlots;

  void add(String id) {
    if (_fixedSlots || state.slots.contains(id)) return;
    emit(TokenSelectionState(List.unmodifiable([...state.slots, id])));
  }

  void place(int index, String id) {
    if (!_fixedSlots ||
        state.slots[index] != null ||
        state.slots.contains(id)) {
      return;
    }
    final slots = [...state.slots]..[index] = id;
    emit(TokenSelectionState(List.unmodifiable(slots)));
  }

  void remove(int index) {
    final slots = [...state.slots];
    if (_fixedSlots) {
      slots[index] = null;
    } else {
      slots.removeAt(index);
    }
    emit(TokenSelectionState(List.unmodifiable(slots)));
  }
}
