// import 'package:flutter/material.dart';

// class RegisterScreen extends StatefulWidget {
//   RegisterScreen({super.key});

//   final TextEditingController nameController = TextEditingController();

//   final TextEditingController emailController = TextEditingController();

//   final TextEditingController passwordController = TextEditingController();

//   static const Color brown = Color(0xFF5C3C2A);

//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   @override
//   Widget build(BuildContext context, TextEditingController? nameController, TextEditingController? emailController) {
//     return Scaffold(
//       backgroundColor: const Color.fromARGB(255, 183, 120, 97),
//       appBar: AppBar(
//         backgroundColor: const Color.fromARGB(255, 183, 120, 97),
//         elevation: 0,
//         iconTheme: const IconThemeData(color: Colors.brown),

//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(25),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 "Create Account ☕",
//                 style: TextStyle(
//                   fontSize: 30,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.brown,
//                 ),
//               ),
//                const SizedBox(
//                 height: 10,
//               ),

//               Text(
//                 "Register To Continue",
//                 style: TextStyle(
//                   fontSize: 16,
//                   color: Colors.brown,
//                 ),
//               ),
//               const SizedBox(height: 10,),

//               TextField(
//                 controller: nameController,
//                 decoration: InputDecoration(
//                   filled: true,
//                   fillColor: Colors.white,
//                   hintText: "Full Name",
//                   prefixIcon: const Icon(
//                     Icons.person,
//                     color: Colors.brown,),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(25),
//                       borderSide: BorderSide.none,
//                     ),
//                 ),

//               ),

//               const SizedBox(
//                 height: 20,
//               ),

//               TextField(
//                 controller: emailController,
//                 decoration: InputDecoration(
//                   filled: true,
//                   fillColor: Colors.white,
//                   hintText: 'Emain',
//                   prefixIcon: const Icon(
//                     Icons.email
//                   ),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(25),
//                     borderSide: BorderSide.none,
//                   ),
//                 ),
//               ),
//               const SizedBox(
//                 height: 20,
//               ),
//               TextField(
//                 controller: widget.passwordController,
//                 obscureText: true,
//                 decoration: InputDecoration(

//                   filled: true,
//                   fillColor: Colors.white,
//                   hintText: 'Password',
//                   prefixIcon: const Icon(
//                     Icons.lock
//                   ),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(25),
//                     borderSide: BorderSide.none,
//                   ),
//                 ),
//               ),

//             ],
//           ),
//         ) ),
//     );
//   }
// }

//import 'package:cupful_canvas/homescreen.dart';
import 'package:cupful_canvas/login2.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  static const Color brown = Color(0xFF5C3C2A);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 183, 120, 97),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 183, 120, 97),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.brown),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: const Text(
                  "Create Account ☕",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              Center(
                child: const Text(
                  "Register To Continue",
                  style: TextStyle(fontSize: 16, color: Colors.brown),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: widget.nameController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: "Full Name",
                  prefixIcon: const Icon(Icons.person, color: Colors.brown),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: widget.emailController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: "Email",
                  prefixIcon: const Icon(Icons.email, color: Colors.brown),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: widget.passwordController,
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
              const SizedBox(height: 35),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(15),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => loginn()),
                    );
                  },
                  child: const Text(
                    "REGISTER",
                    style: TextStyle(
                      fontSize: 18.0,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already Have An Account?",
                    style: TextStyle(color: Colors.brown),
                  ),
                  const SizedBox(width: 5),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Login",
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
