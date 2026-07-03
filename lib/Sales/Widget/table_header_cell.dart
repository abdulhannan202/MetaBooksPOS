import 'package:flutter/material.dart';

class TableHeaderCell extends StatelessWidget {
  final String label;
  final TextAlign align;

  const TableHeaderCell({
    super.key,
    required this.label,
    this.align = TextAlign.left,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        label,
        textAlign: align,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: Color(0xFF8892A4),
        ),
      ),
    );
  }
}