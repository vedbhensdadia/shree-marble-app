import 'package:flutter/material.dart';
import '../models/order.dart';
import '../services/storage_service.dart';
import '../services/pdf_service.dart';
import 'calculator_screen.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  List<Order> orders = [];

  @override
  void initState() {
    super.initState();
    loadOrders();
  }

  Future<void> loadOrders() async {
    orders = await StorageService.loadOrders();
    setState(() {});
  }

  Future<void> saveOrders() async {
    await StorageService.saveOrders(orders);
    setState(() {});
  }

  void addOrder() {
    final nameController = TextEditingController();
    final mobileController = TextEditingController();
    final addressController = TextEditingController();

    final mobileFocus = FocusNode();
    final addressFocus = FocusNode();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          "Add Customer",
          style: TextStyle(
            color: Color(0xFF111827),
            fontWeight: FontWeight.bold,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                textInputAction: TextInputAction.next,
                onSubmitted: (_) {
                  FocusScope.of(context).requestFocus(mobileFocus);
                },
                decoration: const InputDecoration(labelText: "Customer Name"),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: mobileController,
                focusNode: mobileFocus,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                onSubmitted: (_) {
                  FocusScope.of(context).requestFocus(addressFocus);
                },
                decoration: const InputDecoration(labelText: "Mobile Number"),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: addressController,
                focusNode: addressFocus,
                maxLines: 3,
                decoration: const InputDecoration(labelText: "Address"),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              "Cancel",
              style: TextStyle(color: Color(0xFF6B7280)),
            ),
          ),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2563EB),
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              if (nameController.text.trim().isNotEmpty) {
                final newOrder = Order(
                  customerName: nameController.text.trim(),
                  mobileNumber: mobileController.text.trim(),
                  address: addressController.text.trim(),
                  runningEntries: [],
                  squareEntries: [],
                  sideSquareEntries: [],
                );

                orders.add(newOrder);

                await saveOrders();

                if (mounted) {
                  Navigator.pop(context);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CalculatorScreen(order: newOrder),
                    ),
                  );
                }
              }
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  void deleteOrder(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text("Delete Customer"),
        content: Text("Delete ${orders[index].customerName}?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Cancel"),
          ),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF3F4F6),
              foregroundColor: const Color(0xFF374151),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () async {
              orders.removeAt(index);

              await saveOrders();

              if (mounted) {
                Navigator.pop(context);
              }
            },
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.delete_outline, size: 18),
                SizedBox(width: 6),
                Text("Delete"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3ECFA),

      appBar: AppBar(
        title: const Text("Shree Marble"),
        centerTitle: true,
        backgroundColor: const Color(0xFF1F2937),
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: orders.isEmpty
          ? const Center(
              child: Text(
                "No Orders Yet",
                style: TextStyle(fontSize: 18, color: Color(0xFF6B7280)),
              ),
            )
          : ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                return Card(
                  color: const Color(0xFFFFF8E7),
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF2563EB),
                      foregroundColor: Colors.white,
                      child: Text("${index + 1}"),
                    ),

                    title: Text(
                      orders[index].customerName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111827),
                      ),
                    ),

                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(orders[index].mobileNumber),
                        Text(
                          orders[index].address,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.share, color: Colors.blue),
                          onPressed: () {
                            PdfService.shareOrderPdf(orders[index]);
                          },
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Color(0xFF6B7280),
                          ),
                          onPressed: () => deleteOrder(index),
                        ),
                      ],
                    ),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              CalculatorScreen(order: orders[index]),
                        ),
                      );
                    },
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: addOrder,
        backgroundColor: const Color(0xFF2563EB),
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}
