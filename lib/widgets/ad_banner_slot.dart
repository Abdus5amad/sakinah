import 'package:flutter/material.dart';
import '../state/app_state.dart';

/// Configurable AdMob placement slot.
///
/// - Never displays ads to Pro users (`appState.isPro == true`).
/// - Never displays dummy/fake advertisements when AdMob unit IDs are unset.
/// - Kept completely away from Arabic Quranic text and Salah instructions.
class AdBannerSlot extends StatelessWidget {
  final AppState appState;
  final String placement;

  /// Replace with real AdMob unit IDs once Google Mobile Ads SDK is integrated.
  static const bool adsEnabled = false;
  static const String homeBannerUnitId = '';
  static const String libraryBannerUnitId = '';

  const AdBannerSlot({
    super.key,
    required this.appState,
    required this.placement,
  });

  @override
  Widget build(BuildContext context) {
    if (!adsEnabled || appState.isPro) {
      return const SizedBox.shrink();
    }
    final unitId = placement == 'home' ? homeBannerUnitId : libraryBannerUnitId;
    if (unitId.isEmpty) {
      return const SizedBox.shrink();
    }
    // Real AdWidget(ad: bannerAd) drops in here after adding google_mobile_ads.
    return const SizedBox.shrink();
  }
}
