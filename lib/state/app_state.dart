import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/duas_data.dart';
import '../models/dua.dart';
import '../services/widget_sync_service.dart';

class AppState extends ChangeNotifier {
  static const _kLang = 'app_language';
  static const _kTheme = 'theme_mode';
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
    _prefs = await SharedPreferences.getInstance();
    _language = AppLanguageMeta.fromCode(_prefs?.getString(_kLang));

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

    notifyListeners();
    // Sync widget in background so startup stays instant and smooth.
    Future.microtask(syncWidget);
  }

  Future<void> toggleNightMode(BuildContext context) async {
    final isCurrentlyDark = _themeMode == ThemeMode.dark ||
        (_themeMode == ThemeMode.system &&
            MediaQuery.platformBrightnessOf(context) == Brightness.dark);
    await setThemeMode(isCurrentlyDark ? ThemeMode.light : ThemeMode.dark);
  }

  Future<void> setLanguage(AppLanguage lang) async {
    _language = lang;
    await _prefs?.setString(_kLang, lang.code);
    await syncWidget();
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    final val = mode == ThemeMode.dark
        ? 'dark'
        : mode == ThemeMode.system
            ? 'system'
            : 'light';
    await _prefs?.setString(_kTheme, val);
    notifyListeners();
  }

  Future<void> setArabicFontSize(double size) async {
    _arabicFontSize = size.clamp(20.0, 38.0);
    await _prefs?.setDouble(_kArabicSize, _arabicFontSize);
    notifyListeners();
  }

  Future<void> setShowTransliteration(bool value) async {
    _showTransliteration = value;
    await _prefs?.setBool(_kShowTranslit, value);
    notifyListeners();
  }

  Future<void> setShowTranslation(bool value) async {
    _showTranslation = value;
    await _prefs?.setBool(_kShowTranslation, value);
    notifyListeners();
  }

  bool isBookmarked(String duaId) => _bookmarks.contains(duaId);

  Future<void> toggleBookmark(String duaId) async {
    if (_bookmarks.contains(duaId)) {
      _bookmarks.remove(duaId);
    } else {
      _bookmarks.add(duaId);
    }
    await _prefs?.setStringList(_kBookmarks, _bookmarks.toList());
    notifyListeners();
  }

  Future<void> selectTasbeehPreset(String presetId, int defaultTarget) async {
    _tasbeehPresetId = presetId;
    _tasbeehCount = 0;
    _tasbeehCycles = 0;
    _tasbeehTarget = defaultTarget;
    await _prefs?.setString(_kTasbeehPreset, _tasbeehPresetId);
    await _prefs?.setInt(_kTasbeehCount, 0);
    await _prefs?.setInt(_kTasbeehCycles, 0);
    await _prefs?.setInt(_kTasbeehTarget, _tasbeehTarget);
    notifyListeners();
  }

  Future<void> setTasbeehTarget(int target) async {
    _tasbeehTarget = target;
    if (target > 0 && _tasbeehCount >= target) {
      _tasbeehCount = 0;
    }
    await _prefs?.setInt(_kTasbeehTarget, _tasbeehTarget);
    await _prefs?.setInt(_kTasbeehCount, _tasbeehCount);
    notifyListeners();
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

    // Notify immediately for zero-lag tap response; persist in background.
    notifyListeners();
    _prefs?.setInt(_kTasbeehCount, _tasbeehCount);
    _prefs?.setInt(_kTasbeehCycles, _tasbeehCycles);
    _prefs?.setInt(_kTasbeehToday, _tasbeehTodayTotal);
    _prefs?.setString(_kTasbeehDate, _todayKey());
    return cycleCompleted;
  }

  Future<void> resetTasbeeh() async {
    _tasbeehCount = 0;
    _tasbeehCycles = 0;
    await _prefs?.setInt(_kTasbeehCount, 0);
    await _prefs?.setInt(_kTasbeehCycles, 0);
    notifyListeners();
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
