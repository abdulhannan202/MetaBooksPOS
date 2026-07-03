import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Graphbars extends ChangeNotifier {
  List<Map<String, dynamic>> bars = [];

  Future<void> getMonthlySalesBars() async {
    try {
      final response = await http.post(
        Uri.parse('http://84.16.235.111:2161/api/sales-invoices'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "operation": 1,
          "start_date": "2020-01-01",
          "end_date": "2030-12-31"
        }),
      );

      print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}");

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);

        print("DATA LENGTH: ${data.length}");

        bars = _generateMonthlyBars(data);
        notifyListeners();
      }
    } catch (e) {
      print("ERROR: $e");
    }
  }

  List<Map<String, dynamic>> _generateMonthlyBars(List<dynamic> invoices) {
    final months = [
      'Jan','Feb','Mar','Apr','May','Jun',
      'Jul','Aug','Sep','Oct','Nov','Dec'
    ];

    List<double> monthlySales = List.filled(12, 0);

    for (var invoice in invoices) {
      try {
        final date = DateTime.parse(invoice['invoice_date']);

        final amount = (double.tryParse(
          invoice['total_amount'].toString(),
        ) ??
            0)
            .round();
        print("amount coming from back end ::: $amount");

        monthlySales[date.month - 1] += amount;
        // Month-wise totals print

      } catch (e) {
        // skip bad data
      }

    }
    for (int i = 0; i < monthlySales.length; i++) {
      print("${months[i]} Total Sales: ${monthlySales[i].round()}");
    }
    double maxSale = monthlySales.reduce((a, b) => a > b ? a : b);
    if (maxSale == 0) maxSale = 1;

    return List.generate(12, (i) {
      return {
        'month': months[i],
        'amount': monthlySales[i],
        'height': monthlySales[i] / maxSale,
        'active': monthlySales[i] > 0,
      };
    });
  }
}