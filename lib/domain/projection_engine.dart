import 'dart:math' as math;

import '../data/db/app_database.dart';
import 'recurring_processor.dart';

class BudgetCycle {
  const BudgetCycle({
    required this.start,
    required this.end,
    required this.daysTotal,
    required this.daysElapsed,
    required this.daysRemaining,
    required this.label,
  });

  final DateTime start;
  final DateTime end;
  final int daysTotal;
  final int daysElapsed;
  final int daysRemaining;
  final String label;
}

class SafeToSpendSummary {
  const SafeToSpendSummary({
    required this.dailySafeCentavos,
    required this.remainingPoolCentavos,
    required this.totalPoolCentavos,
    required this.spentInCycleCentavos,
    required this.upcomingBillsCentavos,
    required this.cycle,
    required this.usesOverallBudget,
    required this.isOverBudget,
  });

  final int dailySafeCentavos;
  final int remainingPoolCentavos;
  final int totalPoolCentavos;
  final int spentInCycleCentavos;
  final int upcomingBillsCentavos;
  final BudgetCycle cycle;
  final bool usesOverallBudget;
  final bool isOverBudget;

  double get progressRatio {
    if (totalPoolCentavos <= 0) return 0;
    return (spentInCycleCentavos / totalPoolCentavos).clamp(0.0, 1.0);
  }
}

enum BudgetPaceStatus { onTrack, caution, over }

class CategoryBudgetStatus {
  const CategoryBudgetStatus({
    required this.budget,
    required this.spentCentavos,
    required this.remainingCentavos,
    required this.projectedEndCentavos,
    required this.status,
  });

  final Budget budget;
  final int spentCentavos;
  final int remainingCentavos;
  final int projectedEndCentavos;
  final BudgetPaceStatus status;

  double get ratio =>
      budget.limitCentavos <= 0 ? 0 : (spentCentavos / budget.limitCentavos);
}

class ForecastDay {
  const ForecastDay({
    required this.date,
    required this.committedBalanceCentavos,
    required this.burnRateBalanceCentavos,
    required this.events,
  });

  final DateTime date;
  final int committedBalanceCentavos;
  final int burnRateBalanceCentavos;
  final List<ScheduledOccurrence> events;
}

class BalanceForecast {
  const BalanceForecast({
    required this.horizonDays,
    required this.days,
    required this.avgDailyBurnCentavos,
    required this.lowestCommittedDay,
    required this.lowestBurnDay,
    required this.nextIncomeOccurrence,
    required this.endCommittedCentavos,
    required this.endBurnCentavos,
  });

  final int horizonDays;
  final List<ForecastDay> days;
  final int avgDailyBurnCentavos;
  final ForecastDay lowestCommittedDay;
  final ForecastDay lowestBurnDay;
  final ScheduledOccurrence? nextIncomeOccurrence;
  final int endCommittedCentavos;
  final int endBurnCentavos;
}

enum AffordabilityVerdict { comfortable, tight, overdraft }

class AffordabilityResult {
  const AffordabilityResult({
    required this.verdict,
    required this.newDailySafeCentavos,
    required this.lowestCommitted30dCentavos,
    required this.lowestBurn30dCentavos,
    required this.atRiskBillName,
    required this.atRiskBillDate,
    required this.summary,
  });

  final AffordabilityVerdict verdict;
  final int newDailySafeCentavos;
  final int lowestCommitted30dCentavos;
  final int lowestBurn30dCentavos;
  final String? atRiskBillName;
  final DateTime? atRiskBillDate;
  final String summary;
}

class ProjectionEngine {
  ProjectionEngine._();

