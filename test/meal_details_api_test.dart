// ============================================================
// CHEF SHAIF BOOK - RECIPE DETAILS API TESTS
// FILE: test/meal_details_api_test.dart
//
// PURPOSE:
// 1. Verify that complete meal details load correctly.
// 2. Check ingredient and measurement information.
// 3. Verify how the app handles an unknown recipe.
// 4. Verify error handling when the server fails.
//
// EXAM CHANGE HERE:
// Change the recipe ID, ingredient names, or measurements
// to practice testing different recipes.
// ============================================================


// SECTION 1: IMPORT REQUIRED PACKAGES

// Converts Dart data into JSON.
import 'dart:convert';

// Provides HTTP functionality.
import 'package:http/http.dart' as http;

// Allows fake HTTP responses.
import 'package:http/testing.dart';

// Flutter automated testing tools.
import 'package:flutter_test/flutter_test.dart';

// Import our existing Meal API service.
import 'package:recipe_explorer/services/meal_api.dart';


// SECTION 2: MAIN TEST FUNCTION

void main() {

  group('Meal Details API Tests', () {


    // ========================================================
    // TEST 1: LOAD COMPLETE RECIPE DETAILS
    // ========================================================

    test('Fetch complete meal details successfully',
        () async {

      final mockClient = MockClient((request) async {

        // Verify that the recipe-details endpoint is used.
        expect(
          request.url.path,
          '/api/json/v1/1/lookup.php',
        );

        // EXAM CHANGE HERE:
        // Change the expected recipe ID if needed.
        expect(
          request.url.queryParameters['i'],
          '52772',
        );

        // Return sample recipe details.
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
                    'Cook the chicken with spices.',

                // EXAM CHANGE HERE:
                // Change ingredients and measurements here.
                'strIngredient1': 'Chicken',
                'strMeasure1': '500g',

                'strIngredient2': 'Salt',
                'strMeasure2': '1 tsp',

                'strIngredient3': '',
                'strMeasure3': '',
              },
            ],
          }),
          200,
        );
      });

      await http.runWithClient(() async {

        // Create our existing API service.
        final api = MealApi();

        // Request the sample meal.
        final meal = await api.fetchMealDetails(
          '52772',
        );

        // Verify the recipe information.
        expect(meal.id, '52772');

        expect(meal.name, 'Chicken Curry');

        expect(meal.category, 'Chicken');

        expect(meal.area, 'Indian');

        expect(
          meal.instructions,
          'Cook the chicken with spices.',
        );

        // Verify ingredients.
        expect(meal.ingredients.length, 2);

        expect(
          meal.ingredients[0],
          '500g Chicken',
        );

        expect(
          meal.ingredients[1],
          '1 tsp Salt',
        );

      }, () => mockClient);
    });


    // ========================================================
    // TEST 2: UNKNOWN RECIPE ID
    //
    // PURPOSE:
    // The app should report that the meal does not exist.
    // ========================================================

    test('Handle a recipe that does not exist',
        () async {

      final mockClient = MockClient((request) async {

        // Simulate a valid response with no meals.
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
        // Change this fake meal ID.
        await expectLater(
          api.fetchMealDetails('999999'),
          throwsA(
            isA<Exception>().having(
              (error) => error.toString(),
              'message',
              contains('Meal not found'),
            ),
          ),
        );

      }, () => mockClient);
    });


    // ========================================================
    // TEST 3: SERVER ERROR
    //
    // PURPOSE:
    // Verify that server failures are handled.
    // ========================================================

    test('Handle server errors during recipe loading',
        () async {

      final mockClient = MockClient((request) async {

        // Simulate an API server failure.
        return http.Response(
          'Internal Server Error',
          500,
        );
      });

      await http.runWithClient(() async {

        final api = MealApi();

        // Loading the recipe should throw an exception.
        await expectLater(
          api.fetchMealDetails('52772'),
          throwsException,
        );

      }, () => mockClient);
    });

  });
}