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
    final bottomInset = MediaQuery.paddingOf(context).bottom;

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
      backgroundColor: p.canvas,
      body: MediaQuery.removePadding(
        context: context,
        removeBottom: true,
        child: IndexedStack(
          index: _index,
          children: screens,
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Persistent mini audio bar when a recitation is active
          ListenableBuilder(
            listenable: reciterService,
            builder: (context, _) {
              if (!reciterService.hasActiveTrack) {
                return const SizedBox.shrink();
              }
              final playing = reciterService.isPlaying;
              return Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: p.primarySoft,
                  border: Border(
                    top: BorderSide(
                      color: p.primary.withValues(alpha: 0.14),
                      width: 1,
                    ),
                  ),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    Icon(Icons.graphic_eq_rounded, size: 18, color: p.primary),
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
              );
            },
          ),

          // Seamless edge-to-edge bottom navigation bar matching app theme
          // and extending smoothly behind the Android gesture/system nav bar.
          ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(
                  8,
                  6,
                  8,
                  bottomInset > 0 ? bottomInset : 8,
                ),
                decoration: BoxDecoration(
                  color: (isDark
                          ? SakinahColors.darkSurface
                          : SakinahColors.lightSurface)
                      .withValues(alpha: isDark ? 0.94 : 0.96),
                  border: Border(
                    top: BorderSide(color: p.border, width: 0.8),
                  ),
                ),
                child: Row(
                  children: List.generate(navItems.length, (i) {
                    final item = navItems[i];
                    final selected = i == _index;
                    return Expanded(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => setState(() => _index = i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          padding: const EdgeInsets.symmetric(vertical: 7),
                          decoration: BoxDecoration(
                            color: selected
                                ? p.primarySoft
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                selected ? item.active : item.icon,
                                size: 21,
                                color: selected ? p.primary : p.inkMuted,
                              ),
                              const SizedBox(height: 3),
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
        ],
      ),
    );
  }
}
