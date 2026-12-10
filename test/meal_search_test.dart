// ============================================================
// CHEF SHAIF BOOK - SEARCH FUNCTIONALITY TESTS
// FILE: test/meal_search_test.dart
//
// PURPOSE:
// 1. Test successful recipe searches.
// 2. Test searches that return no recipes.
// 3. Test special characters in search queries.
// 4. Test API error handling.
// 5. Test the Search Screen interface.
// 6. Test empty search input.
//
// FINAL EXAM:
// Search "EXAM CHANGE HERE" to find editable sections.
// ============================================================


// ============================================================
// SECTION 1: IMPORT REQUIRED PACKAGES
// ============================================================

// Converts sample JSON data into API response text.
import 'dart:convert';

// Flutter widgets.
import 'package:flutter/material.dart';

// Flutter testing tools.
import 'package:flutter_test/flutter_test.dart';

// HTTP request and response classes.
import 'package:http/http.dart' as http;

// MockClient simulates API responses without real internet.
import 'package:http/testing.dart';

// Import our actual recipe API service.
import 'package:recipe_explorer/services/meal_api.dart';

// Import our actual Search Screen.
import 'package:recipe_explorer/screens/search_screen.dart';


// ============================================================
// SECTION 2: START TESTS
// ============================================================

void main() {

  // ==========================================================
  // SECTION 3: SEARCH API TESTS
  // ==========================================================

  group('Recipe Search API Tests', () {

    // ========================================================
    // TEST 1: SUCCESSFUL RECIPE SEARCH
    //
    // PURPOSE:
    // Verify that searching for chicken returns recipe data.
    // ========================================================

    test('Search returns matching recipes', () async {

      // EXAM CHANGE HERE:
      // Change the sample recipe name or ID.

      final mockClient = MockClient((request) async {

        // Confirm that the correct API endpoint is used.
        expect(
          request.url.path,
          '/api/json/v1/1/search.php',
        );

        // Confirm that our search query is correct.
        expect(
          request.url.queryParameters['s'],
          'chicken',
        );

        // Simulate a successful response from TheMealDB.
        return http.Response(
          jsonEncode({
            'meals': [
              {
                'idMeal': '52772',
                'strMeal': 'Chicken Curry',
                'strMealThumb':
                    'https://example.com/chicken.jpg',
                'strCategory': 'Chicken',
                'strArea': 'Indian',
                'strInstructions':
                    'Cook chicken with spices.',
              },
            ],
          }),
          200,
        );
      });

      // Use our fake HTTP client instead of the internet.
      await http.runWithClient(() async {

        // Create our actual API service.
        final api = MealApi();

        // Search for chicken recipes.
        final results = await api.searchMeals('chicken');

        // Verify that exactly one recipe was returned.
        expect(results.length, 1);

        // Verify the recipe's information.
        expect(results.first.id, '52772');

        expect(results.first.name, 'Chicken Curry');

        expect(results.first.category, 'Chicken');

      }, () => mockClient);
    });


    // ========================================================
    // TEST 2: NO MATCHING RECIPES
    //
    // PURPOSE:
    // TheMealDB may return null when no recipes match.
    //
    // Our API service should return an empty list.
    // ========================================================

    test('Search returns an empty list when no meals exist',
        () async {

      // Create a fake API response.
      final mockClient = MockClient((request) async {

        return http.Response(
          jsonEncode({
            'meals': null,
          }),
          200,
        );
      });

      await http.runWithClient(() async {

        final api = MealApi();

        // EXAM CHANGE HERE:
        // Change the search text to another fake recipe.
        final results = await api.searchMeals(
          'unknownrecipe12345',
        );

        // No recipes should be returned.
        expect(results, isEmpty);

      }, () => mockClient);
    });


    // ========================================================
    // TEST 3: SPECIAL CHARACTERS IN SEARCH
    //
    // PURPOSE:
    // Verify that spaces and symbols are handled correctly.
    // ========================================================

    test('Search correctly encodes special characters',
        () async {

      final mockClient = MockClient((request) async {

        // Check that our original search text survives
        // URL encoding and decoding.
        expect(
          request.url.queryParameters['s'],
          'fish & chips',
        );

        // Return an empty successful response.
        return http.Response(
          jsonEncode({
            'meals': [],
          }),
          200,
        );
      });

      await http.runWithClient(() async {

        final api = MealApi();

        // EXAM CHANGE HERE:
        // Try another search query with symbols.
        final results = await api.searchMeals(
          'fish & chips',
        );

        expect(results, isEmpty);

      }, () => mockClient);
    });


    // ========================================================
    // TEST 4: API ERROR HANDLING
    //
    // PURPOSE:
    // Verify that the API service reports server errors.
    // ========================================================

    test('Search throws an exception when API fails',
        () async {

      // Simulate a server error.
      final mockClient = MockClient((request) async {

        return http.Response(
          'Server temporarily unavailable',
          503,
        );
      });

      await http.runWithClient(() async {

        final api = MealApi();

        // Searching should now throw an exception.
        await expectLater(
          api.searchMeals('pasta'),
          throwsException,
        );

      }, () => mockClient);
    });

  });


  // ==========================================================
  // SECTION 4: SEARCH SCREEN WIDGET TESTS
  // ==========================================================

  group('Search Screen Widget Tests', () {

    // ========================================================
    // TEST 5: SEARCH SCREEN INTERFACE
    //
    // PURPOSE:
    // Verify that the Search Screen appears correctly.
    // ========================================================

    testWidgets('Search screen displays correctly',
        (WidgetTester tester) async {

      // Load our actual Search Screen.
      await tester.pumpWidget(
        const MaterialApp(
          home: SearchScreen(),
        ),
      );

      // Check the screen title.
      expect(
        find.text('Search Recipes'),
        findsOneWidget,
      );

      // Check that the search input exists.
      expect(
        find.byType(TextField),
        findsOneWidget,
      );

      // Check the initial instruction message.
      expect(
        find.text('Search for your favorite recipes!'),
        findsOneWidget,
      );
    });


    // ========================================================
    // TEST 6: EMPTY SEARCH INPUT
    //
    // PURPOSE:
    // Verify that a blank search does not start loading.
    // ========================================================

    testWidgets('Empty search keeps the initial message',
        (WidgetTester tester) async {

      // Open the Search Screen.
      await tester.pumpWidget(
        const MaterialApp(
          home: SearchScreen(),
        ),
      );

      // EXAM CHANGE HERE:
      // Try an empty string or spaces.
      await tester.enterText(
        find.byType(TextField),
        '   ',
      );

      // Press the search arrow.
      await tester.tap(
        find.byIcon(Icons.arrow_forward),
      );

      // Rebuild the screen after the button press.
      await tester.pump();

      // The initial message should still appear.
      expect(
        find.text('Search for your favorite recipes!'),
        findsOneWidget,
      );

      // The app should not display a loading indicator.
      expect(
        find.byType(CircularProgressIndicator),
        findsNothing,
      );
    });

  });

}