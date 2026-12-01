import 'package:equatable/equatable.dart';

import '../models/hangul_tab.dart';

final class HangulState extends Equatable {
  const HangulState({this.activeTab = HangulTab.consonants});

  final HangulTab activeTab;

  HangulState copyWith({HangulTab? activeTab}) =>
      HangulState(activeTab: activeTab ?? this.activeTab);

  @override
  List<Object?> get props => [activeTab];
}
