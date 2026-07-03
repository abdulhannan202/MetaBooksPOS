import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:metabookspos/Report/Controller/Customerledger.dart';
import 'package:metabookspos/Report/Models/CustomerLedger.dart';
import 'package:provider/provider.dart';

import '../Controller/Accountsrepo.dart';
import '../Controller/Venderledgerrepo.dart';
import '../Models/Accounts_Lov.dart';
import '../Models/Vendorledger.dart';
import 'package:dropdown_search/dropdown_search.dart';


class Customerledger extends StatefulWidget {
  const Customerledger({super.key});

  @override
  State<Customerledger> createState() => _CustomerledgerState();
}

class _CustomerledgerState extends State<Customerledger> {
  final TextEditingController searchController = TextEditingController();
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final repo = Provider.of<Accountlov>(context, listen: false);
      await repo.getcustomeraccounts();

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
  // Sample ledger entries
  List<CustomerLedger> entries = [];
  bool isLoading = false;
  String _searchQuery='';
  // Calculate totals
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

    final match = RegExp(r'[\d.]+')
        .firstMatch(entries.last.runningBalance ?? '');

    return double.tryParse(match?.group(0) ?? '0') ?? 0;
  }
  String formatAmount(dynamic value) {
    final number = double.tryParse(value.toString()) ?? 0;
    return NumberFormat('#,##0.########').format(number);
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
  @override
  Widget build(BuildContext context) {
    // Get screen width
    final screenWidth = MediaQuery.of(context).size.width;
    final isVerySmall = screenWidth < 380;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF1A2340),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          // widget.categoryName,
          "Customer Item wise Ledger",
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        actions: [
          // IconButton(
          //   icon: const Icon(Icons.filter_list_rounded),
          //   onPressed: () {},
          //   tooltip: 'Filter',
          // ),
          const SizedBox(width: 8),
        ],
      ),
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Column(
          children: [
            // Container(
            //   color: Color(0xFF1A2340),
            //   padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            //   child: TextField(
            //     controller: searchController,
            //     onChanged: (v) => setState(() => _searchQuery = v),
            //     style: const TextStyle(color: Colors.white),
            //     decoration: InputDecoration(
            //       hintText: 'Search products...',
            //       hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
            //       prefixIcon: Icon(Icons.search, color: Colors.white.withOpacity(0.8)),
            //       filled: true,
            //       fillColor: Colors.white.withOpacity(0.15),
            //       border: OutlineInputBorder(
            //         borderRadius: BorderRadius.circular(12),
            //         borderSide: BorderSide.none,
            //       ),
            //       contentPadding: const EdgeInsets.symmetric(vertical: 12),
            //     ),
            //   ),
            // ),
            // Header
            // Container(
            //   padding: EdgeInsets.symmetric(
            //     horizontal: isVerySmall ? 8 : 12,
            //     vertical: isVerySmall ? 8 : 12,
            //   ),
            //   color: Colors.white,
            //   child: Row(
            //     children: [
            //       Icon(
            //         Icons.receipt_long,
            //         color: Colors.blue,
            //         size: isVerySmall ? 18 : 20,
            //       ),
            //       SizedBox(width: isVerySmall ? 6 : 8),
            //       // Text(
            //       //   'Vendor Item wise Ledger',
            //       //   style: TextStyle(
            //       //     fontSize: isVerySmall ? 14 : 16,
            //       //     fontWeight: FontWeight.bold,
            //       //     color: Colors.blue,
            //       //   ),
            //       // ),
            //     ],
            //   ),
            // ),
            // Account Dropdown
            SizedBox(height: isVerySmall ? 4 : 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                    height: 32,
                    width: 300,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child:
                    Consumer<Accountlov>(
                      builder: (context, repo, child) {
                        return DropdownSearch<Accounts_Lov>(
                          selectedItem: selectedAccount,
                          items: (filter, infiniteScrollProps) => repo.customerList,

                          itemAsString: (Accounts_Lov account) =>
                          "${account.accountCode ?? ''} - ${account.accountName ?? ''}",

                          compareFn: (a, b) => a.accountId == b.accountId,

                          popupProps: PopupProps.menu(
                            showSearchBox: true,
                            searchFieldProps: const TextFieldProps(
                              decoration: InputDecoration(
                                hintText: "Search Account",
                                border: OutlineInputBorder(),
                                contentPadding: EdgeInsets.symmetric(horizontal: 10),
                              ),
                            ),

                            itemBuilder: (context, item, isDisabled, isSelected) {
                              return Padding(
                                padding: const EdgeInsets.all(10),
                                child: Text(
                                  "${item.accountCode ?? ''} - ${item.accountName ?? ''}",
                                  style: const TextStyle(fontSize: 12),
                                ),
                              );
                            },

                            searchDelay: Duration.zero,
                          ),

                          decoratorProps: const DropDownDecoratorProps(
                            decoration: InputDecoration(
                              hintText: "Select Account",
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                            ),
                          ),

                          filterFn: (item, filter) {
                            final text = filter.toLowerCase();

                            return (item.accountName ?? "").toLowerCase().contains(text) ||
                                (item.accountCode ?? "").toLowerCase().contains(text);
                          },

                          onChanged: (Accounts_Lov? value) {
                            setState(() {
                              selectedAccount = value;
                            });
                          },
                        );
                      },
                    ),
                ),
              ],
            ),
            // Filter Row - Completely responsive for 380 screen

            Container(
              padding: EdgeInsets.symmetric(
                horizontal: isVerySmall ? 6 : 10,
                vertical: isVerySmall ? 6 : 8,
              ),
              color: Colors.white,
              child: Row(
                children: [

                  SizedBox(width: isVerySmall ? 4 : 6),

                  // Date 1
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

                  // Date 2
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

                  // Load Button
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

                            final data =
                            await CustomerledgerRepository().getVendorLedger(
                              accountId: selectedAccount!.accountId!,
                              startDate: startDate,
                              endDate: endDate,
                            );

                            setState(() {
                              entries = data;
                            });
                          } finally {
                            setState(() {
                              isLoadingLedger = false;
                            });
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
                  SizedBox(width: isVerySmall ? 3 : 4),

                  // Print Button
                  // Expanded(
                  //   flex: 2,
                  //   child: SizedBox(
                  //     height: 32,
                  //     child: ElevatedButton(
                  //       onPressed: () {},
                  //       style: ElevatedButton.styleFrom(
                  //         backgroundColor: Colors.green,
                  //         foregroundColor: Colors.white,
                  //         padding: EdgeInsets.zero,
                  //         minimumSize: const Size(0, 0),
                  //         shape: RoundedRectangleBorder(
                  //           borderRadius: BorderRadius.circular(4),
                  //         ),
                  //         textStyle: TextStyle(
                  //           fontSize: isVerySmall ? 9 : 11,
                  //         ),
                  //       ),
                  //       child: const Text('Print'),
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ),

            // // Search Bar
            // Container(
            //   padding: EdgeInsets.symmetric(
            //     horizontal: isVerySmall ? 8 : 12,
            //     vertical: isVerySmall ? 4 : 6,
            //   ),
            //   color: Colors.white,
            //   child: SizedBox(
            //     height: 32,
            //     child: TextField(
            //       controller: searchController,
            //       decoration: InputDecoration(
            //         hintText: 'Search by Voucher No, Type, Item Name...',
            //         hintStyle: TextStyle(
            //           color: Colors.grey[400],
            //           fontSize: isVerySmall ? 9 : 11,
            //         ),
            //         prefixIcon: Icon(
            //           Icons.search,
            //           color: Colors.grey[400],
            //           size: isVerySmall ? 14 : 16,
            //         ),
            //         border: OutlineInputBorder(
            //           borderRadius: BorderRadius.circular(4),
            //           borderSide: BorderSide(color: Colors.grey[300]!),
            //         ),
            //         enabledBorder: OutlineInputBorder(
            //           borderRadius: BorderRadius.circular(4),
            //           borderSide: BorderSide(color: Colors.grey[300]!),
            //         ),
            //         contentPadding: EdgeInsets.symmetric(
            //           vertical: 0,
            //           horizontal: isVerySmall ? 4 : 8,
            //         ),
            //         isDense: true,
            //       ),
            //       onChanged: (value) {
            //         // Implement search logic here
            //       },
            //     ),
            //   ),
            // ),

            // Ledger Table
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
                            color: Color(0xFF1A2340),
                            border: Border(
                              bottom: BorderSide(color: Colors.grey[300]!),
                            ),
                          ),
                          child: Row(
                            children: [
                              _buildHeaderCell('Date', width: 75, isVerySmall: isVerySmall),

                              _buildHeaderCell('Customer',align: TextAlign.center, width: 200, isVerySmall: isVerySmall),
                              _buildHeaderCell('Invoice No#', align: TextAlign.right,width: 80, isVerySmall: isVerySmall),

                              _buildHeaderCell('Debit', width: 65, align: TextAlign.right, isVerySmall: isVerySmall),
                              _buildHeaderCell('Credit', width: 100, align: TextAlign.right, isVerySmall: isVerySmall),
                              _buildHeaderCell('Balance (RS)', width: 110, align: TextAlign.center, isVerySmall: isVerySmall),
                            ],
                          ),
                        ),

                        // Table Rows
                        if (entries.isEmpty)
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
                          ...entries.map((CustomerLedger entry) {

                            return Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(color: Colors.grey[200]!),
                                ),
                              ),
                              child: Row(
                                children: [
                                  _buildDataCell(
                                   formatDate( DateTime.parse(entry.entryDate.toString())),
                                    width: 75,
                                    isVerySmall: isVerySmall,
                                  ),

                                  // _buildDataCell(
                                  //   entry.category ?? '',
                                  //   width: 65,
                                  //   isVerySmall: isVerySmall,
                                  // ),

                                  _buildDataCell(
                                    entry.customerName ?? '',
                                    width: 200,
                                    isVerySmall: isVerySmall,
                                      align:TextAlign.center
                                  ),

                                  _buildDataCell(
                                    entry.tranNo ?? '',
                                    width: 100,
                                    isVerySmall: isVerySmall,
                                    align: TextAlign.center
                                  ),



                                  _buildDataCell(
                                    formatAmount(entry.debit),
                                    width: 55,
                                    align: TextAlign.right,
                                    isDebit: true,
                                    isVerySmall: isVerySmall,
                                  ),

                                  _buildDataCell(
                                    entry.credit ?? '0',
                                    width: 75,
                                    align: TextAlign.right,
                                    isCredit: true,
                                    isVerySmall: isVerySmall,
                                  ),

                                  _buildDataCell1(
                                    entry.runningBalance ?? '0',
                                    width: 100,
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
                              _buildTotalCell(
                                'Total',
                                width: 75 + 65 + 75 + 55 + 45 + 55 + 50,
                                isVerySmall: isVerySmall,
                              ),
                              _buildTotalCell(
                                totalDebit.toStringAsFixed(0),
                                width: 65,
                                align: TextAlign.right,
                                isMoney: true,
                                isDebit: true,
                                isVerySmall: isVerySmall,
                              ),
                              _buildTotalCell(
                                totalCredit.toStringAsFixed(0),
                                width: 65,
                                align: TextAlign.right,
                                isMoney: true,
                                isCredit: true,
                                isVerySmall: isVerySmall,
                              ),
                              _buildTotalCell(
                                finalBalance.toStringAsFixed(0),
                                width: 75,
                                align: TextAlign.right,
                                isMoney: true,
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

            // Footer Totals
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: isVerySmall ? 6 : 12,
                vertical: isVerySmall ? 6 : 10,
              ),
              color: Colors.white,
              child: Row(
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
                  _buildFooterTotal(
                    'Balance:',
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
  String formatBalance(String value) {
    final match = RegExp(r'([\d.]+)\s*(DR|CR)?').firstMatch(value);

    if (match == null) return value;

    final number = double.tryParse(match.group(1) ?? '0') ?? 0;
    final suffix = match.group(2) ?? '';

    return '${NumberFormat("#,##0").format(number)} ${suffix}'.trim();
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
    if (isDebit && text != '-') textColor = Colors.red;
    if (isCredit && text != '-') textColor = Colors.green;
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
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
  Widget _buildDataCell1(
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
    if (isDebit && text != '-') textColor = Colors.red;
    if (isCredit && text != '-') textColor = Colors.green;
    if (isBold) textColor = Colors.blue[700];
    final value = double.tryParse(text);
    return SizedBox(
      width: width,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isVerySmall ? 1 : 4,
          vertical: isVerySmall ? 3 : 6,
        ),
        child: Text(
          formatBalance(text),
          style: TextStyle(
            fontSize: isVerySmall ? 8 : 11,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: textColor ?? Colors.black87,
          ),
          textAlign: align,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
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

          NumberFormat('#,##0').format(
            double.tryParse(amount.toString()) ?? 0.0,
          ),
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

class LedgerEntry {
  final String date;
  final String type;
  // final String itemName;
  final String no;
  // final int quantity;
  // final double rate;
  // final double discount;
  final double debit;
  final double credit;
  final double balance;

  LedgerEntry({
    required this.date,
    required this.type,
    // required this.itemName,
    required this.no,
    // required this.quantity,
    // required this.rate,
    // required this.discount,
    required this.debit,
    required this.credit,
    required this.balance,
  });
}