import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/base/screen/base_scaffold.dart';
import '../../core/theme/app_colors.dart';
import 'app_router.dart';

@RoutePage()
class LearningShellPage extends StatelessWidget {
  const LearningShellPage({super.key});

  @override
  Widget build(BuildContext context) => AutoTabsRouter(
    // Flutter NavigatorObservers can be attached to only one Navigator.
    inheritNavigatorObservers: false,
    homeIndex: 0,
    transitionBuilder: (_, child, _) => child,
    routes: [
      AppRouter.homeTab(),
      AppRouter.reviewTab(),
      AppRouter.wordbookTab(),
      AppRouter.profileTab(),
    ],
    builder: (context, child) {
      final tabs = context.tabsRouter;
      return BaseScaffold(
        configs: BaseScaffoldConfigs(
          backgroundColor: AppColors.background,
          body: child,
          bottomNavigationBar: NavigationBar(
            selectedIndex: tabs.activeIndex,
            onDestinationSelected: tabs.setActiveIndex,
            destinations: const [
              NavigationDestination(icon: Icon(LucideIcons.home), label: 'Học'),
              NavigationDestination(
                icon: Icon(LucideIcons.repeat2),
                label: 'Ôn tập',
              ),
              NavigationDestination(
                icon: Icon(LucideIcons.bookOpen),
                label: 'Từ vựng',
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
