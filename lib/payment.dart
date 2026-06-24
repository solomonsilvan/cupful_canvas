import 'package:cupful_canvas/paymentsuccess.dart';
import 'package:flutter/material.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key, required int amount, required String custormerName, required String pickupTime});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String? payment;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFEDE0D4),

        appBar: AppBar(
          title: const Text('Payment'),
          backgroundColor: const Color(0xFF5C3C2A),
          foregroundColor: Colors.white,
        ),

        body: Column(
          children: [
            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.all(10),

              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),

                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),

                child: RadioMenuButton(
                  value: 'Cash on Delivery',
                  groupValue: payment,

                  onChanged: (value) {
                    setState(() {
                      payment = value;
                    });
                  },

                  child: Row(
                    children: [
                      Container(
                        height: 45,
                        width: 45,

                        decoration: BoxDecoration(
                          color: Colors.brown.shade100,
                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: const Icon(
                          Icons.payments,
                          color: Color(0xFF5C3C2A),
                        ),
                      ),

                      const SizedBox(width: 12),

                      const Text(
                        'Cash on Delivery',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(10),

              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),

                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),

                child: RadioMenuButton(
                  value: 'RazorPay',
                  groupValue: payment,

                  onChanged: (value) {
                    setState(() {
                      payment = value;
                    });
                  },

                  child: Row(
                    children: [
                      Container(
                        height: 45,
                        width: 45,

                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: const Icon(
                          Icons.account_balance_wallet,
                          color: Colors.blue,
                        ),
                      ),

                      const SizedBox(width: 12),

                      const Text(
                        'RazorPay',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(10),

              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),

                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),

                child: RadioMenuButton(
                  value: 'Google Pay',
                  groupValue: payment,

                  onChanged: (value) {
                    setState(() {
                      payment = value;
                    });
                  },

                  child : Row(
                    children: [
                      Container(
                        height: 45,
                        width: 45,

                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: const Icon(
                          Icons.g_mobiledata,
                          color: Colors.green,
                          size: 35,
                        ),
                      ),

                      const SizedBox(width: 12),

                      const Text(
                        'Google Pay',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const Spacer(),

            Padding(
              padding: const EdgeInsets.all(16),

              child: SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5C3C2A),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  onPressed: () {
                    if (payment == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please select a payment method"),
                        ),
                      );
                      return;
                    }
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PaymentSuccessScreen(
                          amount: 250,
                          customerName: 'solo',
                          pickupTime: "10:30 AM",
                        ),
                      ),
                    );
                  },

                  child: const Text(
                    'Continue Payment',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
