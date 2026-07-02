import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'app/app.dart';

import 'core/network/api_client.dart';

import 'features/auth/providers/auth_provider.dart';
import 'features/auth/services/auth_service.dart';

import 'features/cart/providers/cart_provider.dart';

import 'features/favorites/providers/favorite_provider.dart';

import 'features/meals/providers/meal_provider.dart';
import 'features/meals/services/meal_api_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ================= FIREBASE =================

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // ================= SERVICES =================

  final apiClient = ApiClient();

  final mealService = MealApiService(apiClient);

  final authService = AuthService();

  // ================= APP =================

  runApp(
    MultiProvider(
      providers: [
        // ================= CART =================
        ChangeNotifierProvider<CartProvider>(create: (_) => CartProvider()),

        // ================= FAVORITES =================
        ChangeNotifierProvider<FavoriteProvider>(
          create: (_) => FavoriteProvider(),
        ),

        // ================= MEALS =================
        ChangeNotifierProvider<MealProvider>(
          create: (_) => MealProvider(mealService)
            ..fetchMeals()
            ..fetchCategories(),
        ),

        // ================= AUTH =================
        ChangeNotifierProvider<AuthProvider>(
          create: (context) => AuthProvider(
            authService,
            context.read<CartProvider>(),
            context.read<FavoriteProvider>(),
          ),
        ),
      ],

      child: const FoodieRestaurantApp(),
    ),
  );
}
