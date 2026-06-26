import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/subscription_provider.dart';

class PaywallScreen extends StatelessWidget {
  final VoidCallback? onClose;

  const PaywallScreen({Key? key, this.onClose}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upgrade to Premium'),
        centerTitle: true,
        leading: onClose != null
            ? IconButton(
                icon: const Icon(Icons.close),
                onPressed: onClose,
              )
            : null,
      ),
      body: Consumer<SubscriptionProvider>(
        builder: (context, provider, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hero Section
                Card(
                  color: Colors.blue.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Anchor Reborn Premium',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Unlock your full potential for recovery and presence',
                          style: TextStyle(
                            fontSize: 16,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            '\$44.44/year',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                // Features List
                Text(
                  'Premium Includes',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                ..._buildFeatureList(),
                const SizedBox(height: 32),
                // Bonus Materials
                Text(
                  'Bonus Materials',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                ..._buildBonusContent(),
                const SizedBox(height: 40),
                // Purchase Button
                if (provider.products.isNotEmpty)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: provider.isLoading
                          ? null
                          : () => _handlePurchase(context, provider),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                        backgroundColor: Colors.blue,
                      ),
                      child: provider.isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                                strokeWidth: 2,
                              ),
                            )
                          : Text(
                              'Subscribe for \$44.44/year',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(color: Colors.white),
                            ),
                    ),
                  ),
                const SizedBox(height: 16),
                // Restore Purchases Button
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () => provider.restorePurchases(),
                    child: const Text('Restore Previous Purchases'),
                  ),
                ),
                const SizedBox(height: 24),
                // Disclaimer
                Center(
                  child: Text(
                    'Auto-renews annually. Cancel anytime in app settings.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  List<Widget> _buildFeatureList() {
    final features = [
      'Full meditation library (50+ sessions)',
      'All three teaching traditions (Dispenza, Tolle, Buddhism)',
      'Advanced feelings tracking & analytics',
      'Multiple daily reminders (customizable)',
      'Extended educational materials',
      'Bonus affirmations library',
      'Weekly reflection prompts',
      'Progress reports & insights',
    ];

    return features
        .map((feature) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      feature,
                      style: const TextStyle(fontSize: 15),
                    ),
                  ),
                ],
              ),
            ))
        .toList();
  }

  List<Widget> _buildBonusContent() {
    final bonuses = [
      ('📚', 'E-Book: Recovery Principles', 'Deep dive into the 3 teachings'),
      ('🎥', 'Bonus Video Sessions', 'Exclusive guided practices'),
      ('💭', 'Weekly Prompts', 'Guided reflection & journaling'),
      ('⚡', 'Premium Affirmations', '100+ exclusive affirmations'),
    ];

    return bonuses
        .map((bonus) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Text(bonus.$1, style: const TextStyle(fontSize: 24)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            bonus.$2,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            bonus.$3,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ))
        .toList();
  }

  void _handlePurchase(BuildContext context, SubscriptionProvider provider) {
    if (provider.products.isNotEmpty) {
      provider.purchasePremium(provider.products.first);
    }
  }
}
