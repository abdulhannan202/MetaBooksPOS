import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../Controller/ProfitorLoss.dart';
import '../Models/Profitorloss.dart';

class ProfitLossReportScreen extends StatefulWidget {
  const ProfitLossReportScreen({super.key});

  @override
  State<ProfitLossReportScreen> createState() =>
      _ProfitLossReportScreenState();
}

class _ProfitLossReportScreenState extends State<ProfitLossReportScreen> {
  final ProfitLossRepository _repository = ProfitLossRepository();

  List<Profitorloss> reportData = [];
  List<Profitorloss> filteredData = [];

  DateTime? fromDate;
  DateTime? toDate;
  final TextEditingController searchController = TextEditingController();
  String _searchQuery = '';
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    reportData = [];
    filteredData = [];
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // ✅ Format amount with commas (same as vendor ledger)
  String formatAmount(dynamic value) {
    final number = double.tryParse(value.toString()) ?? 0;
    return NumberFormat('#,##0.########').format(number);
  }

  // ✅ Format quantity with commas
  String formatQuantity(dynamic value) {
    final number = double.tryParse(value.toString()) ?? 0;
    return NumberFormat('#,##0.##').format(number);
  }

  Map<String, double> calculateTotals(List<Profitorloss> data) {
    double totalPurchaseQty = 0;
    double totalSaleQty = 0;
    double totalPurchaseAmount = 0;
    double totalSaleAmount = 0;
    double totalLoss = 0;
    double totalProfit = 0;

    for (var item in data) {
      totalPurchaseQty += double.tryParse(item.purchaseWeight ?? '0') ?? 0;
      totalSaleQty += double.tryParse(item.saleWeight ?? '0') ?? 0;
      totalPurchaseAmount += double.tryParse(item.purchaseAmount ?? '0') ?? 0;
      totalSaleAmount += double.tryParse(item.saleAmount ?? '0') ?? 0;
      totalLoss += double.tryParse(item.loss ?? '0') ?? 0;
      totalProfit += double.tryParse(item.profit ?? '0') ?? 0;
    }

    return {
      'totalPurchaseQty': totalPurchaseQty,
      'totalSaleQty': totalSaleQty,
      'totalPurchaseAmount': totalPurchaseAmount,
      'totalSaleAmount': totalSaleAmount,
      'totalLoss': totalLoss,
      'totalProfit': totalProfit,
    };
  }

