import 'package:flutter/material.dart';
import '../models/dua.dart';
import '../services/reciter_service.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';

/// Reusable authentic human Qari audio player with Play, Pause, Resume, Stop,
/// Replay, seekable progress bar, duration labels, reciter switcher, and real
/// offline download support.
class DuaAudioPlayer extends StatelessWidget {
  final AppState appState;
  final int? quranSurah;
  final int? quranAyah;
  final String title;
  final String subtitle;

  const DuaAudioPlayer({
    super.key,
    required this.appState,
    required this.quranSurah,
    required this.quranAyah,
    required this.title,
    required this.subtitle,
  });

  String _formatDuration(Duration d) {
    final mins = d.inMinutes.remainder(60).toString();
    final secs = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  void _showReciterPicker(BuildContext context) {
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
                  'Choose Qari Reciter',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  'Authentic human recordings from EveryAyah.com',
                  style: TextStyle(fontSize: 12.5, color: p.inkMuted),
                ),
                const SizedBox(height: 10),
                ...QariReciter.values.map((r) {
                  final selected = appState.reciter == r;
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 6),
                    leading: Icon(
                      Icons.graphic_eq_rounded,
                      color: selected ? p.primary : p.inkMuted,
                    ),
                    title: Text(
                      r.displayName,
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
                      appState.reciterService.stop();
                      appState.setReciter(r);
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
    final p = context.palette;

    if (quranSurah == null || quranAyah == null) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          color: p.surfaceMuted,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(Icons.graphic_eq_rounded, size: 17, color: p.inkMuted),
            const SizedBox(width: 9),
            Expanded(
              child: Text(
                'Authentic human Qari audio is available for Quranic verses. No synthetic AI voice is used.',
                style: TextStyle(fontSize: 12, color: p.inkMuted, height: 1.4),
              ),
            ),
          ],
        ),
      );
    }

    final surah = quranSurah!;
    final ayah = quranAyah!;
    final reciterService = appState.reciterService;

    return ListenableBuilder(
      listenable: Listenable.merge([appState, reciterService]),
      builder: (context, _) {
        final reciter = appState.reciter;
        final isCurrent = reciterService.isCurrentTrack(surah, ayah, reciter);
        final playing = isCurrent && reciterService.isPlaying;
        final paused = isCurrent && reciterService.isPaused;
        final loading = isCurrent && reciterService.isLoading;
        final downloaded = reciterService.isDownloaded(surah, ayah, reciter);
        final downloading = reciterService.isDownloading(surah, ayah, reciter);

        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: p.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: playing ? p.primary : p.border,
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Material(
                    color: p.primary,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => reciterService.togglePlay(
                        surah: surah,
                        ayah: ayah,
                        reciter: reciter,
                        title: title,
                      ),
                      child: SizedBox(
                        width: 44,
                        height: 44,
                        child: loading
                            ? const Padding(
                                padding: EdgeInsets.all(12),
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.2,
                                  color: Colors.white,
                                ),
                              )
                            : Icon(
                                playing
                                    ? Icons.pause_rounded
                                    : Icons.play_arrow_rounded,
                                color: Theme.of(context).colorScheme.onPrimary,
                                size: 26,
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                reciter.displayName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: p.ink,
                                ),
                              ),
                            ),
                            if (downloaded) ...[
                              const SizedBox(width: 6),
                              Icon(
                                Icons.offline_pin_rounded,
                                size: 14,
                                color: p.primary,
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: TextStyle(fontSize: 11.5, color: p.inkMuted),
                        ),
                      ],
                    ),
                  ),
                  // Download / Offline button
                  IconButton(
                    tooltip: downloaded ? 'Saved offline' : 'Download offline',
                    onPressed: downloading
                        ? null
                        : () {
                            if (downloaded) {
                              reciterService.deleteDownloaded(
                                surah: surah,
                                ayah: ayah,
                                reciter: reciter,
                              );
                            } else {
                              reciterService.downloadAudio(
                                surah: surah,
                                ayah: ayah,
                                reciter: reciter,
                              );
                            }
                          },
                    icon: downloading
                        ? SizedBox(
                            width: 17,
                            height: 17,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: p.gold,
                            ),
                          )
                        : Icon(
                            downloaded
                                ? Icons.download_done_rounded
                                : Icons.download_outlined,
                            color: downloaded ? p.primary : p.inkMuted,
                            size: 20,
                          ),
                  ),
                  // Change Reciter button
                  TextButton(
                    onPressed: () => _showReciterPicker(context),
                    style: TextButton.styleFrom(
                      foregroundColor: p.gold,
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'Qari',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              if (playing || paused) ...[
                const SizedBox(height: 8),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 3,
                    thumbShape:
                        const RoundSliderThumbShape(enabledThumbRadius: 6),
                    overlayShape:
                        const RoundSliderOverlayShape(overlayRadius: 12),
                  ),
                  child: Slider(
                    value: reciterService.progress,
                    onChanged: (val) {
                      final totalMs = reciterService.duration.inMilliseconds;
                      if (totalMs > 0) {
                        reciterService.seekTo(
                          Duration(milliseconds: (totalMs * val).round()),
                        );
                      }
                    },
                  ),
                ),
                Row(
                  children: [
                    Text(
                      _formatDuration(reciterService.position),
                      style: TextStyle(fontSize: 11, color: p.inkMuted),
                    ),
                    const Spacer(),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      tooltip: 'Replay',
                      onPressed: reciterService.replay,
                      icon: Icon(Icons.replay_rounded,
                          size: 18, color: p.inkMuted),
                    ),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      tooltip: 'Stop',
                      onPressed: reciterService.stop,
                      icon: Icon(Icons.stop_rounded,
                          size: 18, color: p.inkMuted),
                    ),
                    const Spacer(),
                    Text(
                      _formatDuration(reciterService.duration),
                      style: TextStyle(fontSize: 11, color: p.inkMuted),
                    ),
                  ],
                ),
              ],
              if (isCurrent && reciterService.errorMessage != null) ...[
                const SizedBox(height: 6),
                Text(
                  reciterService.errorMessage!,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: Color(0xFFB33A3A),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
