import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/duas_data.dart';
import '../models/dua.dart';
import '../models/salah.dart';
import '../services/pro_billing_service.dart';
import '../services/reciter_service.dart';
import '../services/widget_sync_service.dart';

class AppState extends ChangeNotifier {
  static const _kLang = 'app_language';
  static const _kTheme = 'theme_mode';
  static const _kReciter = 'qari_reciter';
  static const _kMadhhab = 'madhhab';
  static const _kBeginnerMode = 'beginner_mode';
  static const _kLargeText = 'large_text_mode';
  static const _kCalcMethod = 'prayer_calc_method';
  static const _kAsrMethod = 'asr_prayer_method';
  static const _kUse24Hour = 'use_24_hour_clock';
  static const _kPrayerAlerts = 'prayer_alerts_enabled';
  static const _kQuranReminders = 'quran_reminders_enabled';
  static const _kAudioQuality = 'audio_quality';
  static const _kTelegramChannel = 'telegram_channel_url';
  static const _kDailyReminder = 'daily_reminder_enabled';
  static const _kArabicSize = 'arabic_font_size';
  static const _kShowTranslit = 'show_transliteration';
  static const _kShowTranslation = 'show_translation';
  static const _kBookmarks = 'bookmarked_duas';
  static const _kCompletedSteps = 'completed_guide_steps';
  static const _kBookmarkedSteps = 'bookmarked_guide_steps';
  static const _kTasbeehPreset = 'tasbeeh_preset_id';
  static const _kTasbeehCount = 'tasbeeh_count';
  static const _kTasbeehTarget = 'tasbeeh_target';
  static const _kTasbeehCycles = 'tasbeeh_cycles';
  static const _kTasbeehToday = 'tasbeeh_today_total';
  static const _kTasbeehDate = 'tasbeeh_today_date';

  SharedPreferences? _prefs;
  final ReciterService reciterService = ReciterService();
  final ProBillingService billingService = ProBillingService();

  AppLanguage _language = AppLanguage.en;
  ThemeMode _themeMode = ThemeMode.light;
  QariReciter _reciter = QariReciter.alafasy;
  Madhhab _madhhab = Madhhab.hanafi;
  bool _beginnerMode = true;
  bool _largeTextMode = false;
  String _prayerCalcMethod = 'Karachi';
  String _asrMethod = 'Hanafi';
  bool _use24HourClock = false;
  bool _prayerAlertsEnabled = false;
  bool _quranRemindersEnabled = false;
  String _audioQuality = 'Standard (128 kbps)';
  String _telegramChannelUrl = '';
  bool _dailyReminderEnabled = false;
  double _arabicFontSize = 27.0;
  bool _showTransliteration = true;
  bool _showTranslation = true;
  Set<String> _bookmarks = {};
  Set<String> _completedSteps = {};
  Set<String> _bookmarkedSteps = {};

  String _tasbeehPresetId = 'subhanallah';
  int _tasbeehCount = 0;
  int _tasbeehTarget = 33;
  int _tasbeehCycles = 0;
  int _tasbeehTodayTotal = 0;

