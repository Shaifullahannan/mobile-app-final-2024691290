# Chef Shaif Book

A Flutter recipe explorer application developed for my Mobile App Design final project.

**Project Name:** Chef Shaif Book

**Project Type:** Individual Flutter Final Project

**Course:** Mobile App Design

**University:** Kyungsung University

**Semester:** 5th

**Instructor:** Professor Pham trung hieu

**Developer Name:** Hannan Shaifulla

**Student ID:** 2024691290

---

## 1. Project Overview

Chef Shaif Book is a mobile application that helps users discover different recipes, explore food categories, and save their favorite meals.

I developed this application using Flutter and Dart as my individual final project for the Mobile App Design course.

The application uses TheMealDB API to retrieve recipe information, including images, ingredients, measurements, and cooking instructions.

Users can explore different food categories, search for recipes, view complete cooking instructions, and save their favorite meals for later.

My main goal was to build a simple, useful, and easy-to-use recipe application while practicing Flutter concepts learned during the semester.

---

## 2. Technologies Used

| Technology | Purpose |
|------------|---------|
| Flutter 3.47.3 | Mobile application development |
| Dart | Programming language |
| Visual Studio Code | Code editor |
| Android Studio | Android SDK and emulator |
| TheMealDB API | Recipe information |
| HTTP Package | API communication |
| SharedPreferences | Local favorites storage |
| Material Design 3 | User interface |
| Git | Version control |
| GitHub | Project repository |

### Flutter Version

```text
Flutter 3.47.3
```

### Development Platform

- Operating System: Windows
- Target Platform: Android
- Development IDE: Visual Studio Code
- Framework: Flutter
- Programming Language: Dart

---

## 3. Application Features

### 3.1 Home Screen

The Home screen displays different food categories retrieved from TheMealDB API.

Each category contains a food image and category name.

Users can select any category to explore its available recipes.

**Features:**
- Display food categories in a grid layout.
- Show category names and images.
- Retrieve categories from TheMealDB.
- Navigate to the selected category.
- Display loading indicators and error messages.

### 3.2 Meal List Screen

When users select a category, the application displays the recipes belonging to that category.

Each recipe shows its name and thumbnail image.

Users can tap a recipe to open the details screen.

**Features:**
- Display meals based on category.
- Show recipe images and names.
- Scroll through available meals.
- Navigate to Recipe Details.

### 3.3 Recipe Details Screen

The Recipe Details screen displays complete information about a selected meal.

**Information displayed:**
- Meal name.
- Meal image.
- Food category.
- Country or area.
- Ingredients.
- Ingredient measurements.
- Cooking instructions.

Users can also save or remove a recipe from their Favorites using the heart icon.

### 3.4 Search Screen

The Search screen allows users to search for recipes by entering a meal name.

The application sends the search query to TheMealDB API and displays matching results.

**Features:**
- Search recipes by name.
- Display matching meals.
- Open recipes from search results.
- Show a message when no matching recipes are found.
- Handle loading and API errors.

### 3.5 Favorites Screen

The Favorites feature allows users to save recipes they want to access later.

I used SharedPreferences to store favorite meal IDs locally on the device.

**Features:**
- Add recipes to Favorites.
- Remove recipes from Favorites.
- Display saved recipes.
- Prevent duplicate favorites.
- Keep favorites saved after closing and reopening the application.

### 3.6 Bottom Navigation Bar

The application has three main navigation tabs:

1. Home
2. Search
3. Favorites

Users can switch between these screens using the bottom navigation bar.

### 3.7 Loading and Error Handling

The application includes loading indicators and error handling for API requests.

When information is loading, the application displays a progress indicator.

If an API request fails, the application displays an error message and provides an option to retry.

This helps the application handle situations such as slow internet connections or temporary API problems.

### 3.8 About Me Screen

I added a personalized About Me screen containing my information.

**Information included:**
- Developer name.
- Student ID.
- University information.
- Personal profile photograph.

I also customized the application name and color theme.

---

## 4. Application Screenshots

The following screenshots show the main screens of Chef Shaif Book.

### Home Screen

The Home screen displays food categories with images and names.

![Home Screen](screenshots/home.jpg)

### Recipe Details Screen

Users can view ingredients, measurements, and cooking instructions.

![Recipe Details](screenshots/details.jpg)

### Search Screen

Users can search for recipes by entering a meal name.

![Search Screen](screenshots/search.jpg)

### Favorites Screen

Users can save their favorite meals and access them later.

![Favorites Screen](screenshots/favorites.jpg)

---

## 5. API Integration

Chef Shaif Book uses TheMealDB REST API to retrieve recipe information.

### API Base URL

```text
https://www.themealdb.com/api/json/v1/1/
```

### API Endpoints

