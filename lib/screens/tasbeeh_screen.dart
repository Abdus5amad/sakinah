import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/tasbeeh_data.dart';
import '../l10n/strings.dart';
import '../models/dua.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';
import '../widgets/geometric_motif.dart';

class TasbeehScreen extends StatefulWidget {
  final AppState appState;

  const TasbeehScreen({super.key, required this.appState});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 110),
      lowerBound: 0.96,
      upperBound: 1.0,
      value: 1.0,
    );
    _scale = _pulse;
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  TasbeehPreset _currentPreset() {
    return kTasbeehPresets.firstWhere(
      (p) => p.id == widget.appState.tasbeehPresetId,
      orElse: () => kTasbeehPresets.first,
    );
  }

  void _onTapCount() {
    final completed = widget.appState.incrementTasbeeh();
    if (completed) {
      HapticFeedback.heavyImpact();
    } else {
      HapticFeedback.lightImpact();
    }
    _pulse.reverse().then((_) {
      if (mounted) _pulse.forward();
    });
  }

  void _confirmReset(AppStrings s) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(s.resetTitle),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(s.cancel),
          ),
          FilledButton(
            onPressed: () {
              widget.appState.resetTasbeeh();
              Navigator.of(ctx).pop();
            },
            child: Text(s.reset),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final lang = widget.appState.language;
    final s = AppStrings(lang);
    final preset = _currentPreset();
    final target = widget.appState.tasbeehTarget;
    final count = widget.appState.tasbeehCount;
    final progress = target > 0 ? count / target : 0.0;

    return SafeArea(
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 12, 8),
            child: Row(
              children: [
                Text(
                  s.navTasbeeh,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => _confirmReset(s),
                  icon: Icon(Icons.refresh_rounded, color: p.inkMuted),
                  tooltip: s.reset,
                ),
              ],
            ),
          ),

          // Preset selector strip
          SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: kTasbeehPresets.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final item = kTasbeehPresets[index];
                final active = item.id == preset.id;
                return InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => widget.appState
                      .selectTasbeehPreset(item.id, item.defaultTarget),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: active ? p.primary : p.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: active ? p.primary : p.border,
                      ),
                    ),
                    child: Text(
                      item.transliteration,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: active
                            ? Theme.of(context).colorScheme.onPrimary
                            : p.inkMuted,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 18),

          // Current dhikr display
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Text(
                    preset.arabic,
                    textAlign: TextAlign.center,
                    style: arabicTextStyle(
                      fontSize: 30,
                      color: p.ink,
                      height: 1.7,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  preset.meaning.of(lang),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.5,
                    color: p.inkMuted,
                  ),
                ),
              ],
            ),
          ),

          // Central tactile counter
          Expanded(
            child: Center(
              child: GestureDetector(
                onTap: _onTapCount,
                behavior: HitTestBehavior.opaque,
                child: ScaleTransition(
                  scale: _scale,
                  child: SizedBox(
                    width: 248,
                    height: 248,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        RepaintBoundary(
                          child: CustomPaint(
                            size: const Size.square(248),
                            painter: TasbeehRingPainter(
                              progress: target > 0 ? progress : 1.0,
                              trackColor: p.border,
                              activeColor: target > 0 ? p.primary : p.gold,
                              strokeWidth: 7,
                            ),
                          ),
                        ),
                        Container(
                          width: 206,
                          height: 206,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: p.surface,
                            border: Border.all(color: p.border),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '$count',
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(
                                      fontSize: 64,
                                      fontWeight: FontWeight.w600,
                                      color: p.ink,
                                      height: 1.05,
                                    ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                target > 0 ? 'of $target' : '∞',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w500,
                                  color: p.gold,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                s.tapAnywhere,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: p.inkMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Target chips & stats bar
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [33, 99, 100, 0].map((val) {
                final selected = target == val;
                final label = val == 0 ? '∞' : '$val';
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => widget.appState.setTasbeehTarget(val),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: selected ? p.primarySoft : p.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: selected ? p.primary : p.border,
                        ),
                      ),
                      child: Text(
                        label,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: selected ? p.primary : p.inkMuted,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                color: p.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: p.border),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _StatColumn(
                    label: s.cycles,
                    value: '${widget.appState.tasbeehCycles}',
                  ),
                  Container(width: 1, height: 28, color: p.border),
                  _StatColumn(
                    label: s.todayTotal,
                    value: '${widget.appState.tasbeehTodayTotal}',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  final String label;
  final String value;

  const _StatColumn({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: p.primary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 11.5,
            color: p.inkMuted,
          ),
        ),
      ],
    );
  }
}
