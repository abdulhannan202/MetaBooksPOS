import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

import '../../Dashboard/Models/SalesInvoices.dart';

class SalesInvoiceRepo1 extends ChangeNotifier {
  double totalAmount = 0.0;
  int totalInvoiceCount = 0;

  List<SalesInvoices> invoices = []; // ⭐ ADD THIS

  Future<void> getSalesData(fromdate,todate) async {
    final formatter = DateFormat('yyyy-MM-dd');
    try {
      final response = await http.post(
        Uri.parse('http://84.16.235.111:2161/api/sales-invoices'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "operation": 1,

            "start_date": formatter.format(fromdate),
            "end_date": formatter.format(todate),

        }),
      );
      print("Status Code: ${response.statusCode}");
      print("Request Body: ${jsonEncode({
        "operation": 1,
        "start_date": formatter.format(fromdate),
        "end_date": formatter.format(todate),
      })}");

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);

        invoices = data.map((e) => SalesInvoices.fromJson(e)).toList();
        print("Response: ${response.body}");
        totalInvoiceCount = invoices.length;
        print("Hello I am here :$totalInvoiceCount");
        totalAmount = invoices.fold(
          0.0,
              (sum, item) => sum + (double.tryParse(item.totalAmount ?? "0") ?? 0.0),
        );

        notifyListeners();
      }
    } catch (e) {
      print("Error: $e");
    }
  }
}