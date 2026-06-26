import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/subscription.dart';

class SubscriptionService {
  static const String premiumProductId = 'anchor_reborn_premium_annual';
  static late InAppPurchase _iap;
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _iap = InAppPurchase.instance;
    _prefs = await SharedPreferences.getInstance();
    await _iap.restorePurchases();
  }

  static Future<bool> isPremiumActive() async {
    final isPremium = _prefs.getBool('isPremium') ?? false;
    if (!isPremium) return false;

    final expiryStr = _prefs.getString('premiumExpiry');
    if (expiryStr == null) return true; // No expiry set, treat as active

    final expiry = DateTime.parse(expiryStr);
    return DateTime.now().isBefore(expiry);
  }

  static Future<List<ProductDetails>> getPremiumProduct() async {
    final available = await _iap.isAvailable();
    if (!available) return [];

    try {
      final response = await _iap.queryProductDetails({premiumProductId});
      return response.productDetails.toList();
    } catch (e) {
      print('Error fetching products: $e');
      return [];
    }
  }

  static Future<bool> purchasePremium(ProductDetails product) async {
    try {
      final purchaseParam = PurchaseParam(productDetails: product);
      await _iap.buyNonConsumable(purchaseParam: purchaseParam);
      return true;
    } catch (e) {
      print('Error purchasing: $e');
      return false;
    }
  }

  static Future<void> setPremiumActive({
    required DateTime purchaseDate,
    required String transactionId,
  }) async {
    final expiryDate = purchaseDate.add(const Duration(days: 365));

    await _prefs.setBool('isPremium', true);
    await _prefs.setString('premiumPurchaseDate', purchaseDate.toIso8601String());
    await _prefs.setString('premiumExpiry', expiryDate.toIso8601String());
    await _prefs.setString('transactionId', transactionId);
  }

  static Future<void> clearPremium() async {
    await _prefs.setBool('isPremium', false);
    await _prefs.remove('premiumPurchaseDate');
    await _prefs.remove('premiumExpiry');
    await _prefs.remove('transactionId');
  }

  static SubscriptionStatus getStatus() {
    final isPremium = _prefs.getBool('isPremium') ?? false;
    final purchaseDateStr = _prefs.getString('premiumPurchaseDate');
    final expiryStr = _prefs.getString('premiumExpiry');

    return SubscriptionStatus(
      isPremium: isPremium,
      purchaseDate: purchaseDateStr != null ? DateTime.parse(purchaseDateStr) : null,
      expiryDate: expiryStr != null ? DateTime.parse(expiryStr) : null,
      productId: premiumProductId,
      transactionId: _prefs.getString('transactionId'),
    );
  }

  static Stream<List<PurchaseDetails>> getPurchaseStream() {
    return _iap.purchaseStream;
  }
}
