import 'package:flutter/material.dart';
import '../data/salah_data.dart';
import '../models/salah.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';
import 'salah_guide_screen.dart';

class PrayersRakahScreen extends StatelessWidget {
  final AppState appState;

  const PrayersRakahScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Scaffold(
      appBar: AppBar(
        title: const Text('5 Daily Prayers & Rak\'ahs'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        itemCount: kDailyPrayers.length,
        separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (context, index) {
          final prayer = kDailyPrayers[index];
          return Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: p.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: p.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            prayer.name,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            prayer.timeWindow,
                            style: TextStyle(fontSize: 12.5, color: p.inkMuted),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      prayer.arabicName,
                      style: arabicTextStyle(
                        fontSize: 24,
                        color: p.gold,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ...prayer.units.map((unit) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 7),
                    child: Row(
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: unit.ruling == RulingLevel.fard
                                ? p.primary
                                : p.primarySoft,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${unit.count}',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: unit.ruling == RulingLevel.fard
                                  ? Theme.of(context).colorScheme.onPrimary
                                  : p.primary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                unit.label,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: p.ink,
                                ),
                              ),
                              Text(
                                unit.note,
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
                  );
                }),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: p.surfaceMuted,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        prayer.sequenceNote,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: p.ink,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        prayer.madhhabNote,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: p.gold,
                          height: 1.4,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => SalahGuideScreen(
                            appState: appState,
                            guideTitle: 'Learn ${prayer.name}',
                            steps: kSalahSteps,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.play_lesson_outlined, size: 17),
                    label: Text('Practice ${prayer.name} steps'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
