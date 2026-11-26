import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/transaction.dart';
import '../utils/format_utils.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({super.key, required this.transaction, this.onTap});

  final Transaction transaction;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: ListTile(
        tileColor: Colors.white,
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
        leading: CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(
            transaction.category.icon,
            color: transaction.category.color,
          ),
        ),
        title: Text(
          transaction.title,
          style: TextStyle(fontSize: 14, color: Colors.black),
        ),
        subtitle: Text(
          DateFormat('EEE, hh:mm a').format(transaction.date),
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        trailing: Text(
          '-${formatBaht(transaction.amount)}',
          style: TextStyle(
            fontSize: 13,
            color: Colors.red.shade800,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
