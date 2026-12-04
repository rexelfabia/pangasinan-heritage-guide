import 'package:material_ui/material_ui.dart';

import '../models/heritage_site.dart';

/// Brand colors, taken from the web showcase (Activity 1–2) so the
/// website and the app look like one product.
class AppColors {
  AppColors._();

  static const primary = Color(0xFF0B4F6C); // sea blue
  static const primaryDark = Color(0xFF062F42);
  static const accent = Color(0xFFF2B441); // sunset gold
  static const accentText = Color(0xFF8A5A00); // gold that is readable on white

  /// Badge colors per category: dark text on a light tint (all pass 4.5:1).
  static const categoryText = {
    SiteCategory.natural: Color(0xFF1F6B33),
    SiteCategory.historical: Color(0xFF6B4A1F),
    SiteCategory.religious: Color(0xFF5B2E7A),
    SiteCategory.recreational: Color(0xFF0B4F6C),
  };
  static const categoryBackground = {
    SiteCategory.natural: Color(0xFFE5F3E8),
    SiteCategory.historical: Color(0xFFF6EBDD),
    SiteCategory.religious: Color(0xFFF0E6F7),
    SiteCategory.recreational: Color(0xFFE3F2F8),
  };
}

/// Icon shown next to each category.
const categoryIcons = {
  SiteCategory.natural: Icons.landscape_outlined,
  SiteCategory.historical: Icons.account_balance_outlined,
  SiteCategory.religious: Icons.church_outlined,
  SiteCategory.recreational: Icons.hot_tub_outlined,
};

/// The app-wide Material 3 theme.
ThemeData buildAppTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    primary: AppColors.primary,
  );
  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: const Color(0xFFF7F9FA),
    appBarTheme: const AppBarThemeData(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
    ),
  );
}
