abstract interface class PronunciationService {
  Future<bool> speak(String text, String locale, {bool slow = false});
}
