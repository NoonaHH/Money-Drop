import '../models/daily_total.dart';
import '../models/transactions.dart';

List<DailyTotal> getLast7DaysTotals(List<Transaction> transactions) {
  final today = DateTime.now();
  final startOfToday = DateTime(today.year, today.month, today.day);

  // สร้างวันที่ 7 วันล่าสุด เรียงจากเก่าสุดไปใหม่สุด (รวมวันนี้)
  final last7Days = List.generate(
    7,
    (i) => startOfToday.subtract(Duration(days: 6 - i)),
  );

  return last7Days.map((day) {
    final total = transactions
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
