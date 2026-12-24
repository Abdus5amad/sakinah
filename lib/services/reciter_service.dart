import 'dart:async';
import 'dart:io';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import '../models/dua.dart';

enum ReciterPlayState { idle, loading, playing, paused, error }

/// Global audio service streaming authentic human Qari recitations
/// from EveryAyah.com with real offline caching/downloading.
///
/// Only one recitation plays at a time and playback persists across screens.
class ReciterService extends ChangeNotifier {
  final AudioPlayer _player = AudioPlayer();
  StreamSubscription<PlayerState>? _stateSub;
  StreamSubscription<Duration>? _posSub;
  StreamSubscription<Duration>? _durSub;

  ReciterPlayState _playState = ReciterPlayState.idle;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  String? _activeUrl;
  String? _activeTitle;
  String? _activeReciterName;
  String? _errorMessage;

  final Set<String> _downloadedKeys = {};
  final Set<String> _downloadingKeys = {};
  int _downloadedBytes = 0;

  ReciterPlayState get playState => _playState;
  Duration get position => _position;
  Duration get duration => _duration;
  String? get activeUrl => _activeUrl;
  String? get activeTitle => _activeTitle;
  String? get activeReciterName => _activeReciterName;
  String? get errorMessage => _errorMessage;
  int get downloadedCount => _downloadedKeys.length;
  int get downloadedBytes => _downloadedBytes;

  String get downloadedSizeLabel {
    if (_downloadedBytes <= 0) return '0 MB';
    final mb = _downloadedBytes / (1024 * 1024);
    if (mb < 0.1) return '< 0.1 MB';
    return '${mb.toStringAsFixed(1)} MB';
  }

  bool get isPlaying => _playState == ReciterPlayState.playing;
  bool get isPaused => _playState == ReciterPlayState.paused;
  bool get isLoading => _playState == ReciterPlayState.loading;
  bool get hasActiveTrack =>
      _activeUrl != null &&
      (_playState == ReciterPlayState.playing ||
          _playState == ReciterPlayState.paused ||
          _playState == ReciterPlayState.loading);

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

