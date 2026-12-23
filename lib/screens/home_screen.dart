import 'package:flutter/material.dart';
import '../data/categories_data.dart';
import '../data/duas_data.dart';
import '../l10n/strings.dart';
import '../models/dua.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';
import '../widgets/geometric_motif.dart';
import 'category_duas_screen.dart';
import 'dua_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final AppState appState;
  final VoidCallback onOpenSearch;

  const HomeScreen({
    super.key,
    required this.appState,
    required this.onOpenSearch,
  });

  int _countFor(String categoryId) {
    return kAllDuas.where((d) => d.categoryId == categoryId).length;
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final p = context.palette;
        final lang = appState.language;
        final s = AppStrings(lang);
        final isMorning = DateTime.now().hour < 16;
        final dailyDua = appState.duaOfTheDay;
        final featured = kDuaCategories.where((c) => c.isFeatured).toList();

        return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
            sliver: SliverToBoxAdapter(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.greetingSubtitle,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: p.gold,
                            letterSpacing: 0.4,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          isMorning ? s.greetingMorning : s.greetingEvening,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => appState.toggleNightMode(context),
                    tooltip: Theme.of(context).brightness == Brightness.dark
                        ? s.themeLight
                        : s.themeDark,
                    style: IconButton.styleFrom(
                      backgroundColor: p.surface,
                      side: BorderSide(color: p.border),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      padding: const EdgeInsets.all(10),
                    ),
                    icon: Icon(
                      Theme.of(context).brightness == Brightness.dark
                          ? Icons.wb_sunny_outlined
                          : Icons.nights_stay_outlined,
                      size: 20,
                      color: p.gold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: p.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: p.border),
                    ),
                    child: GeometricMotif(
                      size: 28,
                      color: p.primary,
                      strokeWidth: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Search bar trigger
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 18),
            sliver: SliverToBoxAdapter(
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: onOpenSearch,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                  decoration: BoxDecoration(
                    color: p.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: p.border),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search_rounded, size: 20, color: p.inkMuted),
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

          // Dua of the Day hero card
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: _DailyDuaCard(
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

          // Featured quick access
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 26, 20, 10),
            sliver: SliverToBoxAdapter(
              child: Text(
                s.quickAccess,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 44,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: featured.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final cat = featured[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(22),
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
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: p.primarySoft,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: p.primary.withValues(alpha: 0.14),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(cat.icon, size: 17, color: p.primary),
                          const SizedBox(width: 7),
                          Text(
                            cat.name.of(lang),
                            style: TextStyle(
                              fontSize: 13,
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
            padding: const EdgeInsets.fromLTRB(20, 26, 20, 12),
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
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.32,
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
        ],
      ),
    );
      },
    );
  }
}

class _DailyDuaCard extends StatelessWidget {
  final DuaItem dua;
  final AppLanguage lang;
  final AppStrings strings;
  final VoidCallback onTap;

  const _DailyDuaCard({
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

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
          border: isDark ? Border.all(color: SakinahColors.darkBorder) : null,
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Positioned(
              right: -36,
              top: -36,
              child: GeometricMotif(
                size: 132,
                color: accent.withValues(alpha: 0.14),
                strokeWidth: 1.1,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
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
                  const SizedBox(height: 12),
                  Directionality(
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
                  const SizedBox(height: 10),
                  Text(
                    dua.translation.of(lang),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.45,
                      color: ink.withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          dua.reference,
                          style: TextStyle(
                            fontSize: 11.5,
                            color: accent.withValues(alpha: 0.92),
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        strings.readDua,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: ink,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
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

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: p.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: p.primarySoft,
                borderRadius: BorderRadius.circular(10),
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
    );
  }
}
