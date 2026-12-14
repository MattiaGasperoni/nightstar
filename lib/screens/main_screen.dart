import 'package:flutter/material.dart';

import '../models/event.dart';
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

  // The ids of the events saved as favorites. It lives here because
  // Discover, Favorites and the detail screen all need to share it.
  final Set<String> _favoriteIds = {};

  /// Adds the event to the favorites, or removes it if it is already there
  void _toggleFavorite(Event event) 
  {
    setState(() 
    {
      if (_favoriteIds.contains(event.id)) 
      {
        _favoriteIds.remove(event.id);
      } 
      else 
      {
        _favoriteIds.add(event.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) 
  {
    // The screens, in the same order as the items of the navigation bar.
    // The list is built here (not as a field) because the screens receive
    // the favorites, which change over time.
    final screens = [
      DiscoverScreen(
        favoriteIds: _favoriteIds,
        onToggleFavorite: _toggleFavorite,
      ),
      FavoritesScreen(
        favoriteIds: _favoriteIds,
        onToggleFavorite: _toggleFavorite,
      ),
      const AccountScreen(),
    ];

    return Scaffold(
      body: screens[_selectedScreenIndex],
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