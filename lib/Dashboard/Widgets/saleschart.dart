import 'package:flutter/material.dart';

class SalesChartCard extends StatelessWidget {

    String label;
     String value;
     String badge;
     bool isDark;
    SalesChartCard({required this.label,required this.value,required this.badge,required this.isDark,super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1A2340) : Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                  color: isDark
                      ? const Color(0xFF7A8FBB)
                      : const Color(0xFF8898AA),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: isDark ? Colors.white : const Color(0xFF1A2340),
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF10D9A0).withOpacity(0.18)
                      : const Color(0xFFE6F9F0),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.trending_up_rounded,
                      size: 10,
                      color: isDark
                          ? const Color(0xFF10D9A0)
                          : const Color(0xFF0F9F6E),
                    ),
                    const SizedBox(width: 3),
                    Text(
                      badge,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: isDark
                            ? const Color(0xFF10D9A0)
                            : const Color(0xFF0F9F6E),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
  }
}