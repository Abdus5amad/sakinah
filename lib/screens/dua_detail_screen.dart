import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import '../l10n/strings.dart';
import '../models/dua.dart';
import '../services/reciter_service.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';

class DuaDetailScreen extends StatefulWidget {
  final AppState appState;
  final DuaItem dua;

  const DuaDetailScreen({
    super.key,
    required this.appState,
    required this.dua,
  });

  @override
  State<DuaDetailScreen> createState() => _DuaDetailScreenState();
}

class _DuaDetailScreenState extends State<DuaDetailScreen> {
  final ReciterService _reciter = ReciterService();
  int _readCount = 0;

  @override
  void dispose() {
    _reciter.dispose();
    super.dispose();
  }

  void _showReciterSheet() {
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
                const SizedBox(height: 12),
                ...QariReciter.values.map((r) {
                  final selected = widget.appState.reciter == r;
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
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
                      _reciter.stop();
                      widget.appState.setReciter(r);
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

  void _copyDua(AppLanguage lang, AppStrings s) {
    final text = '''
${widget.dua.title.of(lang)}

${widget.dua.arabic}

${widget.dua.transliteration}

${widget.dua.translation.of(lang)}

— ${widget.dua.reference}
'''
        .trim();
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(s.copied),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _shareDua(AppLanguage lang) {
    final text = '''
${widget.dua.title.of(lang)}

${widget.dua.arabic}

${widget.dua.transliteration}

${widget.dua.translation.of(lang)}

— ${widget.dua.reference}
Shared via Sakinah
'''
        .trim();
    Share.share(text);
  }

  void _incrementRepeat() {
    HapticFeedback.selectionClick();
    setState(() {
      if (_readCount < widget.dua.repeatCount) {
        _readCount += 1;
      } else {
        _readCount = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        final p = context.palette;
        final lang = widget.appState.language;
        final s = AppStrings(lang);
        final bookmarked = widget.appState.isBookmarked(widget.dua.id);
        final done =
            widget.dua.repeatCount > 1 && _readCount >= widget.dua.repeatCount;

        return Scaffold(
          appBar: AppBar(
            title: Text(
              widget.dua.title.of(lang),
              style: const TextStyle(fontSize: 19),
            ),
            actions: [
              IconButton(
                onPressed: () => _copyDua(lang, s),
                icon: const Icon(Icons.copy_rounded, size: 20),
                tooltip: 'Copy',
              ),
              IconButton(
                onPressed: () => _shareDua(lang),
                icon: const Icon(Icons.ios_share_rounded, size: 20),
                tooltip: 'Share',
              ),
              IconButton(
                onPressed: () => widget.appState.toggleBookmark(widget.dua.id),
                icon: Icon(
                  bookmarked
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: bookmarked ? p.gold : p.ink,
                ),
                tooltip: s.saved,
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 36),
            children: [
              // Arabic Reading Card
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
                decoration: BoxDecoration(
                  color: p.surface,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: p.border),
                ),
                child: Column(
                  children: [
                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: SelectableText(
                        widget.dua.arabic,
                        textAlign: TextAlign.center,
                        style: arabicTextStyle(
                          fontSize: widget.appState.arabicFontSize,
                          color: p.ink,
                          height: 2.05,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      height: 1,
                      width: 64,
                      color: p.gold.withValues(alpha: 0.45),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      widget.dua.reference,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: p.gold,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              // Real Human Qari Audio Player (for Quranic duas)
              if (widget.dua.hasHumanRecitation)
                ListenableBuilder(
                  listenable: _reciter,
                  builder: (context, _) {
                    final playing = _reciter.isPlaying;
                    final loading = _reciter.isLoading;
                    final reciter = widget.appState.reciter;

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
                                  onTap: () => _reciter.togglePlay(
                                    widget.dua,
                                    reciter,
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
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onPrimary,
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
                                    Text(
                                      reciter.displayName,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w600,
                                        color: p.ink,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'Surah ${widget.dua.quranSurah}:${widget.dua.quranAyah} · EveryAyah audio',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: p.inkMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (playing ||
                                  _reciter.playState == ReciterPlayState.paused)
                                IconButton(
                                  onPressed: _reciter.stop,
                                  icon: Icon(Icons.stop_rounded,
                                      color: p.inkMuted, size: 22),
                                ),
                              TextButton(
                                onPressed: _showReciterSheet,
                                style: TextButton.styleFrom(
                                  foregroundColor: p.gold,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                ),
                                child: const Text(
                                  'Change',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (playing ||
                              _reciter.playState == ReciterPlayState.paused) ...[
                            const SizedBox(height: 10),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: _reciter.progress,
                                minHeight: 4,
                                backgroundColor: p.surfaceMuted,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(p.primary),
                              ),
                            ),
                          ],
                          if (_reciter.errorMessage != null) ...[
                            const SizedBox(height: 8),
                            Text(
                              _reciter.errorMessage!,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFFB33A3A),
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  },
                )
              else
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: p.surfaceMuted,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.graphic_eq_rounded,
                          size: 16, color: p.inkMuted),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Human Qari audio is available for all Quranic duas.',
                          style: TextStyle(fontSize: 12, color: p.inkMuted),
                        ),
                      ),
                    ],
                  ),
                ),

              if (widget.appState.showTransliteration) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: p.surfaceMuted,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'TRANSLITERATION',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.3,
                          color: p.inkMuted,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SelectableText(
                        widget.dua.transliteration,
                        style: TextStyle(
                          fontSize: 14.5,
                          fontStyle: FontStyle.italic,
                          height: 1.6,
                          color: p.ink,
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              if (widget.appState.showTranslation) ...[
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: p.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: p.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lang.nativeName.toUpperCase(),
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.3,
                          color: p.inkMuted,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SelectableText(
                        widget.dua.translation.of(lang),
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.65,
                          color: p.ink,
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              if (widget.dua.repeatCount > 1) ...[
                const SizedBox(height: 24),
                Center(
                  child: Material(
                    color: done ? p.primary : p.primarySoft,
                    borderRadius: BorderRadius.circular(30),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(30),
                      onTap: _incrementRepeat,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: p.primary.withValues(alpha: 0.28),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              done
                                  ? Icons.check_circle_rounded
                                  : Icons.touch_app_rounded,
                              size: 19,
                              color: done
                                  ? Theme.of(context).colorScheme.onPrimary
                                  : p.primary,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              done
                                  ? '${s.completed} · ${widget.dua.repeatCount}/${widget.dua.repeatCount}'
                                  : '${s.tapToCount}  $_readCount / ${widget.dua.repeatCount}',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: done
                                    ? Theme.of(context).colorScheme.onPrimary
                                    : p.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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
