import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SalesInvoiceRepo extends ChangeNotifier {

  double totalAmount = 0.0;

  Future<List<dynamic>> getSalesInvoices({
    required DateTime startDate,
    required DateTime endDate,
  }) async {

    final response = await http.post(
      Uri.parse('http://84.16.235.111:2161/api/sales-invoices'),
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

      final List<dynamic> invoices =
      List<dynamic>.from(jsonDecode(response.body));

      totalAmount = invoices.fold(
        0.0,
            (sum, invoice) =>
        sum + double.tryParse(invoice['total_amount'].toString())!,
      );

      print("Total Amount: $totalAmount");

      return invoices;
    }

    throw Exception("Failed to load invoices");
  }
}
