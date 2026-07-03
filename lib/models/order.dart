import 'marble_entry.dart';
import 'side_square_entry.dart';

class Order {
  String customerName;
  String mobileNumber;
  String address;

  // Running Feet Entries
  List<MarbleEntry> runningEntries;

  // Square Feet Entries
  List<MarbleEntry> squareEntries;

  // Side Square Feet Entries
  List<SideSquareEntry> sideSquareEntries;
  Order({
    required this.customerName,
    required this.mobileNumber,
    required this.address,
    required this.runningEntries,
    required this.squareEntries,
    required this.sideSquareEntries,
  });

  Map<String, dynamic> toJson() {
    return {
      'customerName': customerName,
      'mobileNumber': mobileNumber,
      'address': address,
      'runningEntries': runningEntries.map((e) => e.toJson()).toList(),
      'squareEntries': squareEntries.map((e) => e.toJson()).toList(),
      'sideSquareEntries': sideSquareEntries.map((e) => e.toJson()).toList(),
    };
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      customerName: json['customerName'] ?? '',
      mobileNumber: json['mobileNumber'] ?? '',
      address: json['address'] ?? '',

      runningEntries: (json['runningEntries'] as List? ?? [])
          .map((e) => MarbleEntry.fromJson(e))
          .toList(),

      squareEntries: (json['squareEntries'] as List? ?? [])
          .map((e) => MarbleEntry.fromJson(e))
          .toList(),
      sideSquareEntries: (json['sideSquareEntries'] as List? ?? [])
          .map((e) => SideSquareEntry.fromJson(e))
          .toList(),
    );
  }
}
