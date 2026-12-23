import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../models/dua.dart';

enum ReciterStatus { idle, speakingArabic, speakingTranslation }

class ReciterService extends ChangeNotifier {
  final FlutterTts _tts = FlutterTts();
  bool _initialized = false;
  ReciterStatus _status = ReciterStatus.idle;
  double _rate = 0.42; // Calm, clear recitation pace (flutter_tts scale 0.0–1.0)
  String? _lastError;

  ReciterStatus get status => _status;
  bool get isSpeaking => _status != ReciterStatus.idle;
  double get rate => _rate;
  String? get lastError => _lastError;

  String get rateLabel {
    if (_rate <= 0.36) return '0.75×';
    if (_rate <= 0.45) return '0.9×';
    return '1.0×';
  }

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    _initialized = true;

    await _tts.setPitch(1.0);
    await _tts.setVolume(1.0);
    await _tts.setSpeechRate(_rate);

    _tts.setCompletionHandler(() {
      _status = ReciterStatus.idle;
      notifyListeners();
    });
    _tts.setCancelHandler(() {
      _status = ReciterStatus.idle;
      notifyListeners();
    });
    _tts.setErrorHandler((msg) {
      _lastError = msg.toString();
      _status = ReciterStatus.idle;
      notifyListeners();
    });
  }

  Future<void> cycleSpeed() async {
    if (_rate <= 0.36) {
      _rate = 0.42;
    } else if (_rate <= 0.45) {
      _rate = 0.50;
    } else {
      _rate = 0.34;
    }
    if (_initialized) {
      await _tts.setSpeechRate(_rate);
    }
    notifyListeners();
  }

  Future<bool> speakArabic(String arabicText) async {
    _lastError = null;
    await _ensureInitialized();
    await _tts.stop();

    final available = await _tts.isLanguageAvailable('ar-SA');
    final fallbackAvailable =
        available == true ? true : (await _tts.isLanguageAvailable('ar') == true);

    if (available == true) {
      await _tts.setLanguage('ar-SA');
    } else if (fallbackAvailable) {
      await _tts.setLanguage('ar');
    } else {
      _lastError = 'arabic_unavailable';
      _status = ReciterStatus.idle;
      notifyListeners();
      return false;
    }

    await _tts.setSpeechRate(_rate);
    _status = ReciterStatus.speakingArabic;
    notifyListeners();
    await _tts.speak(arabicText);
    return true;
  }

  Future<void> speakTranslation(String text, AppLanguage lang) async {
    _lastError = null;
    await _ensureInitialized();
    await _tts.stop();

    final localeCode = switch (lang) {
      AppLanguage.en => 'en-US',
      AppLanguage.romanUrdu => 'en-IN',
      AppLanguage.ur => 'ur-PK',
      AppLanguage.hi => 'hi-IN',
      AppLanguage.ar => 'ar-SA',
    };

    await _tts.setLanguage(localeCode);
    await _tts.setSpeechRate(_rate);
    _status = ReciterStatus.speakingTranslation;
    notifyListeners();
    await _tts.speak(text);
  }

  Future<void> stop() async {
    if (!_initialized) return;
    await _tts.stop();
    _status = ReciterStatus.idle;
    notifyListeners();
  }

  @override
  void dispose() {
    if (_initialized) {
      _tts.stop();
    }
    super.dispose();
  }
}
