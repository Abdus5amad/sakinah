import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../l10n/strings.dart';
import '../models/dua.dart';
import '../models/salah.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';
import 'info_page_screen.dart';
import 'pro_screen.dart';

class SettingsScreen extends StatelessWidget {
  final AppState appState;

  const SettingsScreen({super.key, required this.appState});

  static const _calcMethods = [
    'Karachi',
    'MWL',
    'ISNA',
    'Umm al-Qura',
    'Egyptian',
  ];

  Future<void> _openUrl(BuildContext context, String rawUrl) async {
    final uri = Uri.tryParse(rawUrl);
    if (uri == null) return;
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open link on this device.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _shareApp() {
    Share.share(
      'Sakina — Daily Duas, Namaz, Wudu & Tasbeeh companion.\n${AppState.playStoreUrl}',
    );
  }

  void _showLanguagePicker(BuildContext context, AppStrings s) {
    final p = context.palette;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: p.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SheetHandle(color: p.border),
                const SizedBox(height: 16),
                Text(s.language, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                ...AppLanguage.values.map((lang) {
                  final selected = appState.language == lang;
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 6),
                    title: Text(
                      lang.nativeName,
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                        color: selected ? p.primary : p.ink,
                      ),
                    ),
                    subtitle: Text(
                      lang.subtitle,
                      style: TextStyle(fontSize: 12.5, color: p.inkMuted),
                    ),
                    trailing: selected
                        ? Icon(Icons.check_circle_rounded, color: p.primary)
                        : null,
                    onTap: () {
                      appState.setLanguage(lang);
                      Navigator.of(ctx).pop();
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showReciterPicker(BuildContext context) {
    final p = context.palette;
    final reciterService = appState.reciterService;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: p.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return ListenableBuilder(
          listenable: Listenable.merge([appState, reciterService]),
          builder: (context, _) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SheetHandle(color: p.border),
                    const SizedBox(height: 16),
                    Text('Qari Reciter',
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 4),
                    Text(
                      'Tap play to preview voice · Tap row to select',
                      style: TextStyle(fontSize: 12.5, color: p.inkMuted),
                    ),
                    const SizedBox(height: 14),
                    ...QariReciter.values.map((r) {
                      final selected = appState.reciter == r;
                      final isPreviewing =
                          reciterService.isCurrentTrack(1, 1, r);
                      final playing = isPreviewing && reciterService.isPlaying;
                      final loading = isPreviewing && reciterService.isLoading;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Material(
                          color: selected ? p.primarySoft : p.surfaceMuted,
                          borderRadius: BorderRadius.circular(14),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () {
                              reciterService.stop();
                              appState.setReciter(r);
                              Navigator.of(ctx).pop();
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: selected ? p.primary : p.border,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Material(
                                    color: playing ? p.primary : p.surface,
                                    shape: CircleBorder(
                                      side: BorderSide(
                                        color: playing ? p.primary : p.border,
                                      ),
                                    ),
                                    child: InkWell(
                                      customBorder: const CircleBorder(),
                                      onTap: () => reciterService.togglePlay(
                                        surah: 1,
                                        ayah: 1,
                                        reciter: r,
                                        title: 'Preview · ${r.shortName}',
                                      ),
                                      child: SizedBox(
                                        width: 38,
                                        height: 38,
                                        child: loading
                                            ? Padding(
                                                padding:
                                                    const EdgeInsets.all(10),
                                                child:
                                                    CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                  color: p.primary,
                                                ),
                                              )
                                            : Icon(
                                                playing
                                                    ? Icons.pause_rounded
                                                    : Icons.play_arrow_rounded,
                                                size: 21,
                                                color: playing
                                                    ? Theme.of(context)
                                                        .colorScheme
                                                        .onPrimary
                                                    : p.primary,
                                              ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      r.displayName,
                                      style: TextStyle(
                                        fontSize: 14.5,
                                        fontWeight: selected
                                            ? FontWeight.w700
                                            : FontWeight.w600,
                                        color: selected ? p.primary : p.ink,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    selected
                                        ? Icons.check_circle_rounded
                                        : Icons.radio_button_unchecked_rounded,
                                    color: selected ? p.primary : p.inkMuted,
                                    size: 22,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showCalcMethodPicker(BuildContext context) {
    final p = context.palette;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: p.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SheetHandle(color: p.border),
                const SizedBox(height: 16),
                Text('Prayer Calculation Method',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 10),
                ..._calcMethods.map((m) {
                  final selected = appState.prayerCalcMethod == m;
                  return ListTile(
                    title: Text(m,
                        style: TextStyle(
                            fontWeight:
                                selected ? FontWeight.w700 : FontWeight.w500,
                            color: selected ? p.primary : p.ink)),
                    trailing: selected
                        ? Icon(Icons.check_circle_rounded, color: p.primary)
                        : null,
                    onTap: () {
                      appState.setPrayerCalcMethod(m);
                      Navigator.of(ctx).pop();
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showMadhhabPicker(BuildContext context) {
    final p = context.palette;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: p.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SheetHandle(color: p.border),
                const SizedBox(height: 16),
                Text('Madhhab', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 10),
                ...Madhhab.values.map((m) {
                  final selected = appState.madhhab == m;
                  return ListTile(
                    leading: Icon(Icons.balance_rounded,
                        color: selected ? p.primary : p.inkMuted),
                    title: Text(m.displayName,
                        style: TextStyle(
                            fontWeight:
                                selected ? FontWeight.w700 : FontWeight.w500,
                            color: selected ? p.primary : p.ink)),
                    trailing: selected
                        ? Icon(Icons.check_circle_rounded, color: p.primary)
                        : null,
                    onTap: () {
                      appState.setMadhhab(m);
                      Navigator.of(ctx).pop();
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  void _configureTelegramChannel(BuildContext context) {
    final controller =
        TextEditingController(text: appState.telegramChannelUrl);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Telegram Channel URL'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'https://t.me/your_channel',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              final url = controller.text.trim();
              await appState.setTelegramChannelUrl(url);
              if (ctx.mounted) Navigator.of(ctx).pop();
              if (url.isNotEmpty && context.mounted) {
                await _openUrl(context, url);
              }
            },
            child: const Text('Save & Open'),
          ),
        ],
      ),
    );
  }

  void _confirmClearAudio(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear temporary cache?'),
        content: const Text(
          'Removes all downloaded Qari MP3 files stored locally on this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.of(ctx).pop();
              await appState.reciterService.clearAllDownloadedAudio();
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Temporary audio cache cleared.'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }

  void _confirmResetSettings(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset settings to defaults?'),
        content: const Text(
          'Restores language, theme, reading, clock, and audio preferences. Your bookmarks, Tasbeeh counts, and Salah progress remain safe.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.of(ctx).pop();
              await appState.resetSettingsToDefaults();
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Settings restored to defaults.'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final reciterService = appState.reciterService;

    return ListenableBuilder(
      listenable: Listenable.merge([appState, reciterService, appState.billingService]),
      builder: (context, _) {
        final p = context.palette;
        final s = AppStrings(appState.language);

        return SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
            children: [
              Text(s.navSettings,
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 18),

              // ── PRO UPGRADE BANNER ─────────────────────────────────────────
              InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => ProScreen(appState: appState)),
                ),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: p.primary,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.workspace_premium_outlined,
                          color: SakinahColors.darkGold, size: 28),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              appState.isPro
                                  ? 'Sakina Pro · Active'
                                  : 'Sakina Pro & Ad-Free',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              appState.isPro
                                  ? 'Thank you for supporting Sakina'
                                  : 'Ad-free experience · Google Play Billing',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded,
                          color: Colors.white70),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 22),

              // ── APPEARANCE & LANGUAGE ───────────────────────────────────────
              _SectionLabel(label: s.appearance),
              _CardBox(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          _ThemeOption(
                            label: s.themeLight,
                            icon: Icons.wb_sunny_outlined,
                            selected: appState.themeMode == ThemeMode.light,
                            onTap: () => appState.setThemeMode(ThemeMode.light),
                          ),
                          const SizedBox(width: 8),
                          _ThemeOption(
                            label: s.themeDark,
                            icon: Icons.nights_stay_outlined,
                            selected: appState.themeMode == ThemeMode.dark,
                            onTap: () => appState.setThemeMode(ThemeMode.dark),
                          ),
                          const SizedBox(width: 8),
                          _ThemeOption(
                            label: s.themeSystem,
                            icon: Icons.brightness_auto_outlined,
                            selected: appState.themeMode == ThemeMode.system,
                            onTap: () =>
                                appState.setThemeMode(ThemeMode.system),
                          ),
                        ],
                      ),
                    ),
                    Divider(height: 1, color: p.border),
                    ListTile(
                      leading: Icon(Icons.language_rounded, color: p.primary),
                      title: Text(s.language,
                          style: TextStyle(fontSize: 14.5, color: p.ink)),
                      subtitle: Text(appState.language.nativeName,
                          style: TextStyle(fontSize: 12, color: p.inkMuted)),
                      trailing:
                          Icon(Icons.chevron_right_rounded, color: p.inkMuted),
                      onTap: () => _showLanguagePicker(context, s),
                    ),
                    Divider(height: 1, color: p.border),
                    SwitchListTile(
                      value: appState.largeTextMode,
                      onChanged: appState.setLargeTextMode,
                      secondary:
                          Icon(Icons.text_fields_rounded, color: p.primary),
                      title: Text('Large Text Mode',
                          style: TextStyle(fontSize: 14.5, color: p.ink)),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // ── PRAYER & READING PREFERENCES ────────────────────────────────
              const _SectionLabel(label: 'Prayer & Quran'),
              _CardBox(
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.public_rounded, color: p.primary),
                      title: Text('Prayer Calculation Method',
                          style: TextStyle(fontSize: 14.5, color: p.ink)),
                      subtitle: Text(appState.prayerCalcMethod,
                          style: TextStyle(fontSize: 12, color: p.inkMuted)),
                      trailing:
                          Icon(Icons.chevron_right_rounded, color: p.inkMuted),
                      onTap: () => _showCalcMethodPicker(context),
                    ),
                    Divider(height: 1, color: p.border),
                    SwitchListTile(
                      value: appState.asrHanafi,
                      onChanged: appState.setAsrHanafi,
                      secondary: Icon(Icons.balance_rounded, color: p.primary),
                      title: Text('Hanafi Asr Method',
                          style: TextStyle(fontSize: 14.5, color: p.ink)),
                      subtitle: Text(
                        appState.asrHanafi
                            ? '2× shadow length (Hanafi)'
                            : '1× shadow length (Standard)',
                        style: TextStyle(fontSize: 12, color: p.inkMuted),
                      ),
                    ),
                    Divider(height: 1, color: p.border),
                    SwitchListTile(
                      value: appState.use24HourClock,
                      onChanged: appState.setUse24HourClock,
                      secondary:
                          Icon(Icons.schedule_rounded, color: p.primary),
                      title: Text('24-Hour Clock',
                          style: TextStyle(fontSize: 14.5, color: p.ink)),
                    ),
                    Divider(height: 1, color: p.border),
                    ListTile(
                      leading: Icon(Icons.mosque_outlined, color: p.primary),
                      title: Text(s.madhhabLabel,
                          style: TextStyle(fontSize: 14.5, color: p.ink)),
                      subtitle: Text(appState.madhhab.displayName,
                          style: TextStyle(fontSize: 12, color: p.inkMuted)),
                      trailing:
                          Icon(Icons.chevron_right_rounded, color: p.inkMuted),
                      onTap: () => _showMadhhabPicker(context),
                    ),
                    Divider(height: 1, color: p.border),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(s.arabicFontSize,
                                  style:
                                      TextStyle(fontSize: 14.5, color: p.ink)),
                              const Spacer(),
                              Text('${appState.arabicFontSize.round()}',
                                  style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: p.gold)),
                            ],
                          ),
                          Slider(
                            value: appState.rawArabicFontSize,
                            min: 20,
                            max: 38,
                            divisions: 18,
                            onChanged: appState.setArabicFontSize,
                            onChangeEnd: appState.persistArabicFontSize,
                          ),
                        ],
                      ),
                    ),
                    Divider(height: 1, color: p.border),
                    SwitchListTile(
                      value: appState.showTransliteration,
                      onChanged: appState.setShowTransliteration,
                      title: Text(s.showTransliteration,
                          style: TextStyle(fontSize: 14.5, color: p.ink)),
                    ),
                    Divider(height: 1, color: p.border),
                    SwitchListTile(
                      value: appState.showTranslation,
                      onChanged: appState.setShowTranslation,
                      title: Text(s.showTranslation,
                          style: TextStyle(fontSize: 14.5, color: p.ink)),
                    ),
                    Divider(height: 1, color: p.border),
                    SwitchListTile(
                      value: appState.beginnerMode,
                      onChanged: appState.setBeginnerMode,
                      title: Text(s.beginnerTips,
                          style: TextStyle(fontSize: 14.5, color: p.ink)),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // ── NOTIFICATIONS & AUDIO ───────────────────────────────────────
              const _SectionLabel(label: 'Alerts & Audio'),
              _CardBox(
                child: Column(
                  children: [
                    SwitchListTile(
                      value: appState.dailyReminderEnabled,
                      onChanged: appState.setDailyReminderEnabled,
                      secondary: Icon(Icons.notifications_none_rounded,
                          color: p.primary),
                      title: Text('Prayer Notifications & Alerts',
                          style: TextStyle(fontSize: 14.5, color: p.ink)),
                      subtitle: Text('Saved locally',
                          style: TextStyle(fontSize: 11.5, color: p.inkMuted)),
                    ),
                    Divider(height: 1, color: p.border),
                    SwitchListTile(
                      value: appState.quranRemindersEnabled,
                      onChanged: appState.setQuranRemindersEnabled,
                      secondary:
                          Icon(Icons.menu_book_outlined, color: p.primary),
                      title: Text('Quranic Reminders',
                          style: TextStyle(fontSize: 14.5, color: p.ink)),
                    ),
                    Divider(height: 1, color: p.border),
                    ListTile(
                      leading: Icon(Icons.record_voice_over_outlined,
                          color: p.primary),
                      title: Text('Qari Reciter',
                          style: TextStyle(fontSize: 14.5, color: p.ink)),
                      subtitle: Text(appState.reciter.displayName,
                          style: TextStyle(fontSize: 12, color: p.inkMuted)),
                      trailing:
                          Icon(Icons.chevron_right_rounded, color: p.inkMuted),
                      onTap: () => _showReciterPicker(context),
                    ),
                    Divider(height: 1, color: p.border),
                    SwitchListTile(
                      value: appState.audioQuality == 'high',
                      onChanged: (v) =>
                          appState.setAudioQuality(v ? 'high' : 'standard'),
                      secondary: Icon(Icons.hd_outlined, color: p.primary),
                      title: Text('High Quality Audio',
                          style: TextStyle(fontSize: 14.5, color: p.ink)),
                      subtitle: Text(
                        appState.audioQuality == 'high'
                            ? 'Highest available bitrate'
                            : 'Standard streaming',
                        style: TextStyle(fontSize: 12, color: p.inkMuted),
                      ),
                    ),
                    Divider(height: 1, color: p.border),
                    ListTile(
                      leading: Icon(Icons.download_done_rounded,
                          color: p.primary),
                      title: Text('My Downloads',
                          style: TextStyle(fontSize: 14.5, color: p.ink)),
                      subtitle: Text(
                        '${reciterService.downloadedCount} files · ${reciterService.downloadedSizeLabel}',
                        style: TextStyle(fontSize: 12, color: p.inkMuted),
                      ),
                      trailing: TextButton(
                        onPressed: reciterService.downloadedCount > 0
                            ? () => _confirmClearAudio(context)
                            : null,
                        child: const Text('Clear Cache'),
                      ),
                    ),
                    Divider(height: 1, color: p.border),
                    ListTile(
                      leading:
                          Icon(Icons.widgets_outlined, color: p.primary),
                      title: Text(s.homeWidget,
                          style: TextStyle(fontSize: 14.5, color: p.ink)),
                      trailing: TextButton(
                        onPressed: () async {
                          await appState.syncWidget();
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(s.widgetSynced),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        child: const Text('Sync'),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // ── ABOUT & SUPPORT ─────────────────────────────────────────────
              const _SectionLabel(label: 'About & Support'),
              _CardBox(
                child: Column(
                  children: [
                    _LinkTile(
                      icon: Icons.send_rounded,
                      title: 'Contact Support (Telegram)',
                      subtitle: AppState.telegramSupportHandle,
                      onTap: () =>
                          _openUrl(context, AppState.telegramSupportUrl),
                    ),
                    Divider(height: 1, color: p.border),
                    _LinkTile(
                      icon: Icons.campaign_outlined,
                      title: 'Join Telegram Channel',
                      subtitle: appState.telegramChannelUrl.isEmpty
                          ? 'Tap to configure channel link'
                          : appState.telegramChannelUrl,
                      onTap: () => appState.telegramChannelUrl.isEmpty
                          ? _configureTelegramChannel(context)
                          : _openUrl(context, appState.telegramChannelUrl),
                    ),
                    Divider(height: 1, color: p.border),
                    _LinkTile(
                      icon: Icons.share_outlined,
                      title: 'Share Sakina',
                      onTap: _shareApp,
                    ),
                    Divider(height: 1, color: p.border),
                    _LinkTile(
                      icon: Icons.bug_report_outlined,
                      title: 'Report a Bug',
                      onTap: () =>
                          _openUrl(context, AppState.telegramSupportUrl),
                    ),
                    Divider(height: 1, color: p.border),
                    _LinkTile(
                      icon: Icons.lightbulb_outline_rounded,
                      title: 'Request a Feature',
                      onTap: () =>
                          _openUrl(context, AppState.telegramSupportUrl),
                    ),
                    Divider(height: 1, color: p.border),
                    _LinkTile(
                      icon: Icons.system_update_outlined,
                      title: 'Check for Updates',
                      subtitle: 'Current: v2.2.0 (Build 13)',
                      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('You are running Sakina v2.2.0.'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      ),
                    ),
                    Divider(height: 1, color: p.border),
                    _LinkTile(
                      icon: Icons.privacy_tip_outlined,
                      title: 'Privacy Policy',
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                            builder: (_) => buildPrivacyPolicyPage()),
                      ),
                    ),
                    Divider(height: 1, color: p.border),
                    _LinkTile(
                      icon: Icons.description_outlined,
                      title: 'Terms & Conditions',
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => buildTermsPage()),
                      ),
                    ),
                    Divider(height: 1, color: p.border),
                    _LinkTile(
                      icon: Icons.info_outline_rounded,
                      title: 'About Sakina',
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => buildAboutPage()),
                      ),
                    ),
                    Divider(height: 1, color: p.border),
                    _LinkTile(
                      icon: Icons.code_rounded,
                      title: 'Open-source Licenses',
                      onTap: () => showLicensePage(
                        context: context,
                        applicationName: 'Sakina',
                        applicationVersion: '2.2.0',
                      ),
                    ),
                    Divider(height: 1, color: p.border),
                    _LinkTile(
                      icon: Icons.settings_backup_restore_rounded,
                      title: 'Reset Settings to Defaults',
                      onTap: () => _confirmResetSettings(context),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),
              Center(
                child: Text(
                  'Sakina · v2.2.0 (Build 13)',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: p.inkMuted,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SheetHandle extends StatelessWidget {
  final Color color;

  const _SheetHandle({required this.color});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;

  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4, right: 4),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
          color: p.gold,
        ),
      ),
    );
  }
}

class _CardBox extends StatelessWidget {
  final Widget child;

  const _CardBox({required this.child});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: p.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }
}

class _LinkTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _LinkTile({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return ListTile(
      leading: Icon(icon, color: p.primary, size: 21),
      title: Text(title, style: TextStyle(fontSize: 14.5, color: p.ink)),
      subtitle: subtitle != null
          ? Text(subtitle!, style: TextStyle(fontSize: 12, color: p.inkMuted))
          : null,
      trailing: Icon(Icons.chevron_right_rounded, color: p.inkMuted),
      onTap: onTap,
    );
  }
}

class _ThemeOption extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _ThemeOption({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? p.primarySoft : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: selected ? p.primary : p.border),
          ),
          child: Column(
            children: [
              Icon(icon, size: 19, color: selected ? p.primary : p.inkMuted),
              const SizedBox(height: 5),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  color: selected ? p.primary : p.inkMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
