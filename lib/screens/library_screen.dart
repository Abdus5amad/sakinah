import 'package:flutter/material.dart';
import '../data/categories_data.dart';
import '../data/duas_data.dart';
import '../l10n/strings.dart';
import '../models/dua.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';
import 'category_duas_screen.dart';
import 'dua_detail_screen.dart';

class LibraryScreen extends StatefulWidget {
  final AppState appState;
  final ValueNotifier<String?>? searchTrigger;
  final ValueNotifier<bool>? savedTrigger;
  final VoidCallback? onOpenDrawer;

  const LibraryScreen({
    super.key,
    required this.appState,
    this.searchTrigger,
    this.savedTrigger,
    this.onOpenDrawer,
  });

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  bool _savedOnly = false;
  String? _selectedCategoryId;

  @override
  void initState() {
    super.initState();
    widget.searchTrigger?.addListener(_onSearchTrigger);
    widget.savedTrigger?.addListener(_onSavedTrigger);
  }

  void _onSearchTrigger() {
    final incoming = widget.searchTrigger?.value;
    if (incoming != null && incoming.isNotEmpty && mounted) {
      _searchController.text = incoming;
      setState(() {
        _query = incoming;
        _selectedCategoryId = null;
        _savedOnly = false;
      });
      widget.searchTrigger?.value = null;
    }
  }

  void _onSavedTrigger() {
    if (widget.savedTrigger?.value == true && mounted) {
      _searchController.clear();
      setState(() {
        _query = '';
        _selectedCategoryId = null;
        _savedOnly = true;
      });
      widget.savedTrigger?.value = false;
    }
  }

  @override
  void dispose() {
    widget.searchTrigger?.removeListener(_onSearchTrigger);
    widget.savedTrigger?.removeListener(_onSavedTrigger);
    _searchController.dispose();
    super.dispose();
  }

