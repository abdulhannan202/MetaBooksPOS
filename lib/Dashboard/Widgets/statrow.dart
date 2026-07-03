import 'package:flutter/material.dart';
import 'package:metabookspos/Dashboard/Widgets/statcard.dart';

class StatsRow extends StatelessWidget {
  String totalamount;
  String prtotalamount;
  String totalproducts;
  String lowstockalert;
   StatsRow({required this.totalamount,required this.prtotalamount,required this.totalproducts,required this.lowstockalert,super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          SizedBox(
            width: 150,
            child: StatCard(
              label: 'TOTAL PURCHASE',
              value: prtotalamount,
              isDark: true,
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 150,
            child: StatCard(
              label: 'TOTAL SALES',
              value: totalamount,
              // badge: '+12.5%',
              isDark: true,
            ),
          ),

          const SizedBox(width: 10),

          SizedBox(
            width: 150,
            child: StatCard(
              label: 'INVENTORY PRODUCT',
              value: totalproducts,
              isDark: true,
            ),
          ),

          const SizedBox(width: 10),

          SizedBox(
            width: 150,
            // height: 90,
            child: StatCard(
              label: 'LOW STOCK ALERTS',
              value: lowstockalert,
              isDark: true,

            ),
          ),
        ],
      ),
    );
  }
}