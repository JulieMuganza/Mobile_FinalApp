import 'package:intl/intl.dart';

class DateUtilsHelper {
  static String formatDate(DateTime date) {
    return DateFormat.yMMMd().format(date);
  }

  static String formatMonth(DateTime date) {
    return DateFormat.yMMMM().format(date);
  }

  static String formatTime(DateTime date) {
    return DateFormat.Hm().format(date);
  }

  static DateTime stripTime(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }
}
