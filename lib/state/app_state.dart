import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/duas_data.dart';
import '../models/dua.dart';
import '../services/widget_sync_service.dart';

class AppState extends ChangeNotifier {
  static const _kLang = 'app_language';
  static const _kTheme = 'theme_mode';
  static const _kReciter = 'qari_reciter';
  static const _kArabicSize = 'arabic_font_size';
  static const _kShowTranslit = 'show_transliteration';
  static const _kShowTranslation = 'show_translation';
  static const _kBookmarks = 'bookmarked_duas';
  static const _kTasbeehPreset = 'tasbeeh_preset_id';
  static const _kTasbeehCount = 'tasbeeh_count';
  static const _kTasbeehTarget = 'tasbeeh_target';
  static const _kTasbeehCycles = 'tasbeeh_cycles';
  static const _kTasbeehToday = 'tasbeeh_today_total';
  static const _kTasbeehDate = 'tasbeeh_today_date';

  SharedPreferences? _prefs;

  AppLanguage _language = AppLanguage.en;
  ThemeMode _themeMode = ThemeMode.light;
  QariReciter _reciter = QariReciter.alafasy;
  double _arabicFontSize = 27.0;
  bool _showTransliteration = true;
  bool _showTranslation = true;
  Set<String> _bookmarks = {};

  String _tasbeehPresetId = 'subhanallah';
  int _tasbeehCount = 0;
  int _tasbeehTarget = 33;
  int _tasbeehCycles = 0;
  int _tasbeehTodayTotal = 0;

  AppLanguage get language => _language;
  ThemeMode get themeMode => _themeMode;
  QariReciter get reciter => _reciter;
  double get arabicFontSize => _arabicFontSize;
  bool get showTransliteration => _showTransliteration;
  bool get showTranslation => _showTranslation;
  Set<String> get bookmarks => _bookmarks;

  String get tasbeehPresetId => _tasbeehPresetId;
  int get tasbeehCount => _tasbeehCount;
  int get tasbeehTarget => _tasbeehTarget;
  int get tasbeehCycles => _tasbeehCycles;
  int get tasbeehTodayTotal => _tasbeehTodayTotal;

  DuaItem get duaOfTheDay {
    final now = DateTime.now();
    final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays;
    return kAllDuas[dayOfYear % kAllDuas.length];
  }

  String _todayKey() {
    final now = DateTime.now();
    return '${now.year}-${now.month}-${now.day}';
  }

  Future<void> load() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      _language = AppLanguageMeta.fromCode(_prefs?.getString(_kLang));
      _reciter = QariReciterMeta.fromId(_prefs?.getString(_kReciter));

      final themeName = _prefs?.getString(_kTheme);
      if (themeName == 'dark') {
        _themeMode = ThemeMode.dark;
      } else if (themeName == 'system') {
        _themeMode = ThemeMode.system;
      } else {
        _themeMode = ThemeMode.light;
      }

      _arabicFontSize = _prefs?.getDouble(_kArabicSize) ?? 27.0;
      _showTransliteration = _prefs?.getBool(_kShowTranslit) ?? true;
      _showTranslation = _prefs?.getBool(_kShowTranslation) ?? true;
      _bookmarks = (_prefs?.getStringList(_kBookmarks) ?? []).toSet();

      _tasbeehPresetId = _prefs?.getString(_kTasbeehPreset) ?? 'subhanallah';
      _tasbeehCount = _prefs?.getInt(_kTasbeehCount) ?? 0;
      _tasbeehTarget = _prefs?.getInt(_kTasbeehTarget) ?? 33;
      _tasbeehCycles = _prefs?.getInt(_kTasbeehCycles) ?? 0;

