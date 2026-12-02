import 'package:flutter_tts/flutter_tts.dart';
import 'package:injectable/injectable.dart';

import '../../services/pronunciation_service.dart';
import '../../domain/repositories/learning_preferences_repository.dart';

@LazySingleton(as: PronunciationService)
class DevicePronunciationService implements PronunciationService {
  DevicePronunciationService(this._preferences) : _speech = FlutterTts();

  final LearningPreferencesRepository _preferences;
  final FlutterTts _speech;
  Future<void> _pending = Future.value();

  @override
  Future<bool> speak(String text, String locale) {
    final play = _pending.then((_) => _play(text, locale));
    _pending = play.then<void>((_) {}, onError: (Object _, StackTrace _) {});
    return play;
  }

  Future<bool> _play(String text, String locale) async {
    try {
      if (!(await _preferences.read()).settings.sound) return false;
      await _speech.stop();
      final available = await _speech.isLanguageAvailable(locale);
      if (available != true && available != 1) return false;
      await _speech.setLanguage(locale);
      if (!(await _preferences.read()).settings.sound) return false;
      return await _speech.speak(text) == 1;
    } catch (_) {
      return false;
    }
  }
}
