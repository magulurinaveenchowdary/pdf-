import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:smart_pdf/core/theme/app_theme.dart';

class MainScreen extends StatelessWidget {
  final Widget child;

  const MainScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _calculateSelectedIndex(context),
        onDestinationSelected: (index) => _onItemTapped(index, context),
        indicatorColor: Colors.transparent, // Disable the pill indicator to match the image
        destinations: const [
          NavigationDestination(
            icon: Icon(FontAwesomeIcons.solidFolder, size: 20),
            selectedIcon: Icon(FontAwesomeIcons.solidFolder, color: AppTheme.primaryColor, size: 20),
            label: 'All files',
          ),
          NavigationDestination(
            icon: Icon(FontAwesomeIcons.clock, size: 20),
            selectedIcon: Icon(FontAwesomeIcons.solidClock, color: AppTheme.primaryColor, size: 20),
            label: 'Recent',
          ),
          NavigationDestination(
            icon: Icon(FontAwesomeIcons.bookmark, size: 20),
            selectedIcon: Icon(FontAwesomeIcons.solidBookmark, color: AppTheme.primaryColor, size: 20),
            label: 'Bookmarks',
          ),
          NavigationDestination(
            icon: Icon(FontAwesomeIcons.tableCellsLarge, size: 20),
            selectedIcon: Icon(FontAwesomeIcons.tableCellsLarge, color: AppTheme.primaryColor, size: 20),
            label: 'Tools',
          ),
        ],
      ),
    );
  }

  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).matchedLocation;
    if (location == '/') return 0;
    if (location.startsWith('/recent')) return 1;
    if (location.startsWith('/favorites')) return 2;
    if (location.startsWith('/tools')) return 3;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/');
        break;
      case 1:
        context.go('/recent');
        break;
      case 2:
        context.go('/favorites');
        break;
      case 3:
        context.go('/tools');
        break;
    }
  }
}
