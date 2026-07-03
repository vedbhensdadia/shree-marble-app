import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/marble_entry.dart';
import '../models/side_square_entry.dart';
import '../widgets/side_square_row.dart';
import '../widgets/marble_row.dart';
import '../services/storage_service.dart';

class CalculatorScreen extends StatefulWidget {
  final Order order;

  const CalculatorScreen({super.key, required this.order});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  int runningFocusIndex = -1;
  int squareFocusIndex = -1;
  int sideSquareFocusIndex = -1;
  @override
  void initState() {
    super.initState();

    if (widget.order.runningEntries.isEmpty) {
      widget.order.runningEntries.add(MarbleEntry(length: 0, width: 0, qty: 0));
    }

    if (widget.order.squareEntries.isEmpty) {
      widget.order.squareEntries.add(MarbleEntry(length: 0, width: 0, qty: 0));
    }
    if (widget.order.sideSquareEntries.isEmpty) {
      widget.order.sideSquareEntries.add(
        SideSquareEntry(length: 0, width: 0, qty: 0),
      );
    }
  }

  Future<void> saveCustomerData() async {
    final orders = await StorageService.loadOrders();

    final index = orders.indexWhere(
      (o) =>
          o.customerName == widget.order.customerName &&
          o.mobileNumber == widget.order.mobileNumber,
    );

    if (index != -1) {
      orders[index] = widget.order;
      await StorageService.saveOrders(orders);
    }
  }

  // RUNNING FEET

