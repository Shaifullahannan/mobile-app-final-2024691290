// ============================================================
// RECIPE EXPLORER - FAVORITES SCREEN
// FILE: lib/screens/favorites_screen.dart
//
// PURPOSE:
// 1. Read saved favorite meal IDs.
// 2. Fetch their information from TheMealDB.
// 3. Display saved recipes in a list.
// 4. Open the complete recipe when selected.
// 5. Handle loading, errors, and empty favorites.
//
// FINAL EXAM:
// Search "EXAM CHANGE HERE" to locate editable code.
// ============================================================

// Import Flutter UI widgets.
import 'package:flutter/material.dart';

// Import the Meal model.
import '../models/meal.dart';

// Import our TheMealDB API service.
import '../services/meal_api.dart';

// Import the local Favorites storage service.
import '../services/favorites_storage.dart';

// Import the recipe details screen.
import 'meal_detail_screen.dart';

// ============================================================
// SECTION 1: FAVORITES SCREEN
// ============================================================

// StatefulWidget is used because saved favorites can change.
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

// ============================================================
// SECTION 2: SCREEN STATE
// ============================================================

class _FavoritesScreenState extends State<FavoritesScreen> {
  // Create our API service.
  final MealApi api = MealApi();

  // Stores the future list of saved recipes.
  late Future<List<Meal>> favoriteMeals;

  // ==========================================================
  // SECTION 3: INITIALIZE FAVORITES
  // ==========================================================

  @override
  void initState() {
    super.initState();

    // Load favorite recipes when this screen is created.
    favoriteMeals = loadFavorites();
  }

  // ==========================================================
  // SECTION 4: LOAD SAVED FAVORITES
  //
  // EXAM CHANGE HERE:
  // Modify how saved recipes are retrieved.
  // ==========================================================

  Future<List<Meal>> loadFavorites() async {
    // Read all favorite meal IDs from local storage.
    final favoriteIds = await FavoritesStorage.getFavorites();

    // Create an empty list to store the complete meals.
    final List<Meal> meals = [];

    // Retrieve each saved recipe from TheMealDB.
    for (final mealId in favoriteIds) {
      // Request the full recipe using its meal ID.
      final meal = await api.fetchMealDetails(mealId);

      // Add the recipe to our list.
      meals.add(meal);
    }

    // Return all saved recipes.
    return meals;
  }

  // ==========================================================
  // SECTION 5: REFRESH FAVORITES
  //
  // EXAM CHANGE HERE:
  // Modify how Favorites are refreshed.
  // ==========================================================

  void refreshFavorites() {
    setState(() {
      // Read saved favorites again.
      favoriteMeals = loadFavorites();
    });
  }

  // ==========================================================
  // SECTION 6: BUILD FAVORITES SCREEN
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ======================================================
      // SECTION 7: APP BAR
      //
      // EXAM CHANGE HERE:
      // Change the Favorites Screen title.
      // ======================================================

      appBar: AppBar(
        title: const Text('My Favorites'),

        actions: [
          // Reload the Favorites list.
          IconButton(
            onPressed: refreshFavorites,

            icon: const Icon(Icons.refresh),

            tooltip: 'Refresh Favorites',
          ),
        ],
      ),

      // ======================================================
      // SECTION 8: DISPLAY SAVED RECIPES
      // ======================================================

      body: FutureBuilder<List<Meal>>(
        // The future containing the saved recipes.
        future: favoriteMeals,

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

                  const SizedBox(height: 12),

                  const Text(
                    'Failed to load Favorites.',
                    style: TextStyle(fontSize: 18),
                  ),

                  const SizedBox(height: 12),

                  // Retry the API request.
                  ElevatedButton(
                    onPressed: refreshFavorites,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          // Get the loaded recipes.
          final meals = snapshot.data ?? [];

          // ==================================================
          // EMPTY FAVORITES STATE
          //
          // EXAM CHANGE HERE:
          // Change the message when no recipes are saved.
          // ==================================================

          if (meals.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 70,
                    color: Colors.grey,
                  ),

                  SizedBox(height: 15),

                  Text(
                    'No favorite recipes yet!',
                    style: TextStyle(fontSize: 18),
                  ),

                  SizedBox(height: 8),

                  Text(
                    'Save recipes using the heart button.',
                  ),
                ],
              ),
            );
          }

          // ==================================================
          // SECTION 9: DISPLAY FAVORITE MEALS
          // ==================================================

          return ListView.builder(
            padding: const EdgeInsets.all(12),

            // Number of saved recipes.
            itemCount: meals.length,

            itemBuilder: (context, index) {
              // Get the current recipe.
              final meal = meals[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),

                child: ListTile(
                  // ==========================================
                  // RECIPE IMAGE
                  //
                  // EXAM CHANGE HERE:
                  // Modify the image size.
                  // ==========================================

                  leading: Image.network(
                    meal.image,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,

                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.restaurant,
                        size: 50,
                      );
                    },
                  ),

                  // ==========================================
                  // RECIPE NAME
                  //
                  // EXAM CHANGE HERE:
                  // Modify the text appearance.
                  // ==========================================

                  title: Text(
                    meal.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  // Show the meal's category.
                  subtitle: Text(meal.category),

                  // Favorite indicator.
                  trailing: const Icon(
                    Icons.favorite,
                    color: Colors.red,
                  ),

                  // ==========================================
                  // OPEN RECIPE DETAILS
                  //
                  // EXAM CHANGE HERE:
                  // Modify navigation behavior.
                  // ==========================================

                  onTap: () async {
                    // Open the selected recipe.
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MealDetailScreen(
                          mealId: meal.id,
                        ),
                      ),
                    );

                    // Refresh when returning from details.
                    // This handles removing a favorite there.
                    if (mounted) {
                      refreshFavorites();
                    }
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}