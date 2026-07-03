import 'package:flutter/material.dart';

class PurchaseHeader extends StatelessWidget {
  const PurchaseHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color:Color(0xFF1A2340),
      padding: const EdgeInsets.only(
        top: 52,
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
                'Purchase',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 2),
              // Text(
              //   '3 invoices this month',
              //   style: TextStyle(
              //     color: Color(0xFFB0BEC5),
              //     fontSize: 13,
              //   ),
              // ),
            ],
          ),
          // Container(
          //   width: 40,
          //   height: 40,
          //   decoration: BoxDecoration(
          //     color: const Color(0xFF243B5E),
          //     borderRadius: BorderRadius.circular(10),
          //   ),
          //   child: const Icon(
          //     Icons.filter_alt_outlined,
          //     color: Colors.white,
          //   ),
          // ),
        ],
      ),
    );
  }
}