  /// Computes the active budget cycle for monthly or PH 15th/30th payday mode.
  static BudgetCycle currentCycle({
    required DateTime now,
    required String paydayMode,
    int resetDay = 1,
  }) {
    final today = RecurringSchedule.dateOnly(now);

    if (paydayMode == 'semi_monthly_15_30') {
      late DateTime start;
      late DateTime endExclusive;
      late String label;
      if (today.day < 15) {
        final prevMonth = today.month == 1 ? 12 : today.month - 1;
        final prevYear = today.month == 1 ? today.year - 1 : today.year;
        final prevLast = RecurringSchedule.daysInMonth(prevYear, prevMonth);
        start = DateTime(prevYear, prevMonth, prevLast >= 30 ? 30 : prevLast);
        endExclusive = DateTime(today.year, today.month, 15);
        label = 'To 15th cycle';
      } else {
        final thisLast = RecurringSchedule.daysInMonth(today.year, today.month);
        final payday30 = thisLast >= 30 ? 30 : thisLast;
        if (today.day < payday30) {
          start = DateTime(today.year, today.month, 15);
          endExclusive = DateTime(today.year, today.month, payday30);
          label = '15th–$payday30 cycle';
        } else {
          final nextMonth = today.month == 12 ? 1 : today.month + 1;
          final nextYear = today.month == 12 ? today.year + 1 : today.year;
          start = DateTime(today.year, today.month, payday30);
          endExclusive = DateTime(nextYear, nextMonth, 15);
          label = 'To 15th cycle';
        }
      }
      final total = math.max(1, endExclusive.difference(start).inDays);
      final elapsed = math.max(1, today.difference(start).inDays + 1);
      final remaining = math.max(1, endExclusive.difference(today).inDays);
      return BudgetCycle(
        start: start,
        end: endExclusive,
        daysTotal: total,
        daysElapsed: elapsed,
        daysRemaining: remaining,
        label: label,
      );
    }

    // Monthly cycle anchored on resetDay (1..28)
    final clampedReset = resetDay.clamp(1, 28);
    late DateTime start;
    late DateTime endExclusive;
    if (today.day >= clampedReset) {
      start = DateTime(today.year, today.month, clampedReset);
      final nextMonth = today.month == 12 ? 1 : today.month + 1;
      final nextYear = today.month == 12 ? today.year + 1 : today.year;
      endExclusive = DateTime(nextYear, nextMonth, clampedReset);
    } else {
      final prevMonth = today.month == 1 ? 12 : today.month - 1;
      final prevYear = today.month == 1 ? today.year - 1 : today.year;
      start = DateTime(prevYear, prevMonth, clampedReset);
      endExclusive = DateTime(today.year, today.month, clampedReset);
    }

    final total = math.max(1, endExclusive.difference(start).inDays);
    final elapsed = math.max(1, today.difference(start).inDays + 1);
    final remaining = math.max(1, endExclusive.difference(today).inDays);
    return BudgetCycle(
      start: start,
      end: endExclusive,
      daysTotal: total,
      daysElapsed: elapsed,
      daysRemaining: remaining,
      label: clampedReset == 1 ? 'This month' : 'Cycle (Day $clampedReset)',
    );
  }

  /// Calculates total expense outflows (including transfer fees) within [start, end).
  static int spentInPeriod(
    List<Transaction> transactions,
    DateTime start,
    DateTime endExclusive, {
    int? categoryId,
  }) {
    var total = 0;
    for (final tx in transactions) {
      if (tx.occurredAt.isBefore(start) || !tx.occurredAt.isBefore(endExclusive)) {
        continue;
      }
      if (categoryId != null) {
        if (tx.type == 'expense' && tx.categoryId == categoryId) {
          total += tx.amountCentavos;
        }
      } else {
        if (tx.type == 'expense') {
          total += tx.amountCentavos + tx.feeCentavos;
        } else if (tx.type == 'transfer' && tx.feeCentavos > 0) {
          total += tx.feeCentavos;
        }
      }
    }
    return total;
  }

  /// Computes Daily Safe-to-Spend for the active cycle.
  static SafeToSpendSummary computeSafeToSpend({
    required DateTime now,
    required int spendableBalanceCentavos,
    required List<Transaction> transactions,
    required List<Budget> budgets,
    required List<RecurringRule> recurringRules,
    required String paydayMode,
    int resetDay = 1,
  }) {
    final cycle = currentCycle(
      now: now,
      paydayMode: paydayMode,
      resetDay: resetDay,
    );
    final today = RecurringSchedule.dateOnly(now);

    final overallBudget = budgets
        .where((b) => b.isActive && b.categoryId == null)
        .cast<Budget?>()
        .firstWhere((b) => b != null, orElse: () => null);

    final spentCycle = spentInPeriod(transactions, cycle.start, cycle.end);

    final upcomingOccurrences = RecurringSchedule.expandOccurrences(
      rules: recurringRules,
      from: today,
      until: cycle.end.subtract(const Duration(days: 1)),
    );
    var upcomingBills = 0;
    for (final occ in upcomingOccurrences) {
      if (occ.rule.type == 'expense') {
        upcomingBills += occ.rule.amountCentavos;
      }
    }

    if (overallBudget != null && overallBudget.limitCentavos > 0) {
      final remaining =
          overallBudget.limitCentavos - spentCycle - upcomingBills;
      final daily = remaining <= 0 ? 0 : remaining ~/ cycle.daysRemaining;
      return SafeToSpendSummary(
        dailySafeCentavos: daily,
        remainingPoolCentavos: remaining,
        totalPoolCentavos: overallBudget.limitCentavos,
        spentInCycleCentavos: spentCycle,
        upcomingBillsCentavos: upcomingBills,
        cycle: cycle,
        usesOverallBudget: true,
        isOverBudget: remaining < 0,
      );
    }

    final remaining = spendableBalanceCentavos - upcomingBills;
    final daily = remaining <= 0 ? 0 : remaining ~/ cycle.daysRemaining;
    final totalPool = math.max(spendableBalanceCentavos + spentCycle, 1);
    return SafeToSpendSummary(
      dailySafeCentavos: daily,
      remainingPoolCentavos: remaining,
      totalPoolCentavos: totalPool,
      spentInCycleCentavos: spentCycle,
      upcomingBillsCentavos: upcomingBills,
      cycle: cycle,
      usesOverallBudget: false,
      isOverBudget: remaining < 0,
    );
  }

