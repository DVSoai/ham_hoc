import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../base/screen/base_scaffold.dart';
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
                icon: Icon(Icons.route_outlined),
                label: 'Lộ trình',
              ),
              NavigationDestination(
                icon: Icon(Icons.translate_rounded),
                label: 'Bảng chữ',
              ),
              NavigationDestination(
                icon: Icon(Icons.book_outlined),
                label: 'Sổ từ',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline),
                label: 'Hồ sơ',
              ),
            ],
          ),
        ),
      );
    },
  );
}
