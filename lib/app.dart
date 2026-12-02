import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'core/constants/app_constants.dart';
import 'common/widgets/content_loading.dart';
import 'shared/presentation/course/active_course_state.dart';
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
    create: (_) => ActiveCourseCubit(sl<ManageLearningPreferences>())..load(),
    child: BlocBuilder<ActiveCourseCubit, ActiveCourseState>(
      buildWhen: (previous, current) =>
          previous.preferences == null || current.preferences == null,
      builder: (context, state) {
        if (state.preferences != null) return const _LearningApp();
        return MaterialApp(
          title: AppConstants.appName,
          theme: AppTheme.light,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          builder: (_, _) => Scaffold(
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: state.failed
                    ? ContentLoadError(
                        message: 'Không tải được cài đặt học tập.',
                        onRetry: context.read<ActiveCourseCubit>().load,
                      )
                    : const ContentSkeleton(
                        blocks: [SkeletonBlock.heading, SkeletonBlock.card],
                      ),
              ),
            ),
          ),
        );
      },
    ),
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
            !context
                .read<ActiveCourseCubit>()
                .preferences
                .courseSelection
                .hasCompletedOnboarding) {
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
