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
import 'pro_screen.dart';
import 'salah_guide_screen.dart';

class HomeScreen extends StatelessWidget {
  final AppState appState;
  final void Function([String? query]) onOpenSearch;
  final VoidCallback onOpenDrawer;
  final VoidCallback? onOpenTasbeeh;
  final VoidCallback? onOpenSaved;

  const HomeScreen({
    super.key,
    required this.appState,
    required this.onOpenSearch,
    required this.onOpenDrawer,
    this.onOpenTasbeeh,
    this.onOpenSaved,
  });

  DuaCategory? _catById(String id) {
    for (final c in kDuaCategories) {
      if (c.id == id) return c;
    }
    return null;
  }

  static const _quickOccasions = [
    ('Eating', Icons.restaurant_outlined),
    ('Sleeping', Icons.bedtime_outlined),
    ('Travel', Icons.flight_takeoff_outlined),
    ('Protection', Icons.shield_outlined),
    ('Forgiveness', Icons.favorite_border_rounded),
    ('Knowledge', Icons.menu_book_outlined),
  ];

  int _countFor(String categoryId) {
    return kAllDuas.where((d) => d.categoryId == categoryId).length;
  }

  DuaItem _dailyDhikr() {
    final audioDuas = kAllDuas.where((d) => d.hasHumanRecitation).toList();
    if (audioDuas.isEmpty) return appState.duaOfTheDay;
    final day = DateTime.now().difference(DateTime(DateTime.now().year, 1, 1)).inDays;
    return audioDuas[(day + 3) % audioDuas.length];
  }

