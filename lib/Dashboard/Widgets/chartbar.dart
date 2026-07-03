import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Controller/Graphcontroller.dart';

class ChartScreen extends StatefulWidget {
  const ChartScreen({super.key});

  @override
  State<ChartScreen> createState() => _ChartScreenState();
}

class _ChartScreenState extends State<ChartScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      Provider.of<Graphbars>(context, listen: false)
          .getMonthlySalesBars();
    });
  }

  String formatAmount(double value) {
    if (value >= 1000000) return "${(value / 1000000).toStringAsFixed(1)}M";
    if (value >= 1000) return "${(value / 1000).toStringAsFixed(1)}K";
    return value.toStringAsFixed(0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Consumer<Graphbars>(
          builder: (context, provider, child) {
            final bars = provider.bars;
            if (bars.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            return Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "MONTHLY SALES TREND (PKR)",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 160,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: bars.map((bar) {
                      return Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [

                            // Amount Text
                            Text(
                              formatAmount(bar['amount']),
                              style: const TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w400
                              ),
                            ),

                            const SizedBox(height: 4),

                            // Bar
                            Flexible(
                              child: FractionallySizedBox(
                                heightFactor: (bar['height'] as double)
                                    .clamp(0.07, 1),
                                alignment: Alignment.bottomCenter,
                                child: Container(
                                  width: 25,
                                  decoration: BoxDecoration(
                                    color: bar['active']
                                        ? const Color(0xFF0EC990)
                                        : const Color(0xFFE8ECF5),
                                    borderRadius:
                                    BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 6),

                            // Month
                            Text(
                              bar['month'],
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