  AppLanguage get language => _language;
  ThemeMode get themeMode => _themeMode;
  QariReciter get reciter => _reciter;
  Madhhab get madhhab => _madhhab;
  bool get beginnerMode => _beginnerMode;
  bool get largeTextMode => _largeTextMode;
  String get prayerCalcMethod => _prayerCalcMethod;
  String get asrMethod => _asrMethod;
  bool get use24HourClock => _use24HourClock;
  bool get prayerAlertsEnabled => _prayerAlertsEnabled;
  bool get quranRemindersEnabled => _quranRemindersEnabled;
  String get audioQuality => _audioQuality;
  String get telegramChannelUrl => _telegramChannelUrl;
  bool get dailyReminderEnabled => _dailyReminderEnabled;
  double get arabicFontSize => _arabicFontSize;
  bool get showTransliteration => _showTransliteration;
  bool get showTranslation => _showTranslation;
  bool get isPro => billingService.isPro;
  Set<String> get bookmarks => _bookmarks;
  Set<String> get completedSteps => _completedSteps;
  Set<String> get bookmarkedSteps => _bookmarkedSteps;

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
      _madhhab = MadhhabMeta.fromId(_prefs?.getString(_kMadhhab));
      _beginnerMode = _prefs?.getBool(_kBeginnerMode) ?? true;
      _largeTextMode = _prefs?.getBool(_kLargeText) ?? false;
      _prayerCalcMethod = _prefs?.getString(_kCalcMethod) ?? 'Karachi';
      _asrMethod = _prefs?.getString(_kAsrMethod) ?? 'Hanafi';
      _use24HourClock = _prefs?.getBool(_kUse24Hour) ?? false;
      _prayerAlertsEnabled = _prefs?.getBool(_kPrayerAlerts) ?? false;
      _quranRemindersEnabled = _prefs?.getBool(_kQuranReminders) ?? false;
      _audioQuality =
          _prefs?.getString(_kAudioQuality) ?? 'Standard (128 kbps)';
      _telegramChannelUrl = _prefs?.getString(_kTelegramChannel) ?? '';
      _dailyReminderEnabled = _prefs?.getBool(_kDailyReminder) ?? false;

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
      _completedSteps =
          (_prefs?.getStringList(_kCompletedSteps) ?? []).toSet();
      _bookmarkedSteps =
          (_prefs?.getStringList(_kBookmarkedSteps) ?? []).toSet();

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
    } catch (_) {}

    notifyListeners();
    Future.microtask(syncWidget);
    Future.microtask(billingService.initialize);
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

  Future<void> setMadhhab(Madhhab madhhab) async {
    _madhhab = madhhab;
    notifyListeners();
    await _prefs?.setString(_kMadhhab, madhhab.id);
  }

  Future<void> setBeginnerMode(bool enabled) async {
    _beginnerMode = enabled;
    notifyListeners();
    await _prefs?.setBool(_kBeginnerMode, enabled);
  }

  Future<void> setLargeTextMode(bool enabled) async {
    _largeTextMode = enabled;
    if (enabled && _arabicFontSize < 31) {
      _arabicFontSize = 31.0;
      await _prefs?.setDouble(_kArabicSize, 31.0);
    } else if (!enabled && _arabicFontSize == 31.0) {
      _arabicFontSize = 27.0;
      await _prefs?.setDouble(_kArabicSize, 27.0);
    }
    notifyListeners();
    await _prefs?.setBool(_kLargeText, enabled);
  }

  Future<void> setPrayerCalcMethod(String method) async {
    _prayerCalcMethod = method;
    notifyListeners();
    await _prefs?.setString(_kCalcMethod, method);
  }

  Future<void> setAsrMethod(String method) async {
    _asrMethod = method;
    notifyListeners();
    await _prefs?.setString(_kAsrMethod, method);
  }

  Future<void> setUse24HourClock(bool value) async {
    _use24HourClock = value;
    notifyListeners();
    await _prefs?.setBool(_kUse24Hour, value);
  }

  Future<void> setPrayerAlertsEnabled(bool value) async {
    _prayerAlertsEnabled = value;
    notifyListeners();
    await _prefs?.setBool(_kPrayerAlerts, value);
  }

  Future<void> setQuranRemindersEnabled(bool value) async {
    _quranRemindersEnabled = value;
    notifyListeners();
    await _prefs?.setBool(_kQuranReminders, value);
  }

  Future<void> setAudioQuality(String quality) async {
    _audioQuality = quality;
    notifyListeners();
    await _prefs?.setString(_kAudioQuality, quality);
  }

  Future<void> setTelegramChannelUrl(String url) async {
    _telegramChannelUrl = url.trim();
    notifyListeners();
    await _prefs?.setString(_kTelegramChannel, _telegramChannelUrl);
  }

  Future<void> setDailyReminderEnabled(bool enabled) async {
    _dailyReminderEnabled = enabled;
    notifyListeners();
    await _prefs?.setBool(_kDailyReminder, enabled);
  }

  Future<void> resetSettingsToDefaults() async {
    _language = AppLanguage.en;
    _themeMode = ThemeMode.light;
    _reciter = QariReciter.alafasy;
    _madhhab = Madhhab.hanafi;
    _beginnerMode = true;
    _largeTextMode = false;
    _prayerCalcMethod = 'Karachi';
    _asrMethod = 'Hanafi';
    _use24HourClock = false;
    _prayerAlertsEnabled = false;
    _quranRemindersEnabled = false;
    _audioQuality = 'Standard (128 kbps)';
    _dailyReminderEnabled = false;
    _arabicFontSize = 27.0;
    _showTransliteration = true;
    _showTranslation = true;
    notifyListeners();
    await _prefs?.setString(_kLang, 'en');
    await _prefs?.setString(_kTheme, 'light');
    await _prefs?.setString(_kReciter, QariReciter.alafasy.id);
    await _prefs?.setString(_kMadhhab, Madhhab.hanafi.id);
    await _prefs?.setBool(_kBeginnerMode, true);
    await _prefs?.setBool(_kLargeText, false);
    await _prefs?.setString(_kCalcMethod, 'Karachi');
    await _prefs?.setString(_kAsrMethod, 'Hanafi');
    await _prefs?.setBool(_kUse24Hour, false);
    await _prefs?.setBool(_kPrayerAlerts, false);
    await _prefs?.setBool(_kQuranReminders, false);
    await _prefs?.setString(_kAudioQuality, 'Standard (128 kbps)');
    await _prefs?.setBool(_kDailyReminder, false);
    await _prefs?.setDouble(_kArabicSize, 27.0);
    await _prefs?.setBool(_kShowTranslit, true);
    await _prefs?.setBool(_kShowTranslation, true);
  }

  Future<void> resetAllProgress() async {
    _completedSteps.clear();
    _bookmarkedSteps.clear();
    _bookmarks.clear();
    _tasbeehCount = 0;
    _tasbeehCycles = 0;
    _tasbeehTodayTotal = 0;
    notifyListeners();
    await _prefs?.remove(_kCompletedSteps);
    await _prefs?.remove(_kBookmarkedSteps);
    await _prefs?.remove(_kBookmarks);
    await _prefs?.setInt(_kTasbeehCount, 0);
    await _prefs?.setInt(_kTasbeehCycles, 0);
    await _prefs?.setInt(_kTasbeehToday, 0);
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

  void setArabicFontSize(double size) {
    _arabicFontSize = size.clamp(20.0, 38.0);
    notifyListeners();
  }

  Future<void> persistArabicFontSize(double size) async {
    _arabicFontSize = size.clamp(20.0, 38.0);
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

  bool isStepCompleted(String stepId) => _completedSteps.contains(stepId);

  void toggleStepCompleted(String stepId) {
    if (_completedSteps.contains(stepId)) {
      _completedSteps.remove(stepId);
    } else {
      _completedSteps.add(stepId);
    }
    notifyListeners();
    _prefs?.setStringList(_kCompletedSteps, _completedSteps.toList());
  }

  int completedCountFor(List<GuideStep> steps) {
    return steps.where((s) => _completedSteps.contains(s.id)).length;
  }

  bool isStepBookmarked(String stepId) => _bookmarkedSteps.contains(stepId);

  void toggleStepBookmark(String stepId) {
    if (_bookmarkedSteps.contains(stepId)) {
      _bookmarkedSteps.remove(stepId);
    } else {
      _bookmarkedSteps.add(stepId);
    }
    notifyListeners();
    _prefs?.setStringList(_kBookmarkedSteps, _bookmarkedSteps.toList());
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

  @override
  void dispose() {
    reciterService.dispose();
    billingService.dispose();
    super.dispose();
  }
}
