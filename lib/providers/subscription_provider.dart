import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import '../services/subscription_service.dart';
import '../models/subscription.dart';

class SubscriptionProvider extends ChangeNotifier {
  SubscriptionStatus _status = SubscriptionStatus(isPremium: false);
  List<ProductDetails> _products = [];
  bool _isLoading = false;
  String? _error;

  SubscriptionStatus get status => _status;
  List<ProductDetails> get products => _products;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isPremiumActive => _status.isActive;

  SubscriptionProvider() {
    _init();
  }

  Future<void> _init() async {
    await SubscriptionService.init();
    _status = SubscriptionService.getStatus();
    await loadProducts();
    _listenToPurchases();
    notifyListeners();
  }

  Future<void> loadProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _products = await SubscriptionService.getPremiumProduct();
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> purchasePremium(ProductDetails product) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final success = await SubscriptionService.purchasePremium(product);
      if (success) {
        await SubscriptionService.setPremiumActive(
          purchaseDate: DateTime.now(),
          transactionId: 'txn_${DateTime.now().millisecondsSinceEpoch}',
        );
        _status = SubscriptionService.getStatus();
      }
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  void _listenToPurchases() {
    SubscriptionService.getPurchaseStream().listen(
      (purchases) {
        for (var purchase in purchases) {
          if (purchase.status == PurchaseStatus.purchased) {
            _handleSuccessfulPurchase(purchase);
          } else if (purchase.status == PurchaseStatus.error) {
            _error = 'Purchase failed';
            notifyListeners();
          }
        }
      },
    );
  }

  void _handleSuccessfulPurchase(PurchaseDetails purchase) async {
    if (purchase.productID == SubscriptionService.premiumProductId) {
      await SubscriptionService.setPremiumActive(
        purchaseDate: DateTime.now(),
        transactionId: purchase.transactionId ?? '',
      );
      _status = SubscriptionService.getStatus();
      notifyListeners();
    }
  }

  Future<void> restorePurchases() async {
    _isLoading = true;
    notifyListeners();

    try {
      await SubscriptionService.init();
      _status = SubscriptionService.getStatus();
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }
}
