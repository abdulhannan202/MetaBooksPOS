import 'dart:convert';
import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;

import '../Models/Accounts_Lov.dart';

class Accountlov extends ChangeNotifier{
  List<Accounts_Lov> accountsList = [];
  List<Accounts_Lov> customerList = [];
  Accounts_Lov? selectedAccount;
  bool isLoadingAccounts = false;
  Future<void> getAccounts() async {
    try {

        isLoadingAccounts = true;


      final response = await http.get(
        Uri.parse("http://84.16.235.111:2161/api/venderAccounts"),
        headers: {
          "Content-Type": "application/json",
        },
      );
      print("response::: ${response.body}");

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        print("decoded response::: ${data}");
          accountsList =
              data.map((e) => Accounts_Lov.fromJson(e)).toList();

      } else {
        debugPrint("Failed : ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Error : $e");
    } finally {

        isLoadingAccounts = false;

    }
  }

  Future<void> getcustomeraccounts() async {
    try {

      isLoadingAccounts = true;


      final response = await http.get(
        Uri.parse("http://84.16.235.111:2161/api/getaccounts"),
        headers: {
          "Content-Type": "application/json",
        },
      );
      print("response::: ${response.body}");

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        print("decoded response::: ${data}");
        customerList =
            data.map((e) => Accounts_Lov.fromJson(e)).toList();

      } else {
        debugPrint("Failed : ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Error : $e");
    } finally {

      isLoadingAccounts = false;

    }
  }
}