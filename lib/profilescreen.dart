//import 'package:cupfu/about_screen.dart';
//import 'package:cupfu/editprofile_screen.dart';
//import 'package:cupfu/favorites_screen.dart';
//import 'package:cupfu/order_screen.dart';
//import 'package:cupfu/privacy_policy_screen.dart';
import 'package:cupful_canvas/about.dart';
import 'package:cupful_canvas/editprofile.dart';
import 'package:cupful_canvas/favoritescreen.dart';
import 'package:cupful_canvas/orderscreen.dart';
import 'package:cupful_canvas/privacypolicy.dart';
import 'package:cupful_canvas/signoutscreen.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController nameController = TextEditingController();

  bool editing = false;

  static const brown = Color(0xFF5C3C2A);
  static const beige = Color(0xFFEDE0D4);

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (nameController.text.isEmpty) {
      nameController.text = "solomon";
    }

    return Scaffold(
      backgroundColor: beige,

      appBar: AppBar(
        backgroundColor: brown,

        title: const Text('Profile', style: TextStyle(color: Colors.white)),

        iconTheme: const IconThemeData(color: Colors.white),

        actions: [
          IconButton(
            icon: Icon(editing ? Icons.check : Icons.edit, color: Colors.white),

            onPressed: () {
              setState(() {
                editing = !editing;
              });
            },
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),

        children: [
          Container(
            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),

            child: Row(
              children: [
                const CircleAvatar(
                  radius: 35,
                  backgroundColor: Color(0xFFBCAAA4),

                  child: Icon(Icons.person, size: 40, color: Colors.white),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: editing
                      ? TextField(
                          controller: nameController,

                          decoration: const InputDecoration(
                            border: UnderlineInputBorder(),
                            hintText: 'Enter your name',
                          ),
                        )
                      : Text(
                          nameController.text,

                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: brown,
                          ),
                        ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Account',

            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: brown,
            ),
          ),

          const SizedBox(height: 12),

          menuTile(
            icon: Icons.history,
            title: 'Orders',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => OrderHistoryScreen()),
              );
            },
          ),

          const SizedBox(height: 8),

          menuTile(
            icon: Icons.favorite,
            title: 'Favorites',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FavoritesScreen()),
              );
            },
          ),

          const SizedBox(height: 8),

          menuTile(
            icon: Icons.info,
            title: 'About',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AboutScreen()),
              );
            },
          ),

          const SizedBox(height: 8),

          menuTile(
            icon: Icons.privacy_tip,
            title: 'Privacy Policy',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Privacypolicy()),
              );
            },
          ),

          const SizedBox(height: 8),

          menuTile(
            icon: Icons.settings,
            title: 'Settings',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => EditProfile()),
              );
            },
          ),

          const SizedBox(height: 8),

          menuTile(
            icon: Icons.logout,
            title: 'Sign Out',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SignOutScreen()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget menuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),

        child: Row(
          children: [
            Icon(icon, color: brown),

            const SizedBox(width: 12),

            Text(title, style: const TextStyle(fontSize: 15, color: brown)),

            const Spacer(),

            const Icon(Icons.chevron_right, color: brown),
          ],
        ),
      ),
    );
  }
}
