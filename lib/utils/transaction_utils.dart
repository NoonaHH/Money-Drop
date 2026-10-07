import '../models/daily_total.dart';
import '../models/transaction.dart';

List<DailyTotal> getLast7DaysTotals(List<Transaction> transaction) {
  final today = DateTime.now();
  final startOfToday = DateTime(today.year, today.month, today.day);

  final last7Days = List.generate(
    7,
    (i) => startOfToday.subtract(Duration(days: 6 - i)),
  );

  return last7Days.map((day) {
    final total = transaction
        .where(
          (t) =>
              t.date.year == day.year &&
              t.date.month == day.month &&
              t.date.day == day.day,
        )
        .fold<double>(0, (sum, t) => sum + t.amount);
    return DailyTotal(date: day, total: total);
  }).toList();
}

List<Transaction> getSortedTransactions(List<Transaction> transactions) {
  final sorted = List<Transaction>.from(transactions);
  sorted.sort((a, b) => b.date.compareTo(a.date));
  return sorted;
}