      final savedDate = _prefs?.getString(_kTasbeehDate);
      if (savedDate == _todayKey()) {
        _tasbeehTodayTotal = _prefs?.getInt(_kTasbeehToday) ?? 0;
      } else {
        _tasbeehTodayTotal = 0;
        _prefs?.setString(_kTasbeehDate, _todayKey());
        _prefs?.setInt(_kTasbeehToday, 0);
      }
    } catch (_) {
      // Never block app launch if preferences storage is slow or unavailable.
    }

    notifyListeners();
    Future.microtask(syncWidget);
  }

  Future<void> setLanguage(AppLanguage lang) async {
    _language = lang;
    notifyListeners();
    await _prefs?.setString(_kLang, lang.code);
    Future.microtask(syncWidget);
  }

  Future<void> setReciter(QariReciter reciter) async {
    _reciter = reciter;
    notifyListeners();
    await _prefs?.setString(_kReciter, reciter.id);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();
    final val = mode == ThemeMode.dark
        ? 'dark'
        : mode == ThemeMode.system
            ? 'system'
            : 'light';
    await _prefs?.setString(_kTheme, val);
  }

  Future<void> toggleNightMode(BuildContext context) async {
    final isCurrentlyDark = _themeMode == ThemeMode.dark ||
        (_themeMode == ThemeMode.system &&
            MediaQuery.platformBrightnessOf(context) == Brightness.dark);
    await setThemeMode(isCurrentlyDark ? ThemeMode.light : ThemeMode.dark);
  }

  Future<void> setArabicFontSize(double size) async {
    _arabicFontSize = size.clamp(20.0, 38.0);
    notifyListeners();
    await _prefs?.setDouble(_kArabicSize, _arabicFontSize);
  }

  Future<void> setShowTransliteration(bool value) async {
    _showTransliteration = value;
    notifyListeners();
    await _prefs?.setBool(_kShowTranslit, value);
  }

  Future<void> setShowTranslation(bool value) async {
    _showTranslation = value;
    notifyListeners();
    await _prefs?.setBool(_kShowTranslation, value);
  }

  bool isBookmarked(String duaId) => _bookmarks.contains(duaId);

  void toggleBookmark(String duaId) {
    if (_bookmarks.contains(duaId)) {
      _bookmarks.remove(duaId);
    } else {
      _bookmarks.add(duaId);
    }
    notifyListeners();
    _prefs?.setStringList(_kBookmarks, _bookmarks.toList());
  }

  void selectTasbeehPreset(String presetId, int defaultTarget) {
    _tasbeehPresetId = presetId;
    _tasbeehCount = 0;
    _tasbeehCycles = 0;
    _tasbeehTarget = defaultTarget;
    notifyListeners();
    _prefs?.setString(_kTasbeehPreset, _tasbeehPresetId);
    _prefs?.setInt(_kTasbeehCount, 0);
    _prefs?.setInt(_kTasbeehCycles, 0);
    _prefs?.setInt(_kTasbeehTarget, _tasbeehTarget);
  }

  void setTasbeehTarget(int target) {
    _tasbeehTarget = target;
    if (target > 0 && _tasbeehCount >= target) {
      _tasbeehCount = 0;
    }
    notifyListeners();
    _prefs?.setInt(_kTasbeehTarget, _tasbeehTarget);
    _prefs?.setInt(_kTasbeehCount, _tasbeehCount);
  }

  bool incrementTasbeeh() {
    var cycleCompleted = false;
    _tasbeehCount += 1;
    _tasbeehTodayTotal += 1;

    if (_tasbeehTarget > 0 && _tasbeehCount >= _tasbeehTarget) {
      _tasbeehCount = 0;
      _tasbeehCycles += 1;
      cycleCompleted = true;
    }

    notifyListeners();
    _prefs?.setInt(_kTasbeehCount, _tasbeehCount);
    _prefs?.setInt(_kTasbeehCycles, _tasbeehCycles);
    _prefs?.setInt(_kTasbeehToday, _tasbeehTodayTotal);
    _prefs?.setString(_kTasbeehDate, _todayKey());
    return cycleCompleted;
  }

  void resetTasbeeh() {
    _tasbeehCount = 0;
    _tasbeehCycles = 0;
    notifyListeners();
    _prefs?.setInt(_kTasbeehCount, 0);
    _prefs?.setInt(_kTasbeehCycles, 0);
  }

  Future<void> syncWidget() async {
    final dua = duaOfTheDay;
    await WidgetSyncService.syncDailyDua(
      title: dua.title.of(_language),
      arabic: dua.arabic,
      translation: dua.translation.of(_language),
      reference: dua.reference,
    );
  }
}
