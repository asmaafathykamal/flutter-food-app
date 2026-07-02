import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/cart_item_model.dart';
import '../services/cart_service.dart';

import '../../meals/models/meal_model.dart';

class CartProvider extends ChangeNotifier {
  // ================= DATA =================

  final List<CartItemModel> _items = [];

  final CartService _service = CartService();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  // ================= GETTERS =================

  List<CartItemModel> get items => List.unmodifiable(_items);

  int get totalItems {
    int total = 0;

    for (final item in _items) {
      total += item.quantity;
    }

    return total;
  }

  // ================= PRICE CALCULATIONS =================

  double get subtotal {
    double total = 0;

    for (final item in _items) {
      total += item.price * item.quantity;
    }

    return total;
  }

  double get deliveryFee {
    if (_items.isEmpty) {
      return 0;
    }

    return 30;
  }

  double get total {
    return subtotal + deliveryFee;
  }

  // ================= CLEAR LOCAL CART =================

  void clearLocalCart() {
    _items.clear();

    notifyListeners();
  }

  // ================= CLEAR CART =================
  // مسح السلة من Firestore والذاكرة

  Future<void> clearCart() async {
    final user = _auth.currentUser;

    if (user == null) return;

    try {
      // مسح السلة من Firestore
      await _service.clearCart(user.uid);

      // مسح السلة من الذاكرة
      _items.clear();

      // تحديث الواجهة
      notifyListeners();
    } catch (e) {
      debugPrint("CLEAR CART ERROR: $e");
    }
  }

  // ================= LOAD CART =================

  Future<void> loadCart() async {
    final user = _auth.currentUser;

    if (user == null) return;

    try {
      final data = await _service.getCart(user.uid);

      _items
        ..clear()
        ..addAll(data);

      notifyListeners();
    } catch (e) {
      debugPrint("LOAD CART ERROR: $e");
    }
  }

  // ================= ADD TO CART =================

  Future<void> addToCart(MealModel meal) async {
    final index = _items.indexWhere((item) => item.id == meal.id);

    late CartItemModel item;

    if (index >= 0) {
      item = _items[index].copyWith(quantity: _items[index].quantity + 1);

      _items[index] = item;
    } else {
      item = CartItemModel(
        id: meal.id,
        name: meal.name,
        image: meal.image,
        quantity: 1,
        price: meal.price,
      );

      _items.add(item);
    }

    // تحديث الواجهة فورًا
    notifyListeners();

    final user = _auth.currentUser;

    if (user != null) {
      try {
        await _service.addCartItem(uid: user.uid, item: item);
      } catch (e) {
        debugPrint("ADD CART ERROR: $e");
      }
    }
  }

  // ================= REMOVE FROM CART =================

  Future<void> removeFromCart(String id) async {
    _items.removeWhere((item) => item.id == id);

    // تحديث الواجهة فورًا
    notifyListeners();

    final user = _auth.currentUser;

    if (user != null) {
      try {
        await _service.removeCartItem(uid: user.uid, itemId: id);
      } catch (e) {
        debugPrint("REMOVE CART ERROR: $e");
      }
    }
  }

  // ================= INCREASE QUANTITY =================

  Future<void> increaseQuantity(String id) async {
    final index = _items.indexWhere((item) => item.id == id);

    if (index == -1) return;

    final updated = _items[index].copyWith(
      quantity: _items[index].quantity + 1,
    );

    _items[index] = updated;

    // تحديث الواجهة فورًا
    notifyListeners();

    final user = _auth.currentUser;

    if (user != null) {
      try {
        await _service.addCartItem(uid: user.uid, item: updated);
      } catch (e) {
        debugPrint("INCREASE CART ERROR: $e");
      }
    }
  }

  // ================= DECREASE QUANTITY =================

  Future<void> decreaseQuantity(String id) async {
    final index = _items.indexWhere((item) => item.id == id);

    if (index == -1) return;

    final currentItem = _items[index];

    if (currentItem.quantity > 1) {
      final updated = currentItem.copyWith(quantity: currentItem.quantity - 1);

      _items[index] = updated;

      // تحديث الواجهة فورًا
      notifyListeners();

      final user = _auth.currentUser;

      if (user != null) {
        try {
          await _service.addCartItem(uid: user.uid, item: updated);
        } catch (e) {
          debugPrint("DECREASE CART ERROR: $e");
        }
      }
    } else {
      await removeFromCart(id);
    }
  }
}
