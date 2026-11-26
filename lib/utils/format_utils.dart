import 'package:intl/intl.dart';

/// 1250 -> ฿1,250 / 12.5 -> ฿12.50
String formatBaht(double amount) {
  final rounded = (amount * 100).round() / 100;
  final isWhole = rounded == rounded.roundToDouble();
  final pattern = isWhole ? '#,##0' : '#,##0.00';
  return '฿${NumberFormat(pattern).format(rounded)}';
}
