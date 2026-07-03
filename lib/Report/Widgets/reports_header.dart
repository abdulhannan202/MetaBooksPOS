import 'package:flutter/material.dart';

class ReportsHeader extends StatelessWidget {
  const ReportsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFEFF2F7),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Reports',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A2340),
                ),
              ),
              SizedBox(height: 2),
              // Text(
              //   'Analytics & Insights',
              //   style: TextStyle(
              //     fontSize: 13,
              //     color: Color(0xFF9E9E9E),
              //   ),
              // ),
            ],
          ),
          // Container(
          //   width: 44,
          //   height: 44,
          //   decoration: BoxDecoration(
          //     color: Color(0xFF1A2340),
          //     shape: BoxShape.circle,
          //   ),
          //   child: Icon(
          //     Icons.download_outlined,
          //     color: Colors.white,
          //   ),
          // ),
        ],
      ),
    );
  }
}