import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'screens/home_shell.dart';
import 'services/favorites_store.dart';
import 'state/favorites_controller.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final favorites = FavoritesController(SharedPrefsFavoritesStore());
  unawaited(favorites.load()); // read saved favorites in the background
  runApp(HeritageApp(favorites: favorites));
}

/// Root widget. [favorites] is passed in so tests can use in-memory storage.
class HeritageApp extends StatelessWidget {
  const HeritageApp({super.key, required this.favorites});

  final FavoritesController favorites;

  @override
  Widget build(BuildContext context) {
    // FavoritesScope sits above MaterialApp, so every screen,
    // including the pushed Detail screen, can read favorites.
    return FavoritesScope(
      controller: favorites,
      child: MaterialApp(
        title: 'Pangasinan Heritage Guide',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        home: const HomeShell(),
      ),
    );
  }
}
