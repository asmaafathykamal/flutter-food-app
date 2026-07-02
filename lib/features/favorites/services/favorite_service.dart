import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/favorite_model.dart';

class FavoriteService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  CollectionReference getFavoriteCollection(
    String uid,
  ) {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('favorites');
  }

  Future<void> addFavorite({
    required String uid,
    required FavoriteModel meal,
  }) async {
    await getFavoriteCollection(uid)
        .doc(meal.id)
        .set(meal.toJson());
  }

  Future<void> removeFavorite({
    required String uid,
    required String mealId,
  }) async {
    await getFavoriteCollection(uid)
        .doc(mealId)
        .delete();
  }

  Future<List<FavoriteModel>> getFavorites(
    String uid,
  ) async {
    final snapshot =
        await getFavoriteCollection(uid).get();

    return snapshot.docs
        .map(
          (doc) => FavoriteModel.fromJson(
            doc.data() as Map<String, dynamic>,
          ),
        )
        .toList();
  }
}