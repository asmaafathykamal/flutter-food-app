import '../../../core/network/api_client.dart';

import '../models/meal_model.dart';
import '../models/category_model.dart';

class MealApiService {
  final ApiClient _apiClient;

  MealApiService(this._apiClient);

  Future<List<MealModel>> getMeals() async {
    final response = await _apiClient.get(
      'search.php',
      queryParameters: {'s': ''},
    );

    final data = response.data;

    final List meals = data['meals'] ?? [];

    return meals.map((meal) => MealModel.fromJson(meal)).toList();
  }

  Future<List<MealModel>> getMealsByCategory(String category) async {
    final response = await _apiClient.get(
      'filter.php',
      queryParameters: {'c': category},
    );

    final data = response.data;

    final List meals = data['meals'] ?? [];

    return meals.map((meal) => MealModel.fromJson(meal)).toList();
  }

  Future<List<CategoryModel>> getCategories() async {
    final response = await _apiClient.get('categories.php');

    final data = response.data;

    final List categories = data['categories'] ?? [];

    return categories
        .map((category) => CategoryModel.fromJson(category))
        .toList();
  }

  Future<List<MealModel>> searchMeals(String query) async {
    final response = await _apiClient.get(
      'search.php',
      queryParameters: {'s': query},
    );

    final data = response.data;

    final List meals = data['meals'] ?? [];

    return meals.map((meal) => MealModel.fromJson(meal)).toList();
  }

  Future<MealModel?> getMealDetails(String id) async {
    final response = await _apiClient.get(
      'lookup.php',
      queryParameters: {'i': id},
    );

    final data = response.data;

    final List meals = data['meals'] ?? [];

    if (meals.isEmpty) {
      return null;
    }

    return MealModel.fromJson(meals.first);
  }
}
