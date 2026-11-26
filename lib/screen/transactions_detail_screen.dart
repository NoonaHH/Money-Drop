import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../services/expense_repository.dart';
import '../widgets/transaction_tile.dart';

class TransactionsDetailScreen extends StatefulWidget {
  const TransactionsDetailScreen({super.key});

  @override
  State<TransactionsDetailScreen> createState() =>
      _TransactionsDetailScreenState();
}

class _TransactionsDetailScreenState extends State<TransactionsDetailScreen> {
  late final Stream<List<Transaction>> _stream = ExpenseRepository(uid: '')
      .watchExpenses();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Transaction Details')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
          child: StreamBuilder<List<Transaction>>(
            stream: _stream,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(
                  child: Text('Something went wrong\n${snapshot.error}'),
                );
              }
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              final transactions = snapshot.data!;
              if (transactions.isEmpty) {
                return const Center(child: Text('No transactions yet'));
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: transactions.length,
                      itemBuilder: (context, index) =>
                          TransactionTile(transaction: transactions[index]),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
