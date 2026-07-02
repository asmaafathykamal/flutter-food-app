import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../cart/providers/cart_provider.dart';
import '../../cart/screens/cart_screen.dart';

import '../../favorites/providers/favorite_provider.dart';
import '../../favorites/screens/favorite_screen.dart';

import '../../../app/routes.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final cart = context.watch<CartProvider>();
    final favoriteProvider = context.watch<FavoriteProvider>();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // ================= HEADER TEXT =================
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Hello 👋", style: theme.textTheme.bodyMedium),

              const SizedBox(height: 5),

              Text(
                "What do you want to eat?",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        // ================= ACTIONS =================
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ================= CART =================
            Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CartScreen()),
                    );
                  },
                  icon: const Icon(Icons.shopping_cart_outlined, size: 30),
                ),

                if (cart.totalItems > 0)
                  Positioned(
                    right: 0,
                    top: -2,
                    child: _buildBadge(context, cart.totalItems),
                  ),
              ],
            ),

            // ================= FAVORITES =================
            Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const FavoriteScreen()),
                    );
                  },
                  icon: Icon(
                    favoriteProvider.favorites.isNotEmpty
                        ? Icons.favorite
                        : Icons.favorite_outline,
                    color: favoriteProvider.favorites.isNotEmpty
                        ? Colors.red
                        : Colors.grey,
                    size: 28,
                  ),
                ),

                if (favoriteProvider.favorites.isNotEmpty)
                  Positioned(
                    right: 0,
                    top: -2,
                    child: _buildBadge(
                      context,
                      favoriteProvider.favorites.length,
                    ),
                  ),
              ],
            ),

            const SizedBox(width: 8),

            // ================= PROFILE =================
            // ================= PROFILE =================
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.profile);
              },
              borderRadius: BorderRadius.circular(30),
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(Icons.person, color: Colors.white, size: 28),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ================= BADGE =================
  Widget _buildBadge(BuildContext context, int count) {
    final theme = Theme.of(context);

    return Container(
      constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.scaffoldBackgroundColor, width: 2),
      ),
      child: Text(
        count > 99 ? "99+" : count.toString(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
