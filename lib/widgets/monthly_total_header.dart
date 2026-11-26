import 'package:flutter/material.dart';

import '../utils/format_utils.dart';

class MonthlyTotalHeader extends StatelessWidget {
  const MonthlyTotalHeader({super.key, required this.total});

  final double total;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('This month', style: TextStyle(color: Colors.grey.shade600)),
        Text(
          ' ${formatBaht(total)}',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
