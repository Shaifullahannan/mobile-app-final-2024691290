// ============================================================
// CHEF SHAIF BOOK - MEAL MODEL UNIT TESTS
// FILE: test/meal_model_test.dart
//
// PURPOSE:
// 1. Test conversion of recipe JSON into a Meal object.
// 2. Check ingredient and measurement parsing.
// 3. Check how missing information is handled.
//
// FINAL EXAM:
// Search "EXAM CHANGE HERE" to find editable test data.
// ============================================================


// Import Flutter's testing library.
import 'package:flutter_test/flutter_test.dart';

// Import the Meal model from our Flutter application.
import 'package:recipe_explorer/models/meal.dart';


// All tests start from the main() function.
void main() {

  // Group related Meal model tests together.
  group('Meal Model Tests', () {

    // ========================================================
    // TEST 1: CHECK NORMAL RECIPE INFORMATION
    // ========================================================

    test('Meal model converts JSON correctly', () {

      // EXAM CHANGE HERE:
      // This is sample information similar to TheMealDB API.

      final json = <String, dynamic>{
        'idMeal': '52772',

        'strMeal': 'Chicken Curry',

        'strMealThumb': 'https://example.com/chicken.jpg',

        'strCategory': 'Chicken',

        'strArea': 'Indian',

        'strInstructions': 'Cook chicken with spices.',

        'strIngredient1': 'Chicken',

        'strMeasure1': '500g',

        'strIngredient2': 'Salt',

        'strMeasure2': '1 tsp',
      };

      // Convert JSON into a Meal object.
      final meal = Meal.fromJson(json);

      // Check that the recipe ID is correct.
      expect(meal.id, '52772');

      // Check the recipe name.
      expect(meal.name, 'Chicken Curry');

      // Check the recipe image.
      expect(
        meal.image,
        'https://example.com/chicken.jpg',
      );

      // Check category.
      expect(meal.category, 'Chicken');

      // Check the recipe's country.
      expect(meal.area, 'Indian');

      // Check cooking instructions.
      expect(
        meal.instructions,
        'Cook chicken with spices.',
      );

      // Check ingredients and their measurements.
      expect(
        meal.ingredients,
        ['500g Chicken', '1 tsp Salt'],
      );
    });


    // ========================================================
    // TEST 2: CHECK INGREDIENT PARSING
    // ========================================================

    test('Meal model handles ingredients correctly', () {

      // EXAM CHANGE HERE:
      // Change ingredient names and measurements here.

      final json = <String, dynamic>{
        'idMeal': '100',

        'strMeal': 'Simple Pasta',

        'strIngredient1': 'Pasta',

        'strMeasure1': '200g',

        'strIngredient2': 'Garlic',

        'strMeasure2': '2 cloves',

        // Empty ingredients should not be added.
        'strIngredient3': '',

        'strMeasure3': '',

        // Ingredient without a measurement.
        'strIngredient4': 'Pepper',

        'strMeasure4': '',
      };

      // Convert JSON into a Meal object.
      final meal = Meal.fromJson(json);

      // Confirm that three ingredients were collected.
      expect(meal.ingredients.length, 3);

      // Confirm their values.
      expect(meal.ingredients[0], '200g Pasta');

      expect(meal.ingredients[1], '2 cloves Garlic');

      expect(meal.ingredients[2], 'Pepper');
    });


    // ========================================================
    // TEST 3: CHECK MISSING INFORMATION
    // ========================================================

    test('Meal model handles missing JSON fields', () {

      // Create an empty JSON object.
      final json = <String, dynamic>{};

      // Convert the empty JSON into a Meal object.
      final meal = Meal.fromJson(json);

      // Missing recipe information becomes empty strings.
      expect(meal.id, '');

      expect(meal.name, '');

      expect(meal.image, '');

      expect(meal.category, '');

      expect(meal.area, '');

      expect(meal.instructions, '');

      // No ingredients should be available.
      expect(meal.ingredients, isEmpty);
    });

  });
}