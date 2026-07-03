import 'package:flutter/material.dart';
import 'package:metabookspos/Report/Widgets/vendorledger.dart';

import 'Item Profit & Loss.dart';
import 'customerbalance.dart';
import 'customerledger.dart';
import 'period_selector.dart';
import 'report_list_item.dart';
import 'reports_header.dart';
import 'revenue_card.dart';



class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  int _selectedPeriod = 0; // 0=Monthly, 1=Weekly, 2=Custom
  int _selectedNavIndex = 4; // Reports tab

  // final List<String> _periods = ['Monthly', 'Weekly', 'Custom'];

  final List<Map<String, dynamic>> _reportTypes = [
    {
      'title': 'Customer Ledger',
      'subtitle': 'Customer Name / ID',
      'icon': Icons.receipt_long_outlined,
      'iconBg': const Color(0xFFE8F5E9),
      'iconColor': const Color(0xFF43A047),
    },
    {
      'title': 'Vendor Ledger',
      'subtitle': 'Vendor spend & orders',
      'icon': Icons.shopping_cart_outlined,
      'iconBg': const Color(0xFFE3F2FD),
      'iconColor': const Color(0xFF1E88E5),
    },
    {
      'title': 'Item Profit & Loss',
      'subtitle': 'Net Profit/Loss (after expenses if included)',
      'icon': Icons.inventory_2_outlined,
      'iconBg': const Color(0xFFFFF3E0),
      'iconColor': const Color(0xFFEF6C00),
    },
    // {
    //   'title': 'Customers Balance',
    //   'subtitle': 'Customer Comparison (multiple customers)',
    //   'icon': Icons.show_chart,
    //   'iconBg': const Color(0xFFF3E5F5),
    //   'iconColor': const Color(0xFF8E24AA),
    // },
  ];

  final List<Map<String, dynamic>> _navItems = [
    {'icon': Icons.home_outlined, 'label': 'Home'},
    {'icon': Icons.receipt_outlined, 'label': 'Sales'},
    {'icon': Icons.shopping_cart_outlined, 'label': 'Purchase'},
    {'icon': Icons.inventory_2_outlined, 'label': 'Inventory'},
    {'icon': Icons.bar_chart, 'label': 'Reports'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF2F7),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            ReportsHeader(),
            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    // // Period Selector
                    // PeriodSelector(
                    //   periods: _periods,
                    //   selectedIndex: _selectedPeriod,
                    //   onChanged: (index) {
                    //     setState(() {
                    //       _selectedPeriod = index;
                    //     });
                    //   },
                    // ),
                    const SizedBox(height: 20),
                    // Revenue Cards
                    // const SizedBox(height: 20),

                    // const Row(
                    //   children: [
                    //     Expanded(
                    //       child: RevenueCard(
                    //         title: 'NET REVENUE',
                    //         value: 'Rs 2.4M',
                    //         dark: true,
                    //       ),
                    //     ),
                    //     SizedBox(width: 12),
                    //     Expanded(
                    //       child: RevenueCard(
                    //         title: 'GROSS PROFIT',
                    //         value: 'Rs 0.9M',
                    //         dark: false,
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    // const SizedBox(height: 24),
                    // Report Types Label
                    const Text(
                      'REPORT TYPES',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF9E9E9E),
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Report List
                    ...List.generate(
                      _reportTypes.length,
                          (index) {
                        final report = _reportTypes[index];

                        return ReportListItem(
                          title: report['title'],
                          subtitle: report['subtitle'],
                          icon: report['icon'],
                          iconBg: report['iconBg'],
                          iconColor: report['iconColor'],
                          onTap: () {
                            print("Clicked Index = $index");

                            if (index == 0) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>  Customerledger(),
                                ),
                              );
                            }

                            if (index == 1) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const VendorLedgerScreen(),
                                ),
                              );
                            }
                            if (index == 2) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>  ProfitLossReportScreen(),
                                ),
                              );
                            }
                            // if (index == 3) {
                            //   Navigator.push(
                            //     context,
                            //     MaterialPageRoute(
                            //       builder: (_) =>  Customerbalance(),
                            //     ),
                            //   );
                            // }
                           },
                        );
                      },
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            // Bottom Navigation

          ],
        ),
      ),
    );
  }

  // Widget _buildHeader() {
  //   return Container(
  //     color: const Color(0xFFEFF2F7),
  //     padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       children: [
  //         const Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Text(
  //               'Reports',
  //               style: TextStyle(
  //                 fontSize: 26,
  //                 fontWeight: FontWeight.w700,
  //                 color: Color(0xFF1A2340),
  //               ),
  //             ),
  //             SizedBox(height: 2),
  //             Text(
  //               'Analytics & Insights',
  //               style: TextStyle(
  //                 fontSize: 13,
  //                 color: Color(0xFF9E9E9E),
  //                 fontWeight: FontWeight.w400,
  //               ),
  //             ),
  //           ],
  //         ),
  //         Container(
  //           width: 44,
  //           height: 44,
  //           decoration: BoxDecoration(
  //             color: const Color(0xFF1A2340),
  //             shape: BoxShape.circle,
  //             boxShadow: [
  //               BoxShadow(
  //                 color: Colors.black.withOpacity(0.15),
  //                 blurRadius: 8,
  //                 offset: const Offset(0, 3),
  //               ),
  //             ],
  //           ),
  //           child: const Icon(
  //             Icons.download_outlined,
  //             color: Colors.white,
  //             size: 20,
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildPeriodSelector() {
  //   return Container(
  //     height: 40,
  //     decoration: BoxDecoration(
  //       color: const Color(0xFFDDE2EC),
  //       borderRadius: BorderRadius.circular(20),
  //     ),
  //     child: Row(
  //       children: List.generate(_periods.length, (index) {
  //         final isSelected = _selectedPeriod == index;
  //         return Expanded(
  //           child: GestureDetector(
  //             onTap: () => setState(() => _selectedPeriod = index),
  //             child: AnimatedContainer(
  //               duration: const Duration(milliseconds: 200),
  //               margin: const EdgeInsets.all(4),
  //               decoration: BoxDecoration(
  //                 color: isSelected ? const Color(0xFF1A2340) : Colors.transparent,
  //                 borderRadius: BorderRadius.circular(16),
  //               ),
  //               alignment: Alignment.center,
  //               child: Text(
  //                 _periods[index],
  //                 style: TextStyle(
  //                   fontSize: 13,
  //                   fontWeight: FontWeight.w600,
  //                   color: isSelected ? Colors.white : const Color(0xFF9E9E9E),
  //                 ),
  //               ),
  //             ),
  //           ),
  //         );
  //       }),
  //     ),
  //   );
  // }

  // Widget _buildRevenueCards() {
  //   return Row(
  //     children: [
  //       // Net Revenue (dark card)
  //       Expanded(
  //         child: Container(
  //           padding: const EdgeInsets.all(18),
  //           decoration: BoxDecoration(
  //             color: const Color(0xFF1A2340),
  //             borderRadius: BorderRadius.circular(16),
  //             boxShadow: [
  //               BoxShadow(
  //                 color: const Color(0xFF1A2340).withOpacity(0.3),
  //                 blurRadius: 12,
  //                 offset: const Offset(0, 4),
  //               ),
  //             ],
  //           ),
  //           child: const Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Text(
  //                 'NET REVENUE',
  //                 style: TextStyle(
  //                   fontSize: 10,
  //                   fontWeight: FontWeight.w600,
  //                   color: Color(0xFF8A9BB8),
  //                   letterSpacing: 1.0,
  //                 ),
  //               ),
  //               SizedBox(height: 8),
  //               Text(
  //                 'Rs 2.4M',
  //                 style: TextStyle(
  //                   fontSize: 24,
  //                   fontWeight: FontWeight.w700,
  //                   color: Colors.white,
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ),
  //       const SizedBox(width: 12),
  //       // Gross Profit (light card)
  //       Expanded(
  //         child: Container(
  //           padding: const EdgeInsets.all(18),
  //           decoration: BoxDecoration(
  //             color: Colors.white,
  //             borderRadius: BorderRadius.circular(16),
  //             boxShadow: [
  //               BoxShadow(
  //                 color: Colors.black.withOpacity(0.06),
  //                 blurRadius: 10,
  //                 offset: const Offset(0, 3),
  //               ),
  //             ],
  //           ),
  //           child: const Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Text(
  //                 'GROSS PROFIT',
  //                 style: TextStyle(
  //                   fontSize: 10,
  //                   fontWeight: FontWeight.w600,
  //                   color: Color(0xFF9E9E9E),
  //                   letterSpacing: 1.0,
  //                 ),
  //               ),
  //               SizedBox(height: 8),
  //               Text(
  //                 'Rs 0.9M',
  //                 style: TextStyle(
  //                   fontSize: 24,
  //                   fontWeight: FontWeight.w700,
  //                   color: Color(0xFF1A2340),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ),
  //     ],
  //   );
  // }

  // Widget _buildReportList() {
  //   return Column(
  //     children: List.generate(_reportTypes.length, (index) {
  //       final report = _reportTypes[index];
  //       return Container(
  //         margin: const EdgeInsets.only(bottom: 12),
  //         decoration: BoxDecoration(
  //           color: Colors.white,
  //           borderRadius: BorderRadius.circular(16),
  //           boxShadow: [
  //             BoxShadow(
  //               color: Colors.black.withOpacity(0.05),
  //               blurRadius: 8,
  //               offset: const Offset(0, 2),
  //             ),
  //           ],
  //         ),
  //         child: ListTile(
  //           contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  //           leading: Container(
  //             width: 46,
  //             height: 46,
  //             decoration: BoxDecoration(
  //               color: report['iconBg'] as Color,
  //               borderRadius: BorderRadius.circular(12),
  //             ),
  //             child: Icon(
  //               report['icon'] as IconData,
  //               color: report['iconColor'] as Color,
  //               size: 22,
  //             ),
  //           ),
  //           title: Text(
  //             report['title'] as String,
  //             style: const TextStyle(
  //               fontSize: 15,
  //               fontWeight: FontWeight.w600,
  //               color: Color(0xFF1A2340),
  //             ),
  //           ),
  //           subtitle: Padding(
  //             padding: const EdgeInsets.only(top: 2),
  //             child: Text(
  //               report['subtitle'] as String,
  //               style: const TextStyle(
  //                 fontSize: 12,
  //                 color: Color(0xFF9E9E9E),
  //                 fontWeight: FontWeight.w400,
  //               ),
  //             ),
  //           ),
  //           trailing: const Icon(
  //             Icons.chevron_right,
  //             color: Color(0xFFB0BEC5),
  //             size: 22,
  //           ),
  //           onTap: () {},
  //         ),
  //       );
  //     }),
  //   );
  // }

  // Widget _buildBottomNav() {
  //   return Container(
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       boxShadow: [
  //         BoxShadow(
  //           color: Colors.black.withOpacity(0.08),
  //           blurRadius: 16,
  //           offset: const Offset(0, -4),
  //         ),
  //       ],
  //     ),
  //     child: SafeArea(
  //       top: false,
  //       child: Padding(
  //         padding: const EdgeInsets.symmetric(vertical: 8),
  //         child: Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceAround,
  //           children: List.generate(_navItems.length, (index) {
  //             final isSelected = _selectedNavIndex == index;
  //             final item = _navItems[index];
  //             return GestureDetector(
  //               onTap: () => setState(() => _selectedNavIndex = index),
  //               child: AnimatedContainer(
  //                 duration: const Duration(milliseconds: 200),
  //                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
  //                 decoration: BoxDecoration(
  //                   color: isSelected
  //                       ? const Color(0xFF1A2340).withOpacity(0.08)
  //                       : Colors.transparent,
  //                   borderRadius: BorderRadius.circular(12),
  //                 ),
  //                 child: Column(
  //                   mainAxisSize: MainAxisSize.min,
  //                   children: [
  //                     Icon(
  //                       item['icon'] as IconData,
  //                       size: 22,
  //                       color: isSelected
  //                           ? const Color(0xFF1A2340)
  //                           : const Color(0xFFB0BEC5),
  //                     ),
  //                     const SizedBox(height: 3),
  //                     Text(
  //                       item['label'] as String,
  //                       style: TextStyle(
  //                         fontSize: 10,
  //                         fontWeight:
  //                         isSelected ? FontWeight.w600 : FontWeight.w400,
  //                         color: isSelected
  //                             ? const Color(0xFF1A2340)
  //                             : const Color(0xFFB0BEC5),
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //             );
  //           }),
  //         ),
  //       ),
  //     ),
  //   );
  // }
}