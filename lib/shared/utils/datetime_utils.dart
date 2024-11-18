import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:intl/intl.dart';

class DatetimeUtils {
  static String toDateOfWeek(BuildContext context, DateTime date) {
    switch (date.weekday) {
      case DateTime.monday:
        return context.monday;
      case DateTime.tuesday:
        return context.tuesday;
      case DateTime.wednesday:
        return context.wednesday;
      case DateTime.thursday:
        return context.thursday;
      case DateTime.friday:
        return context.friday;
      case DateTime.saturday:
        return context.saturday;
      case DateTime.sunday:
        return context.sunday;
    }
    return "";
  }

  static String toMonthYear(BuildContext context, DateTime datetime) {
    String formattedDate = DateFormat("MMMM yyyy", "vi").format(datetime);
    formattedDate =
        "Tháng ${formattedDate.split(' ')[1]}/${formattedDate.split(' ')[2]}";
    return formattedDate;
  }

  static bool isEquals(DateTime first, DateTime second) {
    return (first.year == second.year) &&
        (first.month == second.month) &&
        (first.day == second.day);
  }

  static String formatDateTime({required DateTime date}) {
    // Define the format
    final formatter = DateFormat('HH:mm dd/MM/yyyy');
    // Format the date
    return formatter.format(date);
  }

  static DateTime? parseIsoDate(String date) {
    try {
      final formatter = DateFormat("yyyy-MM-dd'T'HH:mm.SSS'Z'");
      return formatter.parseUtc(date);
    } catch (e) {
      print('Error parsing date: $e');
      return null;
    }
  }

  static String toTime(DateTime dateTime) {
    // Define the format
    final formatter = DateFormat('HH:mm');
    // Format the date
    return formatter.format(dateTime);
  }

  static String toDate(DateTime dateTime) {
    // Define the format
    final formatter = DateFormat('dd/MM/yyyy');
    // Format the date
    return formatter.format(dateTime);
  }
}
