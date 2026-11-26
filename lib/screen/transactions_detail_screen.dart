import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../services/expense_repository.dart';
import '../widgets/transaction_tile.dart';
import 'add_expense.dart';

class TransactionsDetailScreen extends StatefulWidget {
  const TransactionsDetailScreen({super.key});

  @override
  State<TransactionsDetailScreen> createState() =>
      _TransactionsDetailScreenState();
}

class _TransactionsDetailScreenState extends State<TransactionsDetailScreen> {
  final ExpenseRepository _repo = ExpenseRepository.forCurrentUser();
  late final Stream<List<Transaction>> _stream = _repo.watchExpenses();

  final Set<String> _hiddenIds = {};

  void _delete(Transaction t) {
    final id = t.id!;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _hiddenIds.add(id));

    _repo.deleteExpense(id).catchError((Object e) {
      if (mounted) setState(() => _hiddenIds.remove(id));
      messenger.showSnackBar(
        const SnackBar(content: Text('Could not delete expense')),
      );
    });

    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text('Deleted "${t.title}"'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              _repo.restoreExpense(t);
              if (mounted) setState(() => _hiddenIds.remove(id));
            },
          ),
        ),
      );
  }

  void _edit(Transaction t) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddExpense(initial: t),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transaction Details')),
      body: SafeArea(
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

            final transactions = snapshot.data!
                .where((t) => !_hiddenIds.contains(t.id))
                .toList();
            if (transactions.isEmpty) {
              return const Center(child: Text('No transactions yet'));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(20.0),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final t = transactions[index];
                return Dismissible(
                  key: ValueKey(t.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.only(right: 20),
                    alignment: Alignment.centerRight,
                    decoration: BoxDecoration(
                      color: Colors.red.shade400,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) => _delete(t),
                  child: TransactionTile(transaction: t, onTap: () => _edit(t)),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
