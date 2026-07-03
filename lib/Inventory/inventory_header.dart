import 'package:flutter/material.dart';

class InventoryHeader extends StatelessWidget {
  const InventoryHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color:Color(0xFF1A2340),
      padding: const EdgeInsets.only(
        top: 48,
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
                'Inventory',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              // Text(
              //   '4 categories · 312 SKUs',
              //   style: TextStyle(
              //     color: Colors.white70,
              //     fontSize: 13,
              //   ),
              // ),
            ],
          ),
          // Container(
          //   padding: const EdgeInsets.all(8),
          //   decoration: BoxDecoration(
          //     color: Colors.white.withOpacity(0.15),
          //     shape: BoxShape.circle,
          //   ),
          //   child: const Icon(
          //     Icons.search,
          //     color: Colors.white,
          //     size: 22,
          //   ),
          // ),
        ],
      ),
    );
  }
}