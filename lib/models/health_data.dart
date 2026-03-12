import 'package:intl/intl.dart';

class HealthData {
  DateTime date;
  double value;

  HealthData({required this.date, required this.value});

  String get formattedDate => DateFormat('dd MMM yyyy').format(date);

  bool isSameDay(DateTime other) {
    return date.year == other.year &&
        date.month == other.month &&
        date.day == other.day;
  }
}
