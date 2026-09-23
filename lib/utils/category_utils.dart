import '../models/category.dart';
import '../models/category_summary.dart';
import '../models/transaction.dart';

List<CategorySummary> getCategoryTotals(List<Transaction> transactions) {
  final totals = <Category, double>{};

  for (final t in transactions) {
    totals[t.category] = (totals[t.category] ?? 0) + t.amount;
  }

  return totals.entries
      .map((e) => CategorySummary(category: e.key, amount: e.value))
      .toList();
}
