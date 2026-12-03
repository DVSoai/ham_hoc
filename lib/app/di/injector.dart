import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/data/fake_auth_datasource.dart';
import '../../features/auth/data/fake_auth_repository.dart';
import '../../features/auth/domain/auth_repository.dart';
import '../../features/auth/domain/manage_auth.dart';
import 'injector.config.dart';

final GetIt sl = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  await sl.init();
  sl.registerLazySingleton<AuthRepository>(
    () => FakeAuthRepository(FakeAuthDatasource(sl<SharedPreferences>())),
  );
  sl.registerLazySingleton(() => ManageAuth(sl<AuthRepository>()));
}
