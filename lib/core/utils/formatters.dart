import 'package:intl/intl.dart';

String formatCurrency(num amount, {String currency = 'PKR'}) {
  final formatted = NumberFormat('#,##0.##').format(amount);
  return currency == 'PKR' ? 'Rs. $formatted' : '$currency $formatted';
}

String formatDate(DateTime date, {String pattern = 'dd MMM yyyy'}) {
  return DateFormat(pattern).format(date);
}

String formatMeasurement(num value, {String unit = 'inch'}) {
  final formatted = NumberFormat('0.##').format(value);
  return '$formatted $unit';
}
