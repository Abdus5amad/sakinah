import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../l10n/salah_translations.dart';
import '../l10n/strings.dart';
import '../models/salah.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';
import '../widgets/dua_audio_player.dart';
import '../widgets/salah_illustration.dart';

class SalahGuideScreen extends StatefulWidget {
  final AppState appState;
  final String guideTitle;
  final List<GuideStep> steps;
  final int initialIndex;

  const SalahGuideScreen({
    super.key,
    required this.appState,
    required this.guideTitle,
    required this.steps,
    this.initialIndex = 0,
  });

  @override
  State<SalahGuideScreen> createState() => _SalahGuideScreenState();
}

class _SalahGuideScreenState extends State<SalahGuideScreen> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex.clamp(0, widget.steps.length - 1);
  }

  void _goTo(int index) {
    HapticFeedback.selectionClick();
    setState(() {
      _currentIndex = index.clamp(0, widget.steps.length - 1);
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
        final step = widget.steps[_currentIndex];
        final copy = localizedGuideStep(step, lang);
        final isCompleted = widget.appState.isStepCompleted(step.id);
        final isBookmarked = widget.appState.isStepBookmarked(step.id);
        final progress = (_currentIndex + 1) / widget.steps.length;
        final madhhabNote = step.madhhabNotes?[widget.appState.madhhab];

        return Scaffold(
          appBar: AppBar(
            title: Text(
              widget.guideTitle,
              style: const TextStyle(fontSize: 20),
            ),
            actions: [
              IconButton(
                tooltip: 'Bookmark step',
                onPressed: () => widget.appState.toggleStepBookmark(step.id),
                icon: Icon(
                  isBookmarked
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: isBookmarked ? p.gold : p.ink,
                ),
              ),
              IconButton(
                tooltip: 'Mark completed',
                onPressed: () => widget.appState.toggleStepCompleted(step.id),
                icon: Icon(
                  isCompleted
                      ? Icons.check_circle_rounded
                      : Icons.check_circle_outline_rounded,
                  color: isCompleted ? p.primary : p.inkMuted,
                ),
              ),
            ],
          ),
          body: Column(
            children: [
              // Step progress bar
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          s.stepProgress(step.stepNumber, widget.steps.length),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: p.inkMuted,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: step.ruling == RulingLevel.fard
                                ? p.primary
                                : p.primarySoft,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            localizedRulingLabel(step.ruling, lang),
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: step.ruling == RulingLevel.fard
                                  ? Theme.of(context).colorScheme.onPrimary
                                  : p.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 4,
                        backgroundColor: p.surfaceMuted,
                        valueColor: AlwaysStoppedAnimation<Color>(p.gold),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 240),
                  child: ListView(
                    key: ValueKey(step.id),
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
                    children: [
                      Text(
                        copy.title,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 14),

                      // Animated 2D posture illustration
                      SalahIllustration(pose: step.pose, height: 195),

                      const SizedBox(height: 16),

                      // Simple explanation
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: p.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: p.border),
                        ),
                        child: Text(
                          copy.explanation,
                          style: TextStyle(
                            fontSize: 14.5,
                            height: 1.65,
                            color: p.ink,
                          ),
                        ),
                      ),

                      if (widget.appState.beginnerMode &&
                          copy.beginnerTip != null) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: p.primarySoft,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.lightbulb_outline_rounded,
                                  size: 18, color: p.primary),
                              const SizedBox(width: 9),
                              Expanded(
                                child: Text(
                                  copy.beginnerTip!,
                                  style: TextStyle(
                                    fontSize: 13,
                                    height: 1.5,
                                    color: p.primary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],

                      if (madhhabNote != null) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: p.surfaceMuted,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: p.border),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.balance_rounded,
                                  size: 17, color: p.gold),
                              const SizedBox(width: 9),
                              Expanded(
                                child: Text(
                                  '${widget.appState.madhhab.displayName} note: $madhhabNote',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    height: 1.45,
                                    color: p.ink,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],

                      if (step.arabic != null) ...[
                        const SizedBox(height: 16),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 22,
                          ),
                          decoration: BoxDecoration(
                            color: p.surface,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: p.border),
                          ),
                          child: Column(
                            children: [
                              Directionality(
                                textDirection: TextDirection.rtl,
                                child: SelectableText(
                                  step.arabic!,
                                  textAlign: TextAlign.center,
                                  style: arabicTextStyle(
                                    fontSize: widget.appState.arabicFontSize,
                                    color: p.ink,
                                    height: 2.0,
                                  ),
                                ),
                              ),
                              if (step.reference != null) ...[
                                const SizedBox(height: 10),
                                Text(
                                  step.reference!,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: p.gold,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],

                      if (step.hasQuranAudio) ...[
                        const SizedBox(height: 12),
                        DuaAudioPlayer(
                          appState: widget.appState,
                          quranSurah: step.quranSurah,
                          quranAyah: step.quranAyah,
                          title: step.title,
                          subtitle: step.reference ?? 'Quranic recitation',
                        ),
                      ],

                      if (step.transliteration != null) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: p.surfaceMuted,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            step.transliteration!,
                            style: TextStyle(
                              fontSize: 14,
                              fontStyle: FontStyle.italic,
                              height: 1.55,
                              color: p.ink,
                            ),
                          ),
                        ),
                      ],

                      if (copy.translation != null) ...[
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: p.surface,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: p.border),
                          ),
                          child: Text(
                            copy.translation!,
                            style: TextStyle(
                              fontSize: 14.5,
                              height: 1.65,
                              color: p.ink,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              // Previous / Next bottom bar
              Container(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                decoration: BoxDecoration(
                  color: p.surface,
                  border: Border(top: BorderSide(color: p.border)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _currentIndex > 0
                            ? () => _goTo(_currentIndex - 1)
                            : null,
                        icon: const Icon(Icons.arrow_back_rounded, size: 18),
                        label: Text(s.previous),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () {
                          if (!isCompleted) {
                            widget.appState.toggleStepCompleted(step.id);
                          }
                          if (_currentIndex < widget.steps.length - 1) {
                            _goTo(_currentIndex + 1);
                          } else {
                            Navigator.of(context).pop();
                          }
                        },
                        icon: Icon(
                          _currentIndex < widget.steps.length - 1
                              ? Icons.arrow_forward_rounded
                              : Icons.check_rounded,
                          size: 18,
                        ),
                        label: Text(
                          _currentIndex < widget.steps.length - 1
                              ? s.next
                              : s.finish,
                        ),
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
