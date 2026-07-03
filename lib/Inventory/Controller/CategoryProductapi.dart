import 'dart:convert';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
import 'package:metabookspos/Inventory/Models/InventoryProducts.dart';

import '../Models/CategoryProducts.dart';

class ItemCategoryApiService extends ChangeNotifier {
  List<CategoryData> inventry=[];
  Future<List<CategoryData>> getItemCategories() async {
    try {
      final response = await http.post(
        Uri.parse('http://84.16.235.111:2161/api/itemCategories'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "p_operation": 1,
        }),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);

        final result = CategoryProducts.fromJson(json);

        inventry = result.data ?? [];

        notifyListeners();

        return inventry;
      } else {
        throw Exception(
          'Failed to load item categories. Status Code: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}