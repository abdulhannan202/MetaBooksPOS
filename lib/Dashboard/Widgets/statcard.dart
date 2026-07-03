import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class StatCard extends StatelessWidget {
  final String label;
  final String value;
   // final String badge;
  final bool isDark;
  final Color badgeColor; // New

  const StatCard({
    super.key,
    required this.label,
    required this.value,
      // required this.badge,
    required this.isDark,
    this.badgeColor = const Color(0xFF10D9A0), // Default green
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2340) : Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: isDark
                  ?  Colors.white
                  : const Color(0xFF8898AA),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Rs ${NumberFormat.compact(locale: 'en_US')
                .format(double.tryParse(value) ?? 0)}',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : const Color(0xFF1A2340),
            ),
          ),
        ],
      ),
    );
  }
}