import 'package:flutter/material.dart';
import 'package:metabookspos/Dashboard/Controller/Purchaseinvoiceapi.dart';
import 'package:metabookspos/Purchase/Controllers/purchasecontroller.dart';
import 'package:metabookspos/Purchase/Model/Purchasemodel.dart';
import 'package:metabookspos/Purchase/widgets/LowcartWidget.dart';
import 'package:provider/provider.dart';

import '../Dashboard/Models/RecentPurchase.dart';
import '../Dashboard/Widgets/recentpurchase.dart';
import 'date_field_widget.dart';
import 'purchase_header.dart';
import 'stat_card_widget.dart';

class PurchaseScreen extends StatefulWidget {
  const PurchaseScreen({super.key});

  @override
  State<PurchaseScreen> createState() => _PurchaseScreenState();
}

class _PurchaseScreenState extends State<PurchaseScreen> {
  int _selectedIndex = 1;

  List<PurchaseData> purchaseOrders = [];
  int totalinvoice = 0;
  double totalamount = 0.0;

  @override
  void initState() {
    super.initState();
    // Load initial data on startup
    WidgetsBinding.instance.addPostFrameCallback((_) {
      //purchasedata(startDate, endDate);
    });
  }

  String formatAmount(double amount) {
    if (amount >= 1000000) {
      return 'Rs ${(amount / 1000000).toStringAsFixed(1)}M';
    } else if (amount >= 1000) {
      return 'Rs ${(amount / 1000).toStringAsFixed(0)}K';
    } else {
      return 'Rs ${amount.toStringAsFixed(0)}';
    }
  }

  bool isLoading = false;
  bool isApplying = false;

  Future<void> purchasedata(DateTime startDate, DateTime endDate) async {
    try {
      setState(() {
        isLoading = true;
      });

      final repo = Provider.of<PurchaseRepo>(context, listen: false);
      await repo.getPurchaseOrders(startDate, endDate);

      setState(() {
        purchaseOrders = repo.list;
        totalinvoice = repo.totalInvoiceCount;
        totalamount = repo.totalAmount;
        isLoading = false;
      });
    } catch (e) {
      print("Error fetching purchase data: $e");
      setState(() {
        isLoading = false;
      });
      // Optional: Show error message to user
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to load data: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  DateTime startDate = DateTime.now().subtract(const Duration(days: 30));
  DateTime endDate = DateTime.now();

  String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final day = date.day.toString().padLeft(2, '0');
    return '$day ${months[date.month - 1]} ${date.year}';
  }

  Future<void> _pickDate(BuildContext context, bool isStart) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isStart ? startDate : endDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(primary: Color(0xFF1E2D5A)),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          startDate = picked;
        } else {
          endDate = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      body: Column(
        children: [
          const PurchaseHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Date Range Row
                  Row(
                    children: [
                      Expanded(
                        child: _buildDateField('Start Date', startDate, true),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildDateField('End Date', endDate, false),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      onPressed: isApplying
                          ? null
                          : () async {
                        setState(() {
                          isApplying = true;
                        });

                        // Ensure start date is before end date
                        if (startDate.isAfter(endDate)) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Start date cannot be after end date'),
                              backgroundColor: Colors.orange,
                            ),
                          );
                          setState(() {
                            isApplying = false;
                          });
                          return;
                        }

                        await purchasedata(startDate, endDate);
                        setState(() {
                          isApplying = false;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1A2B4A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: isApplying
                          ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                          : const Text(
                        'Apply',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Stats Cards
                  Consumer<PurchaseRepo>(
                      builder: (context, stf, child) {
                        return Row(
                          children: [
                            Expanded(
                              child: _buildStatCard(
                                label: 'Total Invoices',
                                value: totalinvoice.toString(),
                                dark: false,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _buildStatCard(
                                label: 'Total Amount',
                                value: formatAmount(totalamount),
                                dark: true,
                              ),
                            ),
                          ],
                        );
                      }
                  ),
                  const SizedBox(height: 16),

                  // Section Title
                  // const Text(
                  //   'PURCHASE INVOICES',
                  //   style: TextStyle(
                  //     color: Color(0xFF1A2B4A),
                  //     fontSize: 13,
                  //     fontWeight: FontWeight.w700,
                  //     letterSpacing: 0.8,
                  //   ),
                  // ),


                  // Invoice Table
                  if (isLoading)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: CircularProgressIndicator(),
                      ),
                    )
                  else if (totalinvoice == 0)
                   Container(
                   height: 300,
                   decoration: BoxDecoration(
                     color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  ),
                 child: const Center(
                   child: Text(
              'No Purchase Invoices Found',
              style: TextStyle(
               fontSize: 16,
             color: Colors.grey,
               ),
             ),
           ),
             )
                  else
                    Consumer<PurchaseRepo>(
                      builder: (context, stf, child) {
                        return LowStockAlertp(
                          invoices: stf.list,
                        );
                      },
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Date Field ──────────────────────────────────────────────────────────────

  Widget _buildDateField(String label, DateTime date, bool isStart) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: Color(0xFF8892A4),
            fontWeight: FontWeight.w500,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: () => _pickDate(context, isStart),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.calendar_today_outlined,
                    size: 15, color: Color(0xFF8892A4)),
                const SizedBox(width: 8),
                Text(
                  _formatDate(date),
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF2C3E6B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ─── Stats Card ──────────────────────────────────────────────────────────────────

  Widget _buildStatCard({
    required String label,
    required String value,
    required bool dark,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF1A2340) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: dark ? const Color(0xFFB0BEC5) : const Color(0xFF8892A4),
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: dark ? Colors.white : const Color(0xFF1A2B4A),
            ),
          ),
        ],
      ),
    );
  }
}