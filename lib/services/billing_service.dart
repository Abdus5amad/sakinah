import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'entitlement_manager.dart';
import 'monetization_config.dart';

/// Real Google Play Billing integration for Sakinah Pro.
/// Supports Monthly (`sakina_pro_monthly`), Yearly (`sakina_pro_yearly`),
/// and Lifetime (`sakina_pro_lifetime`) plans. Never simulates purchases.
class BillingService extends ChangeNotifier {
  final EntitlementManager? entitlementManager;

  BillingService({this.entitlementManager});

  static const String monthlyProductId = MonetizationConfig.monthlyProductId;
  static const String yearlyProductId = MonetizationConfig.yearlyProductId;
  static const String lifetimeProductId = MonetizationConfig.lifetimeProductId;

  final InAppPurchase _iap = InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _purchaseSub;

  bool _storeAvailable = false;
  bool _loading = false;
  bool _purchaseInProgress = false;
  bool _isPro = false;
  List<ProductDetails> _products = [];
  String? _statusMessage;

  bool get storeAvailable => _storeAvailable;
  bool get loading => _loading;
  bool get purchaseInProgress => _purchaseInProgress;
  bool get isPro => _isPro || (entitlementManager?.isPro ?? false);
  List<ProductDetails> get products => _products;
  String? get statusMessage => _statusMessage;

  ProductDetails? productForId(String id) {
    for (final p in _products) {
      if (p.id == id) return p;
    }
    return null;
  }

  Future<void> initialize() async {
    try {
      _storeAvailable = await _iap.isAvailable();
      if (!_storeAvailable) {
        _statusMessage =
            'Google Play Billing is unavailable on this device. Install from Google Play to purchase.';
        notifyListeners();
        return;
      }

      _purchaseSub ??= _iap.purchaseStream.listen(
        _onPurchaseUpdated,
        onError: (_) {
          _statusMessage = 'Purchase stream encountered an error.';
          _loading = false;
          _purchaseInProgress = false;
          notifyListeners();
        },
      );

      await loadProducts();
    } catch (_) {
      _storeAvailable = false;
      _statusMessage = 'Unable to connect to Google Play Store.';
      notifyListeners();
    }
  }

  Future<void> loadProducts() async {
    if (!_storeAvailable) return;
    _loading = true;
    _statusMessage = null;
    notifyListeners();

    try {
      final response =
          await _iap.queryProductDetails(MonetizationConfig.allProductIds);
      _products = response.productDetails;
      if (_products.isEmpty) {
        _statusMessage =
            'Pro plans will load automatically once activated in Google Play Console.';
      }
    } catch (_) {
      _statusMessage = 'Could not load plans from Google Play.';
    }

    _loading = false;
    notifyListeners();
  }

  Future<void> buyProduct(ProductDetails product) async {
    if (!_storeAvailable || _purchaseInProgress) return;
    _purchaseInProgress = true;
    _statusMessage = null;
    notifyListeners();
    try {
      final param = PurchaseParam(productDetails: product);
      await _iap.buyNonConsumable(purchaseParam: param);
    } catch (_) {
      _purchaseInProgress = false;
      _statusMessage = 'Could not start purchase flow. Please try again.';
      notifyListeners();
    }
  }

  Future<void> restorePurchases() async {
    if (!_storeAvailable) {
      _statusMessage =
          'Google Play Billing is unavailable on sideloaded builds.';
      notifyListeners();
      return;
    }
    _loading = true;
    _statusMessage = 'Checking Google Play for previous purchases…';
    notifyListeners();
    try {
      await _iap.restorePurchases();
    } catch (_) {
      _statusMessage = 'Could not restore purchases right now.';
    }
    _loading = false;
    notifyListeners();
  }

  Future<void> _onPurchaseUpdated(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {
      if (purchase.status == PurchaseStatus.pending) {
        _statusMessage = 'Purchase is pending confirmation from Google Play.';
      } else if (purchase.status == PurchaseStatus.purchased ||
          purchase.status == PurchaseStatus.restored) {
        // NOTE: Add server-side receipt verification before large-scale launch.
        if (MonetizationConfig.allProductIds.contains(purchase.productID)) {
          _isPro = true;
          if (purchase.productID == lifetimeProductId) {
            await entitlementManager?.setLifetimePro(true);
            _statusMessage = 'Sakinah Lifetime Pro is active. JazakAllah Khair.';
          } else {
            entitlementManager?.setActiveSubscription(true);
            _statusMessage = 'Sakinah Pro is active. JazakAllah Khair.';
          }
        }
      } else if (purchase.status == PurchaseStatus.error) {
        _statusMessage =
            purchase.error?.message ?? 'Purchase failed. Please try again.';
      } else if (purchase.status == PurchaseStatus.canceled) {
        _statusMessage = 'Purchase canceled.';
      }

      if (purchase.pendingCompletePurchase) {
        await _iap.completePurchase(purchase);
      }
    }
    _purchaseInProgress = false;
    _loading = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _purchaseSub?.cancel();
    super.dispose();
  }
}
