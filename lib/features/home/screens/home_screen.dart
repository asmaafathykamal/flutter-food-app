import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../meals/providers/meal_provider.dart';
import '../../meals/widgets/category_card.dart';
import '../../meals/widgets/meal_card.dart';

import '../../favorites/providers/favorite_provider.dart';

import '../widgets/home_header.dart';
import '../widgets/search_bar_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final mealProvider = context.read<MealProvider>();

      final favoriteProvider = context.read<FavoriteProvider>();

      mealProvider.fetchMeals();

      mealProvider.fetchCategories();

      favoriteProvider.loadFavorites();
    });
  }

  @override
  Widget build(BuildContext context) {
    final mealProvider = context.watch<MealProvider>();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const HomeHeader(),

              const SizedBox(height: 25),

              SearchBarWidget(
                onChanged: (value) {
                  context.read<MealProvider>().searchMeals(value);
                },
              ),

              const SizedBox(height: 30),

              Text(
                "Categories",

                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                height: 120,

                child: ListView.builder(
                  scrollDirection: Axis.horizontal,

                  itemCount: mealProvider.categories.length + 1,

                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return GestureDetector(
                        onTap: () {
                          context.read<MealProvider>().clearFilter();
                        },

                        child: Container(
                          width: 110,

                          margin: const EdgeInsets.only(right: 12),

                          alignment: Alignment.center,

                          decoration: BoxDecoration(
                            color: mealProvider.selectedCategory == null
                                ? Theme.of(context).colorScheme.primary
                                : Colors.white,

                            borderRadius: BorderRadius.circular(18),

                            border: Border.all(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),

                          child: Text(
                            "All",

                            style: TextStyle(
                              color: mealProvider.selectedCategory == null
                                  ? Colors.white
                                  : Theme.of(context).colorScheme.primary,

                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    }

                    final category = mealProvider.categories[index - 1];

                    return CategoryCard(
                      category: category,

                      isSelected:
                          mealProvider.selectedCategory == category.name,

                      onTap: () {
                        context.read<MealProvider>().filterByCategory(
                          category.name,
                        );
                      },
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),

              Text(
                "Popular Meals",

                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              if (mealProvider.isLoading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(30),

                    child: CircularProgressIndicator(),
                  ),
                )
              else if (mealProvider.error != null)
                Center(child: Text(mealProvider.error!))
              else
                GridView.builder(
                  shrinkWrap: true,

                  physics: const NeverScrollableScrollPhysics(),

                  itemCount: mealProvider.meals.length,

                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 220,

                    mainAxisSpacing: 16,

                    crossAxisSpacing: 16,

                    childAspectRatio: 0.78,
                  ),

                  itemBuilder: (context, index) {
                    final meal = mealProvider.meals[index];

                    return MealCard(key: ValueKey(meal.id), meal: meal);
                  },
                ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
