import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/meal_model.dart';
import '../providers/meal_provider.dart';

import '../../cart/providers/cart_provider.dart';

class MealDetailsScreen extends StatefulWidget {
  final MealModel meal;

  const MealDetailsScreen({super.key, required this.meal});

  @override
  State<MealDetailsScreen> createState() => _MealDetailsScreenState();
}

class _MealDetailsScreenState extends State<MealDetailsScreen> {
  MealModel? mealDetails;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    getDetails();
  }

  Future<void> getDetails() async {
    final result = await context.read<MealProvider>().getMealDetails(
      widget.meal.id,
    );

    if (!mounted) return;

    setState(() {
      mealDetails = result;

      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (mealDetails == null) {
      return const Scaffold(body: Center(child: Text("No meal details found")));
    }

    final meal = mealDetails!;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,

            pinned: true,

            flexibleSpace: FlexibleSpaceBar(
              title: Text(meal.name),

              background: Image.network(meal.image, fit: BoxFit.cover),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Row(
                    children: [
                      Chip(label: Text(meal.category)),

                      const SizedBox(width: 10),

                      Chip(label: Text(meal.area)),
                    ],
                  ),

                  const SizedBox(height: 25),

                  Text(
                    "Instructions",

                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(meal.description),

                  const SizedBox(height: 30),

                  Text(
                    "Ingredients",

                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(meal.ingredients.join("\n")),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,

                    height: 55,

                    child: ElevatedButton(
                      onPressed: () {
                        context.read<CartProvider>().addToCart(meal);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Added to cart successfully"),
                          ),
                        );
                      },

                      child: const Text("Add To Cart"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
