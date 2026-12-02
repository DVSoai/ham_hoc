import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'core/constants/app_constants.dart';
import 'app/di/injector.dart';
import 'core/base/screen/app_route_observer.dart';
import 'app/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'shared/presentation/course/active_course_cubit.dart';
import 'shared/domain/usecases/manage_learning_preferences.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => ActiveCourseCubit(sl<ManageLearningPreferences>()),
    child: const _LearningApp(),
  );
}

class _LearningApp extends StatelessWidget {
  const _LearningApp();

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    title: AppConstants.appName,
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    routerConfig: sl<AppRouter>().config(
      navigatorObservers: () => [appRouteObserver],
      deepLinkBuilder: (link) {
        if (AppRouter.alphabetAtPath(link.path) case final reference?) {
          return DeepLink.single(
            LearningShellRoute(
              children: [
                AppRouter.homeTab(children: [const HomeRoute(), reference]),
              ],
            ),
          );
        }
        if (link.path == '/' &&
            !context.read<ActiveCourseCubit>().state.hasCompletedOnboarding) {
          return DeepLink(const [SplashRoute()]);
        }
        return link;
      },
    ),
    localizationsDelegates: context.localizationDelegates,
    supportedLocales: context.supportedLocales,
    locale: context.locale,
  );
}
