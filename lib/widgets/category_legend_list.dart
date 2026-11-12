import 'package:flutter/material.dart';

import '../models/category_summary.dart';

class CategoryLegendList extends StatelessWidget {
  const CategoryLegendList({super.key, required this.categories});

  final List<CategorySummary> categories;

  @override
  Widget build(BuildContext context) {
    final total = categories.fold<double>(0, (sum, c) => sum + c.amount);

    return Column(
      children: categories.map((c) {
        final percentage = total == 0 ? 0.0 : (c.amount / total) * 100;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6.0),
          child: Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: c.color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Text(c.title),
              const Spacer(),
              Text(total == 0 ? '-' : '${percentage.toStringAsFixed(0)}%'),
            ],
          ),
        );
      }).toList(),
    );
  }
}
