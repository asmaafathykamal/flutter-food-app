import 'package:flutter/material.dart';

import '../app/routes.dart';
import '../app/theme.dart';

class FoodieRestaurantApp extends StatelessWidget {
  const FoodieRestaurantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Foodie Restaurant',
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
    );
  }
}