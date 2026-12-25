import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

/// Real Google Play Billing integration for Sakina Pro.
/// Never unlocks Pro without a verified Google Play purchase or restore.
class ProBillingService extends ChangeNotifier {
  static const String monthlyProductId = 'sakina_pro_monthly';
  static const String yearlyProductId = 'sakina_pro_yearly';
  static const Set<String> _productIds = {
    monthlyProductId,
    yearlyProductId,
  };

  final InAppPurchase _iap = InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _purchaseSub;

  bool _available = false;
  bool _loading = false;
  bool _isPro = false;
  String? _statusMessage;
  List<ProductDetails> _products = [];

  bool get isAvailable => _available;
  bool get isLoading => _loading;
  bool get isPro => _isPro;
  String? get statusMessage => _statusMessage;
  List<ProductDetails> get products => _products;

  Future<void> initialize() async {
    try {
      _available = await _iap.isAvailable();
      if (!_available) {
        _statusMessage =
            'Google Play Billing is not available on this device or build.';
        notifyListeners();
        return;
      }

      _purchaseSub ??= _iap.purchaseStream.listen(
        _handlePurchaseUpdates,
        onError: (_) {
          _statusMessage = 'Unable to connect to Google Play Billing.';
          _loading = false;
          notifyListeners();
        },
      );

      await loadProducts();
    } catch (_) {
      _available = false;
      _statusMessage =
          'Live subscriptions require publishing this app on Google Play Console.';
      notifyListeners();
    }
  }

  Future<void> loadProducts() async {
    if (!_available) return;
    _loading = true;
    _statusMessage = null;
    notifyListeners();

    try {
      final response = await _iap.queryProductDetails(_productIds);
      _products = response.productDetails;
      if (_products.isEmpty) {
        _statusMessage =
            'No live subscription products found yet. Configure "$monthlyProductId" and "$yearlyProductId" in Google Play Console.';
      }
    } catch (_) {
      _statusMessage = 'Failed to load subscription plans from Google Play.';
    }

    _loading = false;
    notifyListeners();
  }

  Future<void> buy(ProductDetails product) async {
    if (!_available) return;
    _loading = true;
    _statusMessage = null;
    notifyListeners();

    final param = PurchaseParam(productDetails: product);
    try {
      await _iap.buyNonConsumable(purchaseParam: param);
    } catch (_) {
      _loading = false;
      _statusMessage = 'Could not start purchase flow.';
      notifyListeners();
    }
  }

  Future<void> restorePurchases() async {
    if (!_available) {
      _statusMessage =
          'Google Play Billing is unavailable on sideloaded test builds.';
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

  Future<void> _handlePurchaseUpdates(
    List<PurchaseDetails> purchases,
  ) async {
    for (final purchase in purchases) {
      if (purchase.status == PurchaseStatus.purchased ||
          purchase.status == PurchaseStatus.restored) {
        if (_productIds.contains(purchase.productID)) {
          _isPro = true;
          _statusMessage = 'Sakina Pro is active. Thank you for your support.';
        }
      } else if (purchase.status == PurchaseStatus.error) {
        _statusMessage = purchase.error?.message ?? 'Purchase failed.';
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
