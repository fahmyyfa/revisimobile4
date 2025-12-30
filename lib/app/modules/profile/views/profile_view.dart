import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../theme/controllers/theme_controller.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;
    final themeController = Get.find<ThemeController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Profil Saya'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // AVATAR
            CircleAvatar(
              radius: 48,
              backgroundColor: Colors.blue.shade100,
              child: const Icon(Icons.person, size: 48, color: Colors.blue),
            ),

            const SizedBox(height: 12),

            // EMAIL
            Text(
              user?.email ?? '-',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 4),

            // ROLE (DUMMY UNTUK DEMO)
            const Text('Role: User', style: TextStyle(color: Colors.grey)),

            const SizedBox(height: 24),

            // INFO CARD
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.email),
                    title: const Text('Email'),
                    subtitle: Text(user?.email ?? '-'),
                  ),
                  const Divider(height: 0),
                  const ListTile(
                    leading: Icon(Icons.verified_user),
                    title: Text('Status'),
                    subtitle: Text('Login aktif'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 🌙 THEME TOGGLE (SharedPreferences – POINT P2)
            Obx(() {
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SwitchListTile(
                  title: const Text('Mode Gelap'),
                  secondary: const Icon(Icons.dark_mode),
                  value: themeController.isDarkMode.value,
                  onChanged: (_) {
                    themeController.toggleTheme();
                  },
                ),
              );
            }),

            const Spacer(),

            // LOGOUT (SUPABASE)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () async {
                  await Supabase.instance.client.auth.signOut();
                  Get.offAllNamed('/login');
                },
                icon: const Icon(Icons.logout),
                label: const Text('Logout'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
