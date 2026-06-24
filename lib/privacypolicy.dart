//import 'dart:async';

import 'package:flutter/material.dart';

class Privacypolicy extends StatelessWidget {
  const Privacypolicy({super.key});

  static const brown = Color(0xFF5C3C2A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Privacy Policy"),
        backgroundColor: brown,
        foregroundColor: Colors.white,
      ),
      body: Container(
        color: const Color(0xFFEDE0D4),
        padding: const EdgeInsets.all(16),

        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),

              boxShadow: const[
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0,4),
                ),
              ]
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Privacy Policy",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: brown,
                  ),
                ),
                SizedBox(height: 20,),

                Text(
                  "At CupfulCanvas, your privacy is important to us. "
                      "We collect only the information necessary to improve your experience and process your coffee orders.",

                  style: TextStyle(
                    fontSize: 16,
                    height: 1.6,
                    color: brown,
                  ),
                ),

                SizedBox(height: 16,
                ),
                Text(
                  "Information we collect",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: brown,
                  ),
                ),
                 SizedBox(height: 8),

                Text(
                  "• Name and contact details\n"
                      "• Order and payment details\n"
                      "• App usage information",

                  style: TextStyle(
                    fontSize: 16,
                    height: 1.6,
                    color: brown,
                  ),
                ),
                SizedBox(height: 16,),
                Text(
                  "How We Use Information",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: brown,
                  ),
                ),

                SizedBox(height: 8,),

                 Text(
                  "We use your information to process orders, "
                      "improve our services, and provide a better user experience.",

                  style: TextStyle(
                    fontSize: 16,
                    height: 1.6,
                    color: brown,
                  ),
                ),
                SizedBox(height: 16),

                Text(
                  "Security",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: brown,
                  ),
                ),

                SizedBox(height: 8),

                Text(
                  "Your personal information is kept secure and is never shared unnecessarily.",

                  style: TextStyle(
                    fontSize: 16,
                    height: 1.6,
                    color: brown,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}