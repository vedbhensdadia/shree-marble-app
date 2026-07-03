import 'package:flutter/material.dart';
import '../models/order.dart';

class CustomerDetailsScreen extends StatelessWidget {
  final Order order;

  const CustomerDetailsScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(order.customerName),
        backgroundColor: const Color(0xFF1A1A2E),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              order.customerName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            Text(
              "Mobile: ${order.mobileNumber}",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text(
              "Address: ${order.address}",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Next step
                },
                icon: const Icon(Icons.calculate),
                label: const Text("Open Marble Calculator"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
