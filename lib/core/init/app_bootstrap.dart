import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../shared/data/datasources/supabase_initializer.dart';
import '../di/injector.dart';
import '../localization/app_locales.dart';

Future<void> bootstrap(Widget Function() appBuilder) async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await initializeSupabase();
  await configureDependencies();
  runApp(
    EasyLocalization(
      supportedLocales: AppLocales.supported,
      startLocale: AppLocales.vi,
      fallbackLocale: AppLocales.vi,
      path: AppLocales.translationsPath,
      child: appBuilder(),
    ),
  );
}
