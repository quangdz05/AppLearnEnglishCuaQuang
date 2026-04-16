import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  TtsService._();

  static final FlutterTts _tts = FlutterTts();
  static bool _configured = false;
  static String? _lastError;

  static Future<void> _ensureConfigured() async {
    if (_configured) {
      return;
    }

    _tts.setErrorHandler((message) {
      _lastError = message;
    });

    await _tts.awaitSpeakCompletion(false);
    await _tts.setVolume(1.0);
    await _tts.setPitch(1.0);
    await _tts.setSpeechRate(0.45);

    final chosen = await _pickSupportedLanguage();
    if (chosen != null) {
      await _tts.setLanguage(chosen);
    }

    _configured = true;
  }

  static Future<bool> speakWord(String word) async {
    if (word.trim().isEmpty) {
      _lastError = 'Word is empty.';
      return false;
    }

    _lastError = null;
    await _ensureConfigured();
    await _tts.stop();

    final result = await _tts.speak(word);
    return result == 1;
  }

  static Future<void> stop() async {
    await _tts.stop();
  }

  static String? get lastError => _lastError;

  static Future<String?> _pickSupportedLanguage() async {
    const candidates = ['en-US', 'en-GB', 'en'];
    for (final code in candidates) {
      final available = await _tts.isLanguageAvailable(code);
      if (available == true || available == 1) {
        return code;
      }
    }
    return null;
  }
}
