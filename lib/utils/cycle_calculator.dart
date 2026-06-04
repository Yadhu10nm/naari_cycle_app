import 'package:intl/intl.dart';
import '../models/cycle_data.dart';

class CycleCalculator {
  static DateTime parseDate(String dateStr) {
    if (dateStr.isEmpty) return DateTime.now();
    return DateTime.tryParse(dateStr) ?? DateTime.now();
  }

  static String formatDate(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  static DateTime getExpectedDate(String lastPeriodDate, int cycleLength) {
    if (lastPeriodDate.isEmpty) return DateTime.now();
    DateTime last = parseDate(lastPeriodDate);
    return last.add(Duration(days: cycleLength));
  }

  static int getCycleDay(String lastPeriodDate) {
    if (lastPeriodDate.isEmpty) return 1;
    DateTime last = parseDate(lastPeriodDate);
    DateTime today = DateTime.now();
    // Normalize to dates
    last = DateTime(last.year, last.month, last.day);
    today = DateTime(today.year, today.month, today.day);
    return today.difference(last).inDays + 1;
  }

  static int getDelayDays(String lastPeriodDate, int cycleLength) {
    DateTime expected = getExpectedDate(lastPeriodDate, cycleLength);
    DateTime today = DateTime.now();
    expected = DateTime(expected.year, expected.month, expected.day);
    today = DateTime(today.year, today.month, today.day);
    return today.difference(expected).inDays;
  }

  static String getCycleStatus(
    String lastPeriodDate,
    int cycleLength,
    bool isOnPeriodLog,
  ) {
    if (isOnPeriodLog) return 'on_period';
    int delay = getDelayDays(lastPeriodDate, cycleLength);
    if (delay > 5) return 'cycle_delayed';
    if (delay >= -3) return 'expected_soon';
    return 'cycle_regular';
  }

  static String getMondayOf(DateTime date) {
    int daysToSubtract = date.weekday - 1;
    DateTime monday = date.subtract(Duration(days: daysToSubtract));
    return formatDate(monday);
  }

  static List<DateTime> getPeriodStarts(List<DailyLog> logs) {
    final periodLogs = logs.where((log) => log.periodStarted).toList()
      ..sort((a, b) => a.date.compareTo(b.date));
    final starts = <DateTime>[];
    DateTime? previousStart;
    for (final log in periodLogs) {
      final date = parseDate(log.date);
      if (previousStart == null || date.difference(previousStart).inDays > 7) {
        starts.add(DateTime(date.year, date.month, date.day));
        previousStart = date;
      }
    }
    return starts;
  }

  static int getAverageCycleLengthFromLogs(List<DailyLog> logs, int fallback) {
    final starts = getPeriodStarts(logs);
    if (starts.length < 2) return fallback;
    final intervals = <int>[];
    for (var i = 1; i < starts.length; i++) {
      intervals.add(starts[i].difference(starts[i - 1]).inDays);
    }
    return (intervals.reduce((a, b) => a + b) / intervals.length).round();
  }

  static int getCycleVariability(List<DailyLog> logs) {
    final starts = getPeriodStarts(logs);
    if (starts.length < 3) return 0;
    final intervals = <int>[];
    for (var i = 1; i < starts.length; i++) {
      intervals.add(starts[i].difference(starts[i - 1]).inDays);
    }
    final min = intervals.reduce((a, b) => a < b ? a : b);
    final max = intervals.reduce((a, b) => a > b ? a : b);
    return max - min;
  }

  static int countPeriodStartsInMonth(List<DailyLog> logs, DateTime month) {
    return getPeriodStarts(logs)
        .where((date) => date.year == month.year && date.month == month.month)
        .length;
  }

  static String describeTiming(List<DailyLog> logs, int expectedCycleLength) {
    final starts = getPeriodStarts(logs);
    if (starts.length < 2) return 'Keep logging to build your cycle baseline.';
    final latestGap = starts.last.difference(starts[starts.length - 2]).inDays;
    if (latestGap < expectedCycleLength - 5) {
      return 'The latest cycle arrived earlier than your usual estimate.';
    }
    if (latestGap > expectedCycleLength + 5) {
      return 'The latest cycle was longer than your usual estimate.';
    }
    return 'The latest cycle was close to your usual estimate.';
  }
}