  /// Evaluates pace & projected month-end spend for each category budget.
  static List<CategoryBudgetStatus> computeCategoryBudgets({
    required DateTime now,
    required List<Budget> budgets,
    required List<Transaction> transactions,
    required String paydayMode,
    int resetDay = 1,
  }) {
    final cycle = currentCycle(
      now: now,
      paydayMode: paydayMode,
      resetDay: resetDay,
    );
    final result = <CategoryBudgetStatus>[];
    for (final b in budgets) {
      if (!b.isActive || b.categoryId == null) continue;
      final spent = spentInPeriod(
        transactions,
        cycle.start,
        cycle.end,
        categoryId: b.categoryId,
      );
      final remaining = b.limitCentavos - spent;
      final projected =
          ((spent / cycle.daysElapsed) * cycle.daysTotal).round();
      late BudgetPaceStatus status;
      if (spent > b.limitCentavos) {
        status = BudgetPaceStatus.over;
      } else if (projected > b.limitCentavos ||
          spent >= (b.limitCentavos * 0.85)) {
        status = BudgetPaceStatus.caution;
      } else {
        status = BudgetPaceStatus.onTrack;
      }
      result.add(
        CategoryBudgetStatus(
          budget: b,
          spentCentavos: spent,
          remainingCentavos: remaining,
          projectedEndCentavos: projected,
          status: status,
        ),
      );
    }
    return result;
  }

  /// Trailing 30-day average discretionary daily burn rate (excludes recurring-linked expenses).
  static int computeAverageDailyBurnCentavos({
    required DateTime now,
    required List<Transaction> transactions,
  }) {
    final today = RecurringSchedule.dateOnly(now);
    final windowStart = today.subtract(const Duration(days: 30));
    var discretionaryTotal = 0;
    DateTime? earliest;

    for (final tx in transactions) {
      if (tx.type != 'expense' || tx.recurringRuleId != null) continue;
      if (tx.occurredAt.isBefore(windowStart)) continue;
      discretionaryTotal += tx.amountCentavos + tx.feeCentavos;
      if (earliest == null || tx.occurredAt.isBefore(earliest)) {
        earliest = tx.occurredAt;
      }
    }

    if (discretionaryTotal == 0 || earliest == null) return 0;
    final observedDays = math.max(
      1,
      math.min(30, today.difference(RecurringSchedule.dateOnly(earliest)).inDays + 1),
    );
    return discretionaryTotal ~/ observedDays;
  }

  /// Projects spendable balance day-by-day over [horizonDays] (30, 60, or 90).
  static BalanceForecast computeForecast({
    required DateTime now,
    required int horizonDays,
    required int startingSpendableCentavos,
    required List<Transaction> transactions,
    required List<RecurringRule> recurringRules,
  }) {
    final today = RecurringSchedule.dateOnly(now);
    final until = today.add(Duration(days: horizonDays));
    final avgBurn = computeAverageDailyBurnCentavos(
      now: now,
      transactions: transactions,
    );

    final occurrences = RecurringSchedule.expandOccurrences(
      rules: recurringRules,
      from: today,
      until: until,
    );

    final byDay = <DateTime, List<ScheduledOccurrence>>{};
    ScheduledOccurrence? nextIncome;
    for (final occ in occurrences) {
      byDay.putIfAbsent(occ.dueDate, () => []).add(occ);
      if (nextIncome == null && occ.rule.type == 'income') {
        nextIncome = occ;
      }
    }

    var committed = startingSpendableCentavos;
    var withBurn = startingSpendableCentavos;
    final days = <ForecastDay>[];

    for (var i = 0; i <= horizonDays; i++) {
      final date = today.add(Duration(days: i));
      final dayEvents = byDay[date] ?? const <ScheduledOccurrence>[];

      var netRecurring = 0;
      for (final occ in dayEvents) {
        if (occ.rule.type == 'income') {
          netRecurring += occ.rule.amountCentavos;
        } else if (occ.rule.type == 'expense') {
          netRecurring -= occ.rule.amountCentavos;
        }
      }

      committed += netRecurring;
      withBurn += netRecurring - (i == 0 ? 0 : avgBurn);

      days.add(
        ForecastDay(
          date: date,
          committedBalanceCentavos: committed,
          burnRateBalanceCentavos: withBurn,
          events: dayEvents,
        ),
      );
    }

    var lowestCommitted = days.first;
    var lowestBurn = days.first;
    for (final d in days) {
      if (d.committedBalanceCentavos < lowestCommitted.committedBalanceCentavos) {
        lowestCommitted = d;
      }
      if (d.burnRateBalanceCentavos < lowestBurn.burnRateBalanceCentavos) {
        lowestBurn = d;
      }
    }

    return BalanceForecast(
      horizonDays: horizonDays,
      days: days,
      avgDailyBurnCentavos: avgBurn,
      lowestCommittedDay: lowestCommitted,
      lowestBurnDay: lowestBurn,
      nextIncomeOccurrence: nextIncome,
      endCommittedCentavos: days.last.committedBalanceCentavos,
      endBurnCentavos: days.last.burnRateBalanceCentavos,
    );
  }

  /// "Can I Afford This?" interactive purchase simulator.
  static AffordabilityResult simulateAffordability({
    required DateTime now,
    required int hypotheticalAmountCentavos,
    required DateTime purchaseDate,
    required int spendableBalanceCentavos,
    required List<Transaction> transactions,
    required List<Budget> budgets,
    required List<RecurringRule> recurringRules,
    required String paydayMode,
    int resetDay = 1,
    int safetyBufferCentavos = 100000, // ₱1,000 default cushion
  }) {
    final safeNow = computeSafeToSpend(
      now: now,
      spendableBalanceCentavos: spendableBalanceCentavos,
      transactions: transactions,
      budgets: budgets,
      recurringRules: recurringRules,
      paydayMode: paydayMode,
      resetDay: resetDay,
    );

    final newRemainingPool =
        safeNow.remainingPoolCentavos - hypotheticalAmountCentavos;
    final newDailySafe = newRemainingPool <= 0
        ? 0
        : newRemainingPool ~/ safeNow.cycle.daysRemaining;

    final baseForecast = computeForecast(
      now: now,
      horizonDays: 30,
      startingSpendableCentavos: spendableBalanceCentavos,
      transactions: transactions,
      recurringRules: recurringRules,
    );

    final targetDay = RecurringSchedule.dateOnly(purchaseDate);
    int lowestCommitted = 1 << 60;
    int lowestBurn = 1 << 60;
    String? atRiskBillName;
    DateTime? atRiskBillDate;

    for (final d in baseForecast.days) {
      final applied = !d.date.isBefore(targetDay) ? hypotheticalAmountCentavos : 0;
      final cBal = d.committedBalanceCentavos - applied;
      final bBal = d.burnRateBalanceCentavos - applied;
      if (cBal < lowestCommitted) lowestCommitted = cBal;
      if (bBal < lowestBurn) lowestBurn = bBal;

      if (atRiskBillName == null && cBal < 0) {
        for (final ev in d.events) {
          if (ev.rule.type == 'expense') {
            atRiskBillName = ev.rule.name;
            atRiskBillDate = d.date;
            break;
          }
        }
      }
    }

    late AffordabilityVerdict verdict;
    late String summary;
    if (lowestCommitted < 0) {
      verdict = AffordabilityVerdict.overdraft;
      summary = atRiskBillName != null
          ? 'Your spendable balance would dip below ₱0 when "$atRiskBillName" is due.'
          : 'This purchase exceeds your committed 30-day spendable cashflow.';
    } else if (lowestCommitted < safetyBufferCentavos || lowestBurn < 0) {
      verdict = AffordabilityVerdict.tight;
      summary =
          'Covered by committed bills, but tight once daily spending pace is included.';
    } else {
      verdict = AffordabilityVerdict.comfortable;
      summary =
          'Fits cleanly inside your 30-day cashflow with upcoming bills and cushion intact.';
    }

    return AffordabilityResult(
      verdict: verdict,
      newDailySafeCentavos: newDailySafe,
      lowestCommitted30dCentavos: lowestCommitted,
      lowestBurn30dCentavos: lowestBurn,
      atRiskBillName: atRiskBillName,
      atRiskBillDate: atRiskBillDate,
      summary: summary,
    );
  }
}
