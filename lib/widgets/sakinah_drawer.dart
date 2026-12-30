import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import '../l10n/strings.dart';
import '../models/dua.dart';
import '../models/salah.dart';
import '../screens/info_page_screen.dart';
import '../screens/pro_screen.dart';
import '../screens/settings_screen.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';
import 'sakina_logo.dart';
import 'sakinah_dialogs.dart';

class SakinahDrawer extends StatelessWidget {
  final AppState appState;

  const SakinahDrawer({super.key, required this.appState});

  void _closeThen(BuildContext context, VoidCallback action) {
    Navigator.of(context).pop();
    action();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final drawerWidth = (screenWidth * 0.82).clamp(280.0, 360.0);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final p = context.palette;
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final s = AppStrings(appState.language);

        final borderRadius = BorderRadiusDirectional.only(
          topStart: const Radius.circular(28),
          bottomStart: const Radius.circular(28),
        ).resolve(Directionality.of(context));

        return Drawer(
          width: drawerWidth,
          backgroundColor: Colors.transparent,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: borderRadius),
          child: ClipRRect(
            borderRadius: borderRadius,
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: p.drawerFill,
                  borderRadius: borderRadius,
                  border: Border(
                    left: isRtl
                        ? BorderSide.none
                        : BorderSide(color: p.glassBorder, width: 0.9),
                    right: isRtl
                        ? BorderSide(color: p.glassBorder, width: 0.9)
                        : BorderSide.none,
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    children: [
                      // Header
                      Padding(
                        padding: const EdgeInsets.fromLTRB(22, 18, 16, 14),
                        child: Row(
                          children: [
                            SakinaLogoMark(
                              size: 40,
                              primaryColor: isDark ? p.gold : p.primary,
                              accentColor: isDark ? p.ink : p.gold,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Sakinah',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(
                                          fontSize: 23,
                                          fontWeight: FontWeight.w600,
                                          height: 1.1,
                                        ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'BootScreen Labs',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: p.gold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () => Navigator.of(context).pop(),
                              tooltip: MaterialLocalizations.of(context)
                                  .closeButtonTooltip,
                              icon: Icon(
                                Icons.close_rounded,
                                color: p.inkMuted,
                                size: 22,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Appearance segmented control
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: p.surfaceMuted.withValues(alpha: 0.78),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: p.border, width: 0.8),
                          ),
                          child: Row(
                            children: [
                              _DrawerThemeSegment(
                                label: 'Light',
                                icon: Icons.wb_sunny_outlined,
                                selected: appState.themeMode == ThemeMode.light,
                                onTap: () =>
                                    appState.setThemeMode(ThemeMode.light),
                              ),
                              _DrawerThemeSegment(
                                label: 'Dark',
                                icon: Icons.nights_stay_outlined,
                                selected: appState.themeMode == ThemeMode.dark,
                                onTap: () =>
                                    appState.setThemeMode(ThemeMode.dark),
                              ),
                              _DrawerThemeSegment(
                                label: 'System',
                                icon: Icons.brightness_auto_outlined,
                                selected:
                                    appState.themeMode == ThemeMode.system,
                                onTap: () =>
                                    appState.setThemeMode(ThemeMode.system),
                              ),
                            ],
                          ),
                        ),
                      ),

                      Divider(height: 1, color: p.border),

                      // Scrollable menu list
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(12, 10, 12, 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _DrawerItem(
                                icon: Icons.language_rounded,
                                title: s.language,
                                subtitle: appState.language.nativeName,
                                onTap: () => _closeThen(
                                  context,
                                  () =>
                                      showLanguagePickerSheet(context, appState),
                                ),
                              ),
                              _DrawerItem(
                                icon: Icons.balance_rounded,
                                title: 'Madhhab / Fiqqh',
                                subtitle: appState.madhhab.displayName,
                                onTap: () => _closeThen(
                                  context,
                                  () =>
                                      showMadhhabPickerSheet(context, appState),
                                ),
                              ),
                              _DrawerItem(
                                icon: Icons.record_voice_over_outlined,
                                title: s.qariReciter,
                                subtitle: appState.reciter.shortName,
                                onTap: () => _closeThen(
                                  context,
                                  () =>
                                      showReciterPickerSheet(context, appState),
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 6),
                                child: Divider(
                                    height: 1,
                                    indent: 12,
                                    endIndent: 12,
                                    color: p.border),
                              ),
                              _DrawerItem(
                                icon: Icons.tune_rounded,
                                title: s.navSettings,
                                subtitle:
                                    'Font size, audio, reading & data',
                                onTap: () => _closeThen(
                                  context,
                                  () => Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          SettingsScreen(appState: appState),
                                    ),
                                  ),
                                ),
                              ),
                              _DrawerItem(
                                icon: Icons.notifications_outlined,
                                title: 'Daily Reminders',
                                subtitle: appState.dailyReminderEnabled
                                    ? 'Enabled (local preference)'
                                    : 'Off · Tap to toggle',
                                onTap: () => appState.setDailyReminderEnabled(
                                  !appState.dailyReminderEnabled,
                                ),
                              ),
                              _DrawerItem(
                                icon: Icons.workspace_premium_outlined,
                                title: 'Support Sakinah',
                                subtitle: appState.isPro
                                    ? 'Pro Active · Ad-free'
                                    : appState.entitlementManager.isRewardedActive
                                        ? '24h Ad-Free Active'
                                        : 'Optional Pro or 3-video unlock',
                                onTap: () => _closeThen(
                                  context,
                                  () => Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          ProScreen(appState: appState),
                                    ),
                                  ),
                                ),
                              ),
                              _DrawerItem(
                                icon: Icons.info_outline_rounded,
                                title: 'About Sakinah',
                                subtitle: 'Offline-first Islamic companion',
                                onTap: () => _closeThen(
                                  context,
                                  () => Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => buildAboutPage(),
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 6),
                                child: Divider(
                                    height: 1,
                                    indent: 12,
                                    endIndent: 12,
                                    color: p.border),
                              ),
                              _DrawerItem(
                                icon: Icons.system_update_rounded,
                                title: 'Check for Updates',
                                subtitle: 'Version ${AppState.appVersion}',
                                onTap: () => _closeThen(
                                  context,
                                  () => showCheckForUpdatesDialog(context),
                                ),
                              ),
                              _DrawerItem(
                                icon: Icons.share_outlined,
                                title: 'Share Sakinah',
                                subtitle: 'Recommend to family & friends',
                                onTap: () => _closeThen(
                                  context,
                                  shareSakinahApp,
                                ),
                              ),
                              _DrawerItem(
                                icon: Icons.send_outlined,
                                title: 'Telegram Support',
                                subtitle: '@Abdus70047',
                                onTap: () => _closeThen(
                                  context,
                                  () => openExternalUrl(
                                    context,
                                    AppState.telegramSupportUrl,
                                  ),
                                ),
                              ),
                              _DrawerItem(
                                icon: Icons.privacy_tip_outlined,
                                title: 'Privacy Policy & Terms',
                                subtitle: 'How Sakinah handles your data',
                                onTap: () => _closeThen(
                                  context,
                                  () => Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => buildPrivacyPolicyPage(),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DrawerThemeSegment extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _DrawerThemeSegment({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final pillColor = selected
        ? (isDark ? p.primarySoft : p.surface)
        : Colors.transparent;
    final activeInk = isDark ? p.gold : p.primary;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOut,
          constraints: const BoxConstraints(minHeight: 40),
          padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 4),
          decoration: BoxDecoration(
            color: pillColor,
            borderRadius: BorderRadius.circular(12),
            border: selected
                ? Border.all(
                    color: (isDark ? p.gold : p.primary).withValues(alpha: 0.3),
                    width: 0.8,
                  )
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 14.5,
                color: selected ? activeInk : p.inkMuted,
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected ? activeInk : p.inkMuted,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 54),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: p.primarySoft.withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Icon(icon, size: 19, color: p.primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: p.ink,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5,
                            color: p.inkMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 19,
                    color: p.inkMuted,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
