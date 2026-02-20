import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart';

class VoiceService {
  final SpeechToText _speechToText = SpeechToText();
  final FlutterTts _tts = FlutterTts();

  Future<bool> initSpeech() => _speechToText.initialize();

  Future<void> speak(String text) async => _tts.speak(text);

  Future<void> listen(void Function(String words) onResult) async {
    await _speechToText.listen(onResult: (result) => onResult(result.recognizedWords));
  }
}
