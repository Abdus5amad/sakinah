import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

/// Real Google Play Billing integration for Sakina Pro (ad-free subscription).
/// Never unlocks Pro without a verified purchase or restored transaction.
class BillingService extends ChangeNotifier {
  static const String monthlyProductId = 'sakina_pro_monthly';
  static const String yearlyProductId = 'sakina_pro_yearly';
  static const Set<String> _kProductIds = {monthlyProductId, yearlyProductId};

  final InAppPurchase _iap = InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _purchaseSub;

  bool _storeAvailable = false;
  bool _loading = false;
  bool _isPro = false;
  List<ProductDetails> _products = [];
  String? _statusMessage;

  bool get storeAvailable => _storeAvailable;
  bool get loading => _loading;
  bool get isPro => _isPro;
  List<ProductDetails> get products => _products;
  String? get statusMessage => _statusMessage;

  Future<void> initialize() async {
    try {
      _storeAvailable = await _iap.isAvailable();
      if (!_storeAvailable) {
        _statusMessage = 'Google Play Billing is unavailable on this device.';
        notifyListeners();
        return;
      }

      _purchaseSub ??= _iap.purchaseStream.listen(
        _onPurchaseUpdated,
        onError: (_) {
          _statusMessage = 'Purchase stream encountered an error.';
          _loading = false;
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
      final response = await _iap.queryProductDetails(_kProductIds);
      _products = response.productDetails;
      if (_products.isEmpty) {
        _statusMessage =
            'Pro plans will appear once configured in Google Play Console.';
      }
    } catch (_) {
      _statusMessage = 'Could not load subscription plans.';
    }

    _loading = false;
    notifyListeners();
  }

  Future<void> buyProduct(ProductDetails product) async {
    if (!_storeAvailable) return;
    _loading = true;
    _statusMessage = null;
    notifyListeners();
    try {
      final param = PurchaseParam(productDetails: product);
      await _iap.buyNonConsumable(purchaseParam: param);
    } catch (_) {
      _loading = false;
      _statusMessage = 'Could not start purchase flow.';
      notifyListeners();
    }
  }

  Future<void> restorePurchases() async {
    if (!_storeAvailable) return;
    _loading = true;
    _statusMessage = null;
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
      if (purchase.status == PurchaseStatus.purchased ||
          purchase.status == PurchaseStatus.restored) {
        // Server-side receipt verification should also be added before public launch.
        if (_kProductIds.contains(purchase.productID)) {
          _isPro = true;
          _statusMessage = 'Sakina Pro is active.';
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
    _loading = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _purchaseSub?.cancel();
    super.dispose();
  }
}
