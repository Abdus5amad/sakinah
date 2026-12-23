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

  Future<void> _toggleArabicRecitation() async {
    if (_reciter.status == ReciterStatus.speakingArabic) {
      await _reciter.stop();
      return;
    }
    final ok = await _reciter.speakArabic(widget.dua.arabic);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Arabic voice not found on this phone. Install it in Settings → Text-to-speech.',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _toggleTranslationRecitation(AppLanguage lang) async {
    if (_reciter.status == ReciterStatus.speakingTranslation) {
      await _reciter.stop();
      return;
    }
    await _reciter.speakTranslation(
      widget.dua.translation.of(lang),
      lang,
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

              // Reciter Player Bar
              ListenableBuilder(
                listenable: _reciter,
                builder: (context, _) {
                  final speakingArabic =
                      _reciter.status == ReciterStatus.speakingArabic;
                  final speakingTranslation =
                      _reciter.status == ReciterStatus.speakingTranslation;

                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: p.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _reciter.isSpeaking ? p.primary : p.border,
                      ),
                    ),
                    child: Row(
                      children: [
                        // Play / Stop Arabic button
                        Expanded(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: _toggleArabicRecitation,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: speakingArabic
                                    ? p.primary
                                    : p.primarySoft,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    speakingArabic
                                        ? Icons.stop_rounded
                                        : Icons.volume_up_rounded,
                                    size: 18,
                                    color: speakingArabic
                                        ? Theme.of(context)
                                            .colorScheme
                                            .onPrimary
                                        : p.primary,
                                  ),
                                  const SizedBox(width: 7),
                                  Flexible(
                                    child: Text(
                                      speakingArabic
                                          ? 'Stop Reciter'
                                          : 'Recite Dua',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: speakingArabic
                                            ? Theme.of(context)
                                                .colorScheme
                                                .onPrimary
                                            : p.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        // Play / Stop Meaning button
                        InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => _toggleTranslationRecitation(lang),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: speakingTranslation
                                  ? p.gold
                                  : p.surfaceMuted,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              speakingTranslation
                                  ? Icons.stop_rounded
                                  : Icons.record_voice_over_outlined,
                              size: 18,
                              color: speakingTranslation
                                  ? Colors.white
                                  : p.inkMuted,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        // Speed toggle chip
                        InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: _reciter.cycleSpeed,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: p.surfaceMuted,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              _reciter.rateLabel,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: p.gold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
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
                  child: InkWell(
                    borderRadius: BorderRadius.circular(30),
                    onTap: _incrementRepeat,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: done ? p.primary : p.primarySoft,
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
              ],
            ],
          ),
        );
      },
    );
  }
}
