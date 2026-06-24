import 'package:flutter/material.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  static const brown = Color(0xFF5C3C2A);

  @override
  Widget build(BuildContext context) {

    final List<Map<String, dynamic>> orders = [

      {
        "total": 540,
        "pickupTime": "10:30 AM",
        "items": [
          "Cappuccino · Medium x2",
          "Latte · Large x1",
        ],
      },

      {
        "total": 320,
        "pickupTime": "1:00 PM",
        "items": [
          "Espresso x2",
        ],
      },

      {
        "total": 760,
        "pickupTime": "6:15 PM",
        "items": [
          "Mocha · Large x2",
          "Cold Coffee x1",
        ],
      },
    ];

    return Scaffold(

      appBar: AppBar(
        title: const Text('Orders'),
        backgroundColor: brown,
        foregroundColor: Colors.white,
      ),

      body: ListView.builder(

        itemCount: orders.length,

        itemBuilder: (context, index) {

          final order = orders[index];

          return Card(

            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),

            elevation: 3,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),

            child: Padding(
              padding: const EdgeInsets.all(14),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                    children: [

                      Text(
                        '₹ ${order['total']}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: brown,
                        ),
                      ),

                      Text(
                        'Preparation: ${order['pickupTime']}',
                        style: const TextStyle(
                          color: Colors.brown,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  const Divider(),

                  const SizedBox(height: 6),

                  ...List.generate(
                    order['items'].length,
                        (i) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),

                      child: Row(
                        children: [

                          const Icon(
                            Icons.coffee,
                            size: 18,
                            color: brown,
                          ),

                          const SizedBox(width: 8),

                          Expanded(
                            child: Text(
                              order['items'][i],
                              style: const TextStyle(
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}