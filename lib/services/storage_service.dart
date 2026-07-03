import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/order.dart';

class StorageService {
  static const String ordersKey = "orders";

  static Future<void> saveOrders(List<Order> orders) async {
    final prefs = await SharedPreferences.getInstance();

    final data = orders.map((e) => jsonEncode(e.toJson())).toList();

    await prefs.setStringList(ordersKey, data);
  }

  static Future<List<Order>> loadOrders() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getStringList(ordersKey);

    if (data == null || data.isEmpty) {
      return [];
    }

    return data.map((e) => Order.fromJson(jsonDecode(e))).toList();
  }
}
