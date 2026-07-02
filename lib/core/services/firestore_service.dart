import 'package:cloud_firestore/cloud_firestore.dart';

import '../../features/auth/models/user_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get users =>
      _firestore.collection('users');

  Future<void> addUser({
    required String uid,
    required String name,
    required String email,
  }) async {
    await users.doc(uid).set({
      'uid': uid,
      'name': name,
      'email': email,
      'phone': '',
      'image': '',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<UserModel?> getUser(String uid) async {
    final doc = await users.doc(uid).get();

    if (doc.exists) {
      return UserModel.fromJson(
        doc.data()!,
      );
    }

    return null;
  }
}