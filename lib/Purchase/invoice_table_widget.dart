import 'package:flutter/material.dart';

class InvoiceTableWidget extends StatelessWidget {
  final List<Map<String, dynamic>> invoices;

  const InvoiceTableWidget({
    super.key,
    required this.invoices,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            child: Row(
              children: const [
                Expanded(flex: 3, child: Text('INVOICE')),
                Expanded(flex: 3, child: Text('VENDOR')),
                Expanded(
                  flex: 2,
                  child: Text(
                    'QTY',
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'RS',
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),

          ...invoices.asMap().entries.map((entry) {
            int index = entry.key;
            var invoice = entry.value;

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Text(invoice['id']),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(invoice['vendor']),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          '${invoice['qty']}',
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          invoice['amount'],
                          textAlign: TextAlign.end,
                        ),
                      ),
                    ],
                  ),
                ),
                if (index != invoices.length - 1)
                  const Divider(height: 1),
              ],
            );
          }),
        ],
      ),
    );
  }
}