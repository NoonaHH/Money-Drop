import 'package:flutter/material.dart';

import '../models/transactions_data.dart';
import '../utils/category_utils.dart';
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
  int touchedIndex = 0;

  final categoryData = getCategoryTotals(transactionsData);
  double get total => categoryData.fold<double>(0, (sum, c) => sum + c.amount);

  int touchedBarIndex = -1;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Text(
                'Insights',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              SpendingPieChart(categories: categoryData),
              const SizedBox(height: 5),
              MonthlyTotalHeader(total: total),
              const SizedBox(height: 5),
              CategoryLegendList(categories: categoryData),
              const SizedBox(height: 10),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Last 7 days',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 5),
              WeeklyBarChart(transactions: transactionsData),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
