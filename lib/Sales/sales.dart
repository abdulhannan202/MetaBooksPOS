import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../Dashboard/Models/SalesInvoices.dart';
import 'Controller/SalesInvoicesapi.dart';

// ─── Data Models ────────────────────────────────────────────────────────────

class SalesInvoice {
  final String invoiceNo;
  final String customer;
  final int qty;
  final String amount;

  const SalesInvoice({
    required this.invoiceNo,
    required this.customer,
    required this.qty,
    required this.amount,
  });
}

// ─── Sales Screen ────────────────────────────────────────────────────────────

class SalesScreen extends StatefulWidget {
  const SalesScreen({super.key});

  @override
  State<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends State<SalesScreen> {
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now();

  String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final day = date.day.toString().padLeft(2, '0');
    return '$day ${months[date.month - 1]} ${date.year}';
  }

  String formatAmount(double amount) {
    if (amount >= 1000000000) {
      return '${(amount / 1000000000).toStringAsFixed(1)}B';
    } else if (amount >= 1000000) {
      return '${(amount / 1000000).toStringAsFixed(1)}M';
    } else if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(1)}K';
    }
    return amount.toStringAsFixed(0);
  }

  bool _isLoading = false;

  Future<void> _pickDate(BuildContext context, bool isStart) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isStart ? _startDate : _endDate,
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
          _startDate = picked;
        } else {
          _endDate = picked;
        }
      });
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SalesInvoiceRepo1>().getSalesData(
        _startDate,
        _endDate,
      );
    });
  }

  Future<void> _applyDateFilter() async {
    setState(() {
      _isLoading = true;
    });

    try {
      await context.read<SalesInvoiceRepo1>().getSalesData(
        _startDate,
        _endDate,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      body: Column(
        children: [
          // ── Header ──────────────────────────────────────────────────────
          _buildHeader(),

          // ── Scrollable Body ─────────────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Date Range Row
                  _buildDateRow(),
                  const SizedBox(height: 16),

                  // Stats Cards Row - SMALLER SIZE
                  _buildStatsRow(),
                  const SizedBox(height: 16),

                  // Invoice Table - REDUCED SPACING
                  _buildInvoiceTable(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Header ──────────────────────────────────────────────────────────────

  Widget _buildHeader() {
    return Container(
      color: Color(0xFF1A2340),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 16,
        left: 20,
        right: 20,
        bottom: 20,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Sales',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.3,
                ),
              ),
              SizedBox(height: 2),
            ],
          ),
        ],
      ),
    );
  }

  // ─── Date Row ─────────────────────────────────────────────────────────────

  Widget _buildDateRow() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildDateField('Start Date', _startDate, true)),
            const SizedBox(width: 12),
            Expanded(child: _buildDateField('End Date', _endDate, false)),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 45,
          child: ElevatedButton(
            onPressed: _isLoading ? null : _applyDateFilter,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1A2340),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: _isLoading
                ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  Colors.white,
                ),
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
      ],
    );
  }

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

  // ─── Stats Cards - SMALLER ───────────────────────────────────────────────

  Widget _buildStatsRow() {
    final repo = context.watch<SalesInvoiceRepo1>();

    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(14), // REDUCED from 18
            decoration: BoxDecoration(
              color: Color(0xFF1A2340),
              borderRadius: BorderRadius.circular(12), // REDUCED from 14
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Revenue',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11, // REDUCED from 12
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4), // REDUCED from 8
                Text(
                  'Rs ${formatAmount(repo.totalAmount)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20, // REDUCED from 26
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10), // REDUCED from 12
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(14), // REDUCED from 18
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12), // REDUCED from 14
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total Invoices',
                  style: TextStyle(
                    color: Color(0xFF8892A4),
                    fontSize: 11, // REDUCED from 12
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4), // REDUCED from 8
                Text(
                  repo.totalInvoiceCount.toString(),
                  style: const TextStyle(
                    color: Color(0xFF1E2D5A),
                    fontSize: 20, // REDUCED from 26
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ─── Invoice Table - REDUCED SPACING ─────────────────────────────────────

  Widget _buildInvoiceTable() {
    final repo = context.watch<SalesInvoiceRepo1>();

    if (repo.invoices.isEmpty) {
      return Container(
        height: 300,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Center(
          child: Text(
            'No Sales Invoices Found',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ),
      );
    }
    return Container(
      height: 500, // REDUCED from 600
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Table header label
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 14, 16, 8), // REDUCED bottom padding from 12 to 8
            child: Text(
              'SALES INVOICES',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
                letterSpacing: 1.1,
              ),
            ),
          ),

          // Column Headers - REDUCED SPACING
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: const [
                Expanded(
                  flex: 3, // REDUCED from 3
                  child: _TableHeaderCell(label: 'INVOICE'),
                ),
                Expanded(
                  flex: 3, // REDUCED from 3
                  child: _TableHeaderCell(label: 'Customer'),
                ),
                Expanded(
                  flex: 2,
                  child: _TableHeaderCell(
                    label: 'Date',
                    align: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: _TableHeaderCell(
                    label: 'T.RS',
                    align: TextAlign.right,
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1, color: Color(0xFFF0F2F5)),

          // Only rows scroll
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: List.generate(
                  repo.invoices.length,
                      (index) {
                    final invoice = repo.invoices[index];
                    final isLast = index == repo.invoices.length - 1;

                    return _buildInvoiceRow(invoice, isLast);
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInvoiceRow(SalesInvoices invoice, bool isLast) {
    return Container(
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(
          bottom: BorderSide(color: Color(0xFFF3F4F7), width: 1),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10), // REDUCED from 16,14
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Invoice No - REDUCED FLEX
          SizedBox(width: 10,),
          Expanded(
            flex: 2,
            child: Text(
              invoice.salesInvoiceNo?.toString() ?? '',
              maxLines: 1,
              overflow: TextOverflow.visible,
              softWrap: false,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1E2D5A),
              ),
            ),
          ),
          SizedBox(width: 40,),
          // Customer - REDUCED FLEX
          Expanded(
            flex: 5, // REDUCED from 3
            child: Text(
              invoice.customerName ?? '',
              style: const TextStyle(
                fontSize: 12, // REDUCED from 13
                color: Color(0xFF4A5568),
              ),
            ),
          ),
          // Date
          Expanded(
            flex: 3,
            child: Text(
              DateFormat('dd-MMM-yyyy').format(
                DateTime.parse(
                  invoice.invoiceDate.toString(),
                ),
              ),
              textAlign: TextAlign.start,
              style: const TextStyle(
                fontSize: 12, // REDUCED from 13
                color: Color(0xFF4A5568),
              ),
            ),
          ),
          // Amount
          Expanded(
            flex: 2,
            child: Text(
              NumberFormat('#,##0').format(
                double.tryParse(invoice.totalAmount.toString()) ?? 0,
              ),
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 12, // REDUCED from 13
                fontWeight: FontWeight.w600,
                color: Color(0xFF2ECC8B),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Helper Widgets ──────────────────────────────────────────────────────────

class _TableHeaderCell extends StatelessWidget {
  final String label;
  final TextAlign align;

  const _TableHeaderCell({
    required this.label,
    this.align = TextAlign.left,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4), // REDUCED from 8
      child: Text(
        label,
        textAlign: align,
        style: const TextStyle(
          fontSize: 10, // REDUCED from 11
          fontWeight: FontWeight.w700,
          color: Color(0xFF8892A4),
          letterSpacing: 0.6, // REDUCED from 0.8
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;

  const _NavItem({required this.icon, required this.label});
}