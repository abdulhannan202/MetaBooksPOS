import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

import '../Models/RecentPurchase.dart';

class PurchaseOrderRepo1 extends ChangeNotifier{
  Future<List<RecentpurchaseData>> getPurchaseOrders() async {
    final response = await http.post(
      Uri.parse('http://84.16.235.111:2161/api/purchase-orders'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "operation": 1,
      }),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData =
      jsonDecode(response.body);
      print('Data printed: $jsonData');
      return (jsonData['data'] as List)
          .map((e) => RecentpurchaseData.fromJson(e))
          .toList();
    }

    throw Exception('Failed to load purchase orders');
  }
}