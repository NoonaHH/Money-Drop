import 'package:flutter/material.dart';

class Transaction {
  final IconData icon;
  final Color color;
  final String title;
  final double amount;
  final String date;

  const Transaction({
    required this.icon,
    required this.color,
    required this.title,
    required this.amount,
    required this.date,
  });
}

List<Transaction> transactionsData = [
  Transaction(
    icon: Icons.fastfood,
    color: Colors.blue.shade700,
    title: 'Matcha Latte',
    amount: 150.0,
    date: 'Mon, 04:25 PM',
  ),
  Transaction(
    icon: Icons.fastfood,
    color: Colors.blue.shade700,
    title: 'Burger',
    amount: 250.0,
    date: 'Mon, 04:20 PM',
  ),
  Transaction(
    icon: Icons.shopping_cart,
    color: Colors.orange.shade700,
    title: 'Skincare',
    amount: 345.0,
    date: 'Mon, 04:05 PM',
  ),
  Transaction(
    icon: Icons.fastfood,
    color: Colors.blue.shade700,
    title: 'Donuts',
    amount: 600.0,
    date: 'Mon, 04:00 PM',
  ),
  Transaction(
    icon: Icons.directions_bus,
    color: Colors.green.shade700,
    title: 'BTS Ticket',
    amount: 300.0,
    date: 'Mon, 03:20 PM',
  ),
  Transaction(
    icon: Icons.shopping_cart,
    color: Colors.orange.shade700,
    title: 'Clothes',
    amount: 200.0,
    date: 'Mon, 01:25 PM',
  ),
  Transaction(
    icon: Icons.pending_rounded,
    color: Colors.purple.shade600,
    title: 'Water Bill',
    amount: 500.0,
    date: 'Mon, 01:10 PM',
  ),
];
