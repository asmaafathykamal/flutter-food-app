import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';

import '../../cart/providers/cart_provider.dart';
import '../../favorites/providers/favorite_provider.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider(this._authService, this._cartProvider, this._favoriteProvider);

  final AuthService _authService;

  final CartProvider _cartProvider;

  final FavoriteProvider _favoriteProvider;

  bool _isLoading = false;

  String? _errorMessage;

  bool _isDisposed = false;

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  User? get currentUser => _authService.currentUser;

  // ================= SAFE NOTIFY =================

  void _safeNotify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  // ================= LOADING =================

  void _setLoading(bool value) {
    if (_isDisposed) return;

    _isLoading = value;

    _safeNotify();
  }

  // ================= ERROR =================

  void _setError(String? message) {
    if (_isDisposed) return;

    _errorMessage = message;

    _safeNotify();
  }

  // ================= LOGIN =================

  Future<bool> login({required String email, required String password}) async {
    try {
      _setLoading(true);

      _setError(null);

      await _authService.login(email: email, password: password);

      // تحميل بيانات المستخدم

      await _cartProvider.loadCart();

      await _favoriteProvider.loadFavorites();

      return true;
    } on FirebaseAuthException catch (e) {
      _setError(e.message);

      return false;
    } catch (e, stackTrace) {
      debugPrint(e.toString());

      debugPrintStack(stackTrace: stackTrace);

      _setError("Something went wrong.");

      return false;
    } finally {
      if (!_isDisposed) {
        _setLoading(false);
      }
    }
  }

  // ================= REGISTER =================

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      _setLoading(true);

      _setError(null);

      await _authService.register(name: name, email: email, password: password);

      // المستخدم الجديد يبدأ بسلة وفيفورت فاضيين

      await _cartProvider.loadCart();

      await _favoriteProvider.loadFavorites();

      return true;
    } on FirebaseAuthException catch (e) {
      _setError(e.message);

      return false;
    } catch (e, stackTrace) {
      debugPrint(e.toString());

      debugPrintStack(stackTrace: stackTrace);

      _setError("Something went wrong.");

      return false;
    } finally {
      if (!_isDisposed) {
        _setLoading(false);
      }
    }
  }

  // ================= RESET PASSWORD =================

  Future<bool> resetPassword(String email) async {
    try {
      _setLoading(true);

      _setError(null);

      await _authService.resetPassword(email);

      return true;
    } on FirebaseAuthException catch (e) {
      _setError(e.message);

      return false;
    } catch (e) {
      debugPrint(e.toString());

      _setError("Something went wrong.");

      return false;
    } finally {
      if (!_isDisposed) {
        _setLoading(false);
      }
    }
  }

  // ================= LOGOUT =================

  Future<void> logout() async {
    try {
      await _authService.logout();

      // مسح بيانات المستخدم القديم من الذاكرة

      _cartProvider.clearLocalCart();

      _favoriteProvider.clearLocalFavorites();
    } catch (e) {
      debugPrint(e.toString());

      _setError("Something went wrong.");
    }
  }

  // ================= DISPOSE =================

  @override
  void dispose() {
    _isDisposed = true;

    super.dispose();
  }
}
