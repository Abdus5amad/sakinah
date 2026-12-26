import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'monetization_config.dart';

enum AccessTier {
  free,
  rewarded24h,
  pro,
}

/// Centralized entitlement manager for Sakinah.
///
/// Priority order: Pro > Rewarded 24h Access > Free.
/// Persists rewarded ad progress, exact unlock expiration timestamp, and
/// verified Lifetime Pro state across app restarts.
class EntitlementManager extends ChangeNotifier {
  static const _kAdsCompleted = 'monetization_rewarded_ads_completed';
  static const _kUnlockExpiresMs = 'monetization_rewarded_unlock_expires_ms';
  static const _kLastSeenUtcMs = 'monetization_last_seen_utc_ms';
  static const _kLifetimePro = 'monetization_lifetime_pro_verified';

  SharedPreferences? _prefs;
  Timer? _expiryTimer;

  int _rewardedAdsCompleted = 0;
  int _unlockExpiresAtMs = 0;
  bool _hasLifetimePro = false;
  bool _hasActiveSubscription = false;
  String? _lastRewardMessage;

  int get rewardedAdsCompleted => _rewardedAdsCompleted;
  int get requiredAds => MonetizationConfig.requiredRewardedAds;
  String? get lastRewardMessage => _lastRewardMessage;
  bool get hasLifetimePro => _hasLifetimePro;
  bool get hasActiveSubscription => _hasActiveSubscription;

  bool get isPro => _hasLifetimePro || _hasActiveSubscription;

  bool get isRewardedActive {
    if (_unlockExpiresAtMs <= 0) return false;
    final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
    return nowMs < _unlockExpiresAtMs;
  }

  AccessTier get tier {
    if (isPro) return AccessTier.pro;
    if (isRewardedActive) return AccessTier.rewarded24h;
    return AccessTier.free;
  }

  bool get isAdFree => tier != AccessTier.free;

  Duration get remainingRewardedTime {
    if (!isRewardedActive) return Duration.zero;
    final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
    final diff = _unlockExpiresAtMs - nowMs;
    return diff > 0 ? Duration(milliseconds: diff) : Duration.zero;
  }

  Future<void> initialize() async {
    try {
      _prefs ??= await SharedPreferences.getInstance();
      final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
      final lastSeen = _prefs?.getInt(_kLastSeenUtcMs) ?? 0;

      _rewardedAdsCompleted = (_prefs?.getInt(_kAdsCompleted) ?? 0)
          .clamp(0, MonetizationConfig.requiredRewardedAds);
      _unlockExpiresAtMs = _prefs?.getInt(_kUnlockExpiresMs) ?? 0;
      _hasLifetimePro = _prefs?.getBool(_kLifetimePro) ?? false;

      // Basic clock-rollback guard: if the clock moved backwards by more than
      // 1 hour compared to the last observed UTC timestamp, expire temporary
      // rewarded access so trivial clock changes cannot extend it indefinitely.
      if (lastSeen > 0 && nowMs + 3600000 < lastSeen && _unlockExpiresAtMs > 0) {
        _unlockExpiresAtMs = 0;
        await _prefs?.setInt(_kUnlockExpiresMs, 0);
      }

      if (nowMs > lastSeen) {
        await _prefs?.setInt(_kLastSeenUtcMs, nowMs);
      }

      if (!isRewardedActive && _unlockExpiresAtMs > 0) {
        _unlockExpiresAtMs = 0;
        await _prefs?.setInt(_kUnlockExpiresMs, 0);
      }

      _scheduleExpiryRefresh();
      notifyListeners();
    } catch (_) {}
  }

  void _scheduleExpiryRefresh() {
    _expiryTimer?.cancel();
    if (!isRewardedActive) return;
    final rem = remainingRewardedTime;
    // Tick once every minute while active (and immediately at expiry).
    final tick = rem.inMinutes > 0 ? const Duration(minutes: 1) : rem;
    _expiryTimer = Timer(tick, () {
      if (!isRewardedActive && _unlockExpiresAtMs > 0) {
        _unlockExpiresAtMs = 0;
        _prefs?.setInt(_kUnlockExpiresMs, 0);
      }
      _scheduleExpiryRefresh();
      notifyListeners();
    });
  }

  /// Grants exactly one rewarded ad view. Called ONLY from the official
  /// AdMob `onUserEarnedReward` callback.
  Future<bool> grantOneRewardedAd() async {
    if (isPro) return false;
    _prefs ??= await SharedPreferences.getInstance();
    final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
    await _prefs?.setInt(_kLastSeenUtcMs, nowMs);

    _rewardedAdsCompleted += 1;
    var unlocked24h = false;

    if (_rewardedAdsCompleted >= MonetizationConfig.requiredRewardedAds) {
      _rewardedAdsCompleted = 0;
      _unlockExpiresAtMs =
          nowMs + MonetizationConfig.rewardedUnlockDuration.inMilliseconds;
      _lastRewardMessage = 'Your 24-hour access is now active.';
      unlocked24h = true;
      await _prefs?.setInt(_kUnlockExpiresMs, _unlockExpiresAtMs);
      _scheduleExpiryRefresh();
    } else {
      _lastRewardMessage =
          'Progress saved: $_rewardedAdsCompleted/${MonetizationConfig.requiredRewardedAds} videos completed.';
    }

    await _prefs?.setInt(_kAdsCompleted, _rewardedAdsCompleted);
    notifyListeners();
    return unlocked24h;
  }

  void clearLastMessage() {
    _lastRewardMessage = null;
  }

  Future<void> setLifetimePro(bool verified) async {
    _hasLifetimePro = verified;
    _prefs ??= await SharedPreferences.getInstance();
    await _prefs?.setBool(_kLifetimePro, verified);
    notifyListeners();
  }

  void setActiveSubscription(bool active) {
    if (_hasActiveSubscription == active) return;
    _hasActiveSubscription = active;
    notifyListeners();
  }

  @override
  void dispose() {
    _expiryTimer?.cancel();
    super.dispose();
  }
}
