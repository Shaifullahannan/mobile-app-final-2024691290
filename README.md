# 👨‍🍳 Chef Shaif Book

**A Flutter Recipe Explorer Application**

Chef Shaif Book is a mobile recipe application developed using Flutter and Dart. It helps users discover recipes, explore food categories, search for specific meals, view ingredients and cooking instructions, and save favorite recipes.

The application uses **TheMealDB REST API** to retrieve recipe information dynamically.

This project was developed as an individual final project for the Mobile App Design course at Kyungsung University.

---

##  Key Features

### 1. Browse Food Categories
- Explore different food categories, including Chicken, Beef, Seafood, Dessert, and more.
- Display category names and images retrieved from TheMealDB.
- Select a category to view its available recipes.

### 2. Explore Recipes
- Browse recipes within a selected food category.
- Display recipe names and photographs.
- Select a recipe to open its detailed information.

### 3. Recipe Details
- View the selected recipe's name and photograph.
- Read its ingredients and measurements.
- Follow step-by-step cooking instructions.
- Save or remove a recipe from Favorites.

### 4. Search Recipes
- Search for meals by recipe name.
- Retrieve matching results from TheMealDB.
- Open the details of a selected search result.
- Display a message when no matching recipe is found.

### 5. Favorites
- Save favorite recipes using the heart button.
- View saved recipes in the Favorites tab.
- Remove recipes from Favorites.
- Keep favorite recipe IDs in local storage using SharedPreferences.

### 6. Bottom Navigation
The application provides three main navigation tabs:

- **Home:** Browse food categories.
- **Search:** Find recipes by name.
- **Favorites:** Access saved recipes.

### 7. About Screen
The About Screen displays the developer's name, student ID, profile photograph, university, course information, and application description.

---

##  Application Screenshots

### Home Screen

Browse food categories and discover available recipes.

![Chef Shaif Book Home Screen](screenshots/home.jpg)

### Recipe Details

View meal details, ingredients, and cooking instructions.

![Chef Shaif Book Recipe Details](screenshots/details.jpg)

### Search Screen

Search for recipes by entering a meal name.

![Chef Shaif Book Search Screen](screenshots/search.jpg)

### Favorites Screen

Access recipes saved using the favorite button.

![Chef Shaif Book Favorites Screen](screenshots/favorites.jpg)

---

##  Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform application framework |
| Dart | Application programming language |
| TheMealDB API | Recipe and food category information |
| HTTP package | REST API requests |
| SharedPreferences | Persistent local favorites storage |
| Material Design | User interface components |
| Git & GitHub | Version control and source code hosting |
| VS Code | Development environment |

---

##  API Integration

Chef Shaif Book uses the free TheMealDB API to retrieve recipe information.

**Official API documentation:** https://www.themealdb.com/api.php

Main API endpoints used by the application:

**Get all food categories**

```text
https://www.themealdb.com/api/json/v1/1/categories.php
```

**Get meals by category**

```text
https://www.themealdb.com/api/json/v1/1/filter.php?c=Chicken
```

**Search meals by name**

```text
https://www.themealdb.com/api/json/v1/1/search.php?s=chicken
```

**Get recipe details by meal ID**

```text
https://www.themealdb.com/api/json/v1/1/lookup.php?i=52772
```

The application parses JSON responses and displays the retrieved information using Flutter widgets.

An internet connection is required to retrieve recipes from TheMealDB.

---

##  Project Structure

```text
recipe_explorer/
│
├── android/
├── assets/
│   └── images/
│       └── profile.jpg
│
├── lib/
│   ├── models/
│   │   ├── category.dart
│   │   └── meal.dart
│   │
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── meal_list_screen.dart
│   │   ├── meal_detail_screen.dart
│   │   ├── search_screen.dart
│   │   ├── favorites_screen.dart
│   │   └── about_screen.dart
│   │
│   ├── services/
│   │   ├── meal_api.dart
│   │   └── favorites_storage.dart
│   │
│   └── main.dart
│
├── screenshots/
│   ├── home.jpg
│   ├── details.jpg
│   ├── search.jpg
│   └── favorites.jpg
│
├── test/
│   └── widget_test.dart
│
├── .gitignore
├── pubspec.yaml
└── README.md
```

---

##  Installation and Setup

### Prerequisites

Before running the application, install:

- Flutter SDK
- Dart SDK (included with Flutter)
- Android Studio and Android SDK
- VS Code or Android Studio
- Git

### Step 1: Clone the Repository

```bash
git clone https://github.com/Shaifullahannan/mobile-app-final-2024691290.git
```

### Step 2: Open the Project

```bash
cd mobile-app-final-2024691290
```

### Step 3: Install Dependencies

```bash
flutter pub get
```

### Step 4: Check Connected Devices

```bash
flutter devices
```

Connect an Android phone with USB debugging enabled, or start an Android emulator.

### Step 5: Run the Application

```bash
flutter run
```

If multiple devices are available, specify your Android device ID:

```bash
flutter run -d 2024691290
```

### Step 6: Run Automated Tests

```bash
flutter test
```

### Step 7: Check Code Quality

```bash
flutter analyze
```

---

##  Local Data Storage

The application uses SharedPreferences to store favorite recipe IDs locally.

When a user saves a recipe, its ID is stored on the device. When the application restarts, the saved IDs can be loaded again.

Recipe details are retrieved from TheMealDB API when needed.

---

## 🎓 Academic Information

**Project Name:** Chef Shaif Book

**Project Type:** Individual Flutter Final Project

**Course:** Mobile App Design

**University:** Kyungsung University

**Semester:** 5th 

**Instructor:** Professor Pham trung hieu

**Developer Name:** Hannan Shaifulla

**Student ID:** 2024691290

---

##  Learning Objectives

This project demonstrates practical understanding of:

- Flutter widget development
- StatelessWidget and StatefulWidget
- REST API integration
- JSON data parsing
- Asynchronous programming using Future and async/await
- Navigation between Flutter screens
- State management using setState
- Persistent local storage
- Error and loading-state handling
- Git and GitHub version control

---

##  Conclusion

Chef Shaif Book combines Flutter UI development, REST API integration, and local storage to create a practical recipe discovery application.

Through this project, users can discover meals, follow cooking instructions, and maintain their own collection of favorite recipes.

The project demonstrates core mobile application development concepts covered in the Mobile App Design course.

---
## Project Testing and Verification

Chef Shaif Book includes automated tests for important application features.

### Features Tested
- Category JSON parsing
- Meal JSON parsing
- Favorites storage
- Recipe search
- Application navigation

### How to Run Tests

Run all Flutter tests:

```bash
flutter test
```

Check the project for code issues:

```bash
flutter analyze
```

### Application Verification

The application has been tested on a physical Android device.

Main features include recipe browsing, searching, recipe details,
favorites management, and an About Me screen.

**Chef Shaif Book — Discover, Cook & Save Your Favorite Recipes.**