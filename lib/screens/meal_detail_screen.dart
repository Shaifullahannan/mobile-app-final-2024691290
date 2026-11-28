// ============================================================
// RECIPE EXPLORER - MEAL DETAIL SCREEN
// FILE: lib/screens/meal_detail_screen.dart
//
// PURPOSE:
// 1. Display the full recipe information.
// 2. Display ingredients and cooking instructions.
// 3. Allow users to add/remove recipes from Favorites.
// 4. Save Favorites using shared_preferences.
// 5. Handle loading and API errors.
//
// FINAL EXAM:
// Search "EXAM CHANGE HERE" to locate editable sections.
// ============================================================

// Import Flutter UI widgets.
import 'package:flutter/material.dart';

// Import our Meal model.
import '../models/meal.dart';

// Import our TheMealDB API service.
import '../services/meal_api.dart';

// Import the Favorites storage service.
import '../services/favorites_storage.dart';

// ============================================================
// SECTION 1: MEAL DETAIL SCREEN
// ============================================================

// StatefulWidget is necessary because the heart icon
// changes when users save or remove a favorite.
class MealDetailScreen extends StatefulWidget {
  // ID of the meal selected by the user.
  final String mealId;

  const MealDetailScreen({
    super.key,
    required this.mealId,
  });

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

// ============================================================
// SECTION 2: SCREEN STATE
// ============================================================

class _MealDetailScreenState extends State<MealDetailScreen> {
  // Create an instance of the API service.
  final MealApi api = MealApi();

  // Future will contain the full recipe information.
  late Future<Meal> mealDetails;

  // Tracks whether the selected recipe is a favorite.
  bool isFavorite = false;

  // Prevents repeated taps while saving a favorite.
  bool isSavingFavorite = false;

  // ==========================================================
  // SECTION 3: INITIALIZE THE SCREEN
  // ==========================================================

  @override
  void initState() {
    super.initState();

    // Retrieve the complete recipe using its meal ID.
    mealDetails = api.fetchMealDetails(widget.mealId);

    // Check whether this recipe is already saved.
    checkFavoriteStatus();
  }

  // ==========================================================
  // SECTION 4: CHECK FAVORITE STATUS
  //
  // EXAM CHANGE HERE:
  // Modify how the app checks saved recipes.
  // ==========================================================

