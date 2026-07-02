import 'package:flutter/material.dart';

import '../features/auth/widgets/auth_wrapper.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/register_screen.dart';

import '../features/home/screens/home_screen.dart';

import '../features/profile/screen/profile_screen.dart';

class AppRoutes {
  // ================= ROUTES =================

  static const splash = '/';

  static const login = '/login';

  static const register = '/register';

  static const home = '/home';

  static const profile = '/profile';

  // ================= ROUTES MAP =================

  static final routes = <String, WidgetBuilder>{
    splash: (_) => const AuthWrapper(),

    login: (_) => const LoginScreen(),

    register: (_) => const RegisterScreen(),

    home: (_) => const HomeScreen(),

    profile: (_) => const ProfileScreen(),
  };
}