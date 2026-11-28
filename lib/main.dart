// ============================================================
// RECIPE EXPLORER - MAIN APPLICATION
// FILE: lib/main.dart
//
// PURPOSE:
// 1. Start the Flutter application.
// 2. Configure the application's theme.
// 3. Display Home, Search, and Favorites screens.
// 4. Provide bottom navigation between the three screens.
// 5. Refresh Favorites when the Favorites tab is selected.
//
// FINAL EXAM:
// Search "EXAM CHANGE HERE" to locate important settings.
// ============================================================


// ============================================================
// SECTION 1: IMPORT REQUIRED FILES
// ============================================================

// Flutter's Material Design widgets.
import 'package:flutter/material.dart';

// Home Screen: Displays food categories.
import 'screens/home_screen.dart';

// Search Screen: Allows users to search for recipes.
import 'screens/search_screen.dart';

// Favorites Screen: Displays saved recipes.
import 'screens/favorites_screen.dart';


// ============================================================
// SECTION 2: MAIN FUNCTION
// ============================================================

// main() is the starting point of every Dart application.
void main() {

  // Start our Recipe Explorer Flutter application.
  runApp(const RecipeExplorerApp());
}


// ============================================================
// SECTION 3: MAIN APPLICATION WIDGET
// ============================================================

// StatelessWidget is used because this widget only
// configures the application and does not manage tab state.
class RecipeExplorerApp extends StatelessWidget {

  // Constructor for the application widget.
  const RecipeExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {

    // MaterialApp provides the theme, navigation system,
    // and other application-level settings.
    return MaterialApp(

      // ======================================================
      // EXAM CHANGE HERE: APPLICATION TITLE
      // ======================================================

      // Name of the application.
      title: 'Chef Shaif Book',

      // Hide the red DEBUG banner.
      debugShowCheckedModeBanner: false,


      // ======================================================
      // SECTION 4: APPLICATION THEME
      //
      // EXAM CHANGE HERE:
      // Change Colors.deepOrange to another color.
      // ======================================================

      theme: ThemeData(

        // Generate the app's color scheme.
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
        ),

        // Enable Material Design 3.
        useMaterial3: true,

        // Customize the AppBar appearance.
        appBarTheme: const AppBarTheme(

          // Background color of the top AppBar.
          backgroundColor: Colors.deepOrange,

          // Text and icon color in the AppBar.
          foregroundColor: Colors.white,

          // Display AppBar titles in the center.
          centerTitle: true,
        ),
      ),


      // ======================================================
      // SECTION 5: APPLICATION STARTING SCREEN
      // ======================================================

      // Open the main navigation interface when the app starts.
      home: const MainNavigationScreen(),
    );
  }
}


// ============================================================
// SECTION 6: MAIN NAVIGATION SCREEN
// ============================================================

// StatefulWidget is required because the selected tab changes.
class MainNavigationScreen extends StatefulWidget {

  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() =>
      _MainNavigationScreenState();
}


// ============================================================
// SECTION 7: MAIN NAVIGATION STATE
// ============================================================

class _MainNavigationScreenState extends State<MainNavigationScreen> {

  // ==========================================================
  // SECTION 8: SELECTED TAB INDEX
  //
  // EXAM CHANGE HERE:
  // 0 = Home
  // 1 = Search
  // 2 = Favorites
  // ==========================================================

  // Home is selected when the application starts.
  int selectedIndex = 0;


  // ==========================================================
  // SECTION 9: FAVORITES REFRESH KEY
  //
  // PURPOSE:
  // Force the Favorites Screen to reload saved recipes
  // whenever the Favorites tab is selected.
  // ==========================================================

  // This number increases whenever Favorites is selected.
  int favoritesRefreshKey = 0;


  // ==========================================================
  // SECTION 10: GET CURRENT SCREEN
  //
  // EXAM CHANGE HERE:
  // Modify which screen appears for each navigation tab.
  // ==========================================================

  Widget getCurrentScreen() {

    // ------------------------------------------
    // HOME TAB
    // ------------------------------------------

    // If selectedIndex is 0, display Home.
    if (selectedIndex == 0) {
      return const HomeScreen();
    }


    // ------------------------------------------
    // SEARCH TAB
    // ------------------------------------------

    // If selectedIndex is 1, display Search.
    if (selectedIndex == 1) {
      return const SearchScreen();
    }


    // ------------------------------------------
    // FAVORITES TAB
    // ------------------------------------------

    // If selectedIndex is 2, display Favorites.
    //
    // ValueKey changes when favoritesRefreshKey changes.
    // This helps Flutter create a fresh FavoritesScreen
    // and reload the saved meals.
    return FavoritesScreen(
      key: ValueKey(favoritesRefreshKey),
    );
  }


  // ==========================================================
  // SECTION 11: CHANGE SELECTED TAB
  //
  // EXAM CHANGE HERE:
  // Modify what happens when a navigation tab is selected.
  // ==========================================================

  void changeTab(int index) {

    // setState() tells Flutter to rebuild the interface
    // because the selected navigation tab has changed.
    setState(() {

      // Update the selected tab index.
      selectedIndex = index;

      // When Favorites is selected, increase the key.
      // This forces Favorites to reload saved recipes.
      if (index == 2) {
        favoritesRefreshKey++;
      }
    });
  }


  // ==========================================================
  // SECTION 12: BUILD MAIN NAVIGATION INTERFACE
  // ==========================================================

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      // ======================================================
      // SECTION 13: DISPLAY CURRENT SCREEN
      // ======================================================

      // Display Home, Search, or Favorites.
      body: getCurrentScreen(),


      // ======================================================
      // SECTION 14: BOTTOM NAVIGATION BAR
      //
      // EXAM CHANGE HERE:
      // Change navigation icons, labels, and colors.
      // ======================================================

      bottomNavigationBar: BottomNavigationBar(

        // Index of the currently selected tab.
        currentIndex: selectedIndex,

        // Run changeTab() when a tab is selected.
        onTap: changeTab,

        // EXAM CHANGE HERE:
        // Change the color of the selected tab.
        selectedItemColor: Colors.deepOrange,

        // Color of unselected tabs.
        unselectedItemColor: Colors.grey,

        // Keep all navigation items visible.
        type: BottomNavigationBarType.fixed,


        // ====================================================
        // SECTION 15: NAVIGATION ITEMS
        //
        // EXAM CHANGE HERE:
        // Modify the icon or label of each item.
        // ====================================================

        items: const [

          // ------------------------------------------
          // HOME NAVIGATION ITEM
          // ------------------------------------------

          BottomNavigationBarItem(

            // Home icon.
            icon: Icon(Icons.home),

            // Text displayed below the icon.
            label: 'Home',
          ),


          // ------------------------------------------
          // SEARCH NAVIGATION ITEM
          // ------------------------------------------

          BottomNavigationBarItem(

            // Search icon.
            icon: Icon(Icons.search),

            // Text displayed below the icon.
            label: 'Search',
          ),


          // ------------------------------------------
          // FAVORITES NAVIGATION ITEM
          // ------------------------------------------

          BottomNavigationBarItem(

            // Favorite heart icon.
            icon: Icon(Icons.favorite),

            // Text displayed below the icon.
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}