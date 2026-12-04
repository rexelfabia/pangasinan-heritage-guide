// Widget tests for the main features: listing, search, category filter,
// favorites and the detail screen. Run with: flutter test
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:pangasinan_heritage_guide/main.dart';
import 'package:pangasinan_heritage_guide/services/favorites_store.dart';
import 'package:pangasinan_heritage_guide/state/favorites_controller.dart';

/// Starts the app with in-memory favorites (no real phone storage needed).
Future<FavoritesController> pumpApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.reset);

  final favorites = FavoritesController(MemoryFavoritesStore());
  await favorites.load();
  await tester.pumpWidget(HeritageApp(favorites: favorites));
  await tester.pumpAndSettle();
  return favorites;
}

/// Lets any snackbar finish so no timers are left running after a test.
Future<void> settleSnackBars(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 3));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Home screen lists all heritage sites', (tester) async {
    await pumpApp(tester);

    expect(find.text('Pangasinan Heritage Guide'), findsOneWidget);
    expect(find.text('Showing all 10 heritage sites'), findsOneWidget);
    expect(find.text('Hundred Islands National Park'), findsOneWidget);
  });

  testWidgets('Search filters sites by town name', (tester) async {
    await pumpApp(tester);

    await tester.enterText(find.byType(SearchBar), 'Bolinao');
    await tester.pumpAndSettle();

    expect(find.text('Showing 5 of 10 heritage sites'), findsOneWidget);
    expect(find.text('Hundred Islands National Park'), findsNothing);
  });

  testWidgets('Search with no match shows an empty state', (tester) async {
    await pumpApp(tester);

    await tester.enterText(find.byType(SearchBar), 'zzz');
    await tester.pumpAndSettle();

    expect(find.text('No sites found'), findsOneWidget);
  });

  testWidgets('Category chip shows only that category', (tester) async {
    await pumpApp(tester);

    final religiousChip = find.widgetWithText(FilterChip, 'Religious');
    await tester.ensureVisible(religiousChip);
    await tester.pumpAndSettle();
    await tester.tap(religiousChip);
    await tester.pumpAndSettle();

    expect(find.text('Showing 2 of 10 heritage sites'), findsOneWidget);
    expect(find.text('Minor Basilica of Our Lady of Manaoag'), findsOneWidget);
  });

  testWidgets('Saving a favorite shows it on the Favorites tab', (tester) async {
    final favorites = await pumpApp(tester);

    await tester.tap(find.byTooltip('Add Hundred Islands National Park to favorites'));
    await tester.pumpAndSettle();
    expect(favorites.favorites.length, 1);

    await tester.tap(find.widgetWithText(NavigationDestination, 'Favorites'));
    await tester.pumpAndSettle();

    expect(find.text('No favorites yet'), findsNothing);
    expect(find.text('Hundred Islands National Park'), findsOneWidget);
    await settleSnackBars(tester);
  });

  testWidgets('Favorites tab shows an empty state at first', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.widgetWithText(NavigationDestination, 'Favorites'));
    await tester.pumpAndSettle();

    expect(find.text('No favorites yet'), findsOneWidget);
  });

  testWidgets('Tapping a card opens the detail screen', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.text('Hundred Islands National Park'));
    await tester.pumpAndSettle();

    expect(find.text('Highlights'), findsOneWidget);
    expect(find.text('Best time to visit'), findsOneWidget);
    expect(find.text('Save to favorites'), findsOneWidget);
  });
}
