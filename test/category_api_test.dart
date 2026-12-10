// ============================================================
// CHEF SHAIF BOOK - CATEGORY API TESTS
// FILE: test/category_api_test.dart
//
// PURPOSE:
// 1. Verify that food categories load correctly.
// 2. Check that missing categories return an empty list.
// 3. Verify that filtering meals by category works.
// 4. Check error handling when the API fails.
//
// EXAM CHANGE HERE:
// You can change the sample categories and meal names.
// ============================================================

// SECTION 1: IMPORT REQUIRED PACKAGES

// Converts Dart maps into JSON response text.
import 'dart:convert';

// Provides HTTP request and response functionality.
import 'package:http/http.dart' as http;

// Creates a fake API connection for testing.
import 'package:http/testing.dart';

// Flutter's automated testing package.
import 'package:flutter_test/flutter_test.dart';

// Import the actual API service from our application.
import 'package:recipe_explorer/services/meal_api.dart';


// SECTION 2: START THE TESTS

void main() {

  group('Category API Tests', () {

    // ========================================================
    // TEST 1: FETCH FOOD CATEGORIES
    // ========================================================

    test('Fetch food categories successfully', () async {

      // EXAM CHANGE HERE:
      // Change the category information to test other data.

      final mockClient = MockClient((request) async {

        // Verify that the correct API endpoint was requested.
        expect(
          request.url.path,
          '/api/json/v1/1/categories.php',
        );

        // Return a fake successful API response.
        return http.Response(
          jsonEncode({
            'categories': [
              {
                'idCategory': '11',
                'strCategory': 'Vegan',
                'strCategoryThumb':
                    'https://example.com/vegan.jpg',
                'strCategoryDescription':
                    'Recipes made without animal products',
              },
            ],
          }),
          200,
        );
      });

      // Use the mock client instead of real internet.
      await http.runWithClient(() async {

        final api = MealApi();

        // Call our existing category API method.
        final categories = await api.fetchCategories();

        // Verify that one category was returned.
        expect(categories.length, 1);

        // Verify the information.
        expect(categories.first.id, '11');
        expect(categories.first.name, 'Vegan');
        expect(
          categories.first.description,
          'Recipes made without animal products',
        );

      }, () => mockClient);
    });


    // ========================================================
    // TEST 2: EMPTY CATEGORY RESPONSE
    // ========================================================

    test('Handle an empty category list', () async {

      final mockClient = MockClient((request) async {

        // The API returns no categories.
        return http.Response(
          jsonEncode({'categories': null}),
          200,
        );
      });

      await http.runWithClient(() async {

        final api = MealApi();

        final categories = await api.fetchCategories();

        // The app should return an empty list.
        expect(categories, isEmpty);

      }, () => mockClient);
    });


    // ========================================================
    // TEST 3: FILTER MEALS BY CATEGORY
    // ========================================================

    test('Fetch meals belonging to a selected category',
        () async {

      final mockClient = MockClient((request) async {

        // Check the category filtering endpoint.
        expect(
          request.url.path,
          '/api/json/v1/1/filter.php',
        );

        // EXAM CHANGE HERE:
        // Verify the selected category name.
        expect(
          request.url.queryParameters['c'],
          'Chicken',
        );

        // Return sample meals.
        return http.Response(
          jsonEncode({
            'meals': [
              {
                'idMeal': '52772',
                'strMeal': 'Chicken Curry',
                'strMealThumb':
                    'https://example.com/chicken.jpg',
              },
            ],
          }),
          200,
        );
      });

      await http.runWithClient(() async {

        final api = MealApi();

        // Fetch Chicken recipes.
        final meals = await api.fetchMealsByCategory(
          'Chicken',
        );

        // Verify the returned recipe.
        expect(meals.length, 1);
        expect(meals.first.id, '52772');
        expect(meals.first.name, 'Chicken Curry');

      }, () => mockClient);
    });


    // ========================================================
    // TEST 4: CATEGORY API ERROR
    // ========================================================

    test('Report an error when category API fails',
        () async {

      final mockClient = MockClient((request) async {

        // Simulate a server error.
        return http.Response(
          'Service unavailable',
          503,
        );
      });

      await http.runWithClient(() async {

        final api = MealApi();

        // The method should throw an exception.
        await expectLater(
          api.fetchCategories(),
          throwsException,
        );

      }, () => mockClient);
    });

  });
}