  void addRunningRow() {
    setState(() {
      widget.order.runningEntries.add(MarbleEntry(length: 0, width: 0, qty: 0));

      widget.order.squareEntries.add(MarbleEntry(length: 0, width: 0, qty: 0));

      widget.order.sideSquareEntries.add(
        SideSquareEntry(length: 0, width: 0, qty: 0),
      );

      runningFocusIndex = widget.order.runningEntries.length - 1;

      squareFocusIndex = -1;
      sideSquareFocusIndex = -1;

      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) {
          setState(() {
            runningFocusIndex = -1;
          });
        }
      });
    });

    saveCustomerData();
  }

  void deleteRunningRow(int index) {
    setState(() {
      if (widget.order.runningEntries.length > 1) {
        widget.order.runningEntries.removeAt(index);
        widget.order.squareEntries.removeAt(index);
        widget.order.sideSquareEntries.removeAt(index);
      }
    });

    saveCustomerData();
  }

  void clearRunning() {
    setState(() {
      widget.order.runningEntries.clear();

      widget.order.runningEntries.add(MarbleEntry(length: 0, width: 0, qty: 0));
    });

    saveCustomerData();
  }

  // SQUARE FEET

  void addSquareRow() {
    setState(() {
      widget.order.squareEntries.add(MarbleEntry(length: 0, width: 0, qty: 0));

      squareFocusIndex = widget.order.squareEntries.length - 1;

      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) {
          setState(() {
            squareFocusIndex = -1;
          });
        }
      });
    });

    saveCustomerData();
  }

  void deleteSquareRow(int index) {
    deleteRunningRow(index);
  }

  void clearSquare() {
    setState(() {
      widget.order.squareEntries.clear();

      widget.order.squareEntries.add(MarbleEntry(length: 0, width: 0, qty: 0));
    });

    saveCustomerData();
  }

  void addSideSquareRow() {
    setState(() {
      widget.order.sideSquareEntries.add(
        SideSquareEntry(length: 0, width: 0, qty: 0),
      );

      sideSquareFocusIndex = widget.order.sideSquareEntries.length - 1;

      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) {
          setState(() {
            sideSquareFocusIndex = -1;
          });
        }
      });
    });

    saveCustomerData();
  }

  void deleteSideSquareRow(int index) {
    deleteRunningRow(index);
  }

  void clearSideSquare() {
    setState(() {
      widget.order.sideSquareEntries.clear();

      widget.order.sideSquareEntries.add(
        SideSquareEntry(length: 0, width: 0, qty: 0),
      );
    });

    saveCustomerData();
  }

  double get runningFeetTotal =>
      widget.order.runningEntries.fold(0, (sum, e) => sum + e.totalFeet);

  double get squareFeetTotal =>
      widget.order.squareEntries.fold(0, (sum, e) => sum + e.squareFeet);
  double get sideSquareTotal =>
      widget.order.sideSquareEntries.fold(0, (sum, e) => sum + e.total);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF4FF),

      appBar: AppBar(
        title: Text(widget.order.customerName),
        backgroundColor: const Color(0xFF1A1A2E),
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.order.mobileNumber.isNotEmpty ||
                widget.order.address.isNotEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (widget.order.mobileNumber.isNotEmpty)
                        Text(widget.order.mobileNumber),

                      if (widget.order.address.isNotEmpty)
                        Text(widget.order.address),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 25),

            Row(
              children: [
                const Text(
                  "Running Square Feet",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(width: 20),

                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2196F3),
                    foregroundColor: Colors.white,
                    elevation: 0,
                  ),
                  onPressed: clearRunning,
                  icon: const Icon(Icons.delete_outline),
                  label: const Text("Clear"),
                ),
              ],
            ),

            const SizedBox(height: 10),
            const Row(
              children: [
                Expanded(
                  child: Center(
                    child: Text(
                      "Length (in)",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Center(
                    child: Text(
                      "Width (in)",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Center(
                    child: Text(
                      "Qty",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Center(
                    child: Text(
                      "Feet",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                SizedBox(width: 48),
              ],
            ),

            const SizedBox(height: 8),

            Column(
              children: widget.order.runningEntries
                  .asMap()
                  .entries
                  .map(
                    (e) => MarbleRow(
                      entry: e.value,
                      autoFocusLength: e.key == runningFocusIndex,
                      onDelete: () => deleteRunningRow(e.key),
                      onChanged: () {
                        setState(() {
                          if (e.key < widget.order.squareEntries.length) {
                            widget.order.squareEntries[e.key].length =
                                widget.order.runningEntries[e.key].length;

                            widget.order.squareEntries[e.key].width =
                                widget.order.runningEntries[e.key].width;

                            widget.order.squareEntries[e.key].qty =
                                widget.order.runningEntries[e.key].qty;
                          }

                          if (e.key < widget.order.sideSquareEntries.length) {
                            widget.order.sideSquareEntries[e.key].length =
                                widget.order.runningEntries[e.key].length;

                            widget.order.sideSquareEntries[e.key].width =
                                widget.order.runningEntries[e.key].width;

                            widget.order.sideSquareEntries[e.key].qty =
                                widget.order.runningEntries[e.key].qty;
                          }
                        });

                        saveCustomerData();
                      },
                      onQtyComplete: addRunningRow,
                    ),
                  )
                  .toList(),
            ),

            const SizedBox(height: 10),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                title: const Text("Total Running Feet"),
                trailing: Text(
                  runningFeetTotal.toStringAsFixed(2),
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Row(
              children: [
                const Text(
                  "Square Feet",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(width: 20),

                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2196F3),
                    foregroundColor: Colors.white,
                    elevation: 0,
                  ),
                  onPressed: clearSquare,
                  icon: const Icon(Icons.delete_outline),
                  label: const Text("Clear"),
                ),
              ],
            ),

            const SizedBox(height: 10),

            const Row(
              children: [
                Expanded(
                  child: Center(
                    child: Text(
                      "Length (in)",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Center(
                    child: Text(
                      "Width (in)",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Center(
                    child: Text(
                      "Qty",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Center(
                    child: Text(
                      "Sq.Ft",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                SizedBox(width: 48),
              ],
            ),

            const SizedBox(height: 8),

            Column(
              children: widget.order.squareEntries
                  .asMap()
                  .entries
                  .map(
                    (e) => MarbleRow(
                      entry: e.value,
                      isSquareFeet: true,
                      autoFocusLength: e.key == squareFocusIndex,
                      onDelete: () => deleteSquareRow(e.key),
                      onChanged: () {
                        setState(() {});
                        saveCustomerData();
                      },
                      onQtyComplete: () {},
                    ),
                  )
                  .toList(),
            ),

            const SizedBox(height: 10),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                title: const Text("Total Square Feet"),
                trailing: Text(
                  squareFeetTotal.toStringAsFixed(2),
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),

            Row(
              children: [
                const Text(
                  "Running Feet",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(width: 12),

                ElevatedButton.icon(
                  onPressed: clearSideSquare,
                  icon: const Icon(Icons.delete_outline, size: 18),
                  label: const Text("Clear"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2196F3),
                    foregroundColor: Colors.white,
                    elevation: 0,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: const [
                  Expanded(
                    child: Text(
                      "Length",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      "Width",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      "Qty",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      "Side",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      "Sq.Ft",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(width: 48),
                ],
              ),
            ),

            const SizedBox(height: 8),

            Column(
              children: widget.order.sideSquareEntries
                  .asMap()
                  .entries
                  .map(
                    (e) => SideSquareRow(
                      entry: e.value,
                      autoFocusLength: sideSquareFocusIndex == e.key,
                      onDelete: () => deleteSideSquareRow(e.key),
                      onChanged: () {
                        setState(() {});
                        saveCustomerData();
                      },
                      onQtyComplete: () {},
                    ),
                  )
                  .toList(),
            ),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                title: const Text("Total Square Feet"),
                trailing: Text(
                  sideSquareTotal.toStringAsFixed(2),
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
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
