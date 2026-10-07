import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../models/transactions_data.dart';
import '../utils/transaction_utils.dart';
import '../widgets/transaction_tile.dart';

class TransactionsDetailScreen extends StatelessWidget {
  const TransactionsDetailScreen({super.key});

  List<Transaction> get sortedTransactions =>
      getSortedTransactions(transactionsData);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Transaction Details')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: sortedTransactions.length,
                  itemBuilder: (context, index) =>
                      TransactionTile(transaction: sortedTransactions[index]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
