// ==========================================================
// RECIPE EXPLORER APP - FAVORITES STORAGE
// FILE: lib/services/favorites_storage.dart
//
// PURPOSE:
// 1. Save favorite meal IDs on the device.
// 2. Read previously saved favorite meal IDs.
// 3. Add new meals to Favorites.
// 4. Remove meals from Favorites.
// 5. Check whether a meal is already a favorite.
//
// PACKAGE USED:
// shared_preferences
//
// FINAL EXAM:
// Search for "EXAM CHANGE HERE" to find sections
// that may need modification.
// ==========================================================


// ==========================================================
// SECTION 1: IMPORT REQUIRED PACKAGE
// ==========================================================

// Import shared_preferences to save data locally.
import 'package:shared_preferences/shared_preferences.dart';


// ==========================================================
// SECTION 2: CREATE FAVORITES STORAGE CLASS
// ==========================================================

// This class contains methods for managing favorite meals.
class FavoritesStorage {

  // ========================================================
  // SECTION 3: STORAGE KEY
  //
  // EXAM CHANGE HERE:
  // This key identifies our saved Favorites list.
  //
  // IMPORTANT:
  // If you change this key after saving favorites,
  // the old saved list will no longer be found.
  // ========================================================

  static const String favoritesKey = 'favorite_meals';


  // ========================================================
  // SECTION 4: GET SAVED FAVORITES
  //
  // PURPOSE:
  // Retrieve the list of favorite meal IDs.
  //
  // EXAM CHANGE HERE:
  // Modify how favorite IDs are retrieved.
  // ========================================================

  static Future<List<String>> getFavorites() async {

    // Get access to local device preferences.
    final prefs = await SharedPreferences.getInstance();

    // Read the saved list using our storage key.
    // If nothing has been saved, return an empty list.
    final favorites = prefs.getStringList(favoritesKey) ?? [];

    // Return the saved favorite IDs.
    return favorites;
  }


  // ========================================================
  // SECTION 5: ADD A MEAL TO FAVORITES
  //
  // PURPOSE:
  // Save a new meal ID.
  //
  // EXAM CHANGE HERE:
  // Modify how meals are added to Favorites.
  // ========================================================

  static Future<void> addFavorite(String mealId) async {

    // Get access to local preferences.
    final prefs = await SharedPreferences.getInstance();

    // Load the existing favorite IDs.
    final favorites = await getFavorites();

    // Avoid saving the same meal more than once.
    if (!favorites.contains(mealId)) {

      // Add the new meal ID to the list.
      favorites.add(mealId);

      // Save the updated list on the device.
      final saved = await prefs.setStringList(
        favoritesKey,
        favorites,
      );

      // Report a storage failure to the calling screen.
      if (!saved) {
        throw Exception('Failed to save favorite');
      }
    }
  }


  // ========================================================
  // SECTION 6: REMOVE A MEAL FROM FAVORITES
  //
  // PURPOSE:
  // Delete an existing favorite meal ID.
  //
  // EXAM CHANGE HERE:
  // Modify how favorite meals are removed.
  // ========================================================

  static Future<void> removeFavorite(String mealId) async {

    // Get access to local preferences.
    final prefs = await SharedPreferences.getInstance();

    // Get the existing saved favorite IDs.
    final favorites = await getFavorites();

    // Remove the selected meal ID.
    favorites.remove(mealId);

    // Save the updated list.
    final saved = await prefs.setStringList(
      favoritesKey,
      favorites,
    );

    // Report a failure if the list could not be saved.
    if (!saved) {
      throw Exception('Failed to remove favorite');
    }
  }


  // ========================================================
  // SECTION 7: CHECK FAVORITE STATUS
  //
  // PURPOSE:
  // Check whether a meal is already saved.
  //
  // EXAM CHANGE HERE:
  // Modify how favorite status is checked.
  // ========================================================

  static Future<bool> isFavorite(String mealId) async {

    // Load the list of saved meal IDs.
    final favorites = await getFavorites();

    // Return true if this meal ID is in the list.
    // Otherwise, return false.
    return favorites.contains(mealId);
  }


  // ========================================================
  // SECTION 8: TOGGLE FAVORITE
  //
  // PURPOSE:
  // Add a meal if it is not saved.
  // Remove it if it is already saved.
  //
  // EXAM CHANGE HERE:
  // Modify the heart button's saving behavior.
  // ========================================================

  static Future<void> toggleFavorite(String mealId) async {

    // Check whether the meal is already a favorite.
    final alreadyFavorite = await isFavorite(mealId);

    // If already saved, remove it.
    if (alreadyFavorite) {

      await removeFavorite(mealId);

    } else {

      // Otherwise, save the meal.
      await addFavorite(mealId);
    }
  }
}