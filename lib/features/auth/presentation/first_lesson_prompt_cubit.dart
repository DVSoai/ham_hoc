import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/auth_repository.dart';
import '../domain/manage_auth.dart';
import 'auth_state.dart';

final class FirstLessonPromptCubit extends Cubit<FirstLessonPromptState> {
  FirstLessonPromptCubit(this._auth) : super(FirstLessonPromptState.idle);

  final ManageAuth _auth;

  Future<void> record(String lessonId, int xp) =>
      _auth.recordLesson(lessonId, xp);

  Future<AuthLessonReward?> claim(String lessonId, int xp) async {
    if (state == FirstLessonPromptState.loading) return null;
    emit(FirstLessonPromptState.loading);
    try {
      await record(lessonId, xp);
      return await _auth.takePrompt(lessonId);
    } finally {
      if (!isClosed) emit(FirstLessonPromptState.idle);
    }
  }
}
