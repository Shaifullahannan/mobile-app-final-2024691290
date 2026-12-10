// ============================================================
// CHEF SHAIF BOOK - FAVORITES STORAGE UNIT TESTS
// FILE: test/favorites_storage_test.dart
//
// PURPOSE:
// 1. Test saving favorite recipes.
// 2. Test retrieving saved recipes.
// 3. Test removing favorite recipes.
// 4. Test preventing duplicate favorites.
// 5. Test checking favorite status.
// 6. Test the toggle favorite functionality.
//
// FINAL EXAM:
// Search "EXAM CHANGE HERE" for editable test sections.
// ============================================================


// ============================================================
// SECTION 1: IMPORT REQUIRED PACKAGES
// ============================================================

// Flutter testing library.
import 'package:flutter_test/flutter_test.dart';

// SharedPreferences allows us to simulate local storage.
import 'package:shared_preferences/shared_preferences.dart';

// Import our actual Favorites Storage service.
import 'package:recipe_explorer/services/favorites_storage.dart';


// ============================================================
// SECTION 2: MAIN TEST FUNCTION
// ============================================================

void main() {

  // Initialize Flutter's testing environment.
  TestWidgetsFlutterBinding.ensureInitialized();


  // ==========================================================
  // SECTION 3: PREPARE TEST STORAGE
  //
  // PURPOSE:
  // Start every test with empty simulated storage.
  //
  // EXAM CHANGE HERE:
  // You can change the initial test data.
  // ==========================================================

  setUp(() {

    // Creates fresh mock preferences for each test.
    // This avoids using the phone's real saved favorites.
    SharedPreferences.setMockInitialValues({});
  });


  // ==========================================================
  // SECTION 4: GROUP FAVORITES TESTS
  // ==========================================================

  group('Favorites Storage Tests', () {


    // ========================================================
    // TEST 1: EMPTY FAVORITES
    //
    // PURPOSE:
    // Verify that no favorites are returned initially.
    // ========================================================

    test('Favorites list is initially empty', () async {

      // Retrieve saved favorite meal IDs.
      final favorites = await FavoritesStorage.getFavorites();

      // Check that the list contains no meals.
      expect(favorites, isEmpty);
    });


    // ========================================================
    // TEST 2: ADD A FAVORITE
    //
    // EXAM CHANGE HERE:
    // Change the meal ID to test another recipe.
    // ========================================================

    test('Add a meal to Favorites', () async {

      // Example meal ID from TheMealDB.
      const mealId = '52772';

      // Save the selected meal.
      await FavoritesStorage.addFavorite(mealId);

      // Retrieve the updated favorites.
      final favorites = await FavoritesStorage.getFavorites();

      // Verify that the meal was saved.
      expect(favorites.contains(mealId), true);

      // Verify that exactly one meal was saved.
      expect(favorites.length, 1);
    });


    // ========================================================
    // TEST 3: PREVENT DUPLICATE FAVORITES
    //
    // PURPOSE:
    // The same recipe should not be saved twice.
    // ========================================================

    test('Prevent duplicate favorite meals', () async {

      // Example meal ID.
      const mealId = '52772';

      // Add the same meal twice.
      await FavoritesStorage.addFavorite(mealId);

      await FavoritesStorage.addFavorite(mealId);

      // Read the saved favorites.
      final favorites = await FavoritesStorage.getFavorites();

      // Only one copy should exist.
      expect(favorites.length, 1);

      expect(favorites.first, mealId);
    });


    // ========================================================
    // TEST 4: REMOVE A FAVORITE
    //
    // PURPOSE:
    // Verify that saved recipes can be removed.
    // ========================================================

    test('Remove a meal from Favorites', () async {

      // Example meal ID.
      const mealId = '52772';

      // First save the recipe.
      await FavoritesStorage.addFavorite(mealId);

      // Remove the saved recipe.
      await FavoritesStorage.removeFavorite(mealId);

      // Retrieve the updated list.
      final favorites = await FavoritesStorage.getFavorites();

      // Verify that the recipe is gone.
      expect(favorites.contains(mealId), false);

      // The list should now be empty.
      expect(favorites, isEmpty);
    });


    // ========================================================
    // TEST 5: CHECK FAVORITE STATUS
    //
    // PURPOSE:
    // Verify whether a meal is already saved.
    //
    // EXAM CHANGE HERE:
    // Change the meal ID to test another meal.
    // ========================================================

    test('Check favorite status correctly', () async {

      const mealId = '52874';

      // Before saving, favorite status should be false.
      expect(
        await FavoritesStorage.isFavorite(mealId),
        false,
      );

      // Save the recipe.
      await FavoritesStorage.addFavorite(mealId);

      // After saving, status should be true.
      expect(
        await FavoritesStorage.isFavorite(mealId),
        true,
      );
    });


    // ========================================================
    // TEST 6: TOGGLE FAVORITE
    //
    // PURPOSE:
    // First toggle adds a meal.
    // Second toggle removes the same meal.
    // ========================================================

    test('Toggle adds and removes a favorite', () async {

      const mealId = '52771';

      // First toggle should save the recipe.
      await FavoritesStorage.toggleFavorite(mealId);

      expect(
        await FavoritesStorage.isFavorite(mealId),
        true,
      );

      // Second toggle should remove the recipe.
      await FavoritesStorage.toggleFavorite(mealId);

      expect(
        await FavoritesStorage.isFavorite(mealId),
        false,
      );
    });


    // ========================================================
    // TEST 7: RETRIEVE PREVIOUSLY SAVED IDS
    //
    // PURPOSE:
    // Verify that multiple saved IDs can be read.
    // ========================================================

    test('Retrieve previously saved favorite IDs', () async {

      // EXAM CHANGE HERE:
      // Change the sample saved meal IDs.
      SharedPreferences.setMockInitialValues({
        FavoritesStorage.favoritesKey: [
          '52772',
          '52874',
        ],
      });

      // Retrieve the saved data.
      final favorites = await FavoritesStorage.getFavorites();

      // Verify that both IDs are returned correctly.
      expect(
        favorites,
        ['52772', '52874'],
      );
    });

  });
}