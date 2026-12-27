import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'entitlement_manager.dart';
import 'monetization_config.dart';

/// Centralized AdMob & Rewarded Video manager for Sakinah.
///
/// Key guarantees:
/// - Never initializes or loads ads for Pro users or active 24h rewarded users.
/// - Awaits the REAL `onAdLoaded` / `onAdFailedToLoad` callback via a shared
///   `Completer<bool>` so `showRewardedAd()` never fails before loading ends.
/// - Retries transient load failures once with backoff.
/// - Surfaces clear AdMob diagnostic messages (network vs no-fill vs invalid).
/// - Grants rewards ONLY inside the official `onUserEarnedReward` callback,
///   guarded against duplicate callbacks per ad show.
class AdManager extends ChangeNotifier {
  final EntitlementManager entitlementManager;

  AdManager({required this.entitlementManager});

  static const int _maxAutoRetries = 1;
  static const Duration _loadTimeout = Duration(seconds: 15);

  bool _sdkInitialized = false;
  Future<void>? _initFuture;
  Future<bool>? _inFlightLoad;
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
    if (_sdkInitialized) return;
    if (_initFuture != null) {
      await _initFuture;
      return;
    }

    _initFuture = _doInitialize();
    try {
      await _initFuture;
    } finally {
      _initFuture = null;
    }
  }

  Future<void> _doInitialize() async {
    try {
      await _requestConsent();
      await MobileAds.instance.initialize();
      _sdkInitialized = true;
    } catch (e) {
      _errorMessage = 'Could not initialize Google AdMob SDK. Tap Retry.';
    } finally {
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

  String _describeLoadError(LoadAdError error) {
    // Official AdMob Android error codes:
    // 0 = INTERNAL_ERROR, 1 = INVALID_REQUEST, 2 = NETWORK_ERROR, 3 = NO_FILL
    switch (error.code) {
      case 2:
        return 'No internet connection (code 2). Check your network and tap Retry.';
      case 3:
        return 'No ad available right now (AdMob No Fill, code 3). New or unpublished Play Store ad units may take time to fill — tap Retry shortly.';
      case 1:
        return 'Invalid ad request (code 1). Verify AdMob App ID and Ad Unit ID.';
      default:
        return 'Ad unavailable right now (code ${error.code}). Please tap Retry.';
    }
  }

  /// Loads a rewarded ad and genuinely awaits `onAdLoaded` or failure.
  /// If a load is already in flight, callers await that same load.
  Future<bool> loadRewardedAd({int attempt = 0}) async {
    if (!Platform.isAndroid && !Platform.isIOS) {
      _errorMessage = 'Rewarded videos are available on Android devices.';
      notifyListeners();
      return false;
    }
    if (entitlementManager.isAdFree) return false;
    if (_rewardedAd != null) return true;
    if (_inFlightLoad != null && attempt == 0) {
      return _inFlightLoad!;
    }

    final future = _performLoad(attempt: attempt);
    if (attempt == 0) {
      _inFlightLoad = future;
    }
    try {
      return await future;
    } finally {
      if (attempt == 0) {
        _inFlightLoad = null;
      }
    }
  }

  Future<bool> _performLoad({required int attempt}) async {
    _isLoadingRewarded = true;
    _errorMessage = null;
    notifyListeners();

    await initializeIfNeeded();
    if (!_sdkInitialized) {
      _isLoadingRewarded = false;
      notifyListeners();
      return false;
    }

    final completer = Completer<bool>();
    LoadAdError? lastError;

    try {
      await RewardedAd.load(
        adUnitId: MonetizationConfig.rewardedAdUnitId,
        request: const AdRequest(),
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (ad) {
            if (completer.isCompleted) {
              ad.dispose();
              return;
            }
            _rewardedAd = ad;
            _isLoadingRewarded = false;
            _errorMessage = null;
            notifyListeners();
            completer.complete(true);
          },
          onAdFailedToLoad: (error) {
            lastError = error;
            if (!completer.isCompleted) {
              completer.complete(false);
            }
          },
        ),
      );
    } catch (_) {
      if (!completer.isCompleted) completer.complete(false);
    }

    final loaded = await completer.future.timeout(
      _loadTimeout,
      onTimeout: () => false,
    );

    if (loaded) return true;

    // One automatic retry with brief backoff for transient errors (never on INVALID_REQUEST).
    final canRetry =
        attempt < _maxAutoRetries && (lastError == null || lastError!.code != 1);
    if (canRetry) {
      await Future<void>.delayed(const Duration(seconds: 2));
      return _performLoad(attempt: attempt + 1);
    }

    _rewardedAd = null;
    _isLoadingRewarded = false;
    _errorMessage = lastError != null
        ? _describeLoadError(lastError!)
        : 'Ad request timed out. Please check your connection and tap Retry.';
    notifyListeners();
    return false;
  }

  /// Shows a loaded rewarded ad, or genuinely awaits loading one first.
  /// Returns `true` if this view unlocked the 24-hour ad-free period.
  Future<bool> showRewardedAd({
    void Function(bool unlocked24h)? onCompleted,
  }) async {
    if (entitlementManager.isPro || _isShowingRewarded) return false;

    if (_rewardedAd == null) {
      final loaded = await loadRewardedAd();
      if (!loaded || _rewardedAd == null) return false;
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
        _errorMessage =
            'Could not play video ad (code ${error.code}). Please retry.';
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
