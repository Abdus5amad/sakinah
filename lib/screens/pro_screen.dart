import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';

class ProScreen extends StatelessWidget {
  final AppState appState;

  const ProScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final billing = appState.billingService;

    return ListenableBuilder(
      listenable: Listenable.merge([appState, billing]),
      builder: (context, _) {
        final p = context.palette;

        return Scaffold(
          appBar: AppBar(title: const Text('Sakina Pro')),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            children: [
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
                      billing.isPro ? 'ACTIVE' : 'AD-FREE EXPERIENCE',
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.5,
                        color: SakinahColors.darkGold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      billing.isPro ? 'Sakina Pro Enabled' : 'Upgrade to Sakina Pro',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: Colors.white,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'All essential Duas, Salah, Wudu, Ghusl & Tasbeeh stay free forever. Pro removes future ads and supports ongoing improvements.',
                      style: TextStyle(
                        fontSize: 13.5,
                        height: 1.5,
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const _FeatureRow(
                icon: Icons.block_rounded,
                title: 'Completely Ad-Free',
                subtitle: 'Zero banners or promotional interruptions.',
              ),
              const _FeatureRow(
                icon: Icons.palette_outlined,
                title: 'Premium Themes & Customization',
                subtitle: 'Refined Parchment & Emerald Night refinements.',
              ),
              const _FeatureRow(
                icon: Icons.verified_outlined,
                title: 'Verified Google Play Billing',
                subtitle: 'No fake unlocks — verified directly by Play Store.',
              ),
              const SizedBox(height: 20),

              if (billing.loading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: CircularProgressIndicator(),
                  ),
                )
              else if (billing.products.isNotEmpty)
                ...billing.products.map(
                  (prod) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: FilledButton(
                      onPressed: () => billing.buyProduct(prod),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              prod.title,
                              style: const TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Text(
                            prod.price,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: p.surfaceMuted,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: p.border),
                  ),
                  child: Text(
                    billing.statusMessage ??
                        'Subscription plans will appear here once configured in Google Play Console.',
                    style: TextStyle(fontSize: 13, color: p.inkMuted, height: 1.5),
                  ),
                ),

              const SizedBox(height: 12),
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
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: p.border),
        ),
        child: Row(
          children: [
            Icon(icon, color: p.gold, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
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
