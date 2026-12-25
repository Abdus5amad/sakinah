import 'dart:ui';
import 'package:flutter/material.dart';
import '../l10n/strings.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';
import 'home_screen.dart';
import 'learn_screen.dart';
import 'library_screen.dart';
import 'settings_screen.dart';
import 'tasbeeh_screen.dart';

class MainShell extends StatefulWidget {
  final AppState appState;

  const MainShell({super.key, required this.appState});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _openLibrarySearch() {
    setState(() => _index = 1);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final s = AppStrings(widget.appState.language);
    final reciterService = widget.appState.reciterService;

    final screens = [
      HomeScreen(
        appState: widget.appState,
        onOpenSearch: _openLibrarySearch,
      ),
      LibraryScreen(appState: widget.appState),
      LearnScreen(appState: widget.appState),
      TasbeehScreen(appState: widget.appState),
      SettingsScreen(appState: widget.appState),
    ];

    final navItems = [
      (icon: Icons.home_outlined, active: Icons.home_rounded, label: s.navHome),
      (
        icon: Icons.menu_book_outlined,
        active: Icons.menu_book_rounded,
        label: s.navLibrary,
      ),
      (
        icon: Icons.mosque_outlined,
        active: Icons.mosque_rounded,
        label: s.navNamaz,
      ),
      (
        icon: Icons.radio_button_checked_outlined,
        active: Icons.radio_button_checked,
        label: s.navTasbeeh,
      ),
      (
        icon: Icons.tune_outlined,
        active: Icons.tune_rounded,
        label: s.navSettings,
      ),
    ];

    return Scaffold(
      extendBody: true,
      body: Padding(
        padding: const EdgeInsets.only(bottom: 78),
        child: IndexedStack(
          index: _index,
          children: screens,
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Persistent mini audio bar (restrained translucent glass treatment)
            ListenableBuilder(
              listenable: reciterService,
              builder: (context, _) {
                if (!reciterService.hasActiveTrack) {
                  return const SizedBox.shrink();
                }
                final playing = reciterService.isPlaying;
                return Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: (isDark
                                  ? SakinahColors.darkSurface
                                  : SakinahColors.lightSurface)
                              .withValues(alpha: 0.86),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: p.primary.withValues(alpha: 0.22),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.graphic_eq_rounded,
                                size: 18, color: p.primary),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    reciterService.activeTitle ?? 'Recitation',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: p.ink,
                                    ),
                                  ),
                                  Text(
                                    reciterService.activeReciterName ?? '',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: p.inkMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              onPressed: playing
                                  ? reciterService.pause
                                  : reciterService.resume,
                              icon: Icon(
                                playing
                                    ? Icons.pause_rounded
                                    : Icons.play_arrow_rounded,
                                color: p.primary,
                              ),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              onPressed: reciterService.stop,
                              icon: Icon(Icons.close_rounded,
                                  color: p.inkMuted, size: 19),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),

            // Liquid Glass-inspired floating bottom navigation bar
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(26),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                  child: Container(
                    height: 64,
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      color: (isDark
                              ? SakinahColors.darkSurface
                              : SakinahColors.lightSurface)
                          .withValues(alpha: isDark ? 0.80 : 0.84),
                      borderRadius: BorderRadius.circular(26),
                      border: Border.all(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.09)
                            : p.primary.withValues(alpha: 0.12),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black
                              .withValues(alpha: isDark ? 0.30 : 0.07),
                          blurRadius: 18,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Row(
                      children: List.generate(navItems.length, (i) {
                        final item = navItems[i];
                        final selected = i == _index;
                        return Expanded(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(20),
                            onTap: () => setState(() => _index = i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.symmetric(vertical: 7),
                              decoration: BoxDecoration(
                                color: selected
                                    ? p.primarySoft.withValues(
                                        alpha: isDark ? 0.85 : 0.92,
                                      )
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    selected ? item.active : item.icon,
                                    size: 21,
                                    color: selected ? p.primary : p.inkMuted,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    item.label,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: selected
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                      color: selected ? p.primary : p.inkMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
