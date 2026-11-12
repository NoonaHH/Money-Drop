import 'package:cloud_firestore/cloud_firestore.dart' hide Transaction;

import 'category.dart';

class Transaction {
  final String? id;
  final Category category;
  final String title;
  final double amount;
  final DateTime date;

  const Transaction({
    required this.id,
    required this.category,
    required this.title,
    required this.amount,
    required this.date,
  });

  Map<String, dynamic> toMap() => {
    'title': title,
    'amount': amount,
    'category': category.name,
    'date': Timestamp.fromDate(date),
  };

  factory Transaction.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return Transaction(
      id: doc.id,
      title: data['title'] as String,
      amount: (data['amount'] as num).toDouble(),
      category: Category.values.byName(data['category'] as String),
      date: (data['date'] as Timestamp).toDate(),
    );
  }
}
