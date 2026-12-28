import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/section_header.dart';

/// Budget tab: pick a destination, days, travellers, hotel tier and car,
/// and get an itemised estimate in PKR. The estimate updates live as the
/// inputs change.
class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _HotelTier {
  const _HotelTier(this.label, this.pricePerNight);

  final String label;
  final int pricePerNight;
}

const List<_HotelTier> _tiers = <_HotelTier>[
  _HotelTier('Budget', 6500),
  _HotelTier('Comfort', 12000),
  _HotelTier('Premium', 22000),
];

class _BudgetScreenState extends State<BudgetScreen> {
  Destination _destination = destinations.first;
  int _days = 3;
  int _travellers = 2;
  _HotelTier _tier = _tiers[1];

  /// Null means "no car".
  CarRental? _car = cars[1];

  @override
  Widget build(BuildContext context) {
    final int nights = _days;
    final int rooms = (_travellers / 2).ceil();
    final int hotelCost = _tier.pricePerNight * nights * rooms;
    final int foodCost =
        _destination.foodPerPersonPerDay * _travellers * _days;
    final int transportCost = (_car?.pricePerDay ?? 0) * _days;
    final int activitiesCost = 3000 * _travellers;
    final int total = hotelCost + foodCost + transportCost + activitiesCost;
    final int perPerson = (total / _travellers).round();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        const SectionHeader(
          title: 'Budget Planner',
          subtitle: 'A quick, honest estimate for your mountain trip.',
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                DropdownButtonFormField<Destination>(
                  value: _destination,
                  decoration: const InputDecoration(
                    labelText: 'Destination',
                    prefixIcon: Icon(Icons.place_rounded),
                  ),
                  items: <DropdownMenuItem<Destination>>[
                    for (final Destination destination in destinations)
                      DropdownMenuItem<Destination>(
                        value: destination,
                        child: Text(destination.name),
                      ),
                  ],
                  onChanged: (Destination? value) {
                    if (value != null) {
                      setState(() => _destination = value);
                    }
                  },
                ),
                const SizedBox(height: 16),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: _Stepper(
                        label: 'Days',
                        icon: Icons.calendar_month_rounded,
                        value: _days,
                        min: 1,
                        max: 30,
                        onChanged: (int value) =>
                            setState(() => _days = value),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _Stepper(
                        label: 'Travellers',
                        icon: Icons.people_rounded,
                        value: _travellers,
                        min: 1,
                        max: 20,
                        onChanged: (int value) =>
                            setState(() => _travellers = value),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  'Hotel tier (per room / night)',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 10),
                SegmentedButton<_HotelTier>(
                  segments: <ButtonSegment<_HotelTier>>[
                    for (final _HotelTier tier in _tiers)
                      ButtonSegment<_HotelTier>(
                        value: tier,
                        label: Text(tier.label),
                      ),
                  ],
                  selected: <_HotelTier>{_tier},
                  onSelectionChanged: (Set<_HotelTier> selection) {
                    setState(() => _tier = selection.first);
                  },
                ),
                const SizedBox(height: 6),
                Text(
                  '${_tier.label}: ${formatPkr(_tier.pricePerNight)} '
                  'per room per night',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<CarRental?>(
                  value: _car,
                  decoration: const InputDecoration(
                    labelText: 'Rent a car (driver included)',
                    prefixIcon: Icon(Icons.directions_car_rounded),
                  ),
                  items: <DropdownMenuItem<CarRental?>>[
                    const DropdownMenuItem<CarRental?>(
                      value: null,
                      child: Text('No car'),
                    ),
                    for (final CarRental car in cars)
                      DropdownMenuItem<CarRental?>(
                        value: car,
                        child: Text(
                          '${car.name} · ${formatPkr(car.pricePerDay)}/day',
                        ),
                      ),
                  ],
                  onChanged: (CarRental? value) {
                    setState(() => _car = value);
                  },
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '${_destination.name} — $_days day(s), '
                  '$_travellers traveller(s)',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 14),
                _BreakdownRow(
                  label: 'Hotel ($nights night(s), $rooms room(s))',
                  amount: hotelCost,
                ),
                _BreakdownRow(
                  label:
                      'Food (${formatPkr(_destination.foodPerPersonPerDay)}'
                      '/person/day)',
                  amount: foodCost,
                ),
                _BreakdownRow(
                  label: _car == null
                      ? 'Transport (no car selected)'
                      : 'Transport (${_car!.name}, $_days day(s))',
                  amount: transportCost,
                ),
                _BreakdownRow(
                  label: 'Activities & entry fees',
                  amount: activitiesCost,
                ),
                const Divider(height: 28),
                Row(
                  children: <Widget>[
                    const Expanded(
                      child: Text(
                        'Estimated total',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                    Text(
                      formatPkr(total),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppColors.deepGreen,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: <Widget>[
                    const Expanded(
                      child: Text(
                        'Per person',
                        style: TextStyle(fontSize: 14, color: AppColors.muted),
                      ),
                    ),
                    Text(
                      formatPkr(perPerson),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Sample estimate for planning only. Actual prices vary '
                  'by season and availability.',
                  style: TextStyle(fontSize: 12, color: AppColors.muted),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper({
    required this.label,
    required this.icon,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  final String label;
  final IconData icon;
  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFD8E2DD)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(icon, size: 16, color: AppColors.emerald),
              const SizedBox(width: 6),
              Text(label, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              IconButton.filledTonal(
                visualDensity: VisualDensity.compact,
                onPressed: value > min
                    ? () => onChanged(math.max(min, value - 1))
                    : null,
                icon: const Icon(Icons.remove_rounded, size: 18),
              ),
              Text(
                '$value',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
              IconButton.filledTonal(
                visualDensity: VisualDensity.compact,
                onPressed: value < max
                    ? () => onChanged(math.min(max, value + 1))
                    : null,
                icon: const Icon(Icons.add_rounded, size: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({required this.label, required this.amount});

  final String label;
  final int amount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ),
          Text(
            formatPkr(amount),
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
          ),
        ],
      ),
    );
  }
}
