import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../auth/services/auth_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    final colorScheme = Theme.of(context).colorScheme;

    // ================= USER NAME =================
    final String userName = user?.displayName?.trim().isNotEmpty == true
        ? user!.displayName!
        : user?.email?.split('@').first ?? 'User';

    return Scaffold(
      appBar: AppBar(title: const Text('My Profile'), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            // ================= PROFILE IMAGE =================
            // ================= PROFILE IMAGE =================
            Container(
              width: 120,
              height: 120,

              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colorScheme.primaryContainer,
              ),

              child: Icon(
                Icons.person,
                size: 70,
                color: colorScheme.onPrimaryContainer,
              ),
            ),

            const SizedBox(height: 20),

            // ================= USER NAME =================
            Text(
              userName,

              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),

            const SizedBox(height: 8),

            // ================= USER EMAIL =================
            Text(
              user?.email ?? 'No Email',

              style: TextStyle(
                fontSize: 16,
                color: colorScheme.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 35),

            // ================= NAME =================
            _buildProfileItem(
              context,
              icon: Icons.person_outline,
              title: 'Name',
              value: userName,
            ),

            const SizedBox(height: 15),

            // ================= EMAIL =================
            _buildProfileItem(
              context,
              icon: Icons.email_outlined,
              title: 'Email',
              value: user?.email ?? 'No Email',
            ),

            const SizedBox(height: 15),

            // ================= ACCOUNT STATUS =================
            _buildProfileItem(
              context,
              icon: Icons.verified_user_outlined,
              title: 'Account Status',
              value: user?.emailVerified == true ? 'Verified' : 'Not Verified',
            ),

            const SizedBox(height: 35),

            // ================= LOGOUT BUTTON =================
            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton.icon(
                onPressed: () async {
                  await AuthService().logout();

                  if (context.mounted) {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/login',
                      (route) => false,
                    );
                  }
                },

                icon: const Icon(Icons.logout),

                label: const Text(
                  'Logout',

                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),

                style: ElevatedButton.styleFrom(
                  backgroundColor: colorScheme.errorContainer,
                  foregroundColor: colorScheme.onError,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= PROFILE ITEM =================
  Widget _buildProfileItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,

        borderRadius: BorderRadius.circular(15),
      ),

      child: Row(
        children: [
          Icon(icon, size: 28, color: colorScheme.primary),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  style: TextStyle(
                    fontSize: 13,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  value,

                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
