import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import '../l10n/strings.dart';
import '../models/dua.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';
import '../widgets/dua_audio_player.dart';
import '../widgets/sakinah_dialogs.dart';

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
  int _readCount = 0;

  void _copyDua(AppLanguage lang, AppStrings s) {
    final text = formatDuaForShare(
      dua: widget.dua,
      lang: lang,
      includeTransliteration: widget.appState.showTransliteration,
      includeAttribution: false,
    );
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(s.copied),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _shareDua(AppLanguage lang) {
    final text = formatDuaForShare(
      dua: widget.dua,
      lang: lang,
      includeTransliteration: widget.appState.showTransliteration,
      includeAttribution: true,
    );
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

              // Reusable Global Human Qari Audio Player (with offline download!)
              DuaAudioPlayer(
                appState: widget.appState,
                quranSurah: widget.dua.quranSurah,
                quranAyah: widget.dua.quranAyah,
                title: widget.dua.title.of(lang),
                subtitle: widget.dua.hasHumanRecitation
                    ? 'Surah ${widget.dua.quranSurah}:${widget.dua.quranAyah} · EveryAyah audio'
                    : widget.dua.reference,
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
                if (lang != AppLanguage.ur &&
                    widget.dua.translation.ur.trim().isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: p.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: p.border, width: 0.7),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'URDU TRANSLATION · اردو ترجمہ',
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.1,
                            color: p.gold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Directionality(
                          textDirection: TextDirection.rtl,
                          child: SelectableText(
                            widget.dua.translation.ur,
                            textAlign: TextAlign.right,
                            style: arabicTextStyle(
                              fontSize: 19,
                              color: p.ink,
                              height: 1.95,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],

              const SizedBox(height: 14),
              _AboutDuaCard(dua: widget.dua),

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

class _AboutDuaCard extends StatelessWidget {
  final DuaItem dua;

  const _AboutDuaCard({required this.dua});

  (String about, String whenToRecite) _contextForCategory(String categoryId) {
    switch (categoryId) {
      case 'morning':
        return (
          'Part of the daily morning remembrance (Adhkar) for gratitude, protection, and beginning the day remembering Allah.',
          'Recited after Fajr prayer until sunrise.',
        );
      case 'evening':
        return (
          'Part of the daily evening remembrance (Adhkar) seeking tranquility and Allah\'s protection through the night.',
          'Recited after Asr prayer until Maghrib or shortly after.',
        );
      case 'sleep':
        return (
          'A prophetic supplication entrusting oneself to Allah before rest or upon waking.',
          'Recited before going to sleep or when waking up.',
        );
      case 'quranic':
        return (
          'A direct supplication revealed in the Noble Quran.',
          'May be recited anytime, in personal dua, or after obligatory prayers.',
        );
      case 'eating':
        return (
          'Remembrance tied to meals and drink, acknowledging Allah as the Provider.',
          'Recited at the start of, during, or after eating and drinking.',
        );
      case 'study':
        return (
          'A supplication asking Allah for beneficial knowledge, understanding, and ease.',
          'Recited before studying, writing, reading, or beginning an exam.',
        );
      case 'home':
        return (
          'Daily remembrance inviting blessing (barakah) and peace inside the home.',
          'Recited when entering or leaving your home.',
        );
      case 'masjid':
        return (
          'Etiquette and remembrance honoring the house of Allah.',
          'Recited when entering or leaving the masjid.',
        );
      case 'travel':
        return (
          'A supplication seeking safety, ease, and barakah during a journey.',
          'Recited when setting out on travel or returning home.',
        );
      case 'family':
        return (
          'A supplication for mercy, guidance, and well-being for parents, spouse, and children.',
          'May be recited anytime, especially after daily prayers.',
        );
      case 'forgiveness':
        return (
          'A supplication seeking Allah\'s forgiveness (Istighfar) and mercy.',
          'May be recited sincerely at any time of day or night.',
        );
      case 'protection':
        return (
          'A supplication seeking refuge in Allah from harm, anxiety, and difficulty.',
          'Recited during times of worry, morning/evening, or whenever seeking refuge.',
        );
      case 'weather':
        return (
          'Remembrance connected to changes in weather such as rain, wind, or thunder.',
          'Recited when observing rain, wind, or natural signs.',
        );
      case 'gratitude':
        return (
          'Words of praise and thankfulness acknowledging Allah\'s favors.',
          'Recited when experiencing blessings, relief, or good news.',
        );
      case 'funeral':
        return (
          'A supplication for mercy, healing, patience, or praying for the deceased.',
          'Recited when visiting the sick, hearing sad news, or during Janazah.',
        );
      default:
        return (
          'An authentic Islamic remembrance to keep the heart connected to Allah.',
          'May be recited whenever needed.',
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final (about, whenToRecite) = _contextForCategory(dua.categoryId);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: p.surfaceMuted,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: p.border, width: 0.7),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ABOUT THIS DUA',
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.3,
              color: p.gold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            about,
            style: TextStyle(fontSize: 13.5, height: 1.55, color: p.ink),
          ),
          const SizedBox(height: 12),
          Text(
            'WHEN TO RECITE',
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.3,
              color: p.inkMuted,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            dua.repeatCount > 1
                ? '$whenToRecite · Repeat ${dua.repeatCount}×.'
                : whenToRecite,
            style: TextStyle(fontSize: 13.5, height: 1.5, color: p.ink),
          ),
        ],
      ),
    );
  }
}
