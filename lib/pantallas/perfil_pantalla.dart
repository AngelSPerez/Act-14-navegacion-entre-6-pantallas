import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Back button
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 20),
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(
                    Icons.arrow_back,
                    size: 26,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Avatar
            Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black87, width: 3),
              ),
              child: const Icon(
                Icons.person_outline,
                size: 70,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            // Name
            const Text(
              'Angel Salinas',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 24),
            // Menu items
            const Divider(height: 1, color: Colors.black12),
            _buildMenuItem(icon: Icons.bookmark_border, label: 'Saved'),
            const Divider(height: 1, color: Colors.black12),
            _buildMenuItem(
              icon: Icons.favorite,
              label: 'Liked',
              iconColor: Colors.red,
            ),
            const Divider(height: 1, color: Colors.black12),
            _buildMenuItem(icon: Icons.chat_bubble_outline, label: 'Commented'),
            const Divider(height: 1, color: Colors.black12),
            _buildMenuItem(
              icon: Icons.star,
              label: 'Rates',
              iconColor: Colors.amber,
            ),
            const Divider(height: 1, color: Colors.black12),
            _buildMenuItem(
              icon: Icons.settings_outlined,
              label: 'Configuration',
            ),
            const Divider(height: 1, color: Colors.black12),
            const Spacer(),
            // Log out button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/welcome',
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Log out',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildMenuItem({
    required IconData icon,
    required String label,
    Color iconColor = Colors.black87,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      child: Row(
        children: [
          Icon(icon, size: 24, color: iconColor),
          const SizedBox(width: 16),
          Text(
            label,
            style: const TextStyle(fontSize: 16, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