    _scanDownloadedFiles();
  }

  String _cacheKey(int surah, int ayah, QariReciter reciter) {
    final s = surah.toString().padLeft(3, '0');
    final a = ayah.toString().padLeft(3, '0');
    return '${reciter.id}_$s$a.mp3';
  }

  String urlFor(int surah, int ayah, QariReciter reciter) {
    final s = surah.toString().padLeft(3, '0');
    final a = ayah.toString().padLeft(3, '0');
    return 'https://everyayah.com/data/${reciter.everyAyahFolder}/$s$a.mp3';
  }

  bool isDownloaded(int surah, int ayah, QariReciter reciter) {
    return _downloadedKeys.contains(_cacheKey(surah, ayah, reciter));
  }

  bool isDownloading(int surah, int ayah, QariReciter reciter) {
    return _downloadingKeys.contains(_cacheKey(surah, ayah, reciter));
  }

  bool isCurrentTrack(int surah, int ayah, QariReciter reciter) {
    return _activeUrl == urlFor(surah, ayah, reciter);
  }

  Future<Directory> _audioDir() async {
    final root = await getApplicationDocumentsDirectory();
    final dir = Directory('${root.path}/recitations');
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  Future<void> _scanDownloadedFiles() async {
    try {
      final dir = await _audioDir();
      final files = dir.listSync();
      var total = 0;
      _downloadedKeys.clear();
      for (final f in files) {
        if (f is File && f.path.endsWith('.mp3')) {
          _downloadedKeys.add(f.uri.pathSegments.last);
          total += await f.length();
        }
      }
      _downloadedBytes = total;
      notifyListeners();
    } catch (_) {
      // Safe no-op on first launch or unsupported platform.
    }
  }

  Future<void> clearAllDownloadedAudio() async {
    try {
      await stop();
      final dir = await _audioDir();
      if (await dir.exists()) {
        for (final f in dir.listSync()) {
          if (f is File) {
            await f.delete();
          }
        }
      }
      _downloadedKeys.clear();
      _downloadedBytes = 0;
      notifyListeners();
    } catch (_) {
      _errorMessage = 'Could not clear downloaded audio.';
      notifyListeners();
    }
  }

  Future<bool> downloadAudio({
    required int surah,
    required int ayah,
    required QariReciter reciter,
  }) async {
    final key = _cacheKey(surah, ayah, reciter);
    if (_downloadedKeys.contains(key) || _downloadingKeys.contains(key)) {
      return true;
    }

    _downloadingKeys.add(key);
    _errorMessage = null;
    notifyListeners();

    try {
      final url = urlFor(surah, ayah, reciter);
      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 20));
      if (response.statusCode != 200 || response.bodyBytes.isEmpty) {
        throw Exception('HTTP ${response.statusCode}');
      }
      final dir = await _audioDir();
      final file = File('${dir.path}/$key');
      await file.writeAsBytes(response.bodyBytes, flush: true);
      _downloadedKeys.add(key);
      _downloadedBytes += response.bodyBytes.length;
      _downloadingKeys.remove(key);
      notifyListeners();
      return true;
    } catch (_) {
      _downloadingKeys.remove(key);
      _errorMessage = 'Download failed. Check your connection and try again.';
      notifyListeners();
      return false;
    }
  }

  Future<void> deleteDownloaded({
    required int surah,
    required int ayah,
    required QariReciter reciter,
  }) async {
    final key = _cacheKey(surah, ayah, reciter);
    try {
      final dir = await _audioDir();
      final file = File('${dir.path}/$key');
      if (await file.exists()) {
        final len = await file.length();
        await file.delete();
        _downloadedBytes = (_downloadedBytes - len).clamp(0, 1 << 30);
      }
      _downloadedKeys.remove(key);
      notifyListeners();
    } catch (_) {}
  }

  Future<void> togglePlay({
    required int surah,
    required int ayah,
    required QariReciter reciter,
    required String title,
  }) async {
    final url = urlFor(surah, ayah, reciter);
    if (_activeUrl == url && _playState == ReciterPlayState.playing) {
      await _player.pause();
      return;
    }
    if (_activeUrl == url && _playState == ReciterPlayState.paused) {
      await _player.resume();
      return;
    }
    await playFromStart(
      surah: surah,
      ayah: ayah,
      reciter: reciter,
      title: title,
    );
  }

  Future<void> playFromStart({
    required int surah,
    required int ayah,
    required QariReciter reciter,
    required String title,
  }) async {
    final url = urlFor(surah, ayah, reciter);
    final key = _cacheKey(surah, ayah, reciter);

    _errorMessage = null;
    _activeUrl = url;
    _activeTitle = title;
    _activeReciterName = reciter.displayName;
    _playState = ReciterPlayState.loading;
    _position = Duration.zero;
    _duration = Duration.zero;
    notifyListeners();

    try {
      await _player.stop();
      if (_downloadedKeys.contains(key)) {
        final dir = await _audioDir();
        final file = File('${dir.path}/$key');
        if (await file.exists()) {
          await _player.play(DeviceFileSource(file.path));
          return;
        }
      }
      await _player.play(UrlSource(url));
    } catch (_) {
      _playState = ReciterPlayState.error;
      _errorMessage =
          'Unable to play recitation. Check internet or download it for offline listening.';
      notifyListeners();
    }
  }

  Future<void> pause() async {
    if (_playState == ReciterPlayState.playing) {
      await _player.pause();
    }
  }

  Future<void> resume() async {
    if (_playState == ReciterPlayState.paused) {
      await _player.resume();
    }
  }

  Future<void> seekTo(Duration position) async {
    await _player.seek(position);
  }

  Future<void> replay() async {
    if (_activeUrl == null) return;
    await _player.seek(Duration.zero);
    await _player.resume();
  }

  Future<void> stop() async {
    _position = Duration.zero;
    _playState = ReciterPlayState.idle;
    _activeUrl = null;
    _activeTitle = null;
    _activeReciterName = null;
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
