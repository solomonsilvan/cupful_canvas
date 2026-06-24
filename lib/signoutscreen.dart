import 'package:cupful_canvas/login2.dart';
import 'package:flutter/material.dart';

class SignOutScreen extends StatelessWidget {
  const SignOutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown.shade50,
      appBar: AppBar(backgroundColor: Colors.brown.shade700,
      title: Text(
        "Sign Out",
        style: TextStyle(color: Colors.white),
      ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.logout,
                size: 90,
                color: Colors.brown.shade800,
              ),
              const SizedBox(height: 20,),
              const Text(
                "Are you sure you want to sign out?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown.shade800,
                    foregroundColor: Colors.white
                  ),
                onPressed: (){
                  Navigator.pushAndRemoveUntil(
                    context, 
                    MaterialPageRoute(builder: (context)=> loginn(),),
                    (route) => false,
                    );
                },
                child: const Text("Yes, Sign Out"),
                ),
              ),
              const SizedBox(height: 15,),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton(onPressed:(){
                  Navigator.pop(context);
                },
                child: const Text(("cancel"),
                ),
                ),
              ),
            ],
        ),
        ),
      ),
    );
  }
}
