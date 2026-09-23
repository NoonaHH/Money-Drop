import 'package:flutter/material.dart';

import 'category.dart';

class CategorySummary {
  final Category category;
  final double amount;

  const CategorySummary({required this.category, required this.amount});

  String get title => category.title;
  String get imagePath => category.imagePath;
  Color get color => category.color;
}
