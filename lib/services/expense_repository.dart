import 'package:cloud_firestore/cloud_firestore.dart' hide Transaction;

import '../models/transaction.dart';

class ExpenseRepository {
  final _col = FirebaseFirestore.instance.collection('expenses');

  Stream<List<Transaction>> watchExpenses() {
    return _col
        .orderBy('date', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map(Transaction.fromDoc).toList());
  }

  Future<void> addExpense(Transaction t) => _col.add(t.toMap());
}
