import 'package:flutter/material.dart';
import '../../core/utils/breakpoints.dart';

class AdaptiveScaffold extends StatelessWidget {
  final Widget body;
  final List<NavigationItem> navigationItems;
  final int selectedIndex;
  final ValueChanged<int> onNavigationChanged;
  final PreferredSizeWidget? appBar;
  final Widget? floatingActionButton;

  const AdaptiveScaffold({
    super.key,
    required this.body,
    required this.navigationItems,
    required this.selectedIndex,
    required this.onNavigationChanged,
    this.appBar,
    this.floatingActionButton,
  });

  @override
  Widget build(BuildContext context) {
    if (Breakpoints.isDesktop(context)) {
      return _DesktopLayout(
        body: body,
        navigationItems: navigationItems,
        selectedIndex: selectedIndex,
        onNavigationChanged: onNavigationChanged,
        appBar: appBar,
        floatingActionButton: floatingActionButton,
      );
    } else {
      return _MobileLayout(
        body: body,
        navigationItems: navigationItems,
        selectedIndex: selectedIndex,
        onNavigationChanged: onNavigationChanged,
        appBar: appBar,
        floatingActionButton: floatingActionButton,
      );
    }
  }
}

class _DesktopLayout extends StatelessWidget {
  final Widget body;
  final List<NavigationItem> navigationItems;
  final int selectedIndex;
  final ValueChanged<int> onNavigationChanged;
  final PreferredSizeWidget? appBar;
  final Widget? floatingActionButton;

  const _DesktopLayout({
    required this.body,
    required this.navigationItems,
    required this.selectedIndex,
    required this.onNavigationChanged,
    this.appBar,
    this.floatingActionButton,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      floatingActionButton: floatingActionButton,
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: selectedIndex,
            onDestinationSelected: onNavigationChanged,
            labelType: NavigationRailLabelType.all,
            destinations: navigationItems
                .map((item) => NavigationRailDestination(
                      icon: Icon(item.icon),
                      label: Text(item.label),
                    ))
                .toList(),
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(child: body),
        ],
      ),
    );
  }
}

class _MobileLayout extends StatelessWidget {
  final Widget body;
  final List<NavigationItem> navigationItems;
  final int selectedIndex;
  final ValueChanged<int> onNavigationChanged;
  final PreferredSizeWidget? appBar;
  final Widget? floatingActionButton;

  const _MobileLayout({
    required this.body,
    required this.navigationItems,
    required this.selectedIndex,
    required this.onNavigationChanged,
    this.appBar,
    this.floatingActionButton,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      body: body,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: onNavigationChanged,
        type: BottomNavigationBarType.fixed,
        items: navigationItems
            .map((item) => BottomNavigationBarItem(
                  icon: Icon(item.icon),
                  label: item.label,
                ))
            .toList(),
      ),
    );
  }
}

class NavigationItem {
  final IconData icon;
  final String label;

  const NavigationItem({
    required this.icon,
    required this.label,
  });
}