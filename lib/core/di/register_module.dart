import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/wordbook/data/repositories/preview_wordbook_repository.dart';
import '../../features/wordbook/domain/usecases/get_wordbook_page.dart';
import '../../shared/domain/usecases/load_learning_preview.dart';
import '../router/app_router.dart';

@module
abstract class RegisterModule {
  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();

  @lazySingleton
  GetWordbookPage get wordbookPage =>
      const GetWordbookPage(PreviewWordbookRepository());

  @lazySingleton
  LoadLearningPreview loadLearningPreview(LearningPreviewSource source) =>
      LoadLearningPreview(source);

  @lazySingleton
  AppRouter get appRouter => AppRouter();
}
