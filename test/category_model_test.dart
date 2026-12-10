// ============================================================
// CHEF SHAIF BOOK - CATEGORY MODEL UNIT TESTS
// FILE: test/category_model_test.dart
//
// PURPOSE:
// Verify that Category.fromJson() correctly converts
// TheMealDB JSON data into a Category object.
//
// EXAM CHANGE HERE:
// Modify the sample data to practice testing other categories.
// ============================================================

// Import Flutter's testing tools.
import 'package:flutter_test/flutter_test.dart';

// Import our Category model.
import 'package:recipe_explorer/models/category.dart';

// Starting point for all tests in this file.
void main() {

  // TEST 1: Check normal JSON conversion.
  test('Category model converts JSON correctly', () {

    // EXAM CHANGE HERE:
    // Sample category information returned by TheMealDB.
    final json = {
      'idCategory': '1',
      'strCategory': 'Beef',
      'strCategoryThumb': 'https://example.com/beef.png',
      'strCategoryDescription': 'Delicious beef recipes',
    };

    // Convert JSON into a Category object.
    final category = Category.fromJson(json);

    // Verify that each value was converted correctly.
    expect(category.id, '1');

    expect(category.name, 'Beef');

    expect(
      category.image,
      'https://example.com/beef.png',
    );

    expect(
      category.description,
      'Delicious beef recipes',
    );
  });

  // TEST 2: Check how missing JSON values are handled.
  test('Category model handles missing values', () {

    // Create an empty JSON object.
    final json = <String, dynamic>{};

    // Convert the empty JSON into a Category object.
    final category = Category.fromJson(json);

    // Missing values should become empty strings.
    expect(category.id, '');

    expect(category.name, '');

    expect(category.image, '');

    expect(category.description, '');
  });
}