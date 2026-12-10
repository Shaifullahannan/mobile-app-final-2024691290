// ============================================================
// CHEF SHAIF BOOK - NAVIGATION WIDGET TESTS
// FILE: test/navigation_test.dart
//
// PURPOSE:
// 1. Verify the initial Home screen.
// 2. Test navigation to Search.
// 3. Test navigation to Favorites.
// 4. Test switching between navigation tabs.
// 5. Test refreshing Favorites by selecting its tab again.
// 6. Test opening and closing the About Me screen.
//
// FINAL EXAM:
// Search "EXAM CHANGE HERE" to locate important test sections.
// ============================================================


// ============================================================
// SECTION 1: IMPORT REQUIRED PACKAGES
// ============================================================

// Flutter Material widgets, including BottomNavigationBar.
import 'package:flutter/material.dart';

// Flutter's automated widget testing tools.
import 'package:flutter_test/flutter_test.dart';

// SharedPreferences lets us use empty test storage.
// This does not modify favorites saved on your phone.
import 'package:shared_preferences/shared_preferences.dart';

// Import our application's main widget.
import 'package:recipe_explorer/main.dart';

// Import the actual screens so we can identify them in tests.
import 'package:recipe_explorer/screens/home_screen.dart';
import 'package:recipe_explorer/screens/search_screen.dart';
import 'package:recipe_explorer/screens/favorites_screen.dart';
import 'package:recipe_explorer/screens/about_screen.dart';


// ============================================================
// SECTION 2: START TESTING
// ============================================================

