import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:metabookspos/Dashboard/Models/RecentPurchase.dart';
import 'package:metabookspos/Purchase/Model/Purchasemodel.dart';

class LowStockAlertp extends StatelessWidget {
  final List<PurchaseData> invoices;

  const LowStockAlertp({
    super.key,
    required this.invoices,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 600,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // Header
          const Padding(
            padding: const EdgeInsets.all(8),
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
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child:  Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    'Invoice',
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
                    'T.Price',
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
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: invoices.length,
              itemBuilder: (context, index) {
                final invoice = invoices[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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
                            color: Color(0xFF1E2D5A),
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
                            color: Color(0xFF4A5568),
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
                            color: Color(0xFF4A5568),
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
                            color: Color(0xFF2ECC8B),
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