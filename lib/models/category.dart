import 'package:flutter/material.dart';

enum Category {
  food(
    title: 'Food',
    icon: Icons.fastfood,
    imagePath: 'assets/images/food.png',
    color: Colors.orangeAccent,
  ),
  transit(
    title: 'Transit',
    icon: Icons.directions_bus,
    imagePath: 'assets/images/transit.png',
    color: Colors.lightBlue,
  ),
  shopping(
    title: 'Shopping',
    icon: Icons.shopping_cart,
    imagePath: 'assets/images/shopping.png',
    color: Colors.purpleAccent,
  ),
  other(
    title: 'Other',
    icon: Icons.pending_rounded,
    imagePath: 'assets/images/other.png',
    color: Colors.green,
  );

  const Category({
    required this.title,
    required this.icon,
    required this.imagePath,
    required this.color,
  });

  final String title;
  final IconData icon;
  final String imagePath;
  final Color color;
}
