import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../Controller/Accountsrepo.dart';
import '../Controller/Venderledgerrepo.dart';
import '../Models/Accounts_Lov.dart';
import '../Models/Vendorledger.dart';
import 'package:dropdown_search/dropdown_search.dart';

class VendorLedgerScreen extends StatefulWidget {
  const VendorLedgerScreen({super.key});

  @override
  State<VendorLedgerScreen> createState() => _VendorLedgerScreenState();
}

class _VendorLedgerScreenState extends State<VendorLedgerScreen> {
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final repo = Provider.of<Accountlov>(context, listen: false);
      await repo.getAccounts();

      setState(() {
        selectedAccount = null;
      });
    });
    super.initState();
  }

  List<Accounts_Lov> accountsList = [];
  Accounts_Lov? selectedAccount;
  bool isLoadingAccounts = false;
  bool isLoadingLedger = false;
  List<VendorLedger> entries = [];
  bool isLoading = false;
  String _searchQuery = '';

  double get totalDebit => entries.fold(
    0.0,
        (sum, e) => sum + (double.tryParse(e.debit ?? "0") ?? 0),
  );

  double get totalCredit => entries.fold(
    0.0,
        (sum, e) => sum + (double.tryParse(e.credit ?? "0") ?? 0),
  );

  double get finalBalance {
    if (entries.isEmpty) return 0;
    final match = RegExp(r'[\d.]+').firstMatch(entries.last.runningBalance ?? '');
    return double.tryParse(match?.group(0) ?? '0') ?? 0;
  }

  // ✅ Format amount with commas
  String formatAmount(dynamic value) {
    final number = double.tryParse(value.toString()) ?? 0;
    return NumberFormat('#,##0.00').format(number);
  }

  // ✅ Format balance with DR/CR suffix
  String formatBalance(String value) {
    final match = RegExp(r'([\d.]+)\s*(DR|CR)?').firstMatch(value);

    if (match == null) return value;

    final number = double.tryParse(match.group(1) ?? '0') ?? 0;
    final suffix = match.group(2) ?? '';

    return '${NumberFormat("#,##0").format(number)} ${suffix}'.trim();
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

  DateTime? fromDate;
  DateTime? toDate;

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

  List<VendorLedger> get filteredProducts {
    if (_searchQuery.trim().isEmpty) return entries;

    return entries.where((item) {
      final dateText = item.entryDate != null
          ? formatDate(DateTime.parse(item.entryDate!)).toLowerCase()
          : '';

      final query = _searchQuery.toLowerCase();

      return dateText.contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isVerySmall = screenWidth < 380;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A2340),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Vendor Item wise Ledger",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        actions: const [
          SizedBox(width: 8),
        ],
      ),
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: isVerySmall ? 4 : 6),

            // Account Dropdown
            Container(
              height: 42,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 300,
                    child: Consumer<Accountlov>(
                      builder: (context, repo, child) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: DropdownSearch<Accounts_Lov>(
                            selectedItem: selectedAccount,
                            items: (filter, loadProps) => repo.accountsList,
                            compareFn: (a, b) => a.accountId == b.accountId,
                            itemAsString: (Accounts_Lov item) =>
                            "${item.accountCode ?? ''} ${item.accountName ?? ''}",
                            filterFn: (item, filter) {
                              final search = filter.toLowerCase();
                              return (item.accountCode ?? "").toLowerCase().contains(search) ||
                                  (item.accountName ?? "").toLowerCase().contains(search);
                            },
                            popupProps: const PopupProps.menu(
                              showSearchBox: true,
                            ),
                            decoratorProps: const DropDownDecoratorProps(
                              decoration: InputDecoration(
                                hintText: "Select Account",
                                contentPadding: EdgeInsets.symmetric(vertical: 7, horizontal: 7),
                                border: OutlineInputBorder(),
                              ),
                            ),
                            onChanged: (value) {
                              setState(() {
                                selectedAccount = value;
                              });
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Filter Row
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: isVerySmall ? 6 : 10,
                vertical: isVerySmall ? 6 : 8,
              ),
              color: Colors.white,
              child: Row(
                children: [
                  SizedBox(width: isVerySmall ? 4 : 6),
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
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 32,
                      child: ElevatedButton(
                        onPressed: isLoadingLedger
                            ? null
                            : () async {
                          if (selectedAccount == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Please select account")),
                            );
                            return;
                          }

                          if (fromDate == null || toDate == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Please select date range")),
                            );
                            return;
                          }

                          setState(() {
                            isLoadingLedger = true;
                          });

                          try {
                            final startDate =
                                "${fromDate!.year}-${fromDate!.month.toString().padLeft(2, '0')}-${fromDate!.day.toString().padLeft(2, '0')}";

                            final endDate =
                                "${toDate!.year}-${toDate!.month.toString().padLeft(2, '0')}-${toDate!.day.toString().padLeft(2, '0')}";

                            final data = await VendorLedgerRepository().getVendorLedger(
                              accountId: selectedAccount!.accountId!,
                              startDate: startDate,
                              endDate: endDate,
                            );

                            setState(() {
                              entries = data;
                            });
                          } finally {
                            if (mounted) {
                              setState(() {
                                isLoadingLedger = false;
                              });
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1A2340),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(0, 0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          textStyle: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold
                          ),
                        ),
                        child: isLoadingLedger
                            ? const SizedBox(
                          height: 16,
                          width: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                            : const Text('Apply'),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Ledger Table
            if (!isLoadingLedger) ...[
              Expanded(
                child: Container(
                  margin: EdgeInsets.all(isVerySmall ? 4 : 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Table Header
                          Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFF1A2340),
                              border: Border(
                                bottom: BorderSide(color: Colors.grey[300]!),
                              ),
                            ),
                            child: Row(
                              children: [
                                _buildHeaderCell('Date', width: 75, isVerySmall: isVerySmall),
                                _buildHeaderCell('Type', width: 65, isVerySmall: isVerySmall),
                                _buildHeaderCell('Item', width: 75, isVerySmall: isVerySmall),
                                _buildHeaderCell('No#', width: 55, isVerySmall: isVerySmall),
                                _buildHeaderCell('Qty', width: 45, align: TextAlign.right, isVerySmall: isVerySmall),
                                _buildHeaderCell('Rate', width: 55, align: TextAlign.right, isVerySmall: isVerySmall),
                                _buildHeaderCell('Disc', width: 50, align: TextAlign.right, isVerySmall: isVerySmall),
                                _buildHeaderCell('Debit', width: 110, align: TextAlign.right, isVerySmall: isVerySmall),
                                _buildHeaderCell('Credit', width: 110, align: TextAlign.right, isVerySmall: isVerySmall),
                                _buildHeaderCell('Balance(RS)', width: 140, align: TextAlign.right, isVerySmall: isVerySmall),
                              ],
                            ),
                          ),

                          // Table Rows
                          if (filteredProducts.isEmpty)
                            const Padding(
                              padding: EdgeInsets.all(30),
                              child: Center(
                                child: Text(
                                  'No entries found',
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ),
                            )
                          else
                            ...filteredProducts.map((VendorLedger entry) {
                              return Container(
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(color: Colors.grey[200]!),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    _buildDataCell(
                                      formatDate(DateTime.parse(entry.entryDate.toString())),
                                      width: 75,
                                      isVerySmall: isVerySmall,
                                    ),
                                    _buildDataCell(
                                      entry.category ?? '',
                                      width: 65,
                                      isVerySmall: isVerySmall,
                                    ),
                                    _buildDataCell(
                                      entry.itemName ?? '',
                                      width: 75,
                                      isVerySmall: isVerySmall,
                                    ),
                                    _buildDataCell(
                                      entry.tranNo ?? '',
                                      width: 55,
                                      isVerySmall: isVerySmall,
                                    ),
                                    _buildDataCell(
                                      entry.quantity ?? '0',
                                      width: 45,
                                      align: TextAlign.right,
                                      isVerySmall: isVerySmall,
                                    ),
                                    _buildDataCell(
                                      entry.rate ?? '0',
                                      width: 55,
                                      align: TextAlign.right,
                                      isVerySmall: isVerySmall,
                                    ),
                                    _buildDataCell(
                                      entry.discountAmount ?? '0',
                                      width: 50,
                                      align: TextAlign.right,
                                      isVerySmall: isVerySmall,
                                    ),
                                    // ✅ Debit with formatting
                                    _buildDataCell(
                                      formatAmount(entry.debit),
                                      width: 110,
                                      align: TextAlign.right,
                                      isDebit: true,
                                      isVerySmall: isVerySmall,
                                    ),
                                    // ✅ Credit with formatting
                                    _buildDataCell(
                                      formatAmount(entry.credit),
                                      width: 110,
                                      align: TextAlign.right,
                                      isCredit: true,
                                      isVerySmall: isVerySmall,
                                    ),
                                    // ✅ Balance with DR/CR formatting
                                    _buildDataCell(
                                      formatBalance(entry.runningBalance ?? '0'),
                                      width: 140,
                                      align: TextAlign.right,
                                      isBold: true,
                                      isVerySmall: isVerySmall,
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),

                          // Total Row
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              border: Border(
                                top: BorderSide(color: Colors.grey[400]!),
                                bottom: BorderSide(color: Colors.grey[400]!),
                              ),
                            ),
                            child: Row(
                              children: [
                                _buildTotalCell('', width: 75, isVerySmall: isVerySmall),
                                _buildTotalCell('', width: 65, isVerySmall: isVerySmall),
                                _buildTotalCell('', width: 75, isVerySmall: isVerySmall),
                                _buildTotalCell('', width: 55, isVerySmall: isVerySmall),
                                _buildTotalCell('', width: 45, isVerySmall: isVerySmall),
                                _buildTotalCell('', width: 55, isVerySmall: isVerySmall),
                                _buildTotalCell('TOTAL', width: 50, align: TextAlign.right, isBold: true, isVerySmall: isVerySmall),
                                // ✅ Total Debit with formatting
                                _buildTotalCell(
                                  formatAmount(totalDebit.toString()),
                                  width: 110,
                                  align: TextAlign.right,
                                  isDebit: true,
                                  isVerySmall: isVerySmall,
                                ),

                                _buildTotalCell(
                                  formatAmount(totalCredit.toString()),
                                  width: 110,
                                  align: TextAlign.right,
                                  isCredit: true,
                                  isVerySmall: isVerySmall,
                                ),

                                _buildTotalCell(
                                  formatBalance(finalBalance.toStringAsFixed(0)),
                                  width: 140,
                                  align: TextAlign.right,
                                  isBold: true,
                                  isVerySmall: isVerySmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],

            // Footer Totals
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: isVerySmall ? 6 : 12,
                vertical: isVerySmall ? 6 : 10,
              ),
              color: Colors.white,
              child:
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildFooterTotal(
                    'Debit:',
                    totalDebit,
                    Colors.red,
                    isVerySmall: isVerySmall,
                  ),
                  _buildFooterTotal(
                    'Credit:',
                    totalCredit,
                    Colors.green,
                    isVerySmall: isVerySmall,
                  ),
                  // ✅ Footer Balance with correct value (FIXED)
                  _buildFooterTotal(
                    'Balance (RS):',
                    finalBalance,
                    Colors.blue,
                    isBold: true,
                    isVerySmall: isVerySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCell(
      String text, {
        required double width,
        TextAlign align = TextAlign.left,
        required bool isVerySmall,
      }) {
    return SizedBox(
      width: width,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isVerySmall ? 2 : 4,
          vertical: isVerySmall ? 4 : 8,
        ),
        child: Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: isVerySmall ? 9 : 11,
            color: Colors.white,
          ),
          textAlign: align,
        ),
      ),
    );
  }

  Widget _buildDataCell(
      String text, {
        required double width,
        TextAlign align = TextAlign.left,
        bool isMoney = false,
        bool isDebit = false,
        bool isCredit = false,
        bool isBold = false,
        required bool isVerySmall,
      }) {
    Color? textColor;
    if (isDebit && text != '-' && text != '0') textColor = Colors.red;
    if (isCredit && text != '-' && text != '0') textColor = Colors.green;
    if (isBold) textColor = Colors.blue[700];

    return SizedBox(
      width: width,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isVerySmall ? 1 : 4,
          vertical: isVerySmall ? 3 : 6,
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: isVerySmall ? 8 : 11,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: textColor ?? Colors.black87,
          ),
          textAlign: align,
          maxLines: 1,
          overflow: TextOverflow.visible,
        ),
      ),
    );
  }

  Widget _buildTotalCell(
      String text, {
        required double width,
        TextAlign align = TextAlign.left,
        bool isMoney = false,
        bool isDebit = false,
        bool isCredit = false,
        bool isBold = false,
        required bool isVerySmall,
      }) {
    Color? textColor;
    if (isDebit) textColor = Colors.red;
    if (isCredit) textColor = Colors.green;
    if (isBold) textColor = Colors.blue[700];

    return SizedBox(
      width: width,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isVerySmall ? 2 : 4,
          vertical: isVerySmall ? 4 : 8,
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: isVerySmall ? 9 : 11,
            fontWeight: FontWeight.bold,
            color: textColor ?? Colors.black87,
          ),
          textAlign: align,
        ),
      ),
    );
  }

  Widget _buildFooterTotal(
      String label,
      double amount,
      Color color, {
        bool isBold = false,
        required bool isVerySmall,
      }) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            fontSize: isVerySmall ? 9 : 12,
            color: Colors.black87,
          ),
        ),
        SizedBox(width: isVerySmall ? 2 : 4),
        Text(
          formatAmount(amount.toString()),
          style: TextStyle(
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
            fontSize: isVerySmall ? 10 : 13,
            color: color,
          ),
        ),
      ],
    );
  }
}