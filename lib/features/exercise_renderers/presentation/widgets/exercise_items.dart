import 'package:flutter/foundation.dart';

@immutable
class ExerciseItem {
  const ExerciseItem({required this.id, required this.label, this.art});

  final String id;
  final String label;
  final String? art;
}
