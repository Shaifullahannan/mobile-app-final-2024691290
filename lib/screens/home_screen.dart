// ============================================================
// RECIPE EXPLORER - HOME SCREEN
// FILE: lib/screens/home_screen.dart
//
// PURPOSE:
// 1. Retrieve food categories from TheMealDB API.
// 2. Display categories in a grid with images and names.
// 3. Open the Meal List Screen when a category is selected.
// 4. Open the About Screen to display student information.
// 5. Show loading indicators and handle API errors.
//
// FINAL EXAM:
// Search "EXAM CHANGE HERE" to find editable sections.
// ============================================================


// ============================================================
// SECTION 1: IMPORT REQUIRED FILES
// ============================================================

// Import Flutter's Material Design widgets.
import 'package:flutter/material.dart';

// Import our Category model.
// This converts TheMealDB category JSON into Dart objects.
import '../models/category.dart';

// Import our API service.
// This service retrieves categories and meals from TheMealDB.
import '../services/meal_api.dart';

// Import the screen that displays meals in a category.
import 'meal_list_screen.dart';

// Import the About Screen containing your personal information.
import 'about_screen.dart';


// ============================================================
// SECTION 2: CREATE HOME SCREEN WIDGET
// ============================================================

// StatefulWidget is used because the screen loads data
// asynchronously and updates when the user presses Retry.
class HomeScreen extends StatefulWidget {

  // Constructor for the Home Screen.
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}


// ============================================================
// SECTION 3: HOME SCREEN STATE
// ============================================================

class _HomeScreenState extends State<HomeScreen> {

  // Create an instance of the TheMealDB API service.
  final MealApi api = MealApi();

  // Stores the Future that will return a list of categories.
  late Future<List<Category>> categories;


  // ==========================================================
  // SECTION 4: INITIALIZE CATEGORY DATA
  //
  // PURPOSE:
  // Fetch categories when the Home Screen first opens.
  //
  // EXAM CHANGE HERE:
  // Modify how categories are initially loaded.
  // ==========================================================

  @override
  void initState() {
    super.initState();

    // Fetch all food categories from TheMealDB.
    categories = api.fetchCategories();
  }


  // ==========================================================
  // SECTION 5: RETRY CATEGORY LOADING
  //
  // PURPOSE:
  // Reload categories when an API request fails.
  //
  // EXAM CHANGE HERE:
  // Modify the Retry button behavior.
  // ==========================================================

  void retryLoading() {

    // setState tells Flutter to rebuild this screen.
    setState(() {

      // Request categories from TheMealDB again.
      categories = api.fetchCategories();
    });
  }


  // ==========================================================
  // SECTION 6: BUILD THE HOME SCREEN
  // ==========================================================