void main() {

  // Initialize the Flutter test environment.
  TestWidgetsFlutterBinding.ensureInitialized();

  // Start every test with empty simulated favorites storage.
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });


  // ==========================================================
  // SECTION 3: GROUP NAVIGATION TESTS
  // ==========================================================

  group('Main Navigation Tests', () {


    // ========================================================
    // TEST 1: APPLICATION STARTS ON HOME
    //
    // PURPOSE:
    // The Home tab should be selected when the app opens.
    //
    // EXAM CHANGE HERE:
    // If you change the default tab in main.dart,
    // update the expected index below.
    // ========================================================

    testWidgets(
      'Application starts on the Home tab',
      (WidgetTester tester) async {

        // Open our actual Flutter application.
        await tester.pumpWidget(
          const RecipeExplorerApp(),
        );

        // Find the bottom navigation bar.
        final navigation = tester.widget<BottomNavigationBar>(
          find.byType(BottomNavigationBar),
        );

        // Our application should contain three tabs.
        expect(navigation.items.length, 3);

        // EXAM CHANGE HERE:
        // Index 0 represents Home.
        expect(navigation.currentIndex, 0);

        // Verify that the Home screen is displayed.
        expect(
          find.byType(HomeScreen),
          findsOneWidget,
        );
      },
    );


    // ========================================================
    // TEST 2: NAVIGATE TO SEARCH
    //
    // PURPOSE:
    // Clicking Search should display the Search screen.
    // ========================================================

    testWidgets(
      'Search tab opens correctly',
      (WidgetTester tester) async {

        // Launch the application.
        await tester.pumpWidget(
          const RecipeExplorerApp(),
        );

        // EXAM CHANGE HERE:
        // Change this label if you rename the Search tab.
        await tester.tap(
          find.text('Search'),
        );

        // Rebuild the interface after tapping.
        await tester.pump();

        // Verify that SearchScreen is displayed.
        expect(
          find.byType(SearchScreen),
          findsOneWidget,
        );

        // Verify the Search screen title.
        expect(
          find.text('Search Recipes'),
          findsOneWidget,
        );

        // Check that the Search tab is selected.
        final navigation = tester.widget<BottomNavigationBar>(
          find.byType(BottomNavigationBar),
        );

        expect(navigation.currentIndex, 1);
      },
    );


    // ========================================================
    // TEST 3: NAVIGATE TO FAVORITES
    //
    // PURPOSE:
    // Clicking Favorites should display saved recipes.
    //
    // The mock storage is empty, so the screen should
    // display the empty Favorites message.
    // ========================================================

    testWidgets(
      'Favorites tab opens correctly',
      (WidgetTester tester) async {

        // Launch the application.
        await tester.pumpWidget(
          const RecipeExplorerApp(),
        );

        // Tap the Favorites navigation item.
        await tester.tap(
          find.text('Favorites'),
        );

        // Allow the screen and its local storage request
        // to finish updating.
        await tester.pumpAndSettle();

        // Verify that FavoritesScreen is displayed.
        expect(
          find.byType(FavoritesScreen),
          findsOneWidget,
        );

        // Verify the page title.
        expect(
          find.text('My Favorites'),
          findsOneWidget,
        );

        // Verify the empty Favorites message.
        expect(
          find.text('No favorite recipes yet!'),
          findsOneWidget,
        );

        // Verify that Favorites is the selected tab.
        final navigation = tester.widget<BottomNavigationBar>(
          find.byType(BottomNavigationBar),
        );

        expect(navigation.currentIndex, 2);
      },
    );


    // ========================================================
    // TEST 4: SWITCH BETWEEN MULTIPLE SCREENS
    //
    // PURPOSE:
    // Users should be able to navigate freely between
    // Home, Search, and Favorites.
    // ========================================================

    testWidgets(
      'Users can switch between navigation tabs',
      (WidgetTester tester) async {

        // Open the application.
        await tester.pumpWidget(
          const RecipeExplorerApp(),
        );

        // STEP A: Open Search.
        await tester.tap(find.text('Search'));
        await tester.pump();

        expect(
          find.byType(SearchScreen),
          findsOneWidget,
        );

        // STEP B: Return to Home.
        await tester.tap(find.text('Home'));
        await tester.pump();

        expect(
          find.byType(HomeScreen),
          findsOneWidget,
        );

        // STEP C: Open Favorites.
        await tester.tap(find.text('Favorites'));
        await tester.pump();

        expect(
          find.byType(FavoritesScreen),
          findsOneWidget,
        );
      },
    );


    // ========================================================
    // TEST 5: REFRESH FAVORITES
    //
    // PURPOSE:
    // In main.dart, the Favorites screen gets a new key
    // every time the Favorites tab is selected.
    //
    // This ensures that Favorites can reload saved recipes.
    //
    // EXAM CHANGE HERE:
    // If you modify the refresh mechanism in main.dart,
    // update this test accordingly.
    // ========================================================

    testWidgets(
      'Selecting Favorites again refreshes its widget',
      (WidgetTester tester) async {

        // Open the application.
        await tester.pumpWidget(
          const RecipeExplorerApp(),
        );

        // Select Favorites for the first time.
        await tester.tap(find.text('Favorites'));
        await tester.pump();

        // Read the key of the current Favorites widget.
        final firstKey = tester
            .widget<FavoritesScreen>(
              find.byType(FavoritesScreen),
            )
            .key;

        // Tap Favorites again.
        await tester.tap(find.text('Favorites'));
        await tester.pump();

        // Read the new widget key.
        final secondKey = tester
            .widget<FavoritesScreen>(
              find.byType(FavoritesScreen),
            )
            .key;

        // Verify that the key changed.
        // A different key makes Flutter create a fresh widget.
        expect(secondKey, isNot(firstKey));
      },
    );


    // ========================================================
    // TEST 6: OPEN AND CLOSE ABOUT ME
    //
    // PURPOSE:
    // Verify that the About Me button opens the About screen
    // and that Back returns the user to Home.
    // ========================================================

    testWidgets(
      'About Me screen opens and returns to Home',
      (WidgetTester tester) async {

        // Launch the application.
        await tester.pumpWidget(
          const RecipeExplorerApp(),
        );

        // Find the About Me button using its tooltip.
        await tester.tap(
          find.byTooltip('About Me'),
        );

        // Wait for the screen transition to finish.
        await tester.pumpAndSettle();

        // Verify that AboutScreen is displayed.
        expect(
          find.byType(AboutScreen),
          findsOneWidget,
        );

        // Verify the About screen title.
        expect(
          find.text('About Me'),
          findsOneWidget,
        );

        // Go back to the previous screen.
        await tester.pageBack();

        // Wait for the return transition.
        await tester.pumpAndSettle();

        // Verify that Home is visible again.
        expect(
          find.byType(HomeScreen),
          findsOneWidget,
        );
      },
    );

  });
}