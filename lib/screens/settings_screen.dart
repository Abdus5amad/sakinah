import 'package:flutter/material.dart';
import '../l10n/strings.dart';
import '../models/dua.dart';
import '../models/salah.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';

class SettingsScreen extends StatelessWidget {
  final AppState appState;

  const SettingsScreen({super.key, required this.appState});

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
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: p.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  s.language,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                ...AppLanguage.values.map((lang) {
                  final selected = appState.language == lang;
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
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
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: p.border,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Qari Reciter',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tap play to preview voice (Surah Al-Fatihah 1:1) · Tap name to select',
                      style: TextStyle(fontSize: 12.5, color: p.inkMuted),
                    ),
                    const SizedBox(height: 14),
                    ...QariReciter.values.map((r) {
                      final selected = appState.reciter == r;
                      final isPreviewing =
                          reciterService.isCurrentTrack(1, 1, r);
                      final playing =
                          isPreviewing && reciterService.isPlaying;
                      final loading =
                          isPreviewing && reciterService.isLoading;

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
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                      'Reciter set to ${r.displayName}'),
                                  behavior: SnackBarBehavior.floating,
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: selected ? p.primary : p.border,
                                ),
                              ),
                              child: Row(
                                children: [
                                  // Preview Voice button
                                  Material(
                                    color: playing ? p.primary : p.surface,
                                    shape: CircleBorder(
                                      side: BorderSide(
                                        color:
                                            playing ? p.primary : p.border,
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
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          r.displayName,
                                          style: TextStyle(
                                            fontSize: 14.5,
                                            fontWeight: selected
                                                ? FontWeight.w700
                                                : FontWeight.w600,
                                            color:
                                                selected ? p.primary : p.ink,
                                          ),
                                        ),
                                        Text(
                                          playing
                                              ? 'Playing preview…'
                                              : 'Tap play to preview voice',
                                          style: TextStyle(
                                            fontSize: 11.5,
                                            color: playing
                                                ? p.primary
                                                : p.inkMuted,
                                          ),
                                        ),
                                      ],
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
                    if (reciterService.errorMessage != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        reciterService.errorMessage!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFFB33A3A),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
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
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: p.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Madhhab (School of Thought)',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                ...Madhhab.values.map((m) {
                  final selected = appState.madhhab == m;
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 6),
                    leading: Icon(
                      Icons.balance_rounded,
                      color: selected ? p.primary : p.inkMuted,
                    ),
                    title: Text(
                      m.displayName,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                        color: selected ? p.primary : p.ink,
                      ),
                    ),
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

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final p = context.palette;
        final s = AppStrings(appState.language);

        return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 32),
        children: [
          Text(
            s.navSettings,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 20),

          // Language section
          _SectionLabel(label: s.language),
          _CardBox(
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              leading: Icon(Icons.language_rounded, color: p.primary),
              title: Text(
                appState.language.nativeName,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: p.ink,
                ),
              ),
              subtitle: Text(
                appState.language.subtitle,
                style: TextStyle(fontSize: 12.5, color: p.inkMuted),
              ),
              trailing: Icon(Icons.chevron_right_rounded, color: p.inkMuted),
              onTap: () => _showLanguagePicker(context, s),
            ),
          ),

          const SizedBox(height: 22),

          // Reciter section
          const _SectionLabel(label: 'Qari Reciter'),
          _CardBox(
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              leading: Icon(Icons.record_voice_over_outlined, color: p.primary),
              title: Text(
                appState.reciter.displayName,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: p.ink,
                ),
              ),
              subtitle: Text(
                'Tap to preview voices & switch Qari',
                style: TextStyle(fontSize: 12.5, color: p.inkMuted),
              ),
              trailing: Icon(Icons.chevron_right_rounded, color: p.inkMuted),
              onTap: () => _showReciterPicker(context),
            ),
          ),

          const SizedBox(height: 22),

          // Madhhab section
          const _SectionLabel(label: 'Namaz Madhhab'),
          _CardBox(
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              leading: Icon(Icons.balance_rounded, color: p.primary),
              title: Text(
                appState.madhhab.displayName,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: p.ink,
                ),
              ),
              subtitle: Text(
                'Shown inside Step-by-Step Namaz & Wudu notes',
                style: TextStyle(fontSize: 12.5, color: p.inkMuted),
              ),
              trailing: Icon(Icons.chevron_right_rounded, color: p.inkMuted),
              onTap: () => _showMadhhabPicker(context),
            ),
          ),

          const SizedBox(height: 22),

          // Appearance
          _SectionLabel(label: s.appearance),
          _CardBox(
            child: Padding(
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
                    onTap: () => appState.setThemeMode(ThemeMode.system),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 22),

          // Reading preferences
          _SectionLabel(label: s.reading),
          _CardBox(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            s.arabicFontSize,
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w500,
                              color: p.ink,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${appState.arabicFontSize.round()}',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: p.gold,
                            ),
                          ),
                        ],
                      ),
                      Slider(
                        value: appState.arabicFontSize,
                        min: 20,
                        max: 38,
                        divisions: 18,
                        onChanged: appState.setArabicFontSize,
                        onChangeEnd: appState.persistArabicFontSize,
                      ),
                      Center(
                        child: Text(
                          'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
                          style: arabicTextStyle(
                            fontSize: appState.arabicFontSize,
                            color: p.ink,
                            height: 1.7,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(height: 1, color: p.border),
                SwitchListTile(
                  value: appState.showTransliteration,
                  onChanged: appState.setShowTransliteration,
                  title: Text(
                    s.showTransliteration,
                    style: TextStyle(fontSize: 14.5, color: p.ink),
                  ),
                ),
                Divider(height: 1, color: p.border),
                SwitchListTile(
                  value: appState.showTranslation,
                  onChanged: appState.setShowTranslation,
                  title: Text(
                    s.showTranslation,
                    style: TextStyle(fontSize: 14.5, color: p.ink),
                  ),
                ),
                Divider(height: 1, color: p.border),
                SwitchListTile(
                  value: appState.beginnerMode,
                  onChanged: appState.setBeginnerMode,
                  title: Text(
                    'Beginner Namaz tips',
                    style: TextStyle(fontSize: 14.5, color: p.ink),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          // Home Screen Widget
          _SectionLabel(label: s.homeWidget),
          _CardBox(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.widgets_outlined, color: p.primary, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          s.homeWidget,
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                            color: p.ink,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    s.widgetDescription,
                    style: TextStyle(
                      fontSize: 13,
                      color: p.inkMuted,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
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
                    icon: const Icon(Icons.sync_rounded, size: 18),
                    label: Text(s.syncWidget),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: p.primary,
                      side: BorderSide(color: p.primary.withValues(alpha: 0.4)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 22),

          // About
          _SectionLabel(label: s.about),
          _CardBox(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sakinah · v1.4.0',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: p.ink,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    s.offlineNote,
                    style: TextStyle(
                      fontSize: 13,
                      color: p.inkMuted,
                      height: 1.5,
                    ),
                  ),
                ],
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
          color: p.inkMuted,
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
            border: Border.all(
              color: selected ? p.primary : p.border,
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                size: 19,
                color: selected ? p.primary : p.inkMuted,
              ),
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
