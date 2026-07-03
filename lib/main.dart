import 'package:flutter/material.dart';
import 'screens/orders_screen.dart';

void main() {
  runApp(const ShreeMarbleApp());
}

class ShreeMarbleApp extends StatelessWidget {
  const ShreeMarbleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shree Marble',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const OrdersScreen(),
    );
  }
}
