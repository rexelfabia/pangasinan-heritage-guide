import 'package:material_ui/material_ui.dart';

import '../models/heritage_site.dart';
import '../state/favorites_controller.dart';

/// Heart button that saves or removes a site from favorites.
/// Used on site cards and on the detail screen.
class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.site, this.onDark = false});

  final HeritageSite site;

  /// Use white icon colors when the button sits on top of a photo.
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final favorites = FavoritesScope.of(context);
    final saved = favorites.isFavorite(site);
    return IconButton(
      // Screen readers announce this tooltip as the button's name.
      tooltip: saved ? 'Remove ${site.name} from favorites' : 'Add ${site.name} to favorites',
      isSelected: saved,
      icon: Icon(Icons.favorite_border, color: onDark ? Colors.white : null),
      selectedIcon: const Icon(Icons.favorite, color: Color(0xFFD7263D)),
      style: IconButton.styleFrom(
        backgroundColor: onDark ? Colors.black.withValues(alpha: 0.35) : null,
      ),
      onPressed: () {
        favorites.toggle(site);
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(
            content: Text(saved
                ? '${site.name} removed from favorites'
                : '${site.name} added to favorites'),
            duration: const Duration(seconds: 2),
          ));
      },
    );
  }
}
