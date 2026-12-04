import 'package:material_ui/material_ui.dart';

import '../data/heritage_sites.dart';
import '../models/heritage_site.dart';
import '../services/favorites_store.dart';

/// Holds the user's favorite sites and tells listening screens to rebuild
/// when the list changes (ChangeNotifier).
class FavoritesController extends ChangeNotifier {
  FavoritesController(this._store);

  final FavoritesStore _store;
  Set<String> _ids = {};

  /// Reads saved favorites from storage. Called once when the app starts.
  Future<void> load() async {
    _ids = await _store.load();
    notifyListeners();
  }

  bool isFavorite(HeritageSite site) => _ids.contains(site.id);

  /// Favorite sites, in the same order as the main list.
  List<HeritageSite> get favorites =>
      heritageSites.where((s) => _ids.contains(s.id)).toList();

  /// Adds the site if it is not a favorite yet, otherwise removes it.
  Future<void> toggle(HeritageSite site) async {
    if (!_ids.remove(site.id)) _ids.add(site.id);
    notifyListeners(); // update the screen immediately
    await _store.save(_ids); // then save in the background
  }
}

/// Makes one [FavoritesController] available to every screen below it.
///
/// Any widget can call `FavoritesScope.of(context)` to read favorites, and it
/// rebuilds automatically when they change. No extra package is needed.
class FavoritesScope extends InheritedNotifier<FavoritesController> {
  const FavoritesScope({
    super.key,
    required FavoritesController controller,
    required super.child,
  }) : super(notifier: controller);

  static FavoritesController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<FavoritesScope>();
    assert(scope != null, 'No FavoritesScope found above this widget.');
    return scope!.notifier!;
  }
}
