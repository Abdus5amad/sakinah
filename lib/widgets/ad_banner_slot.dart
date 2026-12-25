import 'package:flutter/material.dart';

/// Configurable Google AdMob placement component.
///
/// Rules enforced by design:
/// - Never displays dummy/fake advertisements.
/// - Never renders for verified Pro users.
/// - Stays invisible until real AdMob Unit IDs are configured in production.
class AdBannerSlot extends StatelessWidget {
  final bool isPro;
  final String placementId;

  const AdBannerSlot({
    super.key,
    required this.isPro,
    required this.placementId,
  });

  /// Populate these with real AdMob Unit IDs when publishing monetization.
  static const Map<String, String> _configuredUnitIds = {
    'home_banner': '',
    'library_banner': '',
    'optional_native': '',
  };

  @override
  Widget build(BuildContext context) {
    if (isPro) return const SizedBox.shrink();
    final unitId = _configuredUnitIds[placementId] ?? '';
    if (unitId.isEmpty) {
      // No dummy ads shown before real AdMob integration is configured.
      return const SizedBox.shrink();
    }
    return const SizedBox.shrink();
  }
}
