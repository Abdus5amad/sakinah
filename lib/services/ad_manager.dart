import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'entitlement_manager.dart';
import 'monetization_config.dart';

/// Centralized AdMob & Rewarded Video manager for Sakinah.
///
/// - Never initializes or loads ads for Pro users or active 24h rewarded users.
/// - Runs Google's UMP consent flow where required before requesting ads.
/// - Grants rewards ONLY inside the official `onUserEarnedReward` callback,
///   guarded against duplicate callbacks per ad show.
class AdManager extends ChangeNotifier {
  final EntitlementManager entitlementManager;

  AdManager({required this.entitlementManager});

  bool _sdkInitialized = false;
  bool _initializing = false;
  bool _isLoadingRewarded = false;
  bool _isShowingRewarded = false;
  RewardedAd? _rewardedAd;
  String? _errorMessage;

  bool get isLoadingRewarded => _isLoadingRewarded;
  bool get isShowingRewarded => _isShowingRewarded;
  bool get hasRewardedReady => _rewardedAd != null;
  String? get errorMessage => _errorMessage;

  Future<void> initializeIfNeeded() async {
    if (!Platform.isAndroid && !Platform.isIOS) return;
    if (entitlementManager.isAdFree) return;
    if (_sdkInitialized || _initializing) return;

    _initializing = true;
    try {
      await _requestConsent();
      await MobileAds.instance.initialize();
      _sdkInitialized = true;
    } catch (_) {
      _errorMessage = 'Unable to initialize ads right now.';
    } finally {
      _initializing = false;
      notifyListeners();
    }
  }

  Future<void> _requestConsent() async {
    final completer = Completer<void>();
    try {
      final params = ConsentRequestParameters();
      ConsentInformation.instance.requestConsentInfoUpdate(
        params,
        () async {
          try {
            await ConsentForm.loadAndShowConsentFormIfRequired((_) {});
          } catch (_) {}
          if (!completer.isCompleted) completer.complete();
        },
        (_) {
          if (!completer.isCompleted) completer.complete();
        },
      );
    } catch (_) {
      if (!completer.isCompleted) completer.complete();
    }
    return completer.future.timeout(
      const Duration(seconds: 6),
      onTimeout: () {},
    );
  }

  Future<void> loadRewardedAd() async {
    if (!Platform.isAndroid && !Platform.isIOS) {
      _errorMessage = 'Rewarded videos are available on Android devices.';
      notifyListeners();
      return;
    }
    if (entitlementManager.isAdFree) return;
    if (_isLoadingRewarded || _rewardedAd != null) return;

    _isLoadingRewarded = true;
    _errorMessage = null;
    notifyListeners();

    await initializeIfNeeded();

    try {
      await RewardedAd.load(
        adUnitId: MonetizationConfig.rewardedAdUnitId,
        request: const AdRequest(),
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (ad) {
            _rewardedAd = ad;
            _isLoadingRewarded = false;
            _errorMessage = null;
            notifyListeners();
          },
          onAdFailedToLoad: (error) {
            _rewardedAd = null;
            _isLoadingRewarded = false;
            _errorMessage =
                'Ad unavailable right now. Please check your connection and tap Retry.';
            notifyListeners();
          },
        ),
      );
    } catch (_) {
      _rewardedAd = null;
      _isLoadingRewarded = false;
      _errorMessage = 'Could not load video ad. Tap Retry.';
      notifyListeners();
    }
  }

  /// Shows a loaded rewarded ad, or loads and shows one cleanly.
  /// Returns `true` if this view unlocked the 24-hour ad-free period.
  Future<bool> showRewardedAd({
    void Function(bool unlocked24h)? onCompleted,
  }) async {
    if (entitlementManager.isPro || _isShowingRewarded) return false;

    if (_rewardedAd == null) {
      await loadRewardedAd();
      if (_rewardedAd == null) return false;
    }

    final ad = _rewardedAd!;
    _rewardedAd = null;
    _isShowingRewarded = true;
    _errorMessage = null;
    var rewardGrantedThisShow = false;
    var unlocked24h = false;
    notifyListeners();

    final completer = Completer<bool>();

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _isShowingRewarded = false;
        if (!rewardGrantedThisShow) {
          _errorMessage =
              'Video closed before completion. No progress was counted.';
        }
        notifyListeners();
        if (!entitlementManager.isAdFree) {
          Future.microtask(loadRewardedAd);
        }
        if (!completer.isCompleted) completer.complete(unlocked24h);
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _isShowingRewarded = false;
        _errorMessage = 'Could not play video ad. Please retry.';
        notifyListeners();
        if (!completer.isCompleted) completer.complete(false);
      },
    );

    try {
      await ad.show(
        onUserEarnedReward: (adWithoutView, reward) async {
          if (rewardGrantedThisShow) return;
          rewardGrantedThisShow = true;
          unlocked24h = await entitlementManager.grantOneRewardedAd();
          onCompleted?.call(unlocked24h);
          notifyListeners();
        },
      );
    } catch (_) {
      ad.dispose();
      _isShowingRewarded = false;
      _errorMessage = 'Could not display video ad. Please retry.';
      notifyListeners();
      if (!completer.isCompleted) completer.complete(false);
    }

    return completer.future;
  }

  @override
  void dispose() {
    _rewardedAd?.dispose();
    _rewardedAd = null;
    super.dispose();
  }
}
