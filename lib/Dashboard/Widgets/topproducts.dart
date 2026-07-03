import 'package:flutter/material.dart';

class TopProductsCard extends StatelessWidget {
  final List<dynamic> products;

  const TopProductsCard({
    super.key,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    // Create a copy of products and sort it
    final sortedProducts = List.from(products);
    sortedProducts.sort((a, b) {
      final qtyA = double.tryParse(a['sold_quantity'].toString()) ?? 0;
      final qtyB = double.tryParse(b['sold_quantity'].toString()) ?? 0;
      return qtyB.compareTo(qtyA); // Descending order
    });

    // Take only top 10
    final topProducts = sortedProducts.take(10).toList();

    return Container(
      height: 200,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'TOP PRODUCTS',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                  color: Colors.black87
                ),
              ),
              const Text(
                'SOLD QTY',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                    color: Colors.black87
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: topProducts.asMap().entries.map((entry) {
                final i = entry.key;
                final p = entry.value;

                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 6,
                            child: Text(
                              p['product_name'] ?? '',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1A2340),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Builder(
                              builder: (context) {
                                final qty =
                                    double.tryParse(p['sold_quantity'].toString()) ?? 0;

                                return Text(
                                  qty % 1 == 0
                                      ? qty.toInt().toString()
                                      : qty.toString(),
                                  textAlign: TextAlign.end,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF0EC990),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (i < topProducts.length - 1)
                      const Divider(
                        height: 1,
                        color: Color(0xFFEFF1F7),
                      ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}