import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_strings.dart';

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
}
