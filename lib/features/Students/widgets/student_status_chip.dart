import 'package:flutter/material.dart';

class StudentStatusChip extends StatelessWidget {
  const StudentStatusChip({super.key});

  @override
  Widget build(BuildContext context) {
    return const Chip(
      label: Text('منتظم', style: TextStyle(color: Colors.green)),
      backgroundColor: Color(0xFFE8F5E9),
      side: BorderSide.none,
    );
  }
}
