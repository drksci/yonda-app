import 'package:flutter_tts/flutter_tts.dart';
import '../models/point_of_interest.dart';

abstract class AudioEngine {
  Future<void> playAudio(String text, Map<String, dynamic> config);
  Future<void> stop();
}

class OnDeviceTTSEngine implements AudioEngine {
  final FlutterTts _tts = FlutterTts();

  OnDeviceTTSEngine() {
    _tts.setLanguage("en-AU");
    _tts.setSpeechRate(0.9);
    _tts.setVolume(1.0);
  }

  @override
  Future<void> playAudio(String text, Map<String, dynamic> config) async {
    await _tts.speak(text);
  }

  @override
  Future<void> stop() async {
    await _tts.stop();
  }
}

class PluggableAudioService {
  final OnDeviceTTSEngine _deviceTTS = OnDeviceTTSEngine();

  Future<void> speakPOI(PointOfInterest poi) async {
    // Falls back seamlessly to on-device TTS engine
    await _deviceTTS.playAudio(poi.narrative, poi.audioConfig);
  }

  Future<void> stop() async {
    await _deviceTTS.stop();
  }
}
