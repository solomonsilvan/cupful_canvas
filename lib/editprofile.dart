import 'package:flutter/material.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {

  final TextEditingController emailcontroller = TextEditingController(text: "navinsunil@gmail.com");
  final TextEditingController namecontroller = TextEditingController(text: 'Navin');
  final TextEditingController phonecontroller = TextEditingController(text: "9656334490");

  static const brown = Color(0xFF5C3C2A);
  static const beige = Color(0xFFEDE0D4);

  @override
  void dispose() {

    namecontroller.dispose();
    emailcontroller.dispose();
    phonecontroller.dispose();

    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: beige,
       appBar: AppBar(
        backgroundColor: brown,
        title: Text(
          "Edit Profile",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
       ),
       body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFFBCAAA4),
              child: Icon(
                Icons.person,
                size: 55,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 14,),

            TextButton.icon(onPressed: (){},
               icon: const Icon(
                Icons.camera_alt,
                color: brown,
               ),
               label: const Text(
                "Change Photo",
                style: TextStyle(
                  color: brown,
                  fontWeight: FontWeight.w600,
                ),
               ),
            ),

            const SizedBox(height: 30,),
            profileField(
              title: "Full Name",
              controller: namecontroller,
              icon: Icons.person,
            ),

            const SizedBox(height: 18),

            profileField(
              title: "Email",
              controller: emailcontroller,
              icon: Icons.email,
            ),

            const SizedBox(height: 18),

            profileField(
              title: "Phone Number",
              controller: phonecontroller,
              icon: Icons.phone,
            ),
            SizedBox(height: 35,),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: brown,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  )
                ),

              
                onPressed: (){
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: 
                    Text("Profile Updated"))
                  );
                }, 
                child: Text(
                  "Save Changes",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                )),
            )
          ],
        ),
       ),
    );
  }
  
  Widget profileField({
    required String title,
    required TextEditingController controller,
    required IconData icon,
  }){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: brown,
          ),
        ),
        const SizedBox(height: 8,),

        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              prefixIcon: Icon(
                icon,
                color: brown,
              ),
              border: InputBorder.none,

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 18,
              ),
            ),
          ),
        ),
      ],
    );
  }
}