class MealModel {
  final String id;
  final String name;
  final String image;
  final String category;
  final String area;
  final String description;
  final List<String> ingredients;

  final double rating;
  final double price;

  MealModel({
    required this.id,
    required this.name,
    required this.image,
    required this.category,
    required this.area,
    required this.description,
    required this.ingredients,
    required this.rating,
    required this.price,
  });

  factory MealModel.fromJson(Map<String, dynamic> json) {
    final List<String> ingredients = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        ingredients.add("${ingredient.toString()} ${measure ?? ''}");
      }
    }

    final String mealId = json['idMeal']?.toString() ?? '';

    final int idNumber = int.tryParse(mealId) ?? 100;

    return MealModel(
      id: mealId,

      name: json['strMeal'] ?? '',

      image: json['strMealThumb'] ?? '',

      category: json['strCategory'] ?? '',

      area: json['strArea'] ?? '',

      description: json['strInstructions'] ?? '',

      ingredients: ingredients,

      // Rating ثابت بين 4.0 و 4.9
      rating: 4.0 + ((mealId.hashCode.abs() % 10) / 10),

      // سعر ثابت بين 50 و 200 جنيه
      price: (50 + (idNumber % 151)).toDouble(),
    );
  }
}