| Function | Endpoint |
|----------|----------|
| Get all food categories | `categories.php` |
| Get meals by category | `filter.php?c=Chicken` |
| Get complete meal details | `lookup.php?i=52772` |
| Search meals | `search.php?s=chicken` |

### How the API Works

1. The application sends an HTTP GET request.
2. TheMealDB returns recipe information in JSON format.
3. The application converts JSON data into Dart objects.
4. Flutter widgets display the information on the screen.

I organized the API-related functions inside:

```text
lib/services/meal_api.dart
```

This helps keep the API code separate from the user interface.

---

## 6. Data Models

The application uses two main data models.

### Category Model

**File:** `lib/models/category.dart`

The Category model stores:
- Category ID.
- Category name.
- Category image.
- Category description.

The `Category.fromJson()` constructor converts JSON data into a Category object.

### Meal Model

**File:** `lib/models/meal.dart`

The Meal model stores:
- Meal ID.
- Meal name.
- Meal image.
- Category.
- Area.
- Cooking instructions.
- Ingredients and measurements.

The `Meal.fromJson()` constructor converts recipe JSON into a Meal object.

The model also processes the ingredient and measurement fields returned by TheMealDB.

---

## 7. Local Storage

I used the `shared_preferences` package to save favorite recipes locally.

**File:** `lib/services/favorites_storage.dart`

### How Favorites Work

1. The user opens a recipe.
2. The user taps the heart icon.
3. The meal ID is saved using SharedPreferences.
4. The Favorites screen retrieves the saved meal IDs.
5. The application loads the corresponding recipe information.
6. Users can remove a recipe from Favorites whenever they want.

Favorite meal IDs remain saved after the application is closed.

---

## 8. Project Structure

```text
recipe_explorer/
│
├── android/
│
├── assets/
│   └── images/
│       └── profile.jpg
│
├── lib/
│   ├── main.dart
│   │
│   ├── models/
│   │   ├── category.dart
│   │   └── meal.dart
│   │
│   ├── services/
│   │   ├── meal_api.dart
│   │   └── favorites_storage.dart
│   │
│   └── screens/
│       ├── home_screen.dart
│       ├── meal_list_screen.dart
│       ├── meal_detail_screen.dart
│       ├── search_screen.dart
│       ├── favorites_screen.dart
│       └── about_screen.dart
│
├── test/
│   ├── widget_test.dart
│   ├── category_model_test.dart
│   ├── meal_model_test.dart
│   ├── favorites_storage_test.dart
│   ├── meal_search_test.dart
│   ├── navigation_test.dart
│   ├── category_api_test.dart
│   └── meal_details_api_test.dart
│
├── screenshots/
│   ├── home.jpg
│   ├── details.jpg
│   ├── search.jpg
│   └── favorites.jpg
│
├── pubspec.yaml
├── pubspec.lock
├── .gitignore
└── README.md
```

---

## 9. How to Install and Run the Application

### Requirements

Before running the application, install:

- Flutter SDK.
- Android Studio or Visual Studio Code.
- Android SDK.
- Git.
- Android emulator or an Android phone.

An internet connection is required to retrieve recipes.

### Step 1: Clone the GitHub Repository

Open a terminal and run:

```bash
git clone https://github.com/Shaifullahannan/mobile-app-final-2024691290.git
```

### Step 2: Open the Project Folder

```bash
cd mobile-app-final-2024691290
```

### Step 3: Install Dependencies

```bash
flutter pub get
```

This command installs the packages required by the application.

### Step 4: Check Available Devices

Start an Android emulator or connect an Android phone.

Run:

```bash
flutter devices
```

Flutter will display the available devices.

### Step 5: Run the Application

Run:

```bash
flutter run
```

If multiple devices are available, specify the device ID:

```bash
flutter run -d <device-id>
```

Replace `<device-id>` with the ID displayed by `flutter devices`.

### Step 6: Run on an Android Emulator

1. Open Android Studio.
2. Open Device Manager.
3. Start an Android emulator.
4. Return to Visual Studio Code.
5. Open the project folder.
6. Run:

```bash
flutter devices
```

Then:

```bash
flutter run
```

If multiple devices are connected, select the Android emulator.

---

## 10. Device Information

The application has been tested on a physical Android device.

### Physical Test Device

| Property | Information |
|----------|-------------|
| Manufacturer | Samsung |
| Device | Galaxy S22 |
| Model | SM-S901N |
| Operating System | Android 16 |
| Android API Level | API 36 |
| Architecture | android-arm64 |

### Running on the Developer's Phone

When the Samsung phone is connected and USB debugging is enabled, Flutter can detect it using:

```bash
flutter devices
```

The application can then be launched with:

```bash
flutter run
```

Alternatively, use the device ID reported by Flutter:

```bash
flutter run -d <device-id>
```

