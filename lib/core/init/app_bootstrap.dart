import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/supabase_config.dart';
import '../di/injector.dart';
import '../localization/app_locales.dart';

Future<void> bootstrap(Widget Function() appBuilder) async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  if (SupabaseConfig.isConfigured) {
    await Supabase.initialize(
      url: SupabaseConfig.url,
      publishableKey: SupabaseConfig.publishableKey,
    );
  }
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
