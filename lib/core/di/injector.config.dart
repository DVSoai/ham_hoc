// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:ham_hoc/core/di/register_module.dart' as _i54;
import 'package:ham_hoc/core/router/app_router.dart' as _i198;
import 'package:ham_hoc/features/wordbook/domain/usecases/get_wordbook_page.dart'
    as _i338;
import 'package:ham_hoc/shared/data/datasources/device_pronunciation_service.dart'
    as _i188;
import 'package:ham_hoc/shared/data/datasources/local_learning_preview_source.dart'
    as _i163;
import 'package:ham_hoc/shared/domain/usecases/load_learning_preview.dart'
    as _i219;
import 'package:ham_hoc/shared/services/pronunciation_service.dart' as _i344;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i338.GetWordbookPage>(() => registerModule.wordbookPage);
    gh.lazySingleton<_i198.AppRouter>(() => registerModule.appRouter);
    gh.lazySingleton<_i344.PronunciationService>(
      () => _i188.DevicePronunciationService(),
    );
    gh.lazySingleton<_i219.LearningPreviewSource>(
      () => _i163.LocalLearningPreviewSource(),
    );
    gh.lazySingleton<_i219.LoadLearningPreview>(
      () =>
          registerModule.loadLearningPreview(gh<_i219.LearningPreviewSource>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i54.RegisterModule {}
