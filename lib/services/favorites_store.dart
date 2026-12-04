import 'package:shared_preferences/shared_preferences.dart';

/// Saves and loads the ids of favorite heritage sites.
///
/// It is an abstract class so the app can save to the device
/// ([SharedPrefsFavoritesStore]) while tests use memory ([MemoryFavoritesStore]).
abstract class FavoritesStore {
  Future<Set<String>> load();
  Future<void> save(Set<String> ids);
}

/// Stores favorites on the phone, so they remain after the app is closed.
class SharedPrefsFavoritesStore implements FavoritesStore {
  SharedPrefsFavoritesStore() : _prefs = SharedPreferencesAsync();

  static const _key = 'favorite_site_ids';
  final SharedPreferencesAsync _prefs;

  @override
  Future<Set<String>> load() async {
    final ids = await _prefs.getStringList(_key);
    return (ids ?? const <String>[]).toSet();
  }

  @override
  Future<void> save(Set<String> ids) => _prefs.setStringList(_key, ids.toList());
}

/// Keeps favorites in memory only. Used by widget tests.
class MemoryFavoritesStore implements FavoritesStore {
  MemoryFavoritesStore([Set<String>? initial]) : _ids = {...?initial};

  Set<String> _ids;

  @override
  Future<Set<String>> load() async => {..._ids};

  @override
  Future<void> save(Set<String> ids) async => _ids = {...ids};
}
