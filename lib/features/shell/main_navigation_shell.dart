import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainNavigationShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainNavigationShell({super.key, required this.navigationShell});

  static const List<_NavTab> _tabs = [
    _NavTab(icon: Icons.home_outlined, selectedIcon: Icons.home, label: 'Home'),
    _NavTab(
      icon: Icons.bluetooth_outlined,
      selectedIcon: Icons.bluetooth,
      label: 'Device',
    ),
    _NavTab(
      icon: Icons.history_outlined,
      selectedIcon: Icons.history,
      label: 'Test History',
    ),
    _NavTab(
      icon: Icons.person_outline,
      selectedIcon: Icons.person,
      label: 'Profile',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        onDestinationSelected: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: _tabs
            .map(
              (tab) => NavigationDestination(
                icon: Icon(tab.icon),
                selectedIcon: Icon(tab.selectedIcon),
                label: tab.label,
              ),
            )
            .toList(),
      ),
    );
  }
}

class _NavTab {
  final IconData icon;
  final IconData selectedIcon;
  final String label;

  const _NavTab({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });
}
