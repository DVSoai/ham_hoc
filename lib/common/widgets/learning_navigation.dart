import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../core/router/app_router.dart';

enum LearningTab { home, alphabet, wordbook, profile }

class LearningNavigation extends StatelessWidget {
  const LearningNavigation({super.key, required this.activeTab});

  final LearningTab activeTab;

  @override
  Widget build(BuildContext context) => NavigationBar(
    selectedIndex: activeTab.index,
    onDestinationSelected: (index) {
      final tab = LearningTab.values[index];
      if (tab == activeTab) return;
      final route = switch (tab) {
        LearningTab.home => const HomeRoute(),
        LearningTab.alphabet => const HangulRoute(),
        LearningTab.wordbook => const WordbookRoute(),
        LearningTab.profile => const ProfileRoute(),
      };
      context.router.navigate(route);
    },
    destinations: const [
      NavigationDestination(
        icon: Icon(Icons.route_outlined),
        label: 'Lộ trình',
      ),
      NavigationDestination(
        icon: Icon(Icons.translate_rounded),
        label: 'Bảng chữ',
      ),
      NavigationDestination(icon: Icon(Icons.book_outlined), label: 'Sổ từ'),
      NavigationDestination(icon: Icon(Icons.person_outline), label: 'Hồ sơ'),
    ],
  );
}
