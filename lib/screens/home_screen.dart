import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import '../data/categories_data.dart';
import '../data/duas_data.dart';
import '../data/salah_data.dart';
import '../l10n/strings.dart';
import '../models/dua.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';
import '../widgets/home_prayer_card.dart';
import '../widgets/sakinah_dialogs.dart';
import 'category_duas_screen.dart';
import 'dua_detail_screen.dart';
import 'salah_guide_screen.dart';

class HomeScreen extends StatelessWidget {
  final AppState appState;
  final void Function([String? query]) onOpenSearch;
  final VoidCallback onOpenDrawer;
  final VoidCallback onOpenSections;

  const HomeScreen({
    super.key,
    required this.appState,
    required this.onOpenSearch,
    required this.onOpenDrawer,
    required this.onOpenSections,
  });

  DuaCategory? _catById(String id) {
    for (final c in kDuaCategories) {
      if (c.id == id) return c;
    }
    return null;
  }

  void _openCategory(BuildContext context, String id) {
    final cat = _catById(id);
    if (cat == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CategoryDuasScreen(
          appState: appState,
          category: cat,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final p = context.palette;
        final lang = appState.language;
        final s = AppStrings(lang);
        final dailyDua = appState.duaOfTheDay;
        final salahDone = appState.completedCountFor(kSalahSteps);
        final wuduDone = appState.completedCountFor(kWuduSteps);

        final importantItems = [
          (id: 'morning', icon: Icons.wb_twilight_rounded, label: 'Morning'),
          (id: 'evening', icon: Icons.nights_stay_outlined, label: 'Evening'),
          (id: 'sleep', icon: Icons.bedtime_outlined, label: 'Night & Sleep'),
          (
            id: 'eating',
            icon: Icons.restaurant_outlined,
            label: 'Eating & Drinking',
          ),
          (id: 'protection', icon: Icons.shield_outlined, label: 'Protection'),
          (id: 'quranic', icon: Icons.menu_book_outlined, label: 'Quranic Duas'),
        ];

        return SafeArea(
          bottom: false,
          child: CustomScrollView(
            slivers: [
              // Minimal header: wordmark on start, hamburger menu button on end
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 14, 16, 12),
                sliver: SliverToBoxAdapter(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          'Sakinah',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Semantics(
                        button: true,
                        label: 'Open menu',
                        child: Material(
                          color: p.surface,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                            side: BorderSide(color: p.border),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: onOpenDrawer,
                            child: const SizedBox(
                              width: 48,
                              height: 48,
                              child: Icon(Icons.menu_rounded, size: 23),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Simple accessible Dua search bar
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                sliver: SliverToBoxAdapter(
                  child: Semantics(
                    button: true,
                    label: s.searchHint,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => onOpenSearch(),
                      child: Container(
                        constraints: const BoxConstraints(minHeight: 50),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 13,
                        ),
                        decoration: BoxDecoration(
                          color: p.surface,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: p.border),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.search_rounded,
                              size: 21,
                              color: p.inkMuted,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                s.searchHint,
                                style: TextStyle(
                                  fontSize: 14.5,
                                  color: p.inkMuted,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Prayer Times Card
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                sliver: SliverToBoxAdapter(
                  child: HomePrayerCard(
                    language: lang,
                    asrHanafi: appState.asrHanafi,
                    use24HourClock: appState.use24HourClock,
                  ),
                ),
              ),

              // Dua of the Day directly below Prayer Times
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverToBoxAdapter(
                  child: _DailyDuaCard(
                    appState: appState,
                    dua: dailyDua,
                    lang: lang,
                    strings: s,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => DuaDetailScreen(
                            appState: appState,
                            dua: dailyDua,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Important Duas — single concise 6-shortcut section
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 14),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(
                          s.importantDuas,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          mainAxisExtent: 104,
                        ),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: importantItems.length,
                        itemBuilder: (context, index) {
                          final item = importantItems[index];
                          final cat = _catById(item.id);
                          return _ImportantDuaTile(
                            icon: item.icon,
                            label: cat?.name.of(lang) ?? item.label,
                            onTap: () => _openCategory(context, item.id),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),

              // Browse All Sections navigation card
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 2, 20, 18),
                sliver: SliverToBoxAdapter(
                  child: Material(
                    color: p.surface,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                      side: BorderSide(color: p.border),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: onOpenSections,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 68),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: p.primarySoft,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  Icons.grid_view_rounded,
                                  color: p.primary,
                                  size: 21,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      s.browseAllSections,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: p.ink,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${kDuaCategories.length} categories · ${kAllDuas.length} duas',
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        color: p.inkMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_rounded,
                                color: p.primary,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Compact secondary learning progress summary
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 108),
                sliver: SliverToBoxAdapter(
                  child: _ContinueLearningCard(
                    lang: lang,
                    salahDone: salahDone,
                    salahTotal: kSalahSteps.length,
                    wuduDone: wuduDone,
                    wuduTotal: kWuduSteps.length,
                    onOpenSalah: () {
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
                    onOpenWudu: () {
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
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ContinueLearningCard extends StatelessWidget {
  final AppLanguage lang;
  final int salahDone;
  final int salahTotal;
  final int wuduDone;
  final int wuduTotal;
  final VoidCallback onOpenSalah;
  final VoidCallback onOpenWudu;

  const _ContinueLearningCard({
    required this.lang,
    required this.salahDone,
    required this.salahTotal,
    required this.wuduDone,
    required this.wuduTotal,
    required this.onOpenSalah,
    required this.onOpenWudu,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    final heading = switch (lang) {
      AppLanguage.ur => 'سیکھنا جاری رکھیں',
      AppLanguage.hi => 'सीखना जारी रखें',
      AppLanguage.ar => 'تابع التعلّم',
      _ => 'CONTINUE LEARNING',
    };
    final salahLabel = switch (lang) {
      AppLanguage.ur => 'نماز گائیڈ',
      AppLanguage.hi => 'नमाज़ गाइड',
      AppLanguage.ar => 'تعلم الصلاة',
      _ => 'Salah Guide',
    };
    final wuduLabel = switch (lang) {
      AppLanguage.ur => 'وضو کا طریقہ',
      AppLanguage.hi => 'वुज़ू का तरीक़ा',
      AppLanguage.ar => 'تعلم الوضوء',
      _ => 'Wudu Guide',
    };

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: p.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heading,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.3,
              color: p.gold,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _ProgressMiniTile(
                  icon: Icons.mosque_outlined,
                  label: salahLabel,
                  done: salahDone,
                  total: salahTotal,
                  onTap: onOpenSalah,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ProgressMiniTile(
                  icon: Icons.water_drop_outlined,
                  label: wuduLabel,
                  done: wuduDone,
                  total: wuduTotal,
                  onTap: onOpenWudu,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProgressMiniTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final int done;
  final int total;
  final VoidCallback onTap;

  const _ProgressMiniTile({
    required this.icon,
    required this.label,
    required this.done,
    required this.total,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final progress = total > 0 ? done / total : 0.0;

    return InkWell(
      borderRadius: BorderRadius.circular(13),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: p.surfaceMuted,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 17, color: p.primary),
                const Spacer(),
                Text(
                  '$done/$total',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: p.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: p.ink,
              ),
            ),
            const SizedBox(height: 7),
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 4,
                backgroundColor: p.border,
                valueColor: AlwaysStoppedAnimation<Color>(p.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DailyDuaCard extends StatelessWidget {
  final AppState appState;
  final DuaItem dua;
  final AppLanguage lang;
  final AppStrings strings;
  final VoidCallback onTap;

  const _DailyDuaCard({
    required this.appState,
    required this.dua,
    required this.lang,
    required this.strings,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? SakinahColors.darkSurface : SakinahColors.lightPrimary;
    final ink = isDark ? SakinahColors.darkInk : SakinahColors.lightSurface;
    final accent = SakinahColors.darkGold;
    final bookmarked = appState.isBookmarked(dua.id);

    return Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: isDark
            ? const BorderSide(color: SakinahColors.darkBorder)
            : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 12, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: Row(
                  children: [
                    Text(
                      strings.duaOfTheDay,
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.5,
                        color: accent,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 18,
                      color: ink.withValues(alpha: 0.78),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: SizedBox(
                    width: double.infinity,
                    child: Text(
                      dua.arabic,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: arabicTextStyle(
                        fontSize: 22,
                        color: ink,
                        height: 1.85,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: Text(
                  dua.translation.of(lang),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.45,
                    color: ink.withValues(alpha: 0.82),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      dua.reference,
                      style: TextStyle(
                        fontSize: 11.5,
                        color: accent.withValues(alpha: 0.94),
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    tooltip: strings.saved,
                    onPressed: () => appState.toggleBookmark(dua.id),
                    icon: Icon(
                      bookmarked
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      size: 19,
                      color: bookmarked ? accent : ink.withValues(alpha: 0.78),
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    tooltip: 'Copy',
                    onPressed: () {
                      Clipboard.setData(
                        ClipboardData(
                          text: formatDuaForShare(
                            dua: dua,
                            lang: lang,
                            includeTransliteration:
                                appState.showTransliteration,
                            includeAttribution: false,
                          ),
                        ),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(strings.copied)),
                      );
                    },
                    icon: Icon(
                      Icons.copy_rounded,
                      size: 18,
                      color: ink.withValues(alpha: 0.78),
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    tooltip: 'Share',
                    onPressed: () {
                      Share.share(
                        formatDuaForShare(
                          dua: dua,
                          lang: lang,
                          includeTransliteration: appState.showTransliteration,
                        ),
                      );
                    },
                    icon: Icon(
                      Icons.ios_share_rounded,
                      size: 18,
                      color: ink.withValues(alpha: 0.78),
                    ),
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

class _ImportantDuaTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ImportantDuaTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Material(
      color: p.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: p.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: p.primarySoft,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, size: 20, color: p.primary),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.2,
                  height: 1.2,
                  fontWeight: FontWeight.w600,
                  color: p.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
