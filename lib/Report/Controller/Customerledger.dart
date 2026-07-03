import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../Models/CustomerLedger.dart';
import '../Models/Vendorledger.dart';

class CustomerledgerRepository extends ChangeNotifier{
  Future<List<CustomerLedger>> getVendorLedger({
    required int accountId,
    required String startDate,
    required String endDate,
  }) async {
    try {
      final data ={
        "account_id": accountId,
        "start_date": startDate,
        "end_date": endDate,
      };
      print("data to be pass for customer ledger: $data");
      final response = await http.post(
        Uri.parse('http://84.16.235.111:2161/api/getCustomerLedger'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(data),
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        print("data from backend:: $decoded");
        if (decoded is List) {
          return decoded
              .map((e) => CustomerLedger.fromJson(e))
              .toList();
        }

        if (decoded['data'] != null) {
          return (decoded['data'] as List)
              .map((e) => CustomerLedger.fromJson(e))
              .toList();
        }

        return [];
      } else {
        throw Exception(
          'Failed to load ledger. Status Code: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Customer Ledger Error: $e');
    }
  }
}