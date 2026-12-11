import 'package:flutter/material.dart';

import 'account_screen.dart';
import 'favorites_screen.dart';
import 'discover_screen.dart';

// MainScreen contains the navigation bar at the bottom and the three main screens of the app: Home, Favorites, and Account
// is a StatefulWidget because it needs to keep track of the selected index of the navigation bar for changing screens.
class MainScreen extends StatefulWidget 
{
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> 
{
  // The index of the currently selected screen in the navigation bar 0
  int _selectedScreenIndex = 0;

  // 
  final List<Widget> _screens = const [
    DiscoverScreen(),
    FavoritesScreen(),
    AccountScreen(),
  ];

  @override
  Widget build(BuildContext context) 
  {
    return Scaffold(
      body: _screens[_selectedScreenIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedScreenIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedScreenIndex = index;
          });
        },
        destinations: const 
        [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}