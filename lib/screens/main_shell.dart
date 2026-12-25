import 'dart:ui' show ImageFilter;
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
  final ValueNotifier<String?> _librarySearchTrigger =
      ValueNotifier<String?>(null);

  @override
  void dispose() {
    _librarySearchTrigger.dispose();
    super.dispose();
  }

  void _openLibrarySearch([String? initialQuery]) {
    if (initialQuery != null && initialQuery.isNotEmpty) {
      _librarySearchTrigger.value = initialQuery;
    }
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
      LibraryScreen(
        appState: widget.appState,
        searchTrigger: _librarySearchTrigger,
      ),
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
      extendBody: true,
      body: MediaQuery.removePadding(
        context: context,
        removeBottom: true,
        child: IndexedStack(
          index: _index,
          children: screens,
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(
          14,
          0,
          14,
          bottomInset > 0 ? bottomInset + 6 : 12,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: p.glassFill,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: p.glassBorder, width: 0.9),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.28 : 0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Integrated audio mini-player inside the continuous liquid surface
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
                          color: p.primarySoft.withValues(alpha: 0.55),
                          border: Border(
                            bottom: BorderSide(
                              color: p.glassBorder,
                              width: 0.7,
                            ),
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 7,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.graphic_eq_rounded,
                              size: 18,
                              color: p.primary,
                            ),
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
                              icon: Icon(
                                Icons.close_rounded,
                                color: p.inkMuted,
                                size: 19,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 6,
                    ),
                    child: Row(
                      children: List.generate(navItems.length, (i) {
                        final item = navItems[i];
                        final selected = i == _index;
                        return Expanded(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(22),
                            onTap: () => setState(() => _index = i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 160),
                              padding: const EdgeInsets.symmetric(vertical: 7),
                              decoration: BoxDecoration(
                                color: selected
                                    ? p.primarySoft
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(22),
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
