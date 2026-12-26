import 'package:flutter/foundation.dart';

/// Centralized monetization configuration for Sakinah.
///
/// Production Ad Unit IDs can be injected safely at build time via `--dart-define`:
///   --dart-define=ADMOB_REWARDED_UNIT_ID=ca-app-pub-XXXX/YYYY
///   --dart-define=ADMOB_BANNER_UNIT_ID=ca-app-pub-XXXX/ZZZZ
///
/// During development (or when no production ID is provided), official Google
/// AdMob TEST ad unit IDs are used automatically so you never violate policy.
class MonetizationConfig {
  MonetizationConfig._();

  // Official Google AdMob Test IDs (Android)
  static const String testAppId = 'ca-app-pub-3940256099942544~3347511713';
  static const String testRewardedUnitId =
      'ca-app-pub-3940256099942544/5224354917';
  static const String testBannerUnitId =
      'ca-app-pub-3940256099942544/6300978111';

  // Production AdMob IDs (debug builds still automatically use Google test ads).
  static const String productionAppId =
      'ca-app-pub-6655643416472136~7305486663';
  static const String _prodRewardedUnitId = String.fromEnvironment(
    'ADMOB_REWARDED_UNIT_ID',
    defaultValue: 'ca-app-pub-6655643416472136/8270763173',
  );
  static const String _prodBannerUnitId =
      String.fromEnvironment('ADMOB_BANNER_UNIT_ID', defaultValue: '');

  static bool get usingTestAds =>
      kDebugMode || _prodRewardedUnitId.isEmpty;

  static String get rewardedAdUnitId =>
      (!kDebugMode && _prodRewardedUnitId.isNotEmpty)
          ? _prodRewardedUnitId
          : testRewardedUnitId;

  static String get bannerAdUnitId =>
      (!kDebugMode && _prodBannerUnitId.isNotEmpty)
          ? _prodBannerUnitId
          : testBannerUnitId;

  // Google Play Billing Product IDs
  static const String monthlyProductId = 'sakina_pro_monthly';
  static const String yearlyProductId = 'sakina_pro_yearly';
  static const String lifetimeProductId = 'sakina_pro_lifetime';

  static const Set<String> allProductIds = {
    monthlyProductId,
    yearlyProductId,
    lifetimeProductId,
  };

  static const Set<String> subscriptionProductIds = {
    monthlyProductId,
    yearlyProductId,
  };

  // Rewarded Video Unlock Rules
  static const int requiredRewardedAds = 3;
  static const Duration rewardedUnlockDuration = Duration(hours: 24);
}
