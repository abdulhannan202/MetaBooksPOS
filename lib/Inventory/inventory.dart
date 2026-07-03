import 'package:flutter/material.dart';

import 'Controller/CategoryProductapi.dart';
import 'Models/CategoryProducts.dart';
import 'Models/InventoryProducts.dart';
import 'ProductsScreen.dart';
import 'category_card.dart';
import 'inventory_header.dart';
import 'product_list_item.dart';



class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  final ItemCategoryApiService _apiService = ItemCategoryApiService();

  List<CategoryData> categories = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  Future<void> loadCategories() async {
    try {
      final response = await _apiService.getItemCategories();

      setState(() {
        categories = response ?? [];
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });

      debugPrint(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF1F5),
      body: Column(
        children: [
          InventoryHeader(),
          // Top Header
          // Container(
          //   color: const Color(0xFF2C3E6B),
          //   padding: const EdgeInsets.only(top: 48, left: 20, right: 20, bottom: 20),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //     children: [
          //       const Column(
          //         crossAxisAlignment: CrossAxisAlignment.start,
          //         children: [
          //           Text(
          //             'Inventory',
          //             style: TextStyle(
          //               color: Colors.white,
          //               fontSize: 22,
          //               fontWeight: FontWeight.bold,
          //             ),
          //           ),
          //           SizedBox(height: 4),
          //           Text(
          //             '4 categories · 312 SKUs',
          //             style: TextStyle(
          //               color: Colors.white70,
          //               fontSize: 13,
          //             ),
          //           ),
          //         ],
          //       ),
          //       Container(
          //         padding: const EdgeInsets.all(8),
          //         decoration: BoxDecoration(
          //           color: Colors.white.withOpacity(0.15),
          //           shape: BoxShape.circle,
          //         ),
          //         child: const Icon(Icons.search, color: Colors.white, size: 22),
          //       ),
          //     ],
          //   ),
          // ),

          // Scrollable Body
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Section Title
                  const Text(
                    'PRODUCT CATEGORIES',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9AA0B2),
                      letterSpacing: 1.1,
                    ),
                  ),
                   const SizedBox(height: 12),

                  // Category Grid
                  isLoading
                      ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: CircularProgressIndicator(),
                    ),
                  )
                      : GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 10,
                      childAspectRatio: 1.1,
                    ),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];

                      return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ProductListScreen(
                                  categoryId: category.categoryId!,
                                  categoryName: category.categoryName ?? '',
                                ),
                              ),
                            );
                          },
                        child: CategoryCard(
                          title: category.categoryName ?? '',
                          subtitle:
                          '${category.categoryName ?? 0} products',
                          // status: category.categoryName,
                          // statusColor: (int.tryParse(category.quantity.toString())??0) > 2
                          //     ? const Color(0xFF4CAF50)
                          //     : const Color(0xFFFF9800),
                          iconData: Icons.category_outlined,
                          iconBgColor: const Color(0xFFEDE7F6),
                          iconColor: const Color(0xFF7B52AB),
                        ),
                      );
                    },
                  ),
                  // GridView.count(
                  //   crossAxisCount: 2,
                  //   shrinkWrap: true,
                  //   physics: const NeverScrollableScrollPhysics(),
                  //   crossAxisSpacing: 12,
                  //   mainAxisSpacing: 10,
                  //   childAspectRatio: 1.1,
                  //   padding: EdgeInsets.zero,
                  //   children: const [
                  //     CategoryCard(
                  //       title: 'Bulbs',
                  //       subtitle: '48 products',
                  //       status: 'In Stock',
                  //       statusColor: Color(0xFF4CAF50),
                  //       iconData: Icons.lightbulb_outline,
                  //       iconBgColor: Color(0xFFFFF8E1),
                  //       iconColor: Color(0xFFFFB300),
                  //     ),
                  //     CategoryCard(
                  //       title: 'Irons',
                  //       subtitle: '24 products',
                  //       status: 'In Stock',
                  //       statusColor: Color(0xFF4CAF50),
                  //       iconData: Icons.electrical_services,
                  //       iconBgColor: Color(0xFFEDE7F6),
                  //       iconColor: Color(0xFF7B52AB),
                  //     ),
                  //     CategoryCard(
                  //       title: 'General',
                  //       subtitle: '156 products',
                  //       status: 'In Stock',
                  //       statusColor: Color(0xFF4CAF50),
                  //       iconData: Icons.build_outlined,
                  //       iconBgColor: Color(0xFFE8F5E9),
                  //       iconColor: Color(0xFF43A047),
                  //     ),
                  //     CategoryCard(
                  //       title: 'Miscellaneous',
                  //       subtitle: '84 products',
                  //       status: 'Low Stock',
                  //       statusColor: Color(0xFFFF9800),
                  //       iconData: Icons.category_outlined,
                  //       iconBgColor: Color(0xFFEDE7F6),
                  //       iconColor: Color(0xFF7B52AB),
                  //     ),
                  //     CategoryCard(
                  //       title: 'Bulbs',
                  //       subtitle: '48 products',
                  //       status: 'In Stock',
                  //       statusColor: Color(0xFF4CAF50),
                  //       iconData: Icons.lightbulb_outline,
                  //       iconBgColor: Color(0xFFFFF8E1),
                  //       iconColor: Color(0xFFFFB300),
                  //     ),
                  //     CategoryCard(
                  //       title: 'Irons',
                  //       subtitle: '24 products',
                  //       status: 'In Stock',
                  //       statusColor: Color(0xFF4CAF50),
                  //       iconData: Icons.electrical_services,
                  //       iconBgColor: Color(0xFFEDE7F6),
                  //       iconColor: Color(0xFF7B52AB),
                  //     ),
                  //     CategoryCard(
                  //       title: 'General',
                  //       subtitle: '156 products',
                  //       status: 'In Stock',
                  //       statusColor: Color(0xFF4CAF50),
                  //       iconData: Icons.build_outlined,
                  //       iconBgColor: Color(0xFFE8F5E9),
                  //       iconColor: Color(0xFF43A047),
                  //     ),
                  //     CategoryCard(
                  //       title: 'Miscellaneous',
                  //       subtitle: '84 products',
                  //       status: 'Low Stock',
                  //       statusColor: Color(0xFFFF9800),
                  //       iconData: Icons.category_outlined,
                  //       iconBgColor: Color(0xFFEDE7F6),
                  //       iconColor: Color(0xFF7B52AB),
                  //     ),
                  //   ],
                  // ),

                  // const SizedBox(height: 24),
                  //
                  // // Product List Header
                  // const Text(
                  //   'BULBS — PRODUCT LIST',
                  //   style: TextStyle(
                  //     fontSize: 11,
                  //     fontWeight: FontWeight.w600,
                  //     color: Color(0xFF9AA0B2),
                  //     letterSpacing: 1.1,
                  //   ),
                  // ),
                  // const SizedBox(height: 12),

                  // Product Items
                  // Container(
                  //   decoration: BoxDecoration(
                  //     color: Colors.white,
                  //     borderRadius: BorderRadius.circular(14),
                  //   ),
                  //   child: Column(
                  //     children: [
                  //       const ProductListItem(
                  //         name: 'LED Bulb 9W',
                  //         price: 'Rs 320 / unit',
                  //         quantity: '248',
                  //         status: 'In Stock',
                  //         statusColor: Color(0xFF4CAF50),
                  //         showDivider: true,
                  //       ),
                  //       const ProductListItem(
                  //         name: 'CFL Bulb 23W',
                  //         price: 'Rs 185 / unit',
                  //         quantity: '3',
                  //         status: 'Low Stock',
                  //         statusColor: Color(0xFFFF9800),
                  //         showDivider: false,
                  //       ),
                  //     ],
                  //   ),
                  // ),

                  // const SizedBox(height: 16),
                  //
                  // // Load More
                  // Center(
                  //   child: TextButton.icon(
                  //     onPressed: () {},
                  //     icon: const Text(
                  //       'Load more',
                  //       style: TextStyle(
                  //         color: Color(0xFF4A6CF7),
                  //         fontWeight: FontWeight.w500,
                  //         fontSize: 14,
                  //       ),
                  //     ),
                  //     label: const Icon(
                  //       Icons.keyboard_arrow_down,
                  //       color: Color(0xFF4A6CF7),
                  //       size: 18,
                  //     ),
                  //   ),
                  // ),
                  //
                  // const SizedBox(height: 16),
                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}

