// import 'package:cupful_canvas/RegisterScreen.dart';
import 'package:cupful_canvas/registerscreen.dart';
import 'package:cupful_canvas/rootnav.dart';
import 'package:flutter/material.dart';

// ignore: camel_case_types
class loginn extends StatefulWidget {
  loginn({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  State<loginn> createState() => _loginnState();
}

// ignore: camel_case_types
class _loginnState extends State<loginn> {
  TextEditingController? emailController;

  @override
  Widget build(BuildContext context) {
    TextEditingController? passwordController;
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 183, 120, 97),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              Icon(Icons.coffee, size: 70, color: Colors.brown),

              const SizedBox(height: 10),

              const Text(
                "Welcome Back ☕",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown,
                ),
              ),

              Text(
                "Login to enter cafe",
                style: TextStyle(fontSize: 16, color: Colors.brown),
              ),

              const SizedBox(height: 30),

              TextField(
                controller: emailController,

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,

                  hintText: "Email",

                  prefixIcon: const Icon(Icons.email, color: Colors.brown),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: passwordController,
                obscureText: true,

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,

                  hintText: "Password",

                  prefixIcon: const Icon(Icons.lock, color: Colors.brown),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),

                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              Align(
                alignment: AlignmentGeometry.center,
                child: Text(
                  'forgot password',
                  style: TextStyle(
                    color: const Color.fromARGB(255, 93, 64, 53),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => RootNav()),
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                  ),
                  child: const Text(
                    "LOGIN",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'does not have an Account?',
                    style: TextStyle(fontStyle: FontStyle.normal),
                  ),
                  const SizedBox(width: 10),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RegisterScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      "Register",
                      style: TextStyle(
                        color: Colors.brown,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
