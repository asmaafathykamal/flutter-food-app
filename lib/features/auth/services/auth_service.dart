import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../core/services/firestore_service.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final FirestoreService _firestoreService = FirestoreService();

  // ================= CURRENT USER =================

  User? get currentUser => _auth.currentUser;

  // ================= LOGIN =================

  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    return credential;
  }

  // ================= REGISTER =================

  Future<UserCredential> register({
    required String name,
    required String email,
    required String password,
  }) async {
    // إنشاء الحساب في Firebase Authentication
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;

    if (user != null) {
      // حفظ الاسم داخل Firebase Authentication
      await user.updateDisplayName(name);

      // تحديث بيانات المستخدم
      await user.reload();
    }

    try {
      // حفظ بيانات المستخدم في Firestore
      await _firestoreService.addUser(uid: user!.uid, name: name, email: email);

      debugPrint("USER SAVED SUCCESSFULLY");
    } catch (e) {
      debugPrint("FIRESTORE ERROR: $e");
    }

    return credential;
  }

  // ================= RESET PASSWORD =================

  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  // ================= LOGOUT =================

  Future<void> logout() async {
    await _auth.signOut();
  }
}