  @override
  Widget build(BuildContext context) {

    // Scaffold provides the AppBar and main screen body.
    return Scaffold(

      // ======================================================
      // SECTION 7: HOME SCREEN APP BAR
      //
      // PURPOSE:
      // 1. Display application name.
      // 2. Show the About Me information button.
      //
      // EXAM CHANGE HERE:
      // Modify the title or About button.
      // ======================================================

      appBar: AppBar(

        // EXAM CHANGE HERE:
        // Change the application name displayed at the top.
        title: const Text('Chef Shaif Book'),

        // Buttons displayed on the right side of the AppBar.
        actions: [

          // ================================================
          // ABOUT ME BUTTON
          //
          // EXAM CHANGE HERE:
          // Change the icon or navigation behavior.
          // ================================================

          IconButton(

            // Information icon.
            icon: const Icon(Icons.info_outline),

            // Tooltip displayed when hovering over the icon.
            tooltip: 'About Me',

            // Open the About Screen when pressed.
            onPressed: () {

              // Navigator.push opens another screen.
              Navigator.push(
                context,

                // MaterialPageRoute creates the screen transition.
                MaterialPageRoute(

                  // Open the student's About Screen.
                  builder: (context) => const AboutScreen(),
                ),
              );
            },
          ),
        ],
      ),


      // ======================================================
      // SECTION 8: LOAD CATEGORY DATA
      // ======================================================

      body: FutureBuilder<List<Category>>(

        // Future containing the category data.
        future: categories,

        // Builder runs when the Future changes state.
        builder: (context, snapshot) {

          // ==================================================
          // SECTION 9: LOADING INDICATOR
          //
          // EXAM CHANGE HERE:
          // Modify the loading animation or message.
          // ==================================================

          // Show loading indicator while waiting for API data.
          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(
              child: CircularProgressIndicator(),
            );
          }


          // ==================================================
          // SECTION 10: API ERROR HANDLING
          //
          // PURPOSE:
          // Display an error instead of crashing.
          //
          // EXAM CHANGE HERE:
          // Change the error message or icon.
          // ==================================================

          if (snapshot.hasError) {

            return Center(
              child: Column(

                // Center elements vertically.
                mainAxisAlignment: MainAxisAlignment.center,

                children: [

                  // Error icon.
                  const Icon(
                    Icons.error_outline,
                    size: 60,
                    color: Colors.red,
                  ),

                  const SizedBox(height: 15),

                  // Error message.
                  const Text(
                    'Failed to load categories.',
                    style: TextStyle(fontSize: 18),
                  ),

                  const SizedBox(height: 15),

                  // Retry button.
                  ElevatedButton(

                    // Reload categories when pressed.
                    onPressed: retryLoading,

                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }


          // ==================================================
          // SECTION 11: GET CATEGORY LIST
          // ==================================================

          // Extract categories from the API response.
          // Return an empty list if no data is available.
          final categoryList = snapshot.data ?? [];


          // ==================================================
          // SECTION 12: EMPTY CATEGORY LIST
          //
          // EXAM CHANGE HERE:
          // Modify the empty-results message.
          // ==================================================

          if (categoryList.isEmpty) {

            return const Center(
              child: Text(
                'No categories available.',
                style: TextStyle(fontSize: 18),
              ),
            );
          }


          // ==================================================
          // SECTION 13: DISPLAY CATEGORY GRID
          //
          // PURPOSE:
          // Display food categories in rows and columns.
          //
          // EXAM CHANGE HERE:
          // Change the grid layout, spacing, or card size.
          // ==================================================

          return GridView.builder(

            // Add spacing around the entire grid.
            padding: const EdgeInsets.all(12),

            // Configure the category grid layout.
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(

              // EXAM CHANGE HERE:
              // Number of category cards displayed in each row.
              // Change 2 to 3 for three columns.
              crossAxisCount: 2,

              // Horizontal spacing between category cards.
              crossAxisSpacing: 12,

              // Vertical spacing between category cards.
              mainAxisSpacing: 12,

              // Ratio of card width to card height.
              childAspectRatio: 0.95,
            ),

            // Total number of categories.
            itemCount: categoryList.length,


            // ==================================================
            // SECTION 14: CREATE EACH CATEGORY CARD
            // ==================================================

            itemBuilder: (context, index) {

              // Get the category at the current position.
              final category = categoryList[index];


              // =================================================
              // SECTION 15: CATEGORY CARD BUTTON
              //
              // EXAM CHANGE HERE:
              // Modify what happens when a category is tapped.
              // =================================================

              return InkWell(

                // Rounded corners for the touch effect.
                borderRadius: BorderRadius.circular(12),

                // Open Meal List Screen when category is tapped.
                onTap: () {

                  Navigator.push(
                    context,

                    MaterialPageRoute(

                      // Pass the selected category's name.
                      // Example: Chicken, Beef, Seafood.
                      builder: (context) => MealListScreen(
                        categoryName: category.name,
                      ),
                    ),
                  );
                },


                // =================================================
                // SECTION 16: CATEGORY CARD DESIGN
                //
                // EXAM CHANGE HERE:
                // Change card elevation or appearance.
                // =================================================

                child: Card(

                  // Controls the card's shadow.
                  elevation: 3,

                  child: Column(

                    // Center image and text vertically.
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [

                      // ==========================================
                      // SECTION 17: CATEGORY IMAGE
                      //
                      // EXAM CHANGE HERE:
                      // Change image size or fit.
                      // ==========================================

                      Expanded(

                        // Display category image from TheMealDB.
                        child: Image.network(
                          category.image,

                          // Keep the image within its available space.
                          fit: BoxFit.contain,

                          // Display a fallback icon if loading fails.
                          errorBuilder:
                              (context, error, stackTrace) {

                            return const Icon(
                              Icons.restaurant,
                              size: 60,
                            );
                          },
                        ),
                      ),


                      // ==========================================
                      // SECTION 18: CATEGORY NAME
                      //
                      // EXAM CHANGE HERE:
                      // Change text color, size, or style.
                      // ==========================================

                      Padding(

                        // Add spacing around the category name.
                        padding: const EdgeInsets.all(8),

                        child: Text(

                          // Display the category name.
                          category.name,

                          // Center-align the text.
                          textAlign: TextAlign.center,

                          style: const TextStyle(

                            // EXAM CHANGE HERE:
                            // Change category name font size.
                            fontSize: 16,

                            // Display category name in bold.
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}