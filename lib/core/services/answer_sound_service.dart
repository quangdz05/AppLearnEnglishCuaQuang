import 'package:audioplayers/audioplayers.dart';

class AnswerSoundService {
  AnswerSoundService._();

  static final AudioPlayer _player = AudioPlayer();

  static Future<void> playCorrect() async {
    await _play('sounds/correct.wav');
  }

  static Future<void> playWrong() async {
    await _play('sounds/wrong.wav');
  }

  static Future<void> _play(String path) async {
    try {
      await _player.stop();
      await _player.play(AssetSource(path), mode: PlayerMode.lowLatency);
    } catch (_) {
      // Intentionally ignore sound errors to avoid blocking answer flow.
    }
  }
}
