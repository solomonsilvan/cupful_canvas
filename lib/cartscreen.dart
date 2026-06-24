import 'package:cupful_canvas/payment.dart';
//import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {

  final TextEditingController nameController = TextEditingController();

  String selectedTime = 'Select pick-up time';

  final List<Map<String, dynamic>> cartItems = [
    {
      "name": "Cappuccino",
      "price": 180,
      "quantity": 2,
      "size": "Medium",
    },
    {
      "name": "Latte",
      "price": 220,
      "quantity": 1,
      "size": "Large",
    },
  ];

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  double get total {
    double sum = 0;

    for (var item in cartItems) {
      sum += item['price'] * item['quantity'];
    }

    return sum;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Cart"
        ),
        backgroundColor: const Color(0xFF5C3C2A),
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Deliver to",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF5C3C2A),
                  ),
                ),
                const SizedBox(height: 8,),
                TextField(
                  controller: nameController,

                  decoration: const InputDecoration(
                    hintText: "Enter Your Name",
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    ),
                  ),
                const SizedBox(height: 16,),

                const Text(
                  "Pick Up Time",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF5C3C2A),
                  ),
                ),
                const SizedBox(height: 8,),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    "selected Time",
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
                const SizedBox(height:6,),

                const Text(
                  "Available: 9:30 AM - 9:30 PM",
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF5C3C2A),
                  ),
                )
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    title: Text(item['name']),
                    subtitle: Text(
                      '${item['size']} . ₹ ${item['price']} × ${item['quantity']}',
                    ),
                    trailing: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                  ),
                );
              }
            ),
            ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(
                  color: Color(0xFFDDDDDD),
                )
              )
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Total",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF5C3C2A),
                        ),
                      )
                    ],
                  ) 
                ),
              ],
            ),
          ),
          SizedBox(
            width: 160,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5C3C2A),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                ),
              ),
              onPressed:(){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PaymentPage(
                    amount:450,
                    custormerName: "Navin",
                    pickupTime: "7:30 PM",

                  ),
                  ),
                );
              }, 
              child: const Text(
                "Order Now",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              )),
          )
        ],
      ),
    );
  }
}