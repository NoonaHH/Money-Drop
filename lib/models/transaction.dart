import 'category.dart';

class Transaction {
  final Category category;
  final String title;
  final double amount;
  final DateTime date;

  const Transaction({
    required this.category,
    required this.title,
    required this.amount,
    required this.date,
  });
}
