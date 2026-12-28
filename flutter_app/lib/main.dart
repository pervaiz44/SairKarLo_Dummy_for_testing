import 'package:flutter/material.dart';

import 'screens/budget_screen.dart';
import 'screens/cars_screen.dart';
import 'screens/checklist_screen.dart';
import 'screens/home_screen.dart';
import 'screens/hotels_screen.dart';
import 'theme.dart';
import 'widgets/wordmark.dart';

void main() {
  runApp(const SairKarLoApp());
}

/// SairKarLo — Discover More. Travel Smarter.
///
/// A smart travel planning app for Northern Pakistan (Hunza, Skardu and
/// Naran/Kaghan): destinations, hotels, rent a car, budget planner and
/// packing checklist.
class SairKarLoApp extends StatelessWidget {
  const SairKarLoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SairKarLo',
      debugShowCheckedModeBanner: false,
      theme: buildSairKarLoTheme(),
      home: const HomeShell(),
    );
  }
}

/// App shell with the SairKarLo app bar and the five-tab bottom navigation.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  void _selectTab(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = <Widget>[
      HomeScreen(onSelectTab: _selectTab),
      const HotelsScreen(),
      const CarsScreen(),
      const BudgetScreen(),
      const ChecklistScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const SairKarLoWordmark(),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.info_outline_rounded),
            tooltip: 'About SairKarLo',
            onPressed: () => _showAbout(context),
          ),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectTab,
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.hotel_outlined),
            selectedIcon: Icon(Icons.hotel_rounded),
            label: 'Hotels',
          ),
          NavigationDestination(
            icon: Icon(Icons.directions_car_outlined),
            selectedIcon: Icon(Icons.directions_car_rounded),
            label: 'Cars',
          ),
          NavigationDestination(
            icon: Icon(Icons.calculate_outlined),
            selectedIcon: Icon(Icons.calculate_rounded),
            label: 'Budget',
          ),
          NavigationDestination(
            icon: Icon(Icons.checklist_outlined),
            selectedIcon: Icon(Icons.checklist_rounded),
            label: 'Checklist',
          ),
        ],
      ),
    );
  }

  void _showAbout(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'SairKarLo',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(
        Icons.terrain_rounded,
        size: 40,
        color: AppColors.emerald,
      ),
      children: const <Widget>[
        Text(
          'Discover More. Travel Smarter.\n\n'
          'SairKarLo is a Pakistan-based smart travel planning and local '
          'tourism marketplace for Hunza, Skardu and Naran/Kaghan. '
          'Prices shown are sample estimates for planning, not live '
          'booking rates. Online booking is coming soon.\n\n'
          'Built by Muhammad Pervaiz, BS Software Engineering, '
          'Hazara University, Mansehra.',
        ),
      ],
    );
  }
}
