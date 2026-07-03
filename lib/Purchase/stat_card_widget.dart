import 'package:flutter/material.dart';

class StatCardWidget extends StatelessWidget {
  final String label;
  final String value;
  final bool dark;

  const StatCardWidget({
    super.key,
    required this.label,
    required this.value,
    required this.dark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF1A2B4A) : Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: dark
                  ? const Color(0xFFB0BEC5)
                  : const Color(0xFF90A4AE),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: dark ? 22 : 28,
              fontWeight: FontWeight.bold,
              color: dark ? Colors.white : const Color(0xFF1A2B4A),
            ),
          ),
        ],
      ),
    );
  }
}