  String formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${date.day.toString().padLeft(2, '0')}-${months[date.month - 1]}-${date.year}';
  }

  String formatDateString(String dateString) {
    final date = DateTime.parse(dateString);
    return formatDate(date);
  }

  Future<void> selectDate(BuildContext context, bool isFromDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        if (isFromDate) {
          fromDate = picked;
        } else {
          toDate = picked;
        }
      });
    }
  }

  Future<void> loadData() async {
    if (fromDate == null || toDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select both From and To dates'),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final startDate = DateFormat('yyyy-MM-dd').format(fromDate!);
      final endDate = DateFormat('yyyy-MM-dd').format(toDate!);

      final data = await _repository.getProfitLoss(
        startDate: startDate,
        endDate: endDate,
      );

      if (!mounted) return;

      setState(() {
        reportData = data;
        filteredData = data;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  List<Profitorloss> get filteredProducts {
    return filteredData.where((item) {
      final dateText = item.entryDate != null
          ? formatDate(DateTime.parse(item.entryDate!))
          : '';

      return dateText
          .toLowerCase()
          .contains(_searchQuery.toLowerCase());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final totals = calculateTotals(filteredData);
    final netProfit = totals['totalProfit']! - totals['totalLoss']!;
    final screenWidth = MediaQuery.of(context).size.width;
    final isVerySmall = screenWidth < 380;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A2340),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Profit & Loss Report",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
      ),
      body: Column(
        children: [
          // Date Range Section with Load Button
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: InkWell(
                        onTap: () => selectDate(context, true),
                        child: Container(
                          height: 32,
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey[300]!),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.calendar_today,
                                size: isVerySmall ? 10 : 12,
                                color: Colors.grey,
                              ),
                              SizedBox(width: isVerySmall ? 1 : 2),
                              Text(
                                fromDate == null
                                    ? 'From Date'
                                    : "${fromDate!.day}/${fromDate!.month}/${fromDate!.year}",
                                style: TextStyle(
                                  fontSize: isVerySmall ? 8 : 10,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: isVerySmall ? 4 : 6),
                    Expanded(
                      flex: 2,
                      child: InkWell(
                        onTap: () => selectDate(context, false),
                        child: Container(
                          height: 32,
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey[300]!),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.calendar_today,
                                size: isVerySmall ? 10 : 12,
                                color: Colors.grey,
                              ),
                              SizedBox(width: isVerySmall ? 1 : 2),
                              Text(
                                toDate == null
                                    ? 'To Date'
                                    : "${toDate!.day}/${toDate!.month}/${toDate!.year}",
                                style: TextStyle(
                                  fontSize: isVerySmall ? 8 : 10,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: isVerySmall ? 4 : 6),
                    SizedBox(
                      height: 32,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : loadData,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1A2340),
                          foregroundColor: Colors.white,
                        ),
                        child: isLoading
                            ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                            : const Text('Apply'),
                      ),
                    )
                  ],
                ),
                if (fromDate != null && toDate != null && !isLoading)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      'Showing data from ${formatDate(fromDate!)} to ${formatDate(toDate!)}',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Summary Cards (with formatting)
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: _buildSummaryCard(
                    'Total Purchase Amount',
                    formatAmount(totals['totalPurchaseAmount']),
                    Colors.blue.shade50,
                    Colors.blue.shade700,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildSummaryCard(
                    'Total Sale Amount',
                    formatAmount(totals['totalSaleAmount']),
                    Colors.green.shade50,
                    Colors.green.shade700,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildSummaryCard(
                    'Net Profit/Loss',
                    formatAmount(netProfit),
                    netProfit >= 0 ? Colors.purple.shade50 : Colors.red.shade50,
                    netProfit >= 0 ? Colors.purple.shade700 : Colors.red.shade700,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Table Section
          Expanded(
            child: Container(
              color: Colors.white,
              child: Column(
                children: [
                  // Table Header


                  // Table Body
                  Expanded(
                    child: isLoading
                        ? const Center(
                      child: CircularProgressIndicator(),
                    )
                        : filteredData.isEmpty
                        ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          Icon(
                            Icons.inbox,
                            size: 64,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 16),
                          Text(
                            'No data available',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Select date range and tap Load',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    )
                        : SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(color: Colors.grey.shade300),
                                ),
                              ),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    _buildHeaderCell('Date', width: 80),
                                    _buildHeaderCell('Purchase Qty', width: 90),
                                    _buildHeaderCell('Sale Qty', width: 75),
                                    _buildHeaderCell('Purchase Rate', width: 90),
                                    _buildHeaderCell('Sale Rate', width: 80),
                                    _buildHeaderCell('Purchase Amount', width: 100),
                                    _buildHeaderCell('Sale Amount', width: 90),
                                    _buildHeaderCell('Loss', width: 75),
                                    _buildHeaderCell('Profit', width: 80),
                                  ],
                                ),
                              ),
                            ),
                            // Data Rows (with formatting)
                            ...filteredProducts.map((item) {
                              return Container(
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: Colors.grey.shade200,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    _buildDataCell(
                                      formatDate(DateTime.parse(item.entryDate ?? '')),
                                      width: 80,
                                    ),
                                    // ✅ Purchase Qty with formatting
                                    _buildDataCell(
                                      formatQuantity(item.purchaseWeight),
                                      width: 90,
                                    ),
                                    // ✅ Sale Qty with formatting
                                    _buildDataCell(
                                      formatQuantity(item.saleWeight),
                                      width: 75,
                                    ),
                                    // ✅ Purchase Rate with formatting
                                    _buildDataCell(
                                      formatAmount(item.purchaseRate),
                                      width: 90,
                                    ),
                                    // ✅ Sale Rate with formatting
                                    _buildDataCell(
                                      formatAmount(item.saleRate),
                                      width: 80,
                                    ),
                                    // ✅ Purchase Amount with formatting
                                    _buildDataCell(
                                      formatAmount(item.purchaseAmount),
                                      width: 100,
                                    ),
                                    // ✅ Sale Amount with formatting
                                    _buildDataCell(
                                      formatAmount(item.saleAmount),
                                      width: 90,
                                    ),
                                    // ✅ Loss with formatting
                                    _buildDataCell(
                                      formatAmount(item.loss),
                                      width: 75,
                                      isNegative: (double.tryParse(item.loss ?? '0') ?? 0) > 0,
                                    ),
                                    // ✅ Profit with formatting
                                    _buildDataCell(
                                      formatAmount(item.profit),
                                      width: 80,
                                      isPositive: (double.tryParse(item.profit ?? '0') ?? 0) > 0,
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),

                            // Footer Row - Totals (with formatting)
                            if (filteredData.isNotEmpty)
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(
                                    top: BorderSide(
                                      color: Colors.grey.shade400,
                                      width: 2,
                                    ),
                                    bottom: BorderSide(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                  color: Colors.grey.shade50,
                                ),
                                child: Row(
                                  children: [
                                    _buildFooterCell('Total', width: 80,
                                        isBold: true),
                                    // ✅ Total Purchase Qty with formatting
                                    _buildFooterCell(
                                      formatQuantity(totals['totalPurchaseQty']),
                                      width: 90,
                                      isBold: true,
                                    ),
                                    // ✅ Total Sale Qty with formatting
                                    _buildFooterCell(
                                      formatQuantity(totals['totalSaleQty']),
                                      width: 75,
                                      isBold: true,
                                    ),
                                    _buildFooterCell('—', width: 90,
                                        isBold: true),
                                    _buildFooterCell('—', width: 80,
                                        isBold: true),
                                    // ✅ Total Purchase Amount with formatting
                                    _buildFooterCell(
                                      formatAmount(totals['totalPurchaseAmount']),
                                      width: 100,
                                      isBold: true,
                                    ),
                                    // ✅ Total Sale Amount with formatting
                                    _buildFooterCell(
                                      formatAmount(totals['totalSaleAmount']),
                                      width: 90,
                                      isBold: true,
                                    ),
                                    // ✅ Total Loss with formatting
                                    _buildFooterCell(
                                      formatAmount(totals['totalLoss']),
                                      width: 75,
                                      isBold: true,
                                      isNegative: totals['totalLoss']! > 0,
                                    ),
                                    // ✅ Total Profit with formatting
                                    _buildFooterCell(
                                      formatAmount(totals['totalProfit']),
                                      width: 80,
                                      isBold: true,
                                      isPositive: totals['totalProfit']! > 0,
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom Footer with Summary (with formatting)
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 16,
                    runSpacing: 4,
                    children: [
                      _buildFooterSummaryItem(
                        'Total Purchase Qty',
                        formatQuantity(totals['totalPurchaseQty']),
                      ),
                      _buildFooterSummaryItem(
                        'Total Sale Qty',
                        formatQuantity(totals['totalSaleQty']),
                      ),
                      _buildFooterSummaryItem(
                        'Total Loss',
                        formatAmount(totals['totalLoss']),
                        isNegative: totals['totalLoss']! > 0,
                      ),
                      _buildFooterSummaryItem(
                        'Net Profit',
                        formatAmount(netProfit),
                        isPositive: netProfit > 0,
                        isNegative: netProfit < 0,
                      ),
                      _buildFooterSummaryItem(
                        'Total Records',
                        filteredData.length.toString(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(
      String label, String amount, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            amount,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderCell(String text, {double width = 80}) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildDataCell(String text,
      {double width = 80, bool isPositive = false, bool isNegative = false}) {
    Color textColor = Colors.black87;
    if (isPositive) textColor = Colors.green.shade700;
    if (isNegative) textColor = Colors.red.shade700;

    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildFooterCell(String text,
      {double width = 80,
        bool isBold = false,
        bool isPositive = false,
        bool isNegative = false}) {
    Color textColor = Colors.black87;
    if (isPositive) textColor = Colors.green.shade700;
    if (isNegative) textColor = Colors.red.shade700;

    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
          color: textColor,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildFooterSummaryItem(String label, String value,
      {bool isPositive = false, bool isNegative = false}) {
    Color valueColor = Colors.black87;
    if (isPositive) valueColor = Colors.green.shade700;
    if (isNegative) valueColor = Colors.red.shade700;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$label: ',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.grey.shade700,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}