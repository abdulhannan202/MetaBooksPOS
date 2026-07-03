import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ProductProfitLossRepo extends ChangeNotifier {

  Future<List<dynamic>> getProductProfitLoss() async {
    final response = await http.post(
      Uri.parse('http://84.16.235.111:2161/api/product-profit-loss'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "p_operation": 1,
        "p_product_id": null,
        "p_start_date": "2026-01-01",
        "p_end_date": "2026-12-31"
      }),
    );

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);

      List<dynamic> products = jsonData['data'] ?? [];

      // Sort by total_sale (Highest First)
      products.sort((a, b) {
        double saleA = double.tryParse(a['total_sale'].toString()) ?? 0;
        double saleB = double.tryParse(b['total_sale'].toString()) ?? 0;
        return saleB.compareTo(saleA);
      });

      return products;
    } else {
      throw Exception('Failed to load products');
    }
  }
}