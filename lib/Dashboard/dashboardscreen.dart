import 'package:flutter/material.dart';
import 'package:metabookspos/Dashboard/Models/RecentPurchase.dart';
import 'package:provider/provider.dart';

import 'Controller/Inventoryandlowstockapi.dart';
import 'Controller/Purchaseinvoiceapi.dart';
import 'Controller/RecentPurchaseapi.dart';
import 'Controller/Salesinvoicesapi.dart';
import 'Controller/TopProductsapi.dart';
import 'Models/SalesInvoices.dart';
import 'Widgets/chartbar.dart';
import 'Widgets/dashboardheader.dart';
import 'Widgets/recentpurchase.dart';
import 'Widgets/statrow.dart';
import 'Widgets/topproducts.dart';


class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> _navItems = [
    {'icon': Icons.dashboard_rounded, 'label': 'Home'},
    {'icon': Icons.receipt_outlined, 'label': 'Sales'},
    {'icon': Icons.shopping_cart_outlined, 'label': 'Purchase'},
    {'icon': Icons.inventory_2_outlined, 'label': 'Inventory'},
    {'icon': Icons.bar_chart_rounded, 'label': 'Reports'},
  ];
  SalesInvoices? obj;
  bool isLoading = true;
  List<RecentpurchaseData> purchaseOrders = [];
  bool isLoading1 = true;

  @override
  void initState() {
    super.initState();
    fetchData();
    purchasedata();
    inventoryfunction();
    fetchTopProducts();
    fetchPurchaseOrders();
  }

  Future<void> fetchData() async {
    try {
      final repo =
      Provider.of<SalesInvoiceRepo>(context, listen: false);

      await repo.getSalesInvoices(
        startDate: DateTime(2026, 3, 1),
        endDate: DateTime(2026, 6, 30),
      );

      print(repo.totalAmount);

      setState(() {
        // obj = SalesInvoices.fromJson(response[0]);
        isLoading = false;
      });
    } catch (e) {
      print(e);
      setState(() {
        isLoading = false;
      });
    }
  }
  Future<void> purchasedata() async {
    try {
      final repo =
      Provider.of<PurchaseOrderRepo>(context, listen: false);

      await repo.getPurchaseOrders(
        startDate: DateTime(2026, 3, 1),
        endDate: DateTime(2026, 6, 30),
      );

      print(repo.totalAmount);

      setState(() {
        // obj = SalesInvoices.fromJson(response[0]);
        isLoading = false;
      });
    } catch (e) {
      print(e);
      setState(() {
        isLoading = false;
      });
    }
  }
  Future<void> inventoryfunction() async {
    try {
      final repo =
      Provider.of<DashboardRepo>(context, listen: false);

      await repo.getDashboardData(

      );



      setState(() {
        // obj = SalesInvoices.fromJson(response[0]);
        isLoading = false;
      });
    } catch (e) {
      print(e);
      setState(() {
        isLoading = false;
      });
    }
  }
  List<dynamic> topProducts = [];

  Future<void> fetchTopProducts() async {
    try {
      final data = await Provider.of<ProductProfitLossRepo>(
        context,
        listen: false,
      ).getProductProfitLoss();

      setState(() {
        topProducts = data; // saari sorted list
      });
    } catch (e) {
      debugPrint(e.toString());
    }
  }
  Future<void> fetchPurchaseOrders() async {
    try {
      purchaseOrders =
      await PurchaseOrderRepo1().getPurchaseOrders();
      purchaseOrders.sort(
            (a, b) => DateTime.parse(b.orderDate.toString())
            .compareTo(DateTime.parse(a.orderDate.toString())),
      );

      setState(() {
        isLoading1 = false;
      });
    } catch (e) {
      print(e);
      setState(() {
        isLoading1 = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          DashboardHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  Consumer3<SalesInvoiceRepo,PurchaseOrderRepo,DashboardRepo>(
                    builder: (context,stf,pr,db,child) {
                      return StatsRow(totalamount: stf.totalAmount.toString() ?? "0",
                        prtotalamount: pr.totalAmount.toString() ?? "0"
                        , totalproducts: db.objdata?.totalProducts.toString()?? "0",
                        lowstockalert: db.objdata?.lowStockAlert.toString()?? "0",);
                    }
                  ),
                  const SizedBox(height: 12),


                  SizedBox(
                    height: 220,
                      child: ChartScreen()),
                  const SizedBox(height: 10),
                  TopProductsCard( products: topProducts,),
                  const SizedBox(height: 10),
                  LowStockAlert(invoices: purchaseOrders,),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ],
      ),

    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFE8ECF5), width: 0.5),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: _navItems.asMap().entries.map((entry) {
              final i = entry.key;
              final item = entry.value;
              final isActive = _selectedIndex == i;
              return GestureDetector(
                onTap: () => setState(() => _selectedIndex = i),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      item['icon'] as IconData,
                      size: 24,
                      color: isActive
                          ? const Color(0xFF1A2340)
                          : const Color(0xFF8898AA),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item['label'] as String,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: isActive
                            ? const Color(0xFF1A2340)
                            : const Color(0xFF8898AA),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}