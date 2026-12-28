import 'package:flutter/material.dart';

import '../data.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/section_header.dart';
import '../widgets/wordmark.dart';
import 'destination_detail_screen.dart';

/// Home tab: hero banner, destination cards and quick shortcuts to the
/// other tabs. [onSelectTab] switches the bottom navigation tab
/// (0 Home, 1 Hotels, 2 Cars, 3 Budget, 4 Checklist).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onSelectTab});

  final ValueChanged<int> onSelectTab;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        _HeroBanner(onPlanTrip: () => onSelectTab(3)),
        const SizedBox(height: 24),
        const SectionHeader(
          title: 'Destinations',
          subtitle: 'Three regions of Northern Pakistan, more coming soon.',
        ),
        const SizedBox(height: 14),
        for (final Destination destination in destinations) ...<Widget>[
          _DestinationCard(destination: destination),
          const SizedBox(height: 14),
        ],
        const SizedBox(height: 10),
        const SectionHeader(title: 'Plan your trip'),
        const SizedBox(height: 14),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.55,
          children: <Widget>[
            _ShortcutCard(
              icon: Icons.hotel_rounded,
              label: 'Hotels',
              detail: '${hotels.length} stays listed',
              onTap: () => onSelectTab(1),
            ),
            _ShortcutCard(
              icon: Icons.directions_car_rounded,
              label: 'Rent a Car',
              detail: '${cars.length} vehicles, driver included',
              onTap: () => onSelectTab(2),
            ),
            _ShortcutCard(
              icon: Icons.calculate_rounded,
              label: 'Budget Planner',
              detail: 'Itemised trip estimate',
              onTap: () => onSelectTab(3),
            ),
            _ShortcutCard(
              icon: Icons.checklist_rounded,
              label: 'Packing Checklist',
              detail: '${packingItems.length} mountain essentials',
              onTap: () => onSelectTab(4),
            ),
          ],
        ),
      ],
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({required this.onPlanTrip});

  final VoidCallback onPlanTrip;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: <Color>[AppColors.navy, AppColors.teal, AppColors.emerald],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SairKarLoWordmark(fontSize: 30, onDark: true),
          const SizedBox(height: 8),
          const Text(
            'Discover More. Travel Smarter.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Plan a complete trip to Hunza, Skardu and Naran/Kaghan — '
            'hotels, cars, budget and packing in one place.',
            style: TextStyle(color: Colors.white70, fontSize: 13.5, height: 1.45),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: onPlanTrip,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.amber,
              foregroundColor: AppColors.ink,
            ),
            icon: const Icon(Icons.route_rounded, size: 18),
            label: const Text('Plan my trip'),
          ),
        ],
      ),
    );
  }
}

class _DestinationCard extends StatelessWidget {
  const _DestinationCard({required this.destination});

  final Destination destination;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (BuildContext context) =>
                  DestinationDetailScreen(destination: destination),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              height: 120,
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: <Color>[
                    Color(destination.gradientStart),
                    Color(destination.gradientEnd),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: <Widget>[
                  const Positioned(
                    right: 0,
                    bottom: 0,
                    child: Icon(
                      Icons.terrain_rounded,
                      size: 64,
                      color: Colors.white24,
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: <Widget>[
                      Text(
                        destination.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        destination.region,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    destination.tagline,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: <Widget>[
                      const Icon(
                        Icons.calendar_month_rounded,
                        size: 16,
                        color: AppColors.emerald,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          destination.bestTime,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        size: 18,
                        color: AppColors.emerald,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShortcutCard extends StatelessWidget {
  const _ShortcutCard({
    required this.icon,
    required this.label,
    required this.detail,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String detail;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.emerald.withValues(alpha: 0.12),
                child: Icon(icon, color: AppColors.deepGreen, size: 21),
              ),
              const SizedBox(height: 10),
              Text(label, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 2),
              Text(detail, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}
