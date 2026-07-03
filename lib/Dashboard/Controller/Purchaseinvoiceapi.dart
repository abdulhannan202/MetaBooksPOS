import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PurchaseOrderRepo extends ChangeNotifier {

  double totalAmount = 0.0;

  Future<List<dynamic>> getPurchaseOrders({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final response = await http.post(
      Uri.parse('http://84.16.235.111:2161/api/purchase-orders'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "operation": 1,
        "start_date":
        "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}",
        "end_date":
        "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}",
      }),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> decoded =
      jsonDecode(response.body);

      final List<dynamic> purchaseOrders =
          decoded['data'] ?? [];

      totalAmount = purchaseOrders.fold(
        0.0,
            (sum, order) =>
        sum +
            (double.tryParse(order['total_price'].toString()) ?? 0.0),
      );

      print("Total Purchase Amount: $totalAmount");

      return purchaseOrders;
    }

    throw Exception("Failed to load purchase orders");
  }
}