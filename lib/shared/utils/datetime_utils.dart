                        import 'package:flutter/material.dart';
                        import 'package:glasses/domain/entities/cart_entity.dart';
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

                          static String toFullDate(BuildContext context, DateTime? datetime) {
                            if (datetime == null) {
                              return '--:--';
                            }
                            String formattedDate = DateFormat("dd/MM/yyyy", "vi").format(datetime);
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

                          static int getSurchargeTimeInRange({
                            required String time,
                            required List<SurchargeEntity> listSurcharge,
                          }) {
                            // Parse the given time into a DateTime object
                            final parsedTime = _mockTime(time);

                            // Check if the time falls within any range
                            for (final surcharge in listSurcharge) {
                              final from = _mockTime(surcharge.from);
                              final to = _mockTime(surcharge.to);

                              // Handle ranges that span across midnight
                              if (from.isBefore(to)) {
                                if (parsedTime.isAfter(from) && parsedTime.isBefore(to)) {
                                  return surcharge.price;
                                }
                              } else {
                                if (parsedTime.isAfter(from) || parsedTime.isBefore(to)) {
                                  return surcharge.price;
                                }
                              }
                            }

                            return -1;
                          }

                          // Helper function to parse hh:mm into DateTime (same day for simplicity)
                          static DateTime _mockTime(String time) {
                            final parts = time.split(':');
                            final now = DateTime.now();
                            return DateTime(
                              now.year,
                              now.month,
                              now.day,
                              int.parse(parts[0]),
                              int.parse(parts[1]),
                            );
                          }

                          static String serveTime({
                            required DateTime schedule,
                            required String serveTime,
                            required int durationMinutes,
                          }) {
                            // Parse the serveTime (e.g., "14:30")
                            final timeParts = serveTime.split(':');
                            final hours = int.parse(timeParts[0]);
                            final minutes = int.parse(timeParts[1]);

                            // Combine schedule and serveTime
                            final combinedDateTime = DateTime(
                              schedule.year,
                              schedule.month,
                              schedule.day,
                              hours,
                              minutes,
                            );

                            // Add the duration
                            final updatedDateTime =
                                combinedDateTime.add(Duration(minutes: durationMinutes));

                            return '${combinedDateTime.hour.toString().padLeft(2, '0')}h${combinedDateTime.minute.toString().padLeft(2, '0')} - ${updatedDateTime.hour.toString().padLeft(2, '0')}h${updatedDateTime.minute.toString().padLeft(2, '0')}';
                          }

                          static DateTime? parseDDMMYYYY(String date) {
                            try {
                              final formatter = DateFormat('dd/MM/yyyy');
                              return formatter.parseStrict(date);
                            } catch (e) {
                              print('Error parsing dd/MM/yyyy: $e');
                              return null;
                            }
                          }
                        }
