import 'package:flutter/material.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF1A2340),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'MetaBook POS',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              // Container(
              //   width: 38,
              //   height: 38,
              //   decoration: BoxDecoration(
              //     color: Colors.white10,
              //     shape: BoxShape.circle,
              //   ),
              //   // child: const Icon(
              //   //   Icons.notifications_outlined,
              //   //   color: Colors.white,
              //   // ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}