**Note:** Device IDs are specific to individual devices. Anyone running this project should use their own device ID rather than the developer's.

The application can also be run on a compatible Android emulator.

---

## 11. Automated Testing

I added automated tests to check important application features.

The tests cover JSON parsing, Favorites storage, search functionality, navigation, and API responses.

### Category Model Tests

**File:** `test/category_model_test.dart`

Tests include:
- Category JSON conversion.
- Category information.
- Missing JSON fields.

### Meal Model Tests

**File:** `test/meal_model_test.dart`

Tests include:
- Meal JSON conversion.
- Recipe information.
- Ingredient parsing.
- Measurement handling.
- Missing recipe information.

### Favorites Storage Tests

**File:** `test/favorites_storage_test.dart`

Tests include:
- Adding favorites.
- Removing favorites.
- Reading saved favorites.
- Preventing duplicate entries.
- Checking favorite status.
- Toggling favorites.

### Search Functionality Tests

**File:** `test/meal_search_test.dart`

Tests include:
- Successful recipe searches.
- Empty search results.
- Special characters.
- API error handling.
- Search screen behavior.

### Navigation Tests

**File:** `test/navigation_test.dart`

Tests include:
- Initial Home screen.
- Opening Search.
- Opening Favorites.
- Switching between navigation tabs.
- Refreshing Favorites.
- Opening the About Me screen.

### Category API Tests

**File:** `test/category_api_test.dart`

Tests include:
- Loading categories.
- Empty category responses.
- Filtering meals by category.
- API error handling.

### Recipe Details API Tests

**File:** `test/meal_details_api_test.dart`

Tests include:
- Loading complete meal details.
- Retrieving ingredients and measurements.
- Handling unknown recipe IDs.
- Handling server errors.

---

## 12. Running the Tests

### Run All Tests

Open the terminal inside the project folder.

```bash
flutter test
```

### Run a Specific Test

For example:

```bash
flutter test test/category_model_test.dart
```

### Analyze the Project

```bash
flutter analyze
```

The test and analysis commands help identify problems before running or submitting the application.

---

## 13. Application Design

I used Flutter's Material Design components to create the user interface.

The application includes:

- Custom application name.
- Custom color theme.
- Material Design 3 components.
- Bottom navigation bar.
- Recipe images.
- Food category cards.
- Search field.
- Favorite icons.
- Loading indicators.
- Error messages.
- Personalized About Me screen.

I tried to make the interface simple and easy for users to understand.

---

## 14. Optional Extensions

I focused on completing the required features of the project.

No additional optional bonus extensions were implemented.

The application includes all seven required features, a personalized theme, and an About Me screen.

---

## 15. Known Limitations

The application currently has a few limitations:

- An internet connection is required to retrieve recipe information.
- Favorite meal IDs are stored locally on the device.
- Favorites are not synchronized between multiple devices.
- The application does not have user accounts.
- Recipe information depends on the availability of TheMealDB API.

---

## 16. Git and GitHub

I used Git for version control and GitHub to maintain my project repository.

Git helped me track changes made during development.

The repository contains the source code, assets, test files, screenshots, and documentation.

### GitHub Repository

https://github.com/Shaifullahannan/mobile-app-final-2024691290

### Useful Git Commands

Check repository status:

```bash
git status
```

View commit history:

```bash
git log --oneline
```

Check the total number of commits:

```bash
git rev-list --count HEAD
```

Upload committed changes:

```bash
git push origin main
```

---

## 17. What I Learned

While developing Chef Shaif Book, I gained practical experience with Flutter mobile application development.

Some important topics I practiced include:

- Creating Flutter user interfaces.
- Using StatelessWidget and StatefulWidget.
- Updating the interface with setState.
- Navigating between screens.
- Working with asynchronous functions.
- Using async and await.
- Fetching data from REST APIs.
- Converting JSON into Dart objects.
- Handling null and missing data.
- Saving data using SharedPreferences.
- Writing automated tests.
- Managing source code with Git.
- Uploading a project to GitHub.

This project helped me understand how different components of a Flutter application work together.

---

## 18. Conclusion

Chef Shaif Book is my individual Flutter final project for the Mobile App Design course at Kyungsung University.

Through this project, I developed a recipe explorer application that allows users to browse food categories, search for recipes, view cooking instructions, and save their favorite meals.

I also gained experience with API integration, local storage, application navigation, automated testing, and GitHub version control.

My main goal was to apply the Flutter concepts learned during the semester and develop a functional mobile application.

---

**Developed by:** Hannan Shaifulla

**Student ID:** 2024691290

**University:** Kyungsung University

**Course:** Mobile App Design

**Instructor:** Professor Pham trung hieu

**Flutter Version:** 3.47.3

---

###  Chef Shaif Book — Discover, Cook, and Save Your Favorite Recipes!