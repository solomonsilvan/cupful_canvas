// import 'package:cupful_canvas/login.dart';
//import 'package:cupful_canvas/payment.dart';
import 'package:cupful_canvas/splash.dart';
// import 'package:cupful_canvas/pafmentsuccess.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
