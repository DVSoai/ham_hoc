import 'package:equatable/equatable.dart';

final class VocabularyState extends Equatable {
  const VocabularyState({this.remembered = false});

  final bool remembered;

  VocabularyState copyWith({bool? remembered}) =>
      VocabularyState(remembered: remembered ?? this.remembered);

  @override
  List<Object?> get props => [remembered];
}
