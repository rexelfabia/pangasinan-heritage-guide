import 'package:material_ui/material_ui.dart';

import '../state/favorites_controller.dart';
import 'about_screen.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';

/// The bottom navigation bar with three tabs: Home, Favorites and About.
/// The Detail screen opens on top of these tabs.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  void _select(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final favoriteCount = FavoritesScope.of(context).favorites.length;

    return Scaffold(
      // IndexedStack keeps each tab alive, so the search text and scroll
      // position are kept when switching tabs.
      body: IndexedStack(
        index: _index,
        children: [
          const HomeScreen(),
          FavoritesScreen(onBrowse: () => _select(0)),
          const AboutScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _select,
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: favoriteCount > 0,
              label: Text('$favoriteCount'),
              child: const Icon(Icons.favorite_border),
            ),
            selectedIcon: const Icon(Icons.favorite),
            label: 'Favorites',
          ),
          const NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: 'About',
          ),
        ],
      ),
    );
  }
}
