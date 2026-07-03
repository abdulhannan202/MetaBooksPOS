import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:metabookspos/Dashboard/Models/RecentPurchase.dart';

class LowStockAlert extends StatelessWidget {
  final List<RecentpurchaseData> invoices;

  const LowStockAlert({
    super.key,
    required this.invoices,
  });

  @override
  Widget build(BuildContext context) {
    // Get current date
    final now = DateTime.now();

    // Calculate date 30 days ago
    final thirtyDaysAgo = now.subtract(const Duration(days: 29));

    // Filter invoices to only include those from last 30 days
    final filteredInvoices = invoices.where((invoice) {
      try {
        final invoiceDate = DateTime.parse(invoice.orderDate.toString());
        // Check if invoice date is within last 30 days
        return invoiceDate.isAfter(thirtyDaysAgo) ||
            invoiceDate.isAtSameMomentAs(thirtyDaysAgo);
      } catch (e) {
        // If date parsing fails, exclude the invoice
        return false;
      }
    }).toList();

    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          const Padding(
            padding: EdgeInsets.all(8),
            child: Text(
              'RECENT PURCHASES',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
                letterSpacing: 1.1,
              ),
            ),
          ),

          // Table Header
          Container(
            padding: const EdgeInsets.all(8),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    'Invoice',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    'Purchase Date',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: Text(
                    'Company',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    'T.Amount',
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Divider(
            height: 1,
            color: Color(0xFFF0F2F5),
          ),

          // Rows
          Expanded(
            child: filteredInvoices.isEmpty
                ? const Center(
              child: Text(
                'No purchases in last 30 days',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF8892A4),
                ),
              ),
            )
                : ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: filteredInvoices.length,
              itemBuilder: (context, index) {
                final invoice = filteredInvoices[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      // Invoice Number
                      Expanded(
                        flex: 2,
                        child: Text(
                          invoice.poId.toString(),
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                              color: Colors.black87
                          ),
                        ),
                      ),

                      // Purchase Date
                      Expanded(
                        flex: 3,
                        child: Text(
                          DateFormat('dd-MMM-yyyy').format(
                            DateTime.parse(
                              invoice.orderDate.toString(),
                            ),
                          ),
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                              color: Colors.black87
                          ),
                        ),
                      ),

                      // Company / Branch Name
                      Expanded(
                        flex: 4,
                        child: Text(
                          invoice.branchName.toString(),
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: const TextStyle(
                            fontSize: 12,
                              color: Colors.black87
                          ),
                        ),
                      ),

                      // Total Amount
                      Expanded(
                        flex: 3,
                        child: Text(
                          NumberFormat('#,##0').format(
                            double.tryParse(invoice.totalPrice.toString()) ?? 0,
                          ),
                          textAlign: TextAlign.end,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                              color: Colors.black87
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
              separatorBuilder: (_, __) => const Divider(
                height: 1,
                color: Color(0xFFF0F2F5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}