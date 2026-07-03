import 'dart:convert';
import 'package:http/http.dart' as http;

class ProductApiService {
  Future<dynamic> getProducts() async {
    try {
      final response = await http.post(
        Uri.parse('http://84.16.235.111:2161/api/products'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "p_operation": 1,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data;
      } else {
        throw Exception(
          'Failed to load products. Status Code: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}