  @override
  Widget build(BuildContext context) {
    final reciterService = appState.reciterService;

    return ListenableBuilder(
      listenable: Listenable.merge(
        [appState, reciterService, appState.entitlementManager],
      ),
      builder: (context, _) {
        final p = context.palette;
        final lang = appState.language;
        final s = AppStrings(lang);
        final isMorning = DateTime.now().hour < 16;
        final dailyDua = appState.duaOfTheDay;
        final dailyDhikr = _dailyDhikr();
        final featured = kDuaCategories.where((c) => c.isFeatured).toList();
        final salahDone = appState.completedCountFor(kSalahSteps);
        final wuduDone = appState.completedCountFor(kWuduSteps);

        return SafeArea(
          bottom: false,
          child: CustomScrollView(
            slivers: [
              // Header: Greeting on start, hamburger menu button on end
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 18, 16, 14),
                sliver: SliverToBoxAdapter(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${s.greetingSubtitle} · ${isMorning ? 'Sabah al-Khayr' : 'Masa al-Khayr'}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: p.gold,
                                letterSpacing: 0.35,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              isMorning ? s.greetingMorning : s.greetingEvening,
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Material(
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
                    ],
                  ),
                ),
              ),

              // Search bar trigger + occasion quick-search chips
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                sliver: SliverToBoxAdapter(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => onOpenSearch(),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 13),
                      decoration: BoxDecoration(
                        color: p.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: p.border),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.search_rounded,
                              size: 20, color: p.inkMuted),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              s.searchHint,
                              style: TextStyle(
                                fontSize: 13.5,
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
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 36,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    scrollDirection: Axis.horizontal,
                    itemCount: _quickOccasions.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final (label, icon) = _quickOccasions[index];
                      return InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () => onOpenSearch(label),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 11, vertical: 6),
                          decoration: BoxDecoration(
                            color: p.surfaceMuted,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(icon, size: 14, color: p.primary),
                              const SizedBox(width: 5),
                              Text(
                                label,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: p.ink,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 16)),

              // Prayer Times Card (compact supporting feature)
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                sliver: SliverToBoxAdapter(
                  child: HomePrayerCard(
                    language: lang,
                    asrHanafi: appState.asrHanafi,
                    use24HourClock: appState.use24HourClock,
                  ),
                ),
              ),

              // Quick Actions — compact 3-column grid immediately below Prayer Times
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text(
                          'Quick Actions',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      GridView(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                          mainAxisExtent: 94,
                        ),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          _QuickActionTile(
                            icon: Icons.wb_twilight_rounded,
                            label: 'Morning\nAdhkar',
                            onTap: () {
                              final cat = _catById('morning');
                              if (cat == null) return;
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => CategoryDuasScreen(
                                    appState: appState,
                                    category: cat,
                                  ),
                                ),
                              );
                            },
                          ),
                          _QuickActionTile(
                            icon: Icons.nights_stay_outlined,
                            label: 'Evening\nAdhkar',
                            onTap: () {
                              final cat = _catById('evening');
                              if (cat == null) return;
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => CategoryDuasScreen(
                                    appState: appState,
                                    category: cat,
                                  ),
                                ),
                              );
                            },
                          ),
                          _QuickActionTile(
                            icon: Icons.bedtime_outlined,
                            label: 'Night &\nSleep',
                            onTap: () {
                              final cat = _catById('sleep');
                              if (cat == null) return;
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => CategoryDuasScreen(
                                    appState: appState,
                                    category: cat,
                                  ),
                                ),
                              );
                            },
                          ),
                          _QuickActionTile(
                            icon: Icons.radio_button_checked_rounded,
                            label: 'Tasbih',
                            onTap: () => onOpenTasbeeh?.call(),
                          ),
                          _QuickActionTile(
                            icon: Icons.menu_book_outlined,
                            label: 'Quranic\nDuas',
                            onTap: () {
                              final cat = _catById('quranic');
                              if (cat == null) return;
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => CategoryDuasScreen(
                                    appState: appState,
                                    category: cat,
                                  ),
                                ),
                              );
                            },
                          ),
                          _QuickActionTile(
                            icon: Icons.bookmark_outline_rounded,
                            label: 'Saved\nDuas',
                            onTap: () => onOpenSaved?.call(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Dua of the Day hero card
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

              // Daily Dhikr card with Arabic, translation & audio
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                sliver: SliverToBoxAdapter(
                  child: _DailyDhikrCard(
                    appState: appState,
                    dua: dailyDhikr,
                    lang: lang,
                    onOpen: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => DuaDetailScreen(
                            appState: appState,
                            dua: dailyDhikr,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Continue Learning card (Wudu & Salah progress)
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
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

              // Featured quick access
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 10),
                sliver: SliverToBoxAdapter(
                  child: Text(
                    s.quickAccess,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 40,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    scrollDirection: Axis.horizontal,
                    itemCount: featured.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 7),
                    itemBuilder: (context, index) {
                      final cat = featured[index];
                      return InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => CategoryDuasScreen(
                                appState: appState,
                                category: cat,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 11),
                          decoration: BoxDecoration(
                            color: p.primarySoft,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: p.primary.withValues(alpha: 0.14),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(cat.icon, size: 15.5, color: p.primary),
                              const SizedBox(width: 5),
                              Text(
                                cat.name.of(lang),
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: p.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              // All sections grid
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                sliver: SliverToBoxAdapter(
                  child: Row(
                    children: [
                      Text(
                        s.allSections,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const Spacer(),
                      Text(
                        '${kDuaCategories.length}',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: p.inkMuted,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    mainAxisExtent: 108,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final cat = kDuaCategories[index];
                      final count = _countFor(cat.id);
                      return _CategoryTile(
                        category: cat,
                        lang: lang,
                        countLabel: s.duaCount(count),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => CategoryDuasScreen(
                                appState: appState,
                                category: cat,
                              ),
                            ),
                          );
                        },
                      );
                    },
                    childCount: kDuaCategories.length,
                  ),
                ),
              ),
              // Tasteful, non-intrusive Sakinah Pro / 3-ad unlock card at bottom
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 108),
                sliver: SliverToBoxAdapter(
                  child: appState.isPro
                      ? const SizedBox.shrink()
                      : Material(
                          color: p.surface,
                          borderRadius: BorderRadius.circular(18),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(18),
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => ProScreen(appState: appState),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: p.primarySoft,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      Icons.play_circle_outline_rounded,
                                      color: p.gold,
                                      size: 22,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          appState.entitlementManager
                                                  .isRewardedActive
                                              ? '24h Ad-Free Access Active'
                                              : 'Support Sakinah · Go Ad-Free',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w700,
                                            color: p.ink,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          appState.entitlementManager
                                                  .isRewardedActive
                                              ? 'View remaining time or upgrade to Pro'
                                              : 'Watch 3 videos for 24h ad-free (${appState.entitlementManager.rewardedAdsCompleted}/3)',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: p.inkMuted,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Icon(
                                    Icons.chevron_right_rounded,
                                    color: p.inkMuted,
                                  ),
                                ],
                              ),
                            ),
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

class _DailyDhikrCard extends StatelessWidget {
  final AppState appState;
  final DuaItem dua;
  final AppLanguage lang;
  final VoidCallback onOpen;

  const _DailyDhikrCard({
    required this.appState,
    required this.dua,
    required this.lang,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final reciterService = appState.reciterService;
    final isCurrent = reciterService.isCurrentTrack(
      dua.quranSurah!,
      dua.quranAyah!,
      appState.reciter,
    );
    final playing = isCurrent && reciterService.isPlaying;
    final loading = isCurrent && reciterService.isLoading;

    final label = switch (lang) {
      AppLanguage.ur => 'آج کا ذکر',
      AppLanguage.hi => 'आज का ज़िक्र',
      AppLanguage.ar => 'ذكر اليوم',
      _ => 'DAILY DHIKR',
    };

    final bookmarked = appState.isBookmarked(dua.id);
    final s = AppStrings(lang);

    return Material(
      color: p.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: playing ? p.primary : p.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.3,
                      color: p.gold,
                    ),
                  ),
                  const Spacer(),
                  Material(
                    color: playing ? p.primary : p.primarySoft,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => reciterService.togglePlay(
                        surah: dua.quranSurah!,
                        ayah: dua.quranAyah!,
                        reciter: appState.reciter,
                        title: dua.title.of(lang),
                      ),
                      child: SizedBox(
                        width: 38,
                        height: 38,
                        child: loading
                            ? Padding(
                                padding: const EdgeInsets.all(10),
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: p.primary,
                                ),
                              )
                            : Icon(
                                playing
                                    ? Icons.pause_rounded
                                    : Icons.play_arrow_rounded,
                                size: 20,
                                color: playing
                                    ? Theme.of(context).colorScheme.onPrimary
                                    : p.primary,
                              ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Directionality(
                textDirection: TextDirection.rtl,
                child: SizedBox(
                  width: double.infinity,
                  child: Text(
                    dua.arabic,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: arabicTextStyle(
                      fontSize: 21,
                      color: p.ink,
                      height: 1.85,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                dua.translation.of(lang),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  color: p.inkMuted,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${dua.reference} · ${appState.reciter.shortName}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        color: p.gold,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    tooltip: s.saved,
                    onPressed: () => appState.toggleBookmark(dua.id),
                    icon: Icon(
                      bookmarked
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      size: 19,
                      color: bookmarked ? p.gold : p.inkMuted,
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
                        SnackBar(content: Text(s.copied)),
                      );
                    },
                    icon: Icon(
                      Icons.copy_rounded,
                      size: 18,
                      color: p.inkMuted,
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
                      color: p.inkMuted,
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

class _CategoryTile extends StatelessWidget {
  final DuaCategory category;
  final AppLanguage lang;
  final String countLabel;
  final VoidCallback onTap;

  const _CategoryTile({
    required this.category,
    required this.lang,
    required this.countLabel,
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
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: p.primarySoft,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(category.icon, size: 19, color: p.primary),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.name.of(lang),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: p.ink,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    countLabel,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: p.inkMuted,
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

class _QuickActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Material(
      color: p.surface,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: p.primarySoft,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: p.primary),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11.2,
                  height: 1.18,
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
