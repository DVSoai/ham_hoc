import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../router/app_router.dart';

@module
abstract class RegisterModule {
  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();

  @lazySingleton
  AppRouter get appRouter => AppRouter();
}
