import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/category_summary.dart';
import '../models/transaction.dart';
import '../services/expense_repository.dart';
import '../utils/category_utils.dart';
import '../utils/transaction_utils.dart';
import '../widgets/category_legend_list.dart';
import '../widgets/monthly_total_header.dart';
import '../widgets/spending_pie_chart.dart';
import '../widgets/weekly_bar_chart.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  late final Stream<List<Transaction>> _stream =
      ExpenseRepository.forCurrentUser().watchExpenses();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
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

            final monthTransactions = filterByMonth(
              transactions,
              DateTime.now(),
            );

            final categoryData = monthTransactions.isEmpty
                ? Category.values
                      .map((c) => CategorySummary(category: c, amount: 0))
                      .toList()
                : getCategoryTotals(monthTransactions);

            final total = categoryData.fold<double>(
              0,
              (sum, c) => sum + c.amount,
            );

            return SingleChildScrollView(
              child: Column(
                children: [
                  const Text(
                    'Insights',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 25),
                  SpendingPieChart(categories: categoryData),
                  const SizedBox(height: 28),
                  MonthlyTotalHeader(total: total),
                  const SizedBox(height: 10),
                  CategoryLegendList(categories: categoryData),
                  const SizedBox(height: 15),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Last 7 days',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 5),
                  WeeklyBarChart(transactions: transactions),
                  const SizedBox(height: 15),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
