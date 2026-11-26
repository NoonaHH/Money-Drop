import 'package:cloud_firestore/cloud_firestore.dart' hide Transaction;
import 'package:firebase_auth/firebase_auth.dart';

import '../models/transaction.dart';

class ExpenseRepository {
  ExpenseRepository({required this.uid, FirebaseFirestore? firestore})
    : _db = firestore ?? FirebaseFirestore.instance;

  factory ExpenseRepository.forCurrentUser() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw StateError('ExpenseRepository used before sign-in');
    }
    return ExpenseRepository(uid: user.uid);
  }

  final String uid;
  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> get _col =>
      _db.collection('users').doc(uid).collection('expenses');

  Stream<List<Transaction>> watchExpenses() {
    return _col
        .orderBy('date', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map(Transaction.fromDoc).toList());
  }

  Future<void> addExpense(Transaction t) => _col.add(t.toMap());

  Future<void> deleteExpense(String id) => _col.doc(id).delete();

  Future<void> updateExpense(Transaction t) {
    final id = t.id;
    if (id == null) {
      throw ArgumentError('Cannot update an expense without an id');
    }
    return _col.doc(id).update(t.toMap());
  }

  Future<void> restoreExpense(Transaction t) {
    final id = t.id;
    if (id == null) {
      throw ArgumentError('Cannot restore an expense without an id');
    }
    return _col.doc(id).set(t.toMap());
  }
}
