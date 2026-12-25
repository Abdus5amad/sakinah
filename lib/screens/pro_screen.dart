import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../theme/sakinah_theme.dart';

/// Sakina Pro screen backed strictly by real Google Play Billing.
/// Never unlocks Pro without a verified Google Play purchase or restore.
class ProScreen extends StatelessWidget {
  final AppState appState;

  const ProScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final billing = appState.billingService;

    return ListenableBuilder(
      listenable: billing,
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
                    const SizedBox(height: 8),
                    const Text(
                      'All essential Islamic learning features remain free for everyone. Pro removes future ads and supports ongoing development.',
                      style: TextStyle(
                        fontSize: 13.5,
                        height: 1.5,
                        color: Color(0xD9FFFFFF),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _BenefitRow(
                icon: Icons.block_rounded,
                title: 'Completely Ad-Free',
                subtitle: 'Zero banners or promotional interruptions.',
              ),
              _BenefitRow(
                icon: Icons.palette_outlined,
                title: 'Premium Themes & Polish',
                subtitle: 'Refined Parchment & Emerald Night styling.',
              ),
              _BenefitRow(
                icon: Icons.favorite_outline_rounded,
                title: 'Support Islamic Learning',
                subtitle: 'Helps maintain authentic content and audio.',
              ),
              const SizedBox(height: 20),

              if (billing.isLoading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: CircularProgressIndicator(),
                  ),
                )
              else if (billing.products.isNotEmpty)
                ...billing.products.map(
                  (product) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: FilledButton(
                      onPressed: () => billing.buy(product),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            vertical: 15, horizontal: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              product.title,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600, fontSize: 14.5),
                            ),
                          ),
                          Text(
                            product.price,
                            style: const TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else if (billing.statusMessage != null)
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: p.surfaceMuted,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: p.border),
                  ),
                  child: Text(
                    billing.statusMessage!,
                    style: TextStyle(
                      fontSize: 13,
                      color: p.inkMuted,
                      height: 1.5,
                    ),
                  ),
                ),

              const SizedBox(height: 14),
              OutlinedButton.icon(
                onPressed: billing.restorePurchases,
                icon: const Icon(Icons.restore_rounded, size: 18),
                label: const Text('Restore Purchases'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: p.primary,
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

class _BenefitRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _BenefitRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: p.primarySoft,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, color: p.primary, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: p.ink,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12.5, color: p.inkMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
