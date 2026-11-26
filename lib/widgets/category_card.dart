import 'package:flutter/material.dart';

import '../models/category_summary.dart';
import '../utils/format_utils.dart';

class CategoryCard extends StatelessWidget {
  final CategorySummary category;

  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      decoration: BoxDecoration(
        color: const Color(0xFFfbf6f0),
        borderRadius: BorderRadius.circular(15.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 5.0),
            alignment: Alignment.topCenter,
            child: Text(
              category.title,
              // "Food",
              style: const TextStyle(fontSize: 12, color: Colors.black),
            ),
          ),
          Container(
            width: 80,
            height: 60,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(category.imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Text(
            ' ${formatBaht(category.amount)}',
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
