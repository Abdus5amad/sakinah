import 'package:flutter/material.dart';
import '../services/monetization_config.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';
import 'info_page_screen.dart';

class ProScreen extends StatefulWidget {
  final AppState appState;

  const ProScreen({super.key, required this.appState});

  @override
  State<ProScreen> createState() => _ProScreenState();
}

class _ProScreenState extends State<ProScreen> {
  String _selectedPlanId = MonetizationConfig.yearlyProductId;

  @override
  void initState() {
    super.initState();
    // Preload a rewarded ad only if user is currently on Free tier.
    if (!widget.appState.isAdFree) {
      Future.microtask(widget.appState.adManager.loadRewardedAd);
    }
  }

  String _formatRemaining(Duration d) {
    final hours = d.inHours;
    final mins = d.inMinutes.remainder(60);
    if (hours > 0) return '${hours}h ${mins}m remaining';
    return '${mins}m remaining';
  }

  @override
  Widget build(BuildContext context) {
    final billing = widget.appState.billingService;
    final entitlement = widget.appState.entitlementManager;
    final adManager = widget.appState.adManager;

    return ListenableBuilder(
      listenable: Listenable.merge(
        [widget.appState, billing, entitlement, adManager],
      ),
      builder: (context, _) {
        final p = context.palette;
        final isPro = widget.appState.isPro;
        final rewardedActive = entitlement.isRewardedActive && !isPro;
        final completed = entitlement.rewardedAdsCompleted;
        final nextVideo = (completed + 1).clamp(1, 3);

        final plans = [
          (
            id: MonetizationConfig.monthlyProductId,
            title: 'Monthly Pro',
            fallbackPrice: '₹29',
            period: '/month',
            badge: null as String?,
            subtitle: 'Auto-renewing monthly subscription',
          ),
          (
            id: MonetizationConfig.yearlyProductId,
            title: 'Yearly Pro',
            fallbackPrice: '₹199',
            period: '/year',
            badge: 'Most Popular',
            subtitle: 'Auto-renewing annual subscription',
          ),
          (
            id: MonetizationConfig.lifetimeProductId,
            title: 'Lifetime Pro',
            fallbackPrice: '₹299',
            period: 'one-time',
            badge: 'Best Value',
            subtitle: 'Pay once · Permanent access',
          ),
        ];

        final selectedProduct = billing.productForId(_selectedPlanId);

        return Scaffold(
          appBar: AppBar(
            title: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Sakinah Pro'),
                Text(
                  'A more peaceful, uninterrupted experience.',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          body: ListView(
            padding: EdgeInsets.fromLTRB(
              20,
              12,
              20,
              MediaQuery.paddingOf(context).bottom + 28,
            ),
            children: [
              // Premium Introduction Card
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: p.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isPro
                          ? 'PRO ACTIVE'
                          : rewardedActive
                              ? '24H ACCESS ACTIVE'
                              : 'SUPPORT SAKINAH · GO AD-FREE',
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.4,
                        color: SakinahColors.darkGold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isPro
                          ? 'Thank you for supporting Sakinah'
                          : rewardedActive
                              ? 'Your 24-hour access is now active.'
                              : 'Enjoy uninterrupted access to your daily Duas and Islamic reminders.',
                      style:
                          Theme.of(context).textTheme.headlineMedium?.copyWith(
                                color: Colors.white,
                                fontSize: 22,
                              ),
                    ),
                    if (rewardedActive) ...[
                      const SizedBox(height: 8),
                      Text(
                        _formatRemaining(entitlement.remainingRewardedTime),
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: SakinahColors.darkGold,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              // Rewarded Video Unlock Card (hidden for permanent Pro users)
              if (!isPro) ...[
                const SizedBox(height: 18),
                Container(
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
                            child: Text(
                              'Watch 3 Videos · Unlock 24h Ad-Free',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                                color: p.ink,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: p.primarySoft,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              rewardedActive ? '3/3' : '$completed/3',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: p.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: List.generate(3, (i) {
                          final done = rewardedActive || i < completed;
                          return Expanded(
                            child: Container(
                              margin: EdgeInsets.only(right: i == 2 ? 0 : 8),
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: done ? p.primarySoft : p.surfaceMuted,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: done ? p.primary : p.border,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Icon(
                                    done
                                        ? Icons.check_circle_rounded
                                        : Icons.play_circle_outline_rounded,
                                    size: 20,
                                    color: done ? p.primary : p.inkMuted,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Video ${i + 1}',
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                      color: done ? p.primary : p.inkMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                      if (adManager.errorMessage != null) ...[
                        const SizedBox(height: 10),
                        Text(
                          adManager.errorMessage!,
                          style: TextStyle(
                            fontSize: 12,
                            color: p.gold,
                            height: 1.4,
                          ),
                        ),
                      ],
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: (rewardedActive ||
                                  adManager.isLoadingRewarded ||
                                  adManager.isShowingRewarded)
                              ? null
                              : () async {
                                  final unlocked =
                                      await adManager.showRewardedAd();
                                  if (unlocked && context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Your 24-hour access is now active.',
                                        ),
                                      ),
                                    );
                                  }
                                },
                          icon: adManager.isLoadingRewarded
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : Icon(
                                  rewardedActive
                                      ? Icons.verified_rounded
                                      : Icons.play_arrow_rounded,
                                  size: 20,
                                ),
                          label: Text(
                            rewardedActive
                                ? '24h Access Active'
                                : adManager.errorMessage != null &&
                                        !adManager.hasRewardedReady
                                    ? 'Retry Video $nextVideo of 3'
                                    : 'Watch Video $nextVideo of 3',
                          ),
                        ),
                      ),
                      if (MonetizationConfig.usingTestAds) ...[
                        const SizedBox(height: 6),
                        Text(
                          'Using official Google AdMob test ads.',
                          style: TextStyle(fontSize: 10.5, color: p.inkMuted),
                        ),
                      ],
                    ],
                  ),
                ),

                // Choose a Pro Plan
                const SizedBox(height: 22),
                Text(
                  'Choose a Pro Plan',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 10),
                ...plans.map((plan) {
                  final selected = _selectedPlanId == plan.id;
                  final storeProduct = billing.productForId(plan.id);
                  final displayPrice =
                      storeProduct?.price ?? plan.fallbackPrice;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => setState(() => _selectedPlanId = plan.id),
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: selected ? p.primarySoft : p.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: selected ? p.primary : p.border,
                            width: selected ? 1.5 : 0.9,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              selected
                                  ? Icons.radio_button_checked_rounded
                                  : Icons.radio_button_off_rounded,
                              color: selected ? p.primary : p.inkMuted,
                              size: 21,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          plan.title,
                                          style: TextStyle(
                                            fontSize: 14.5,
                                            fontWeight: FontWeight.w700,
                                            color: p.ink,
                                          ),
                                        ),
                                      ),
                                      if (plan.badge != null) ...[
                                        const SizedBox(width: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 7,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: p.gold.withValues(alpha: 0.16),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: Text(
                                            plan.badge!,
                                            style: TextStyle(
                                              fontSize: 10,
                                              fontWeight: FontWeight.w700,
                                              color: p.gold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    plan.subtitle,
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: p.inkMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  displayPrice,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: p.primary,
                                  ),
                                ),
                                Text(
                                  storeProduct != null ? '' : plan.period,
                                  style: TextStyle(
                                    fontSize: 10.5,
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
                }),
                const SizedBox(height: 4),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: (selectedProduct == null ||
                            billing.purchaseInProgress ||
                            billing.loading)
                        ? null
                        : () => billing.buyProduct(selectedProduct),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      billing.purchaseInProgress
                          ? 'Processing...'
                          : selectedProduct != null
                              ? 'Continue with ${selectedProduct.price}'
                              : 'Available on Google Play',
                    ),
                  ),
                ),
                if (billing.statusMessage != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    billing.statusMessage!,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: p.inkMuted),
                  ),
                ],
              ],

              // What Sakinah Pro Includes
              const SizedBox(height: 22),
              Text(
                'What Sakinah Pro Includes',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              const _FeatureRow(
                icon: Icons.block_rounded,
                title: 'Completely Removes Advertisements',
                subtitle: 'Zero banners or rewarded video prompts.',
              ),
              const _FeatureRow(
                icon: Icons.menu_book_outlined,
                title: 'Uninterrupted Dua Reading & Audio',
                subtitle: 'Peaceful focus across all 106+ Duas and Adhkar.',
              ),
              const _FeatureRow(
                icon: Icons.cloud_done_outlined,
                title: 'Offline Access to Supported Content',
                subtitle: 'Keep your downloaded Qari recitations ready.',
              ),
              const _FeatureRow(
                icon: Icons.favorite_outline_rounded,
                title: 'Supports Ongoing Development',
                subtitle: 'Helps keep essential Islamic tools free forever.',
              ),

              // Bottom section: Restore + Disclosures + Policies
              const SizedBox(height: 14),
              OutlinedButton.icon(
                onPressed: billing.restorePurchases,
                icon: const Icon(Icons.restore_rounded, size: 18),
                label: const Text('Restore Purchases'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Subscriptions automatically renew unless cancelled at least 24 hours before the end of the current period in Google Play. Lifetime Pro is a one-time purchase.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11.2,
                  height: 1.45,
                  color: p.inkMuted,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => buildPrivacyPolicyPage(),
                      ),
                    ),
                    child: const Text('Privacy Policy'),
                  ),
                  Text('·', style: TextStyle(color: p.inkMuted)),
                  TextButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => buildTermsPage(),
                      ),
                    ),
                    child: const Text('Terms of Service'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _FeatureRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: p.border, width: 0.7),
        ),
        child: Row(
          children: [
            Icon(icon, color: p.gold, size: 21),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 13.8,
                      fontWeight: FontWeight.w600,
                      color: p.ink,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 12, color: p.inkMuted),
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
