import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../Models/Inventoryproduct.dart';

class DashboardRepo extends ChangeNotifier {

  Data? objdata;
  Future<InventoryProduct?> getDashboardData() async {
    try {
      final response = await http.post(
        Uri.parse('http://84.16.235.111:2161/api/inv-dashboard'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "p_operation": 1,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        InventoryProduct obj = InventoryProduct.fromJson(data);
        objdata = obj.data;
        print("Dashboard Response: $data");

        return obj;
      } else {
        print("Error: ${response.statusCode}");
        print("Body: ${response.body}");
        return null;
      }
    } catch (e) {
      print("Exception: $e");
      return null;
    }
  }
}