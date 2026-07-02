import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../meals/models/meal_model.dart';

import '../models/favorite_model.dart';
import '../services/favorite_service.dart';

class FavoriteProvider extends ChangeNotifier {
  // ================= SERVICES =================

  final FavoriteService _service = FavoriteService();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  // ================= DATA =================

  final List<FavoriteModel> _favorites = [];

  // ================= GETTER =================

  List<FavoriteModel> get favorites => List.unmodifiable(_favorites);

  // ================= LOAD FAVORITES =================

  Future<void> loadFavorites() async {
    final user = _auth.currentUser;

    if (user == null) return;

    try {
      final data = await _service.getFavorites(user.uid);

      _favorites
        ..clear()
        ..addAll(data);

      notifyListeners();
    } catch (e) {
      debugPrint("LOAD FAVORITES ERROR: $e");
    }
  }

  // ================= CLEAR LOCAL FAVORITES =================
  // مهم جدًا عند Logout
  // بيمسح البيانات من الذاكرة فقط
  // ولا يمسحها من Firebase

  void clearLocalFavorites() {
    _favorites.clear();

    notifyListeners();
  }

  // ================= CHECK FAVORITE =================

  bool isFavorite(String mealId) {
    return _favorites.any((meal) => meal.id == mealId);
  }

  // ================= TOGGLE FAVORITE =================

  Future<void> toggleFavorite(MealModel meal) async {
    final user = _auth.currentUser;

    if (user == null) return;

    final index = _favorites.indexWhere((item) => item.id == meal.id);

    // ================= REMOVE =================

    if (index >= 0) {
      _favorites.removeAt(index);

      // تحديث الواجهة فورًا
      notifyListeners();

      try {
        await _service.removeFavorite(uid: user.uid, mealId: meal.id);
      } catch (e) {
        debugPrint("REMOVE FAVORITE ERROR: $e");
      }

      return;
    }

    // ================= ADD =================

    final favorite = FavoriteModel(
      id: meal.id,
      name: meal.name,
      image: meal.image,
      category: meal.category,
      area: meal.area,
    );

    _favorites.add(favorite);

    // القلب والعداد يتحدثوا فورًا
    notifyListeners();

    try {
      await _service.addFavorite(uid: user.uid, meal: favorite);
    } catch (e) {
      debugPrint("ADD FAVORITE ERROR: $e");
    }
  }

  // ================= REMOVE FAVORITE =================

  Future<void> removeFavorite(String mealId) async {
    final user = _auth.currentUser;

    if (user == null) return;

    _favorites.removeWhere((meal) => meal.id == mealId);

    // تحديث الواجهة فورًا
    notifyListeners();

    try {
      await _service.removeFavorite(uid: user.uid, mealId: mealId);
    } catch (e) {
      debugPrint("REMOVE FAVORITE ERROR: $e");
    }
  }

  // ================= CLEAR ALL FAVORITES =================

  Future<void> clearFavorites() async {
    final user = _auth.currentUser;

    if (user == null) return;

    final oldFavorites = List<FavoriteModel>.from(_favorites);

    _favorites.clear();

    // تحديث الواجهة فورًا
    notifyListeners();

    try {
      for (final meal in oldFavorites) {
        await _service.removeFavorite(uid: user.uid, mealId: meal.id);
      }
    } catch (e) {
      debugPrint("CLEAR FAVORITES ERROR: $e");
    }
  }
}
