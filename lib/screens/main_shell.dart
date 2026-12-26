import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import '../l10n/strings.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';
import '../widgets/sakinah_drawer.dart';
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
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _index = 0;
  final ValueNotifier<String?> _librarySearchTrigger =
      ValueNotifier<String?>(null);
  final ValueNotifier<bool> _librarySavedTrigger = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _librarySearchTrigger.dispose();
    _librarySavedTrigger.dispose();
    super.dispose();
  }

  void _openLibrarySearch([String? initialQuery]) {
    _librarySavedTrigger.value = false;
    if (initialQuery != null && initialQuery.isNotEmpty) {
      _librarySearchTrigger.value = initialQuery;
    }
    setState(() => _index = 1);
  }

  void _openSavedDuas() {
    _librarySavedTrigger.value = true;
    setState(() => _index = 1);
  }

  void _openTasbeeh() {
    setState(() => _index = 3);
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
        onOpenDrawer: () => _scaffoldKey.currentState?.openEndDrawer(),
        onOpenTasbeeh: _openTasbeeh,
        onOpenSaved: _openSavedDuas,
      ),
      LibraryScreen(
        appState: widget.appState,
        searchTrigger: _librarySearchTrigger,
        savedTrigger: _librarySavedTrigger,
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
      key: _scaffoldKey,
      backgroundColor: p.canvas,
      extendBody: true,
      drawerScrimColor: Colors.black.withValues(alpha: isDark ? 0.45 : 0.28),
      endDrawer: SakinahDrawer(appState: widget.appState),
      endDrawerEnableOpenDragGesture: true,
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
          16,
          0,
          16,
          bottomInset > 0 ? bottomInset + 8 : 14,
        ),
        child: RepaintBoundary(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: p.glassFill,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: p.glassBorder, width: 0.9),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.30 : 0.08),
                    blurRadius: 22,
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
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(22),
                              onTap: () => setState(() => _index = i),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 165),
                                curve: Curves.easeOut,
                                constraints: const BoxConstraints(minHeight: 50),
                                padding: const EdgeInsets.symmetric(vertical: 7),
                                decoration: BoxDecoration(
                                  color: selected
                                      ? p.primarySoft
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(22),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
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
                                        fontSize: 11,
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
      ),
    );
  }
}