  List<DuaItem> _filteredDuas() {
    final q = _query.trim().toLowerCase();
    return kAllDuas.where((dua) {
      if (_savedOnly && !widget.appState.isBookmarked(dua.id)) {
        return false;
      }
      if (_selectedCategoryId != null &&
          dua.categoryId != _selectedCategoryId) {
        return false;
      }
      if (q.isEmpty) return true;
      return dua.title.en.toLowerCase().contains(q) ||
          dua.title.romanUrdu.toLowerCase().contains(q) ||
          dua.title.ur.contains(q) ||
          dua.title.hi.contains(q) ||
          dua.title.ar.contains(q) ||
          dua.translation.en.toLowerCase().contains(q) ||
          dua.translation.romanUrdu.toLowerCase().contains(q) ||
          dua.transliteration.toLowerCase().contains(q) ||
          dua.arabic.contains(q) ||
          dua.reference.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final reciterService = widget.appState.reciterService;

    return ListenableBuilder(
      listenable: Listenable.merge([widget.appState, reciterService]),
      builder: (context, _) {
        final p = context.palette;
        final lang = widget.appState.language;
        final s = AppStrings(lang);
        final duas = _filteredDuas();

        final showCategoryGrid =
            !_savedOnly && _query.trim().isEmpty && _selectedCategoryId == null;

        return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 16, 12),
            child: Row(
              children: [
                Text(
                  s.navLibrary,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const Spacer(),
                _FilterToggle(
                  savedOnly: _savedOnly,
                  allLabel: s.allDuas,
                  savedLabel: s.saved,
                  onChanged: (v) => setState(() => _savedOnly = v),
                ),
                if (widget.onOpenDrawer != null) ...[
                  const SizedBox(width: 8),
                  Semantics(
                    button: true,
                    label: 'Open menu',
                    child: Material(
                      color: p.surface,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: p.border),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: widget.onOpenDrawer,
                        child: const SizedBox(
                          width: 42,
                          height: 42,
                          child: Icon(Icons.menu_rounded, size: 21),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Search field
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
              style: TextStyle(fontSize: 14, color: p.ink),
              decoration: InputDecoration(
                hintText: s.searchHint,
                hintStyle: TextStyle(fontSize: 13.5, color: p.inkMuted),
                prefixIcon: Icon(Icons.search_rounded, color: p.inkMuted),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        icon: Icon(Icons.close_rounded, color: p.inkMuted),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      )
                    : null,
                filled: true,
                fillColor: p.surface,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: p.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: p.primary, width: 1.4),
                ),
              ),
            ),
          ),

          // Category chips
          SizedBox(
            height: 52,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 6),
              scrollDirection: Axis.horizontal,
              children: [
                _CategoryChip(
                  label: s.allDuas,
                  selected: _selectedCategoryId == null,
                  onTap: () => setState(() => _selectedCategoryId = null),
                ),
                ...kDuaCategories.map(
                  (cat) => Padding(
                    padding: const EdgeInsetsDirectional.only(start: 8),
                    child: _CategoryChip(
                      label: cat.name.of(lang),
                      selected: _selectedCategoryId == cat.id,
                      onTap: () => setState(() {
                        _selectedCategoryId =
                            _selectedCategoryId == cat.id ? null : cat.id;
                      }),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 6),

          Expanded(
            child: showCategoryGrid
                ? GridView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 6, 20, 104),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      mainAxisExtent: 120,
                    ),
                    itemCount: kDuaCategories.length,
                    itemBuilder: (context, index) {
                      final cat = kDuaCategories[index];
                      final count =
                          kAllDuas.where((d) => d.categoryId == cat.id).length;
                      return Material(
                        color: p.surface,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                          side: BorderSide(color: p.border),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => CategoryDuasScreen(
                                  appState: widget.appState,
                                  category: cat,
                                ),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: 38,
                                  height: 38,
                                  decoration: BoxDecoration(
                                    color: p.primarySoft,
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                  child: Icon(
                                    cat.icon,
                                    size: 20,
                                    color: p.primary,
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      cat.name.of(lang),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 13.8,
                                        height: 1.2,
                                        fontWeight: FontWeight.w600,
                                        color: p.ink,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      s.duaCount(count),
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: p.inkMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  )
                : duas.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _savedOnly
                                ? Icons.bookmark_border_rounded
                                : Icons.search_off_rounded,
                            size: 40,
                            color: p.inkMuted.withValues(alpha: 0.6),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _savedOnly ? s.noSaved : s.noResults,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: p.inkMuted,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 6, 20, 96),
                    itemCount: duas.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final dua = duas[index];
                      final bookmarked = widget.appState.isBookmarked(dua.id);
                      final hasAudio = dua.hasHumanRecitation;
                      final isCurrent = hasAudio &&
                          reciterService.isCurrentTrack(
                            dua.quranSurah!,
                            dua.quranAyah!,
                            widget.appState.reciter,
                          );
                      final playing = isCurrent && reciterService.isPlaying;
                      final loading = isCurrent && reciterService.isLoading;

                      return _DuaListCard(
                        dua: dua,
                        lang: lang,
                        bookmarked: bookmarked,
                        hasAudio: hasAudio,
                        playing: playing,
                        loading: loading,
                        onPlay: hasAudio
                            ? () => reciterService.togglePlay(
                                  surah: dua.quranSurah!,
                                  ayah: dua.quranAyah!,
                                  reciter: widget.appState.reciter,
                                  title: dua.title.of(lang),
                                )
                            : null,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => DuaDetailScreen(
                                appState: widget.appState,
                                dua: dua,
                              ),
                            ),
                          );
                        },
                        onBookmark: () =>
                            widget.appState.toggleBookmark(dua.id),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
      },
    );
  }
}

class _FilterToggle extends StatelessWidget {
  final bool savedOnly;
  final String allLabel;
  final String savedLabel;
  final ValueChanged<bool> onChanged;

  const _FilterToggle({
    required this.savedOnly,
    required this.allLabel,
    required this.savedLabel,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: p.surfaceMuted,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: p.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _pill(context, allLabel, !savedOnly, () => onChanged(false)),
          _pill(context, savedLabel, savedOnly, () => onChanged(true)),
        ],
      ),
    );
  }

  Widget _pill(
    BuildContext context,
    String text,
    bool active,
    VoidCallback onTap,
  ) {
    final p = context.palette;
    return InkWell(
      borderRadius: BorderRadius.circular(7),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: active ? p.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(7),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 12,
            fontWeight: active ? FontWeight.w600 : FontWeight.w500,
            color: active ? p.primary : p.inkMuted,
          ),
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? p.primary : p.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? p.primary : p.border,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            color: selected
                ? Theme.of(context).colorScheme.onPrimary
                : p.inkMuted,
          ),
        ),
      ),
    );
  }
}

class _DuaListCard extends StatelessWidget {
  final DuaItem dua;
  final AppLanguage lang;
  final bool bookmarked;
  final bool hasAudio;
  final bool playing;
  final bool loading;
  final VoidCallback? onPlay;
  final VoidCallback onTap;
  final VoidCallback onBookmark;

  const _DuaListCard({
    required this.dua,
    required this.lang,
    required this.bookmarked,
    required this.hasAudio,
    required this.playing,
    required this.loading,
    required this.onPlay,
    required this.onTap,
    required this.onBookmark,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 14, 6, 14),
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: playing ? p.primary : p.border),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dua.title.of(lang),
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: p.ink,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: SizedBox(
                      width: double.infinity,
                      child: Text(
                        dua.arabic,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: arabicTextStyle(
                          fontSize: 19,
                          color: p.primary,
                          height: 1.6,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dua.reference,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: p.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
            if (hasAudio)
              IconButton(
                onPressed: onPlay,
                tooltip: playing ? 'Pause' : 'Play',
                icon: loading
                    ? SizedBox(
                        width: 17,
                        height: 17,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: p.primary,
                        ),
                      )
                    : Icon(
                        playing
                            ? Icons.pause_circle_filled_rounded
                            : Icons.play_circle_outline_rounded,
                        color: p.primary,
                        size: 26,
                      ),
              ),
            IconButton(
              onPressed: onBookmark,
              icon: Icon(
                bookmarked
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                color: bookmarked ? p.gold : p.inkMuted,
                size: 21,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
