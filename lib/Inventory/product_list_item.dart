// import 'package:flutter/material.dart';
//
// class ProductListItem extends StatelessWidget {
//   final String name;
//   final String price;
//   final String quantity;
//   final String status;
//   final Color statusColor;
//   final bool showDivider;
//
//   const ProductListItem({
//     super.key,
//     required this.name,
//     required this.price,
//     required this.quantity,
//     required this.status,
//     required this.statusColor,
//     required this.showDivider,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final bool isLowStock = status == 'Low Stock';
//
//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(
//             horizontal: 16,
//             vertical: 14,
//           ),
//           child: Row(
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       name,
//                       style: const TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w600,
//                         color: Color(0xFF1A2340),
//                       ),
//                     ),
//                     const SizedBox(height: 3),
//                     Text(
//                       price,
//                       style: const TextStyle(
//                         fontSize: 12,
//                         color: Color(0xFF9AA0B2),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Text(
//                     quantity,
//                     style: TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.bold,
//                       color: isLowStock
//                           ? const Color(0xFFFF5252)
//                           : const Color(0xFF1A2340),
//                     ),
//                   ),
//
//                   const SizedBox(height: 4),
//
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 10,
//                       vertical: 4,
//                     ),
//                     decoration: BoxDecoration(
//                       color: isLowStock
//                           ? const Color(0xFFFFF3E0)
//                           : const Color(0xFFE8F5E9),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Text(
//                       status,
//                       style: TextStyle(
//                         fontSize: 11,
//                         fontWeight: FontWeight.w600,
//                         color: statusColor,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//
//         if (showDivider)
//           const Divider(
//             height: 1,
//             thickness: 1,
//             color: Color(0xFFF0F0F0),
//           ),
//       ],
//     );
//   }
// }