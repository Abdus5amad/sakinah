import 'package:flutter/material.dart';
import '../data/duas_data.dart';
import '../l10n/strings.dart';
import '../models/dua.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';
import 'dua_detail_screen.dart';

class CategoryDuasScreen extends StatelessWidget {
  final AppState appState;
  final DuaCategory category;

  const CategoryDuasScreen({
    super.key,
    required this.appState,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final reciterService = appState.reciterService;

    return ListenableBuilder(
      listenable: Listenable.merge([appState, reciterService]),
      builder: (context, _) {
        final p = context.palette;
        final lang = appState.language;
        final s = AppStrings(lang);
        final duas =
            kAllDuas.where((d) => d.categoryId == category.id).toList();

        return Scaffold(
          appBar: AppBar(
            title: Text(category.name.of(lang)),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
            children: [
              Text(
                category.description.of(lang),
                style: TextStyle(
                  fontSize: 13.5,
                  color: p.inkMuted,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                s.duaCount(duas.length),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: p.gold,
                ),
              ),
              const SizedBox(height: 18),
              ...duas.asMap().entries.map((entry) {
                final idx = entry.key;
                final dua = entry.value;
                final saved = appState.isBookmarked(dua.id);
                final hasAudio = dua.hasHumanRecitation;
                final isCurrent = hasAudio &&
                    reciterService.isCurrentTrack(
                      dua.quranSurah!,
                      dua.quranAyah!,
                      appState.reciter,
                    );
                final playing = isCurrent && reciterService.isPlaying;
                final loading = isCurrent && reciterService.isLoading;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => DuaDetailScreen(
                            appState: appState,
                            dua: dua,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: p.surface,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: playing ? p.primary : p.border,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 26,
                                height: 26,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: p.primarySoft,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  '${idx + 1}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: p.primary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  dua.title.of(lang),
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w600,
                                    color: p.ink,
                                  ),
                                ),
                              ),
                              if (dua.repeatCount > 1)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: p.surfaceMuted,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    '${dua.repeatCount}×',
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                      color: p.gold,
                                    ),
                                  ),
                                ),
                              IconButton(
                                visualDensity: VisualDensity.compact,
                                onPressed: () =>
                                    appState.toggleBookmark(dua.id),
                                icon: Icon(
                                  saved
                                      ? Icons.bookmark_rounded
                                      : Icons.bookmark_border_rounded,
                                  size: 20,
                                  color: saved ? p.gold : p.inkMuted,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Directionality(
                            textDirection: TextDirection.rtl,
                            child: SizedBox(
                              width: double.infinity,
                              child: Text(
                                dua.arabic,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: arabicTextStyle(
                                  fontSize: 22,
                                  color: p.ink,
                                  height: 1.85,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            dua.translation.of(lang),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13.5,
                              color: p.inkMuted,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  dua.reference,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    color: p.gold,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              if (hasAudio)
                                Material(
                                  color: playing ? p.primary : p.primarySoft,
                                  borderRadius: BorderRadius.circular(18),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(18),
                                    onTap: () => reciterService.togglePlay(
                                      surah: dua.quranSurah!,
                                      ayah: dua.quranAyah!,
                                      reciter: appState.reciter,
                                      title: dua.title.of(lang),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 11,
                                        vertical: 5,
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (loading)
                                            SizedBox(
                                              width: 13,
                                              height: 13,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 1.8,
                                                color: p.primary,
                                              ),
                                            )
                                          else
                                            Icon(
                                              playing
                                                  ? Icons.pause_rounded
                                                  : Icons.play_arrow_rounded,
                                              size: 16,
                                              color: playing
                                                  ? Theme.of(context)
                                                      .colorScheme
                                                      .onPrimary
                                                  : p.primary,
                                            ),
                                          const SizedBox(width: 4),
                                          Text(
                                            playing ? 'Pause' : 'Play',
                                            style: TextStyle(
                                              fontSize: 11.5,
                                              fontWeight: FontWeight.w600,
                                              color: playing
                                                  ? Theme.of(context)
                                                      .colorScheme
                                                      .onPrimary
                                                  : p.primary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }
}