// ─── Category Card ─────────────────────────────────────────────────────────────

// class CategoryCard extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final String status;
//   final Color statusColor;
//   final IconData iconData;
//   final Color iconBgColor;
//   final Color iconColor;
//
//   const CategoryCard({
//     super.key,
//     required this.title,
//     required this.subtitle,
//     required this.status,
//     required this.statusColor,
//     required this.iconData,
//     required this.iconBgColor,
//     required this.iconColor,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final bool isLowStock = status == 'Low Stock';
//
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: iconBgColor,
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(iconData, color: iconColor, size: 22),
//           ),
//           const Spacer(),
//           Text(
//             title,
//             style: const TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.w600,
//               color: Color(0xFF1A2340),
//             ),
//           ),
//           const SizedBox(height: 2),
//           Text(
//             subtitle,
//             style: const TextStyle(
//               fontSize: 12,
//               color: Color(0xFF9AA0B2),
//             ),
//           ),
//           const SizedBox(height: 8),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//             decoration: BoxDecoration(
//               color: isLowStock
//                   ? const Color(0xFFFFF3E0)
//                   : const Color(0xFFE8F5E9),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Text(
//               status,
//               style: TextStyle(
//                 fontSize: 11,
//                 fontWeight: FontWeight.w600,
//                 color: statusColor,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// ─── Product List Item ─────────────────────────────────────────────────────────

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
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//           child: Row(
//             children: [
//               // Left: Name & Price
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
//               // Right: Quantity + Status badge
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
//                   const SizedBox(height: 4),
//                   Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
//         if (showDivider)
//           const Divider(height: 1, thickness: 1, color: Color(0xFFF0F0F0)),
//       ],
//     );
//   }
// }

// ─── Bottom Nav Item ───────────────────────────────────────────────────────────

// class _BottomNavItem extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final bool isActive;
//
//   const _BottomNavItem({
//     required this.icon,
//     required this.label,
//     required this.isActive,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     const activeColor = Color(0xFF4A6CF7);
//     const inactiveColor = Color(0xFF9AA0B2);
//
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Icon(icon, color: isActive ? activeColor : inactiveColor, size: 24),
//         const SizedBox(height: 4),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 11,
//             color: isActive ? activeColor : inactiveColor,
//             fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
//           ),
//         ),
//       ],
//     );
//   }
// }