/// The kind of heritage site. Used for filtering and for the colored badge.
enum SiteCategory {
  natural('Natural'),
  historical('Historical'),
  religious('Religious'),
  recreational('Recreational');

  const SiteCategory(this.label);

  /// Text shown to the user, e.g. "Natural".
  final String label;
}

/// One heritage site shown in the app.
///
/// Every screen and widget depends on this class only, not on where the data
/// comes from, so the list in `data/heritage_sites.dart` could later be
/// replaced by an online API without changing the UI.
class HeritageSite {
  const HeritageSite({
    required this.id,
    required this.name,
    required this.location,
    required this.category,
    required this.summary,
    required this.description,
    required this.image,
    required this.highlights,
    required this.bestTime,
    this.contact,
  });

  /// Unique, stable key. Saved in favorites, so it must never change.
  final String id;
  final String name;

  /// Town or city, e.g. "Bolinao, Pangasinan".
  final String location;
  final SiteCategory category;

  /// One-sentence preview shown on cards.
  final String summary;

  /// Full text shown on the detail screen.
  final String description;

  /// Asset path, e.g. "assets/images/hundred-islands.png".
  final String image;
  final List<String> highlights;
  final String bestTime;

  /// Optional: who to contact for schedules and fees.
  final String? contact;

  /// True when [query] appears in the name, location or category.
  /// Matching ignores upper/lower case and surrounding spaces.
  bool matches(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return name.toLowerCase().contains(q) ||
        location.toLowerCase().contains(q) ||
        category.label.toLowerCase().contains(q);
  }
}
