import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:metabookspos/Purchase/Model/Purchasemodel.dart';

import 'package:intl/intl.dart';


class PurchaseRepo extends ChangeNotifier {

  List<PurchaseData> list = [];

  int totalInvoiceCount = 0;
  double totalAmount = 0.0;

  final formatter = DateFormat('yyyy-MM-dd');
  Future<List<PurchaseData>> getPurchaseOrders(startDate,endDate) async {
    final response = await http.post(
      Uri.parse('http://84.16.235.111:2161/api/purchase-orders'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "operation": 1,
        "start_date": formatter.format(startDate),
        "end_date": formatter.format(endDate),

      }),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> decoded =
      jsonDecode(response.body);

      final List<dynamic> jsonData = decoded['data'];

      list = jsonData
          .map((e) => PurchaseData.fromJson(e))
          .toList();

      totalInvoiceCount = list.length;

      totalAmount = list.fold(
        0.0,
            (sum, item) =>
        sum +
            (double.tryParse(item.totalPrice.toString()) ?? 0.0),
      );

      notifyListeners();

      return list;
    }

    throw Exception('Failed to load purchase orders');
  }
}