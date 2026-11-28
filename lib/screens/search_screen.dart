// ======================================================
// RECIPE EXPLORER - SEARCH SCREEN
// FILE: lib/screens/search_screen.dart
//
// PURPOSE:
// 1. Allow users to search recipes by meal name.
// 2. Retrieve matching recipes from TheMealDB API.
// 3. Display meal images and names.
// 4. Open the full recipe details.
// 5. Handle loading, errors, and empty search results.
//
// FINAL EXAM:
// Search "EXAM CHANGE HERE" to find editable sections.
// ======================================================

// Import Flutter widgets.
import 'package:flutter/material.dart';

// Import our Meal model.
import '../models/meal.dart';

// Import our API service.
import '../services/meal_api.dart';

// Import the recipe details screen.
import 'meal_detail_screen.dart';

// ======================================================
// SECTION 1: SEARCH SCREEN WIDGET
// ======================================================

// StatefulWidget is used because search results change.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

// ======================================================
// SECTION 2: SEARCH SCREEN STATE
// ======================================================

class _SearchScreenState extends State<SearchScreen> {
  // Connect to TheMealDB API service.
  final MealApi api = MealApi();

  // Read the user's search text.
  final TextEditingController searchController =
      TextEditingController();

  // Store recipes returned by the API.
  List<Meal> searchResults = [];

  // Show or hide the loading indicator.
  bool isLoading = false;

  // Store error messages.
  String? errorMessage;

  // Check whether the user has searched.
  bool hasSearched = false;

  // Remember the last query for the Retry button.
  String lastQuery = '';

  // ====================================================
  // SECTION 3: SEARCH FUNCTION
  //
  // EXAM CHANGE HERE:
  // Modify how the application searches for recipes.
  // ====================================================

  Future<void> searchRecipes() async {
    // Get the text entered by the user.
    final query = searchController.text.trim();

    // Do not search if the input is empty.
    if (query.isEmpty) {
      setState(() {
        searchResults = [];
        hasSearched = false;
        errorMessage = null;
        isLoading = false;
      });

      return;
    }

    // Display the loading indicator.
    setState(() {
      isLoading = true;
      errorMessage = null;
      hasSearched = true;
      lastQuery = query;
    });

    try {
      // Request matching meals from TheMealDB.
      final results = await api.searchMeals(query);

      // Do not update a screen that has been removed.
      if (!mounted) return;

      // Update the search results.
      setState(() {
        searchResults = results;
        isLoading = false;
      });
    } catch (error) {
      // Make sure the screen still exists.
      if (!mounted) return;

      // Show an error message instead of crashing.
      setState(() {
        isLoading = false;
        searchResults = [];
        errorMessage =
            'Unable to search recipes. Please check your internet connection.';
      });
    }
  }

  // ====================================================
  // SECTION 4: RETRY FUNCTION
  //
  // EXAM CHANGE HERE:
  // Change what happens when Retry is pressed.
  // ====================================================

  void retrySearch() {
    // Restore the previous search query.
    searchController.text = lastQuery;

    // Run the search again.
    searchRecipes();
  }

  // ====================================================
  // SECTION 5: DISPOSE CONTROLLER
  // ====================================================

  @override
  void dispose() {
    // Release the controller when the screen is removed.
    searchController.dispose();

    super.dispose();
  }

  // ====================================================
  // SECTION 6: BUILD SEARCH SCREEN
  // ====================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ==================================================
      // SECTION 7: APP BAR
      //
      // EXAM CHANGE HERE:
      // Change the Search Screen title here.
      // ==================================================

      appBar: AppBar(
        title: const Text('Search Recipes'),
      ),

      // ==================================================
      // SECTION 8: SEARCH SCREEN BODY
      // ==================================================

      body: Column(
        children: [
          // ==============================================
          // SECTION 9: SEARCH INPUT FIELD
          //
          // EXAM CHANGE HERE:
          // Change the hint text, icons, or appearance.
          // ==============================================

          Padding(
            padding: const EdgeInsets.all(16),

            child: TextField(
              // Connect the text field to our controller.
              controller: searchController,

              // Search when the user presses Enter.
              onSubmitted: (_) => searchRecipes(),

              decoration: InputDecoration(
                // EXAM CHANGE HERE:
                // Change the placeholder text.
                hintText: 'Search for chicken, pasta, beef...',

                // Search icon.
                prefixIcon: const Icon(Icons.search),

                // Search button.
                suffixIcon: IconButton(
                  icon: const Icon(Icons.arrow_forward),

                  // Call the search function when pressed.
                  onPressed: searchRecipes,
                ),

                // Rounded text field border.
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // ==============================================
          // SECTION 10: SEARCH RESULTS AREA
          // ==============================================

          Expanded(
            child: buildSearchResults(),
          ),
        ],
      ),
    );
  }

  // ====================================================
  // SECTION 11: DISPLAY SEARCH RESULTS
  //
  // PURPOSE:
  // Handle loading, error, empty, and success states.
  // ====================================================

  Widget buildSearchResults() {
    // ==============================================
    // LOADING STATE
    // ==============================================

    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    // ==============================================
    // ERROR STATE
    // ==============================================

    if (errorMessage != null) {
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

            Text(
              errorMessage!,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              // Retry the previous API request.
              onPressed: retrySearch,

              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    // ==============================================
    // INITIAL STATE
    // ==============================================

    if (!hasSearched) {
      return const Center(
        child: Text(
          'Search for your favorite recipes!',
          style: TextStyle(fontSize: 18),
        ),
      );
    }

    // ==============================================
    // NO RESULTS STATE
    //
    // EXAM CHANGE HERE:
    // Modify the message when no meals are found.
    // ==============================================

    if (searchResults.isEmpty) {
      return const Center(
        child: Text(
          'No recipes found. Try another meal name.',
          style: TextStyle(fontSize: 16),
        ),
      );
    }

    // ==============================================
    // SUCCESS STATE: SHOW MATCHING RECIPES
    // ==============================================

    return ListView.builder(
      // Space around the recipe list.
      padding: const EdgeInsets.all(12),

      // Number of recipes found.
      itemCount: searchResults.length,

      itemBuilder: (context, index) {
        // Get the recipe at this position.
        final meal = searchResults[index];

        return Card(
          margin: const EdgeInsets.only(bottom: 12),

          child: ListTile(
            // ==========================================
            // RECIPE IMAGE
            // ==========================================

            leading: Image.network(
              meal.image,

              // EXAM CHANGE HERE:
              // Change recipe image dimensions.
              width: 70,
              height: 70,

              fit: BoxFit.cover,

              // Show a fallback icon if the image fails.
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.restaurant,
                  size: 50,
                );
              },
            ),

            // ==========================================
            // RECIPE NAME
            // ==========================================

            title: Text(
              meal.name,

              // EXAM CHANGE HERE:
              // Change recipe name font size.
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            // Show an arrow to indicate navigation.
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 18,
            ),

            // ==========================================
            // NAVIGATION TO MEAL DETAILS
            //
            // EXAM CHANGE HERE:
            // Modify navigation behavior.
            // ==========================================

            onTap: () {
              Navigator.push(
                context,

                MaterialPageRoute(
                  builder: (context) => MealDetailScreen(
                    mealId: meal.id,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}