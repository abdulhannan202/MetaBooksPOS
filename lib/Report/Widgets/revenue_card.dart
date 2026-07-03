import 'package:flutter/material.dart';

class RevenueCard extends StatelessWidget {
  final String title;
  final String value;
  final bool dark;

  const RevenueCard({
    super.key,
    required this.title,
    required this.value,
    required this.dark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: dark
            ? const Color(0xFF1A2340)
            : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: dark
                  ? const Color(0xFF8A9BB8)
                  : const Color(0xFF9E9E9E),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: dark
                  ? Colors.white
                  : const Color(0xFF1A2340),
            ),
          ),
        ],
      ),
    );
  }
}