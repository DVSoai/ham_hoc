import 'dart:math';

import 'package:collection/collection.dart';

List<T> shuffledExerciseItems<T>(List<T> items, Random? random) {
  final shuffled = List<T>.of(items)..shuffle(random);
  // A random shuffle can return the original order.
  if (items.length > 1 &&
      const ListEquality<Object?>().equals(items, shuffled)) {
    shuffled.add(shuffled.removeAt(0));
  }
  return List.unmodifiable(shuffled);
}
