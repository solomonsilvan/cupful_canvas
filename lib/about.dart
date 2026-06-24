import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDE0D4),
      appBar: AppBar(
        backgroundColor: const Color(0xFF5C3C2A),
        title: const Text(
          "About",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFF5C3C2A),
              child: Icon(
                Icons.local_cafe,
                size: 50,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "CupFu Coffee",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5C3C2A),
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Version 1.0.0",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "CupFu Coffee is a simple coffee ordering application developed using Flutter. It allows users to browse coffee, add items to favorites and cart, place orders, and make payments through an easy-to-use interface.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 30),

            const Divider(),

            ListTile(
              leading: const Icon(
                Icons.email,
                color: Color(0xFF5C3C2A),
              ),
              title: const Text("support@cupfu.com"),
            ),

            ListTile(
              leading: const Icon(
                Icons.phone,
                color: Color(0xFF5C3C2A),
              ),
              title: const Text("+91 9876543210"),
            ),

            ListTile(
              leading: const Icon(
                Icons.location_on,
                color: Color(0xFF5C3C2A),
              ),
              title: const Text("Kerala, India"),
            ),
          ],
        ),
      ),
    );
  }
}