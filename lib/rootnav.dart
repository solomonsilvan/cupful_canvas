//import 'package:cupfu/profile_screen.dart';
//import 'package:cupful_canvas/favoriteScreen.dart';
import 'package:cupful_canvas/cartscreen.dart';
import 'package:cupful_canvas/favoritescreen.dart';
import 'package:cupful_canvas/homescreen.dart';
import 'package:cupful_canvas/profilescreen.dart';
import 'package:flutter/material.dart';
//import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
//import 'cartedcoffee.dart';
//import 'favorites_screen.dart';
//import 'home_screen.dart';

class RootNav extends StatefulWidget {
  const RootNav({super.key});

  @override
  State<RootNav> createState() => _RootNavState();
}

class _RootNavState extends State<RootNav> {
  int index = 0;

  static const Color brown = Color(0xFF5C3C2A);
  static const Color beige = Color(0xFFEDE0D4);

  final List<Widget> pages = [
    HomeScreen(),
    FavoritesScreen(),
    //  FavoritesScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: beige,

      body: IndexedStack(index: index, children: pages),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,

        onTap: (i) {
          setState(() {
            index = i;
          });
        },

        selectedItemColor: brown,

        unselectedItemColor: brown.withValues(alpha: 0.6),

        backgroundColor: Colors.white,

        type: BottomNavigationBarType.fixed,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
