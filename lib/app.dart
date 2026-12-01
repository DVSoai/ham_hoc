import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'core/constants/app_constants.dart';
import 'core/di/injector.dart';
import 'core/router/app_route_observer.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'shared/data/datasources/local_learning_preferences.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    title: AppConstants.appName,
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    routerConfig: sl<AppRouter>().config(
      navigatorObservers: () => [appRouteObserver],
      deepLinkBuilder: (link) =>
          link.path == '/' &&
              !sl<LocalLearningPreferences>().hasCompletedOnboarding
          ? DeepLink(const [SplashRoute()])
          : link,
    ),
    localizationsDelegates: context.localizationDelegates,
    supportedLocales: context.supportedLocales,
    locale: context.locale,
  );
}
