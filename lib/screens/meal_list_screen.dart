import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import 'meal_detail_screen.dart';

class MealListScreen extends StatefulWidget {
  final String categoryName;

  const MealListScreen({
    super.key,
    required this.categoryName,
  });

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  final MealApi api = MealApi();

  late Future<List<Meal>> meals;

  @override
  void initState() {
    super.initState();
    meals = api.fetchMealsByCategory(widget.categoryName);
  }

  void retryLoading() {
    setState(() {
      meals = api.fetchMealsByCategory(widget.categoryName);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.categoryName} Recipes'),
      ),

      body: FutureBuilder<List<Meal>>(
        future: meals,

        builder: (context, snapshot) {
          // Loading state
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // Error state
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
                    'Failed to load recipes.',
                    style: TextStyle(fontSize: 18),
                  ),

                  const SizedBox(height: 15),

                  ElevatedButton(
                    onPressed: retryLoading,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final mealList = snapshot.data ?? [];

          // Empty state
          if (mealList.isEmpty) {
            return const Center(
              child: Text('No recipes found.'),
            );
          }

          // Display recipes
          return ListView.builder(
            padding: const EdgeInsets.all(12),

            itemCount: mealList.length,

            itemBuilder: (context, index) {
              final meal = mealList[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),

                child: ListTile(
                  contentPadding: const EdgeInsets.all(10),

                  leading: Image.network(
                    meal.image,
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,

                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.restaurant,
                        size: 50,
                      );
                    },
                  ),

                  title: Text(
                    meal.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 18,
                  ),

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
        },
      ),
    );
  }
}