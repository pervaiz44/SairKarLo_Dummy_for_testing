import 'package:flutter/material.dart';

import '../data.dart';
import '../models.dart';
import '../widgets/hotel_card.dart';
import '../widgets/section_header.dart';

/// Hotels tab: filterable list of sample hotel listings.
class HotelsScreen extends StatefulWidget {
  const HotelsScreen({super.key});

  @override
  State<HotelsScreen> createState() => _HotelsScreenState();
}

class _HotelsScreenState extends State<HotelsScreen> {
  static const String _all = 'All';

  String _filter = _all;

  @override
  Widget build(BuildContext context) {
    final List<String> filters = <String>[
      _all,
      for (final Destination destination in destinations) destination.name,
    ];
    final List<Hotel> visible = _filter == _all
        ? hotels
        : hotels
            .where((Hotel hotel) => hotel.destination == _filter)
            .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        const SectionHeader(
          title: 'Hotels & Guesthouses',
          subtitle:
              'Sample prices for planning. Online booking coming soon.',
        ),
        const SizedBox(height: 14),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: <Widget>[
              for (final String filter in filters) ...<Widget>[
                ChoiceChip(
                  label: Text(filter),
                  selected: _filter == filter,
                  onSelected: (bool selected) {
                    if (selected) {
                      setState(() => _filter = filter);
                    }
                  },
                ),
                const SizedBox(width: 8),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
        for (final Hotel hotel in visible) ...<Widget>[
          HotelCard(hotel: hotel),
          const SizedBox(height: 14),
        ],
      ],
    );
  }
}
