import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import '../models/dua.dart';

enum ReciterPlayState { idle, loading, playing, paused, error }

/// Streams authentic human Qari recitations from EveryAyah.com.
/// Zero AI/synthetic TTS voice is used.
class ReciterService extends ChangeNotifier {
  final AudioPlayer _player = AudioPlayer();
  StreamSubscription<PlayerState>? _stateSub;
  StreamSubscription<Duration>? _posSub;
  StreamSubscription<Duration>? _durSub;

  ReciterPlayState _playState = ReciterPlayState.idle;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  String? _currentUrl;
  String? _errorMessage;

  ReciterPlayState get playState => _playState;
  Duration get position => _position;
  Duration get duration => _duration;
  String? get errorMessage => _errorMessage;
  bool get isPlaying => _playState == ReciterPlayState.playing;
  bool get isLoading => _playState == ReciterPlayState.loading;

  double get progress {
    if (_duration.inMilliseconds <= 0) return 0.0;
    return (_position.inMilliseconds / _duration.inMilliseconds)
        .clamp(0.0, 1.0);
  }

  ReciterService() {
    _stateSub = _player.onPlayerStateChanged.listen((state) {
      if (state == PlayerState.playing) {
        _playState = ReciterPlayState.playing;
      } else if (state == PlayerState.paused) {
        _playState = ReciterPlayState.paused;
      } else if (state == PlayerState.completed) {
        _playState = ReciterPlayState.idle;
        _position = Duration.zero;
      } else if (state == PlayerState.stopped) {
        _playState = ReciterPlayState.idle;
      }
      notifyListeners();
    });

    _posSub = _player.onPositionChanged.listen((pos) {
      _position = pos;
      notifyListeners();
    });

    _durSub = _player.onDurationChanged.listen((dur) {
      _duration = dur;
      notifyListeners();
    });
  }

  Future<void> togglePlay(DuaItem dua, QariReciter reciter) async {
    final url = dua.audioUrlFor(reciter);
    if (url == null) return;

    if (_playState == ReciterPlayState.playing && _currentUrl == url) {
      await _player.pause();
      return;
    }
    if (_playState == ReciterPlayState.paused && _currentUrl == url) {
      await _player.resume();
      return;
    }

    _errorMessage = null;
    _currentUrl = url;
    _playState = ReciterPlayState.loading;
    _position = Duration.zero;
    _duration = Duration.zero;
    notifyListeners();

    try {
      await _player.stop();
      await _player.play(UrlSource(url));
    } catch (e) {
      _playState = ReciterPlayState.error;
      _errorMessage =
          'Could not stream recitation. Check your internet connection and try again.';
      notifyListeners();
    }
  }

  Future<void> stop() async {
    _currentUrl = null;
    _position = Duration.zero;
    _playState = ReciterPlayState.idle;
    notifyListeners();
    await _player.stop();
  }

  @override
  void dispose() {
    _stateSub?.cancel();
    _posSub?.cancel();
    _durSub?.cancel();
    _player.dispose();
    super.dispose();
  }
}
