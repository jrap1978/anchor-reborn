import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/subscription_provider.dart';
import '../providers/bonus_content_provider.dart';
import '../screens/paywall_screen.dart';

class BonusContentScreen extends StatelessWidget {
  const BonusContentScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Premium Bonus Materials'),
        centerTitle: true,
      ),
      body: Consumer2<SubscriptionProvider, BonusContentProvider>(
        builder: (context, subscription, bonus, _) {
          if (!subscription.isPremiumActive) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.lock_outline,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Exclusive to Premium',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Unlock bonus materials, exclusive affirmations,\nweekly prompts, and more.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PaywallScreen(),
                        ),
                      );
                    },
                    child: const Text('Upgrade to Premium'),
                  ),
                ],
              ),
            );
          }

          return DefaultTabController(
            length: 4,
            child: Column(
              children: [
                TabBar(
                  tabs: const [
                    Tab(text: 'E-Books'),
                    Tab(text: 'Affirmations'),
                    Tab(text: 'Weekly Prompts'),
                    Tab(text: 'Resources'),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      _buildEbooksTab(bonus),
                      _buildAffirmationsTab(bonus),
                      _buildPromptsTab(bonus),
                      _buildResourcesTab(bonus),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildEbooksTab(BonusContentProvider bonus) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _ContentCard(
          icon: Icons.book,
          title: 'The Three Teachings: A Guide to Recovery',
          description: 'Deep dive into Joe Dispenza, Eckhart Tolle, and Buddhist principles for lasting freedom.',
          details: '''This comprehensive e-book explores three transformative traditions:

📍 The Power of Now (Eckhart Tolle)
• Master the present moment
• Dissolving the pain-body
• Freedom from identification

📍 Manifestation & Visualization (Joe Dispenza)
• Create your reality through consciousness
• Gratitude as frequency elevation
• Neurological reprogramming

📍 Detachment & Non-Judgment (Buddhism)
• Understanding attachment and suffering
• The Middle Way
• Loving-kindness practice

Perfect for understanding the root causes of addiction and the path to authentic freedom.''',
          ctaText: 'Read Now',
          onTap: () {},
        ),
        const SizedBox(height: 16),
        _ContentCard(
          icon: Icons.article,
          title: 'Recovery Journaling Workbook',
          description: 'Structured exercises for self-discovery and integration.',
          details: 'A complete workbook with daily journaling prompts, reflection questions, and integration exercises designed specifically for recovery from pornography addiction.',
          ctaText: 'Download',
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildAffirmationsTab(BonusContentProvider bonus) {
    final affirmations = bonus.getAffirmations();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 16),
          child: Text(
            'Exclusive Premium Affirmations',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ...affirmations.map((aff) => Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.favorite,
                      color: Colors.red.shade400,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        aff.description,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.bookmark_border),
                        label: const Text('Save'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.share),
                        label: const Text('Share'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        )).toList(),
      ],
    );
  }

  Widget _buildPromptsTab(BonusContentProvider bonus) {
    final currentPrompt = bonus.getCurrentWeeklyPrompt();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'This Week\'s Reflection',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          if (currentPrompt != null)
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        currentPrompt.theme.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      currentPrompt.prompt,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Divider(),
                    const SizedBox(height: 16),
                    Text(
                      'Guidance:',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      currentPrompt.guidance,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.edit),
            label: const Text('Open Journal'),
          ),
        ],
      ),
    );
  }

  Widget _buildResourcesTab(BonusContentProvider bonus) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 16),
          child: Text(
            'Video Resources',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        _ResourceCard(
          title: 'The Pain-Body & Addiction (20 min)',
          description: 'Exclusive video exploring how accumulated emotional pain drives addictive cycles.',
          teacher: 'Based on Eckhart Tolle\'s teachings',
          onWatch: () {},
        ),
        const SizedBox(height: 12),
        _ResourceCard(
          title: 'Visualization for Transformation (30 min)',
          description: 'Advanced Joe Dispenza visualization techniques specific to recovery.',
          teacher: 'Joe Dispenza inspired',
          onWatch: () {},
        ),
        const SizedBox(height: 12),
        _ResourceCard(
          title: 'Buddhist Compassion Practice (25 min)',
          description: 'Deep compassion meditation extending loving-kindness to all beings.',
          teacher: 'Buddhist Meditation',
          onWatch: () {},
        ),
      ],
    );
  }
}

class _ContentCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String details;
  final String ctaText;
  final VoidCallback onTap;

  const _ContentCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.details,
    required this.ctaText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 32, color: Colors.blue),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        description,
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
            const SizedBox(height: 16),
            Text(
              details,
              style: const TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onTap,
                child: Text(ctaText),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResourceCard extends StatelessWidget {
  final String title;
  final String description;
  final String teacher;
  final VoidCallback onWatch;

  const _ResourceCard({
    required this.title,
    required this.description,
    required this.teacher,
    required this.onWatch,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.play_arrow,
                    color: Colors.red.shade600,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        teacher,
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
            const SizedBox(height: 12),
            Text(
              description,
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: onWatch,
              child: const Text('Watch Now'),
            ),
          ],
        ),
      ),
    );
  }
}
