import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/password_field.dart';

import '../providers/auth_provider.dart';
import 'forgot_password_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // ================= FORM =================

  final _formKey = GlobalKey<FormState>();

  // ================= CONTROLLERS =================

  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  // ================= DISPOSE =================

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  // ================= LOGIN =================

  Future<void> login() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final authProvider = context.read<AuthProvider>();

    final success = await authProvider.login(
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
    );

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Login Successfully")));

      // بعد تسجيل الدخول:
      // AuthProvider يقوم بتحميل:
      // 1. Cart
      // 2. Favorites

      // لو عندك Route للـ Home
      // Navigator.pushReplacementNamed(
      //   context,
      //   AppRoutes.home,
      // );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(authProvider.errorMessage ?? "Login Failed")),
      );
    }
  }

  // ================= UI =================

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Form(
            key: _formKey,

            child: Column(
              children: [
                const SizedBox(height: 40),

                // ================= LOGO =================
                const Icon(Icons.restaurant, size: 90),

                const SizedBox(height: 20),

                // ================= TITLE =================
                Text(
                  "Welcome Back",

                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text("Login to continue", style: theme.textTheme.bodyMedium),

                const SizedBox(height: 40),

                // ================= EMAIL =================
                CustomTextField(
                  controller: emailController,

                  hintText: "Enter your email",

                  labelText: "Email",

                  prefixIcon: Icons.email_outlined,

                  keyboardType: TextInputType.emailAddress,

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Email is required";
                    }

                    if (!value.contains("@")) {
                      return "Enter a valid email";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // ================= PASSWORD =================
                PasswordField(
                  controller: passwordController,

                  hintText: "Enter your password",

                  labelText: "Password",

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Password is required";
                    }

                    if (value.length < 6) {
                      return "Password must be at least 6 characters";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 10),

                // ================= FORGOT PASSWORD =================
                Align(
                  alignment: Alignment.centerRight,

                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => const ForgotPasswordScreen(),
                        ),
                      );
                    },

                    child: const Text("Forgot Password?"),
                  ),
                ),

                const SizedBox(height: 10),

                // ================= LOGIN BUTTON =================
                Consumer<AuthProvider>(
                  builder: (context, authProvider, child) {
                    return CustomButton(
                      text: "Login",

                      isLoading: authProvider.isLoading,

                      onPressed: login,
                    );
                  },
                ),

                const SizedBox(height: 30),

                // ================= DIVIDER =================
                Row(
                  children: [
                    const Expanded(child: Divider()),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),

                      child: Text("OR", style: theme.textTheme.bodyMedium),
                    ),

                    const Expanded(child: Divider()),
                  ],
                ),

                const SizedBox(height: 30),

                // ================= REGISTER =================
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    const Text("Don't have an account?"),

                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (_) => const RegisterScreen(),
                          ),
                        );
                      },

                      child: const Text("Create Account"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