  Future<void> checkFavoriteStatus() async {
    try {
      // Check local storage for the selected meal ID.
      final saved = await FavoritesStorage.isFavorite(
        widget.mealId,
      );

      // Do not update a screen that has been removed.
      if (!mounted) return;

      // Update the heart icon.
      setState(() {
        isFavorite = saved;
      });
    } catch (error) {
      // Check that this screen is still available.
      if (!mounted) return;

      // Inform the user if checking favorites fails.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not load favorite status.'),
        ),
      );
    }
  }

  // ==========================================================
  // SECTION 5: ADD OR REMOVE FAVORITE
  //
  // EXAM CHANGE HERE:
  // Modify what happens when the heart button is pressed.
  // ==========================================================

  Future<void> toggleFavorite() async {
    // Ignore repeated taps while saving.
    if (isSavingFavorite) return;

    // Disable the button during the storage operation.
    setState(() {
      isSavingFavorite = true;
    });

    try {
      // Add or remove the meal from local storage.
      await FavoritesStorage.toggleFavorite(widget.mealId);

      // Check that the screen is still visible.
      if (!mounted) return;

      // Read the updated favorite status.
      final updatedStatus = await FavoritesStorage.isFavorite(
        widget.mealId,
      );

      if (!mounted) return;

      // Update the heart icon and re-enable the button.
      setState(() {
        isFavorite = updatedStatus;
        isSavingFavorite = false;
      });

      // Display a confirmation message.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isFavorite
                ? 'Added to Favorites!'
                : 'Removed from Favorites!',
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (error) {
      if (!mounted) return;

      // Re-enable the button if saving failed.
      setState(() {
        isSavingFavorite = false;
      });

      // Display an error message.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to update Favorites. Please retry.'),
        ),
      );
    }
  }

  // ==========================================================
  // SECTION 6: RETRY RECIPE LOADING
  //
  // EXAM CHANGE HERE:
  // Modify how failed API requests are retried.
  // ==========================================================

  void retryLoading() {
    setState(() {
      // Request the recipe information again.
      mealDetails = api.fetchMealDetails(widget.mealId);
    });
  }

  // ==========================================================
  // SECTION 7: BUILD THE SCREEN
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ======================================================
      // SECTION 8: APP BAR AND FAVORITES BUTTON
      //
      // EXAM CHANGE HERE:
      // Change the title, heart color, or heart icon.
      // ======================================================

      appBar: AppBar(
        title: const Text('Recipe Details'),

        // Buttons displayed on the right side of the AppBar.
        actions: [
          IconButton(
            // Disable the button while saving.
            onPressed: isSavingFavorite ? null : toggleFavorite,

            // Filled heart means the meal is saved.
            // Outlined heart means the meal is not saved.
            icon: Icon(
              isFavorite
                  ? Icons.favorite
                  : Icons.favorite_border,

              // EXAM CHANGE HERE:
              // Change the favorite icon color.
              color: isFavorite ? Colors.red : null,
            ),

            tooltip: isFavorite
                ? 'Remove from Favorites'
                : 'Add to Favorites',
          ),
        ],
      ),

      // ======================================================
      // SECTION 9: LOAD RECIPE INFORMATION
      // ======================================================

      body: FutureBuilder<Meal>(
        // Future containing the recipe information.
        future: mealDetails,

        builder: (context, snapshot) {
          // ==================================================
          // LOADING STATE
          // ==================================================

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // ==================================================
          // ERROR STATE
          // ==================================================

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 60,
                    color: Colors.red,
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'Failed to load recipe details.',
                    style: TextStyle(fontSize: 18),
                  ),

                  const SizedBox(height: 15),

                  // Retry the API request.
                  ElevatedButton(
                    onPressed: retryLoading,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          // ==================================================
          // EMPTY STATE
          // ==================================================

          if (!snapshot.hasData) {
            return const Center(
              child: Text('Recipe not found.'),
            );
          }

          // Get the loaded Meal object.
          final meal = snapshot.data!;

          // ==================================================
          // SECTION 10: RECIPE INFORMATION
          // ==================================================

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                // ============================================
                // SECTION 11: RECIPE IMAGE
                //
                // EXAM CHANGE HERE:
                // Change image height or border radius.
                // ============================================

                ClipRRect(
                  borderRadius: BorderRadius.circular(15),

                  child: Image.network(
                    meal.image,

                    width: double.infinity,

                    // EXAM CHANGE HERE:
                    // Change the recipe image height.
                    height: 250,

                    fit: BoxFit.cover,

                    // Display an icon if the image fails.
                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox(
                        height: 250,
                        child: Center(
                          child: Icon(
                            Icons.restaurant,
                            size: 80,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),

                // ============================================
                // SECTION 12: RECIPE NAME
                //
                // EXAM CHANGE HERE:
                // Change the meal name's font size.
                // ============================================

                Text(
                  meal.name,

                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                // ============================================
                // SECTION 13: CATEGORY AND COUNTRY
                // ============================================

                Text(
                  'Category: ${meal.category}',
                  style: const TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 5),

                Text(
                  'Country: ${meal.area}',
                  style: const TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 25),

                // ============================================
                // SECTION 14: INGREDIENTS
                //
                // EXAM CHANGE HERE:
                // Change the ingredient heading or formatting.
                // ============================================

                const Text(
                  'Ingredients',

                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                // Display each ingredient with its measurement.
                ...meal.ingredients.map(
                  (ingredient) => Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4,
                    ),

                    child: Text(
                      '• $ingredient',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // ============================================
                // SECTION 15: COOKING INSTRUCTIONS
                //
                // EXAM CHANGE HERE:
                // Modify the heading or text appearance.
                // ============================================

                const Text(
                  'Cooking Instructions',

                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                // Display the cooking instructions from TheMealDB.
                Text(
                  meal.instructions,

                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}