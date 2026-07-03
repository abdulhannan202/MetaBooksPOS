 import 'package:flutter/material.dart';
 class DateFieldWidget extends StatelessWidget {
   final String label;
   final DateTime date;
   final Function(DateTime) onDateSelected;

   const DateFieldWidget({
     super.key,
     required this.label,
     required this.date,
     required this.onDateSelected,
   });

   Future<void> _pickDate(BuildContext context) async {
     final picked = await showDatePicker(
       context: context,
       initialDate: date,
       firstDate: DateTime(2020),
       lastDate: DateTime(2030),
     );

     if (picked != null) {
       onDateSelected(picked);
     }
   }

   String _formatDate(DateTime date) {
     return "${date.day.toString().padLeft(2, '0')}-"
         "${date.month.toString().padLeft(2, '0')}-"
         "${date.year}";
   }

   @override
   Widget build(BuildContext context) {
     return GestureDetector(
       onTap: () => _pickDate(context),
       child: Container(
         padding: const EdgeInsets.symmetric(
           horizontal: 12,
           vertical: 10,
         ),
         decoration: BoxDecoration(
           color: Colors.white,
           borderRadius: BorderRadius.circular(10),
         ),
         child: Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             Text(label),
             const SizedBox(height: 6),
             Row(
               children: [
                 const Icon(Icons.calendar_today_outlined, size: 14),
                 const SizedBox(width: 6),
                 Text(_formatDate(date)),
               ],
             ),
           ],
         ),
       ),
     );
   }
 }
//
// class DateFieldWidget extends StatelessWidget {
//   final String label;
//   final String date;
//
//   const DateFieldWidget({
//     super.key,
//     required this.label,
//     required this.date,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(
//         horizontal: 12,
//         vertical: 10,
//       ),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.04),
//             blurRadius: 6,
//             offset: const Offset(0, 1),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             label,
//             style: const TextStyle(
//               fontSize: 10,
//               color: Color(0xFF90A4AE),
//             ),
//           ),
//           const SizedBox(height: 6),
//           Row(
//             children: [
//               const Icon(
//                 Icons.calendar_today_outlined,
//                 size: 14,
//                 color: Color(0xFF1A2B4A),
//               ),
//               const SizedBox(width: 6),
//               Text(
//                 date,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.w600,
//                   color: Color(0xFF1A2B4A),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }