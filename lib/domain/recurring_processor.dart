import '../data/db/app_database.dart';

class ScheduledOccurrence {
  const ScheduledOccurrence({
    required this.rule,
    required this.dueDate,
  });

  final RecurringRule rule;
  final DateTime dueDate;
}

class RecurringSchedule {
  RecurringSchedule._();

  static DateTime dateOnly(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

  static int daysInMonth(int year, int month) {
    final firstNext =
        month == 12 ? DateTime(year + 1, 1, 1) : DateTime(year, month + 1, 1);
    return firstNext.subtract(const Duration(days: 1)).day;
  }

  /// Advances a due date cleanly according to its cadence, clamping month-end days.
  static DateTime advanceDueDate(DateTime current, String cadence) {
    final d = dateOnly(current);
    switch (cadence) {
      case 'daily':
        return d.add(const Duration(days: 1));
      case 'weekly':
        return d.add(const Duration(days: 7));
      case 'biweekly':
        return d.add(const Duration(days: 14));
      case 'semi_monthly_15_30':
        if (d.day < 15) {
          return DateTime(d.year, d.month, 15);
        } else if (d.day < 28) {
          final lastDay = daysInMonth(d.year, d.month);
          return DateTime(d.year, d.month, lastDay >= 30 ? 30 : lastDay);
        } else {
          final nextMonth = d.month == 12 ? 1 : d.month + 1;
          final nextYear = d.month == 12 ? d.year + 1 : d.year;
          return DateTime(nextYear, nextMonth, 15);
        }
      case 'yearly':
        final targetYear = d.year + 1;
        final maxDay = daysInMonth(targetYear, d.month);
        return DateTime(targetYear, d.month, d.day > maxDay ? maxDay : d.day);
      case 'monthly':
      default:
        final nextMonth = d.month == 12 ? 1 : d.month + 1;
        final nextYear = d.month == 12 ? d.year + 1 : d.year;
        final maxDay = daysInMonth(nextYear, nextMonth);
        return DateTime(nextYear, nextMonth, d.day > maxDay ? maxDay : d.day);
    }
  }

  /// Expands all active recurring rules into concrete occurrences within [from, until].
  static List<ScheduledOccurrence> expandOccurrences({
    required List<RecurringRule> rules,
    required DateTime from,
    required DateTime until,
  }) {
    final startDay = dateOnly(from);
    final endDay = dateOnly(until);
    final results = <ScheduledOccurrence>[];

    for (final rule in rules) {
      if (!rule.isActive) continue;
      var cursor = dateOnly(rule.nextDueAt);
      var guard = 0;
      while (cursor.isBefore(startDay) && guard < 400) {
        cursor = advanceDueDate(cursor, rule.cadence);
        guard++;
      }
      while (!cursor.isAfter(endDay) && guard < 800) {
        results.add(ScheduledOccurrence(rule: rule, dueDate: cursor));
        cursor = advanceDueDate(cursor, rule.cadence);
        guard++;
      }
    }

    results.sort((a, b) => a.dueDate.compareTo(b.dueDate));
    return results;
  }

  static String cadenceLabel(String cadence) {
    switch (cadence) {
      case 'daily':
        return 'Daily';
      case 'weekly':
        return 'Weekly';
      case 'biweekly':
        return 'Every 2 weeks';
      case 'semi_monthly_15_30':
        return '15th & 30th (Sweldo)';
      case 'yearly':
        return 'Yearly';
      case 'monthly':
      default:
        return 'Monthly';
    }
  }
}
