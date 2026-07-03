import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../Models/Vendorledger.dart';

class VendorLedgerRepository extends ChangeNotifier{
  Future<List<VendorLedger>> getVendorLedger({
    required int accountId,
    required String startDate,
    required String endDate,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('http://84.16.235.111:2161/api/getVendorLedger'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "account_id": accountId,
          "start_date": startDate,
          "end_date": endDate,
        }),
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        if (decoded is List) {
          return decoded
              .map((e) => VendorLedger.fromJson(e))
              .toList();
        }

        if (decoded['data'] != null) {
          return (decoded['data'] as List)
              .map((e) => VendorLedger.fromJson(e))
              .toList();
        }

        return [];
      } else {
        throw Exception(
          'Failed to load ledger. Status Code: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Vendor Ledger Error: $e');
    }
  }
}