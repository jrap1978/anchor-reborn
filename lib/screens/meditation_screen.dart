import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/meditation_provider.dart';
import '../providers/subscription_provider.dart';
import '../models/meditation.dart';
import '../models/meditation_extended.dart';
import '../widgets/paywall_blocker.dart';
import '../screens/paywall_screen.dart';
import 'meditation_detail_screen.dart';

class MeditationScreen extends StatefulWidget {
  const MeditationScreen({Key? key}) : super(key: key);

  @override
  State<MeditationScreen> createState() => _MeditationScreenState();
}

class _MeditationScreenState extends State<MeditationScreen> {
  String _selectedCategory = 'all';
  String _selectedTier = 'all'; // 'all', 'free', 'premium'

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Guided Meditations'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Consumer2<MeditationProvider, SubscriptionProvider>(
        builder: (context, meditationProvider, subscriptionProvider, _) {
          final allMeditations = meditationProvider.meditations;
          final isPremium = subscriptionProvider.isPremiumActive;

          // Build combined meditation list (free + premium if applicable)
          final allAvailable = [
            ...allMeditations,
            ...freeMeditations.map((m) => Meditation(
              id: m['id'] as String,
              title: m['title'] as String,
              description: m['description'] as String,
              category: m['category'] as String,
              durationMinutes: m['durationMinutes'] as int,
              audioPath: m['audioPath'] as String,
              imageUrl: m['imageUrl'] as String,
              teacher: m['teacher'] as String,
              focusArea: m['focusArea'] as String,
              createdAt: DateTime.now(),
            )),
            if (isPremium)
              ...premiumMeditations.map((m) => Meditation(
                id: m['id'] as String,
                title: m['title'] as String,
                description: m['description'] as String,
                category: m['category'] as String,
                durationMinutes: m['durationMinutes'] as int,
                audioPath: m['audioPath'] as String,
                imageUrl: m['imageUrl'] as String,
                teacher: m['teacher'] as String,
                focusArea: m['focusArea'] as String,
                createdAt: DateTime.now(),
              )),
          ];

          // Filter by category
          final byCategory = _selectedCategory == 'all'
              ? allAvailable
              : allAvailable.where((m) => m.category == _selectedCategory).toList();

          // Filter by tier
          final filtered = _selectedTier == 'all'
              ? byCategory
              : _selectedTier == 'free'
                  ? byCategory.where((m) => m.id.startsWith('free_')).toList()
                  : byCategory.where((m) => m.id.startsWith('premium_')).toList();

          return Column(
            children: [
              // Category Filter
              Padding(
                padding: const EdgeInsets.all(16),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _CategoryChip(
                        label: 'All',
                        value: 'all',
                        isSelected: _selectedCategory == 'all',
                        onTap: () => setState(() => _selectedCategory = 'all'),
                      ),
                      const SizedBox(width: 8),
                      _CategoryChip(
                        label: 'Dispenza',
                        value: 'dispenza',
                        isSelected: _selectedCategory == 'dispenza',
                        onTap: () => setState(() => _selectedCategory = 'dispenza'),
                      ),
                      const SizedBox(width: 8),
                      _CategoryChip(
                        label: 'Tolle',
                        value: 'tolle',
                        isSelected: _selectedCategory == 'tolle',
                        onTap: () => setState(() => _selectedCategory = 'tolle'),
                      ),
                      const SizedBox(width: 8),
                      _CategoryChip(
                        label: 'Buddhism',
                        value: 'buddhism',
                        isSelected: _selectedCategory == 'buddhism',
                        onTap: () => setState(() => _selectedCategory = 'buddhism'),
                      ),
                    ],
                  ),
                ),
              ),
              // Tier Filter
              if (isPremium)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _TierChip(
                          label: 'All Sessions',
                          value: 'all',
                          isSelected: _selectedTier == 'all',
                          onTap: () => setState(() => _selectedTier = 'all'),
                        ),
                        const SizedBox(width: 8),
                        _TierChip(
                          label: 'Free',
                          value: 'free',
                          isSelected: _selectedTier == 'free',
                          onTap: () => setState(() => _selectedTier = 'free'),
                        ),
                        const SizedBox(width: 8),
                        _TierChip(
                          label: 'Premium',
                          value: 'premium',
                          isSelected: _selectedTier == 'premium',
                          onTap: () => setState(() => _selectedTier = 'premium'),
                          isPremium: true,
                        ),
                      ],
                    ),
                  ),
                ),
              // Meditations List
              Expanded(
                child: filtered.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.meditation,
                              size: 64,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No meditations found',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final meditation = filtered[index];
                          final isPremiumMeditaion = meditation.id.startsWith('premium_');
                          final canAccess = !isPremiumMeditaion || isPremium;

                          return _MeditationCard(
                            meditation: meditation,
                            isPremium: isPremiumMeditaion,
                            canAccess: canAccess,
                            onTap: canAccess
                                ? () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            MeditationDetailScreen(
                                          meditation: meditation,
                                        ),
                                      ),
                                    );
                                  }
                                : () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const PaywallScreen(),
                                      ),
                                    );
                                  },
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final String value;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.value,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onTap(),
    );
  }
}

class _TierChip extends StatelessWidget {
  final String label;
  final String value;
  final bool isSelected;
  final bool isPremium;
  final VoidCallback onTap;

  const _TierChip({
    required this.label,
    required this.value,
    required this.isSelected,
    required this.onTap,
    this.isPremium = false,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: isPremium
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star, size: 16),
                const SizedBox(width: 4),
                Text(label),
              ],
            )
          : Text(label),
      selected: isSelected,
      backgroundColor: isPremium && isSelected ? Colors.amber.shade100 : null,
      onSelected: (_) => onTap(),
    );
  }
}

class _MeditationCard extends StatelessWidget {
  final Meditation meditation;
  final bool isPremium;
  final bool canAccess;
  final VoidCallback onTap;

  const _MeditationCard({
    required this.meditation,
    required this.isPremium,
    required this.canAccess,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      opacity: canAccess ? 1.0 : 0.6,
      child: ListTile(
        onTap: onTap,
        leading: Stack(
          alignment: Alignment.bottomRight,
          children: [
            CircleAvatar(
              backgroundColor: _getCategoryColor(meditation.category),
              child: Icon(
                _getCategoryIcon(meditation.category),
                color: Colors.white,
              ),
            ),
            if (isPremium && canAccess)
              Container(
                padding: const EdgeInsets.all(2),
                decoration: const BoxDecoration(
                  color: Colors.amber,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.star,
                  color: Colors.white,
                  size: 12,
                ),
              ),
            if (isPremium && !canAccess)
              Container(
                padding: const EdgeInsets.all(2),
                decoration: const BoxDecoration(
                  color: Colors.grey,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.lock,
                  color: Colors.white,
                  size: 12,
                ),
              ),
          ],
        ),
        title: Text(
          meditation.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${meditation.durationMinutes} min • ${meditation.teacher}',
          style: const TextStyle(fontSize: 12),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!canAccess)
              const Icon(Icons.lock_outline, size: 16, color: Colors.grey),
            if (canAccess)
              const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'dispenza':
        return Colors.purple;
      case 'tolle':
        return Colors.blue;
      case 'buddhism':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'dispenza':
        return Icons.lightbulb;
      case 'tolle':
        return Icons.favorite;
      case 'buddhism':
        return Icons.emoji_nature;
      default:
        return Icons.meditation;
    }
  }
}
