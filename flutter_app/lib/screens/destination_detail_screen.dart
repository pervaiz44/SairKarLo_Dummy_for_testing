import 'package:flutter/material.dart';

import '../data.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/hotel_card.dart';
import '../widgets/section_header.dart';

/// Detail page for one destination: about, best time to visit, top places,
/// estimated costs and the hotels listed there.
class DestinationDetailScreen extends StatelessWidget {
  const DestinationDetailScreen({super.key, required this.destination});

  final Destination destination;

  @override
  Widget build(BuildContext context) {
    final List<Hotel> stays = hotels
        .where((Hotel hotel) => hotel.destination == destination.name)
        .toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            expandedHeight: 210,
            pinned: true,
            backgroundColor: Color(destination.gradientEnd),
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                destination.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
              background: Container(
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
                      right: 16,
                      bottom: 48,
                      child: Icon(
                        Icons.terrain_rounded,
                        size: 96,
                        color: Colors.white24,
                      ),
                    ),
                    Positioned(
                      left: 16,
                      bottom: 64,
                      child: Text(
                        destination.region,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
            sliver: SliverList.list(
              children: <Widget>[
                Text(
                  destination.tagline,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  destination.about,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 20),
                _InfoRow(
                  icon: Icons.calendar_month_rounded,
                  label: 'Best time to visit',
                  value: destination.bestTime,
                ),
                const SizedBox(height: 18),
                const SectionHeader(title: 'Top places'),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    for (final String place in destination.topPlaces)
                      Chip(
                        avatar: const Icon(
                          Icons.place_rounded,
                          size: 16,
                          color: AppColors.emerald,
                        ),
                        label: Text(place),
                        backgroundColor: Colors.white,
                        side: const BorderSide(color: Color(0xFFE3EBE7)),
                      ),
                  ],
                ),
                const SizedBox(height: 22),
                const SectionHeader(title: 'Estimated costs'),
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: <Widget>[
                        _CostRow(
                          icon: Icons.hotel_rounded,
                          label: 'Hotels',
                          value: destination.hotelRange,
                        ),
                        const Divider(height: 24),
                        _CostRow(
                          icon: Icons.restaurant_rounded,
                          label: 'Food',
                          value:
                              '${formatPkr(destination.foodPerPersonPerDay)} '
                              '/ person / day',
                        ),
                        const Divider(height: 24),
                        _CostRow(
                          icon: Icons.directions_car_rounded,
                          label: 'Local transport',
                          value: destination.transportNote,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                SectionHeader(
                  title: 'Hotels in ${destination.name}',
                  subtitle: 'Sample prices for planning, not live rates.',
                ),
                const SizedBox(height: 12),
                for (final Hotel hotel in stays) ...<Widget>[
                  HotelCard(hotel: hotel),
                  const SizedBox(height: 14),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.amber.withValues(alpha: 0.18),
              child: Icon(icon, color: AppColors.deepGreen, size: 21),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(label, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 3),
                  Text(value, style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CostRow extends StatelessWidget {
  const _CostRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Icon(icon, size: 20, color: AppColors.emerald),
        const SizedBox(width: 12),
        Expanded(
          child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.deepGreen,
            ),
          ),
        ),
      ],
    );
  }
}
