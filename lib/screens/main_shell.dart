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

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: IndexedStack(
              index: _index,
              children: screens,
            ),
          ),
          // Persistent mini audio player when navigating between screens
          ListenableBuilder(
            listenable: reciterService,
            builder: (context, _) {
              if (!reciterService.hasActiveTrack) {
                return const SizedBox.shrink();
              }
              final playing = reciterService.isPlaying;
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: p.primarySoft,
                  border: Border(top: BorderSide(color: p.border)),
                ),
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
                          color: p.inkMuted, size: 20),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: p.surface,
          border: Border(
            top: BorderSide(color: p.border, width: 1),
          ),
        ),
        child: NavigationBarTheme(
          data: NavigationBarThemeData(
            backgroundColor: p.surface,
            indicatorColor: p.primarySoft,
            height: 66,
            labelTextStyle: WidgetStateProperty.resolveWith((states) {
              final selected = states.contains(WidgetState.selected);
              return TextStyle(
                fontSize: 11,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                color: selected ? p.primary : p.inkMuted,
              );
            }),
            iconTheme: WidgetStateProperty.resolveWith((states) {
              final selected = states.contains(WidgetState.selected);
              return IconThemeData(
                size: 21,
                color: selected ? p.primary : p.inkMuted,
              );
            }),
          ),
          child: NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (i) => setState(() => _index = i),
            elevation: 0,
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.home_outlined),
                selectedIcon: const Icon(Icons.home_rounded),
                label: s.navHome,
              ),
              NavigationDestination(
                icon: const Icon(Icons.menu_book_outlined),
                selectedIcon: const Icon(Icons.menu_book_rounded),
                label: s.navLibrary,
              ),
              NavigationDestination(
                icon: const Icon(Icons.mosque_outlined),
                selectedIcon: const Icon(Icons.mosque_rounded),
                label: s.navNamaz,
              ),
              NavigationDestination(
                icon: const Icon(Icons.radio_button_checked_outlined),
                selectedIcon: const Icon(Icons.radio_button_checked),
                label: s.navTasbeeh,
              ),
              NavigationDestination(
                icon: const Icon(Icons.tune_outlined),
                selectedIcon: const Icon(Icons.tune_rounded),
                label: s.navSettings,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
