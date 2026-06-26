import 'package:hive/hive.dart';

part 'subscription.g.dart';

@HiveType(typeId: 4)
class SubscriptionStatus {
  @HiveField(0)
  final bool isPremium;

  @HiveField(1)
  final DateTime? purchaseDate;

  @HiveField(2)
  final DateTime? expiryDate;

  @HiveField(3)
  final String? productId;

  @HiveField(4)
  final String? transactionId;

  SubscriptionStatus({
    required this.isPremium,
    this.purchaseDate,
    this.expiryDate,
    this.productId,
    this.transactionId,
  });

  bool get isActive {
    if (!isPremium) return false;
    if (expiryDate == null) return true;
    return DateTime.now().isBefore(expiryDate!);
  }
}
