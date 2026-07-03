import 'dart:convert';
import 'package:http/http.dart' as http;

import '../Models/Profitorloss.dart';

class ProfitLossRepository {
  Future<List<Profitorloss>> getProfitLoss({
    required String startDate,
    required String endDate,
  }) async {
    try {
      var request = http.Request(
        'GET',
        Uri.parse('http://84.16.235.111:2161/api/profit-loss'),
      );

      request.headers.addAll({
        'Content-Type': 'application/json',
      });

      request.body = jsonEncode({
        "start_date": startDate,
        "end_date": endDate,
      });

      final streamedResponse = await request.send();
      final response =
      await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        return (decoded as List)
            .map((e) => Profitorloss.fromJson(e))
            .toList();
      } else {
        throw Exception(
          'Failed to load Profit Loss Data: ${response.statusCode}\n${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}