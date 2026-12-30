import 'package:flutter/material.dart';
import '../data/salah_data.dart';
import '../data/special_prayers_data.dart';
import '../l10n/strings.dart';
import '../models/dua.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';
import 'prayers_rakah_screen.dart';
import 'salah_guide_screen.dart';

class LearnScreen extends StatelessWidget {
  final AppState appState;
  final VoidCallback? onOpenDrawer;
  final double bottomPadding;

  const LearnScreen({
    super.key,
    required this.appState,
    this.onOpenDrawer,
    this.bottomPadding = 114,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final p = context.palette;
        final s = AppStrings(appState.language);
        final salahDone = appState.completedCountFor(kSalahSteps);
        final wuduDone = appState.completedCountFor(kWuduSteps);
        final ghuslDone = appState.completedCountFor(kGhuslSteps);
        final jumuahDone = appState.completedCountFor(kJumuahSteps);
        final eidDone = appState.completedCountFor(kEidSteps);
        final janazahDone = appState.completedCountFor(kJanazahSteps);
        final totalDone = salahDone +
            wuduDone +
            ghuslDone +
            jumuahDone +
            eidDone +
            janazahDone;
        final totalAll = kSalahSteps.length +
            kWuduSteps.length +
            kGhuslSteps.length +
            kJumuahSteps.length +
            kEidSteps.length +
            kJanazahSteps.length;

        return SafeArea(
          bottom: false,
          child: ListView(
            padding: EdgeInsets.fromLTRB(20, 14, 20, bottomPadding),
            children: [
              // Clean header: Step by Step main heading + progress pill + menu
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      s.learnNamazTitle,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: p.primarySoft,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      '$totalDone/$totalAll',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: p.primary,
                      ),
                    ),
                  ),
                  if (onOpenDrawer != null) ...[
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
                          onTap: onOpenDrawer,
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
              const SizedBox(height: 18),

              // Prominent green feature card: Complete Salah Guide
              _HeroGuideCard(
                title: s.completeSalahGuide,
                subtitle: '${kSalahSteps.length} steps · Illustrated & guided',
                completed: salahDone,
                total: kSalahSteps.length,
                completedLabel: s.completedOf(salahDone, kSalahSteps.length),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => SalahGuideScreen(
                        appState: appState,
                        guideTitle: s.completeSalahGuide,
                        steps: kSalahSteps,
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 14),

              // 5 Daily Prayers & Rak'ahs
              _GuideTile(
                icon: Icons.schedule_rounded,
                title: s.dailyPrayersTitle,
                subtitle: 'Fajr · Dhuhr · Asr · Maghrib · Isha',
                badge: '5 prayers',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => PrayersRakahScreen(appState: appState),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),

              // Wudu Guide
              _GuideTile(
                icon: Icons.water_drop_outlined,
                title: s.learnWuduTitle,
                subtitle: s.completedOf(wuduDone, kWuduSteps.length),
                badge: '$wuduDone/${kWuduSteps.length}',
                progress: wuduDone / kWuduSteps.length,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => SalahGuideScreen(
                        appState: appState,
                        guideTitle: s.learnWuduTitle,
                        steps: kWuduSteps,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),

              // Ghusl Guide
              _GuideTile(
                icon: Icons.clean_hands_outlined,
                title: s.learnGhuslTitle,
                subtitle: s.completedOf(ghuslDone, kGhuslSteps.length),
                badge: '$ghuslDone/${kGhuslSteps.length}',
                progress: ghuslDone / kGhuslSteps.length,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => SalahGuideScreen(
                        appState: appState,
                        guideTitle: s.learnGhuslTitle,
                        steps: kGhuslSteps,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),

              // Friday (Jumu'ah) Guide
              _GuideTile(
                icon: Icons.mosque_outlined,
                title: switch (appState.language) {
                  AppLanguage.ur => 'جمعہ کی نماز اور خطبہ',
                  AppLanguage.hi => 'जुमा की नमाज़ और ख़ुत्बा',
                  _ => 'Friday (Jumu\'ah) Guide',
                },
                subtitle: s.completedOf(jumuahDone, kJumuahSteps.length),
                badge: '$jumuahDone/${kJumuahSteps.length}',
                progress: jumuahDone / kJumuahSteps.length,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => SalahGuideScreen(
                        appState: appState,
                        guideTitle: switch (appState.language) {
                          AppLanguage.ur => 'نمازِ جمعہ',
                          AppLanguage.hi => 'जुमा गाइड',
                          _ => 'Jumu\'ah Guide',
                        },
                        steps: kJumuahSteps,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),

              // Eid Salah Guide
              _GuideTile(
                icon: Icons.celebration_outlined,
                title: switch (appState.language) {
                  AppLanguage.ur => 'عید الفطر و عید الاضحیٰ نماز',
                  AppLanguage.hi => 'ईद-उल-फ़ित्र व ईद-उल-अज़हा नमाज़',
                  _ => 'Eid Salah Guide',
                },
                subtitle: s.completedOf(eidDone, kEidSteps.length),
                badge: '$eidDone/${kEidSteps.length}',
                progress: eidDone / kEidSteps.length,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => SalahGuideScreen(
                        appState: appState,
                        guideTitle: switch (appState.language) {
                          AppLanguage.ur => 'نمازِ عید',
                          AppLanguage.hi => 'ईद नमाज़',
                          _ => 'Eid Salah',
                        },
                        steps: kEidSteps,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),

              // Janazah Guide
              _GuideTile(
                icon: Icons.spa_outlined,
                title: switch (appState.language) {
                  AppLanguage.ur => 'نمازِ جنازہ کا مکمل طریقہ',
                  AppLanguage.hi => 'नमाज़-ए-जनाज़ा गाइड',
                  _ => 'Janazah (Funeral Prayer)',
                },
                subtitle: s.completedOf(janazahDone, kJanazahSteps.length),
                badge: '$janazahDone/${kJanazahSteps.length}',
                progress: janazahDone / kJanazahSteps.length,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => SalahGuideScreen(
                        appState: appState,
                        guideTitle: switch (appState.language) {
                          AppLanguage.ur => 'نمازِ جنازہ',
                          AppLanguage.hi => 'जनाज़ा नमाज़',
                          _ => 'Salat al-Janazah',
                        },
                        steps: kJanazahSteps,
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 18),

              // Beginner-friendly tips switch card
              Material(
                color: p.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: BorderSide(color: p.border),
                ),
                clipBehavior: Clip.antiAlias,
                child: SwitchListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  value: appState.beginnerMode,
                  onChanged: appState.setBeginnerMode,
                  secondary: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: p.primarySoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.lightbulb_outline_rounded,
                      color: p.gold,
                      size: 21,
                    ),
                  ),
                  title: Text(
                    s.beginnerTips,
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: p.ink,
                    ),
                  ),
                  subtitle: Text(
                    'Show simple explanations inside each step',
                    style: TextStyle(
                      fontSize: 12.2,
                      color: p.inkMuted,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HeroGuideCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final int completed;
  final int total;
  final String completedLabel;
  final VoidCallback onTap;

  const _HeroGuideCard({
    required this.title,
    required this.subtitle,
    required this.completed,
    required this.total,
    required this.completedLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? SakinahColors.darkSurface : SakinahColors.lightPrimary;
    final ink = isDark ? SakinahColors.darkInk : SakinahColors.lightSurface;
    final progress = total > 0 ? completed / total : 0.0;

    return Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: isDark
            ? const BorderSide(color: SakinahColors.darkBorder)
            : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    'STEP-BY-STEP · ANIMATED',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.3,
                      color: SakinahColors.darkGold,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 19,
                    color: ink.withValues(alpha: 0.85),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: ink,
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 13.5,
                  height: 1.45,
                  color: ink.withValues(alpha: 0.84),
                ),
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  backgroundColor: ink.withValues(alpha: 0.2),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    SakinahColors.darkGold,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                completedLabel,
                style: const TextStyle(
                  fontSize: 12,
                  color: SakinahColors.darkGold,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GuideTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String badge;
  final double? progress;
  final VoidCallback onTap;

  const _GuideTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.badge,
    this.progress,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Material(
      color: p.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: p.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: p.primarySoft,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(icon, color: p.primary, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: p.ink,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: p.inkMuted,
                        height: 1.35,
                      ),
                    ),
                    if (progress != null) ...[
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(3),
                        child: LinearProgressIndicator(
                          value: progress!.clamp(0.0, 1.0),
                          minHeight: 4,
                          backgroundColor: p.surfaceMuted,
                          valueColor: AlwaysStoppedAnimation<Color>(p.primary),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    badge,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: p.gold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: p.inkMuted,
                    size: 20,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
