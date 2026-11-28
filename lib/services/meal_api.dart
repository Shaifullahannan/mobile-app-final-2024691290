import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  // Fetch all meal categories.
  Future<List<Category>> fetchCategories() async {
    final response = await http.get(
      Uri.parse('$baseUrl/categories.php'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load categories');
    }

    final data = jsonDecode(response.body);

    final List categories = data['categories'] ?? [];

    return categories
        .map((json) => Category.fromJson(json))
        .toList();
  }

  // Fetch meals belonging to a category.
  Future<List<Meal>> fetchMealsByCategory(
    String category,
  ) async {
    final response = await http.get(
      Uri.parse(
        '$baseUrl/filter.php?c=${Uri.encodeQueryComponent(category)}',
      ),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load meals');
    }

    final data = jsonDecode(response.body);

    final List meals = data['meals'] ?? [];

    return meals.map((json) => Meal.fromJson(json)).toList();
  }

  // Fetch the complete details of one meal.
  Future<Meal> fetchMealDetails(String mealId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/lookup.php?i=$mealId'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load meal details');
    }

    final data = jsonDecode(response.body);

    final List meals = data['meals'] ?? [];

    if (meals.isEmpty) {
      throw Exception('Meal not found');
    }

    return Meal.fromJson(meals.first);
  }

  // Search for meals by name.
  Future<List<Meal>> searchMeals(String query) async {
    final response = await http.get(
      Uri.parse(
        '$baseUrl/search.php?s=${Uri.encodeQueryComponent(query)}',
      ),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to search meals');
    }

    final data = jsonDecode(response.body);

    final List meals = data['meals'] ?? [];

    return meals.map((json) => Meal.fromJson(json)).toList();
  }
}