import 'package:equatable/equatable.dart';

import '../../../../shared/domain/entities/course.dart';

final class HangulState extends Equatable {
  const HangulState({this.activeTab = AlphabetSection.consonants});

  final AlphabetSection activeTab;

  HangulState copyWith({AlphabetSection? activeTab}) =>
      HangulState(activeTab: activeTab ?? this.activeTab);

  @override
  List<Object?> get props => [activeTab];
}
