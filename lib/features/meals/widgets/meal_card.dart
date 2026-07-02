import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../favorites/providers/favorite_provider.dart';

import '../models/meal_model.dart';
import '../screens/meal_details_screen.dart';

class MealCard extends StatelessWidget {
  final MealModel meal;

  const MealCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => MealDetailsScreen(meal: meal)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.15),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 6,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                    child: Image.network(
                      meal.image,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) {
                        return Container(
                          color: Colors.grey.shade200,
                          child: const Center(
                            child: Icon(Icons.restaurant, size: 45),
                          ),
                        );
                      },
                    ),
                  ),

                  Consumer<FavoriteProvider>(
                    builder: (context, favoriteProvider, child) {
                      final isFavorite = favoriteProvider.isFavorite(meal.id);

                      return Positioned(
                        top: 10,
                        right: 10,
                        child: GestureDetector(
                          onTap: () {
                            favoriteProvider.toggleFavorite(meal);
                          },

                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),

                            padding: const EdgeInsets.all(8),

                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,

                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.10),
                                  blurRadius: 8,
                                ),
                              ],
                            ),

                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 200),

                              child: Icon(
                                isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,

                                key: ValueKey(isFavorite),

                                color: isFavorite ? Colors.red : Colors.grey,

                                size: 21,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.all(12),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      meal.name,

                      maxLines: 1,

                      overflow: TextOverflow.ellipsis,

                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: Colors.amber,
                          size: 18,
                        ),

                        const SizedBox(width: 4),

                        Text(
                          meal.rating.toStringAsFixed(1),

                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),

                        const Spacer(),

                        Icon(
                          Icons.public,

                          color: Colors.grey.shade600,

                          size: 17,
                        ),

                        const SizedBox(width: 4),

                        Expanded(
                          child: Text(
                            meal.area,

                            maxLines: 1,

                            overflow: TextOverflow.ellipsis,

                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),

                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withValues(
                          alpha: 0.12,
                        ),

                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Text(
                        meal.category,

                        style: TextStyle(
                          color: theme.colorScheme.primary,

                          fontWeight: FontWeight.w600,

                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
