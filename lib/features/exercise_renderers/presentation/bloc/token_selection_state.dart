class TokenSelectionState {
  const TokenSelectionState(this.slots);

  final List<String?> slots;

  List<String> get selected => List.unmodifiable(slots.whereType<String>());
  bool get complete => slots.isNotEmpty && slots.every((slot) => slot != null);
}
