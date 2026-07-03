import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String title;
  final String subtitle;
  // final String status;
  // final Color statusColor;
  final IconData iconData;
  final Color iconBgColor;
  final Color iconColor;

  const CategoryCard({
    super.key,
    required this.title,
    required this.subtitle,
    // required this.status,
    // required this.statusColor,
    required this.iconData,
    required this.iconBgColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    // final bool isLowStock = status == 'Low Stock';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              iconData,
              color: iconColor,
              size: 22,
            ),
          ),

          const Spacer(),

          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A2340),
            ),
          ),

          const SizedBox(height: 2),

          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF9AA0B2),
            ),
          ),

          // const SizedBox(height: 8),
          //
          // Container(
          //   padding: const EdgeInsets.symmetric(
          //     horizontal: 10,
          //     vertical: 4,
          //   ),
          //   decoration: BoxDecoration(
          //     color: isLowStock
          //         ? const Color(0xFFFFF3E0)
          //         : const Color(0xFFE8F5E9),
          //     borderRadius: BorderRadius.circular(20),
          //   ),
          //   child: Text(
          //     status,
          //     style: TextStyle(
          //       fontSize: 11,
          //       fontWeight: FontWeight.w600,
          //       color: statusColor,
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}