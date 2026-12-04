import 'package:material_ui/material_ui.dart';

import '../models/heritage_site.dart';
import '../state/favorites_controller.dart';
import '../widgets/empty_state.dart';
import '../widgets/site_card.dart';
import 'detail_screen.dart';

/// FAVORITES SCREEN: the sites the user saved with the heart button.
/// Favorites are stored on the phone and remain after closing the app.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key, required this.onBrowse});

  /// Switches to the Home tab (used by the empty-state button).
  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    final favorites = FavoritesScope.of(context).favorites;

    void openDetail(HeritageSite site) => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => DetailScreen(site: site)),
        );

    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: favorites.isEmpty
          ? EmptyState(
              icon: Icons.favorite_border,
              title: 'No favorites yet',
              message: 'Tap the heart on any heritage site to save it here for your trip.',
              actionLabel: 'Browse heritage sites',
              onAction: onBrowse,
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: favorites.length,
              separatorBuilder: (_, _) => const SizedBox(height: 16),
              itemBuilder: (_, i) => SiteCard(
                site: favorites[i],
                onTap: () => openDetail(favorites[i]),
              ),
            ),
    );
  }
}
