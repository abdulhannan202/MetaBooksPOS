
import 'package:flutter/material.dart';
import 'package:metabookspos/Dashboard/Controller/Graphcontroller.dart';
import 'package:metabookspos/Dashboard/Controller/RecentPurchaseapi.dart';
import 'package:metabookspos/Sales/Controller/SalesInvoicesapi.dart';


import 'package:provider/provider.dart';

import 'package:metabookspos/Sales/sales.dart';
import 'package:metabookspos/Dashboard/MainNavigationScreen.dart';
import 'Dashboard/Controller/Inventoryandlowstockapi.dart';
import 'Dashboard/Controller/Purchaseinvoiceapi.dart';
import 'Dashboard/Controller/Salesinvoicesapi.dart';
import 'Dashboard/Controller/TopProductsapi.dart';

import 'Inventory/Controller/CategoryProductapi.dart';

import 'Purchase/Controllers/purchasecontroller.dart';
import 'Report/Controller/Accountsrepo.dart';
import 'Report/Controller/Venderledgerrepo.dart';



void main() {
  WidgetsFlutterBinding.ensureInitialized();
  //  Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );


  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => SalesInvoiceRepo(),
        ),
        ChangeNotifierProvider(
          create: (_) => SalesInvoiceRepo1(),
          child: const SalesScreen(),
        ),
        ChangeNotifierProvider(
        create: (_) =>PurchaseOrderRepo(),
        ),
        ChangeNotifierProvider(
          create: (_) =>PurchaseOrderRepo1(),
        ),
        ChangeNotifierProvider(
          create: (_) => DashboardRepo(),
        ),
        ChangeNotifierProvider(
          create: (_) => ProductProfitLossRepo(),
        ),
        ChangeNotifierProvider(create: (_)=>PurchaseRepo()),
        ChangeNotifierProvider(
          create: (_) => ItemCategoryApiService(),
        ),
        ChangeNotifierProvider(create: (_)=>Accountlov()),
        ChangeNotifierProvider(create: (_)=>VendorLedgerRepository()),
        ChangeNotifierProvider(create: (_)=>Graphbars()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),
      home: MainNavigationScreen(),
    );
  }
}