import 'package:flutter/material.dart';

class ReportListItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final VoidCallback onTap;

  const ReportListItem({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        leading: Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A2340),
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF9E9E9E),
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: Color(0xFFB0BEC5),
        ),
      ),
    );
  }
}
// import 'package:flutter/material.dart';
//
// class ReportListItem extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final IconData icon;
//   final Color iconBg;
//   final Color iconColor;
//   function ontap
//
//   const ReportListItem({
//     super.key,
//     required this.title,
//     required this.subtitle,
//     required this.icon,
//     required this.iconBg,
//     required this.iconColor,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: ontap,
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 12),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: ListTile(
//           contentPadding: const EdgeInsets.symmetric(
//             horizontal: 16,
//             vertical: 8,
//           ),
//           leading: Container(
//             width: 46,
//             height: 46,
//             decoration: BoxDecoration(
//               color: iconBg,
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Icon(
//               icon,
//               color: iconColor,
//             ),
//           ),
//           title: Text(
//             title,
//             style: const TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.w600,
//               color: Color(0xFF1A2340),
//             ),
//           ),
//           subtitle: Text(
//             subtitle,
//             style: const TextStyle(
//               fontSize: 12,
//               color: Color(0xFF9E9E9E),
//             ),
//           ),
//           trailing: const Icon(
//             Icons.chevron_right,
//             color: Color(0xFFB0BEC5),
//           ),
//           onTap: () {},
//         ),
//       ),
//     );
//   }
// }