import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/cart_item_model.dart';

class CartService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ================= CART COLLECTION =================

  CollectionReference<Map<String, dynamic>> getCartCollection(String uid) {
    return _firestore.collection('users').doc(uid).collection('cart');
  }

  // ================= ADD CART ITEM =================

  Future<void> addCartItem({
    required String uid,
    required CartItemModel item,
  }) async {
    await getCartCollection(
      uid,
    ).doc(item.id).set(item.toJson(), SetOptions(merge: true));
  }

  // ================= GET CART =================

  Future<List<CartItemModel>> getCart(String uid) async {
    final snapshot = await getCartCollection(uid).get();

    return snapshot.docs.map((doc) {
      return CartItemModel.fromJson(doc.data());
    }).toList();
  }

  // ================= REMOVE ITEM =================

  Future<void> removeCartItem({
    required String uid,
    required String itemId,
  }) async {
    await getCartCollection(uid).doc(itemId).delete();
  }

  // ================= CLEAR CART =================

  Future<void> clearCart(String uid) async {
    final collection = getCartCollection(uid);

    final snapshot = await collection.get();

    if (snapshot.docs.isEmpty) {
      return;
    }

    final batch = _firestore.batch();

    for (final doc in snapshot.docs) {
      batch.delete(doc.reference);
    }

    await batch.commit();
  }
}
