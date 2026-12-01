import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:injectable/injectable.dart';

import '../../services/pronunciation_service.dart';

@LazySingleton(as: PronunciationService)
class DevicePronunciationService implements PronunciationService {
  final _speech = FlutterTts();
  Future<bool> _pending = Future.value(true);

  @override
  Future<bool> speak(String text, String locale) {
    return _pending = _pending.then((_) => _play(text, locale));
  }

  Future<bool> _play(String text, String locale) async {
    try {
      await _speech.stop();
      final available = await _speech.isLanguageAvailable(locale);
      if (available != true && available != 1) return false;
      await _speech.setLanguage(locale);
      return await _speech.speak(text) == 1;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }
}
