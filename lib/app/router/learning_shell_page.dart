import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/base/screen/base_scaffold.dart';
import 'app_router.dart';

@RoutePage()
class LearningShellPage extends StatelessWidget {
  const LearningShellPage({super.key});

  @override
  Widget build(BuildContext context) => AutoTabsRouter(
    // Flutter NavigatorObservers can be attached to only one Navigator.
    inheritNavigatorObservers: false,
    routes: [
      AppRouter.homeTab(),
      AppRouter.alphabetTab(),
      AppRouter.wordbookTab(),
      AppRouter.profileTab(),
    ],
    builder: (context, child) {
      final tabs = context.tabsRouter;
      return BaseScaffold(
        configs: BaseScaffoldConfigs(
          body: child,
          bottomNavigationBar: NavigationBar(
            selectedIndex: tabs.activeIndex,
            onDestinationSelected: tabs.setActiveIndex,
            destinations: const [
              NavigationDestination(
                icon: Icon(LucideIcons.home),
                label: 'Trang chủ',
              ),
              NavigationDestination(
                icon: Icon(LucideIcons.bookOpen),
                label: 'Học',
              ),
              NavigationDestination(
                icon: Icon(LucideIcons.book),
                label: 'Sổ từ',
              ),
              NavigationDestination(
                icon: Icon(LucideIcons.user),
                label: 'Hồ sơ',
              ),
            ],
          ),
        ),
      );
    },
  );
}
