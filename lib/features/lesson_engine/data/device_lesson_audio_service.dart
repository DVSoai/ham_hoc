import 'package:audioplayers/audioplayers.dart';

import '../../../shared/domain/repositories/learning_preferences_repository.dart';
import '../../../shared/services/pronunciation_service.dart';
import '../domain/exercise.dart';
import '../domain/lesson.dart';

final class DeviceLessonAudioService implements LessonAudioService {
  DeviceLessonAudioService(this._speech, this._preferences, this._player);

  final PronunciationService _speech;
  final LearningPreferencesRepository _preferences;
  final AudioPlayer _player;

  @override
  Future<bool> play(ExerciseAudio audio, {bool slow = false}) async {
    if (!(await _preferences.read()).settings.sound) return false;
    final key = audio.key;
    if (!slow && key != null) {
      try {
        await _player.play(AssetSource(key));
        return true;
      } catch (_) {
        // Old packs, missing bundled recordings and device errors use TTS.
      }
    }
    final text = audio.text;
    final locale = audio.locale;
    return text != null &&
        locale != null &&
        await _speech.speak(text, locale, slow: slow);
  }
}
