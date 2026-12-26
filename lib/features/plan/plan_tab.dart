import 'dart:math' as math;

import 'package:drift/drift.dart' show Value;
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../data/db/app_database.dart';
import '../../domain/money_formatter.dart';
import '../../domain/projection_engine.dart';
import '../../domain/recurring_processor.dart';
import '../../providers/app_providers.dart';
import '../../theme/void_theme.dart';
import '../../ui/components/void_components.dart';
import '../../ui/icons/void_icons.dart';

class PlanTab extends ConsumerStatefulWidget {
  const PlanTab({super.key});

  @override
  ConsumerState<PlanTab> createState() => _PlanTabState();
}

class _PlanTabState extends ConsumerState<PlanTab> {
  int _section = 0; // 0 = Forecast, 1 = Budgets, 2 = Recurring
  final TextEditingController _affordCtrl = TextEditingController();
  int _affordOffsetDays = 0;

  @override
  void dispose() {
    _affordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vc = context.vc;
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          titleSpacing: 18,
          title: Text('Plan', style: Theme.of(context).textTheme.titleLarge),
          actions: [
            if (_section == 1)
              TextButton.icon(
                onPressed: () => _showAddBudgetSheet(context),
                icon: const Icon(LucideIcons.plus, size: 15),
                label: const Text('Budget'),
                style: TextButton.styleFrom(foregroundColor: vc.accent),
              ),
            if (_section == 2)
              TextButton.icon(
                onPressed: () => _showAddRecurringSheet(context),
                icon: const Icon(LucideIcons.plus, size: 15),
                label: const Text('Recurring'),
                style: TextButton.styleFrom(foregroundColor: vc.accent),
              ),
            const SizedBox(width: 8),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
          sliver: SliverList.list(
            children: [
              VoidSegmentedControl<int>(
                value: _section,
                options: const [
                  (value: 0, label: 'Forecast'),
                  (value: 1, label: 'Budgets'),
                  (value: 2, label: 'Recurring'),
                ],
                onChanged: (v) => setState(() => _section = v),
              ),
              const SizedBox(height: 16),
              if (_section == 0) _buildForecastView(context),
              if (_section == 1) _buildBudgetsView(context),
              if (_section == 2) _buildRecurringView(context),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildForecastView(BuildContext context) {
    final vc = context.vc;
    final masked = ref.watch(privacyMaskedProvider);
    final horizon = ref.watch(forecastHorizonProvider);
    final includeBurn = ref.watch(forecastIncludeBurnProvider);
    final forecast = ref.watch(balanceForecastProvider);
    final metrics = ref.watch(portfolioMetricsProvider);
    final txs = ref.watch(transactionsStreamProvider).valueOrNull ?? const [];
    final budgets = ref.watch(budgetsStreamProvider).valueOrNull ?? const [];
    final rules =
        ref.watch(recurringRulesStreamProvider).valueOrNull ?? const [];
    final settings = ref.watch(settingsStreamProvider).valueOrNull;

    final spots = <FlSpot>[];
    var minY = 0.0;
    var maxY = 1000.0;
    for (var i = 0; i < forecast.days.length; i++) {
      final d = forecast.days[i];
      final valPesos = (includeBurn
              ? d.burnRateBalanceCentavos
              : d.committedBalanceCentavos) /
          100.0;
      spots.add(FlSpot(i.toDouble(), valPesos));
      minY = math.min(minY, valPesos);
      maxY = math.max(maxY, valPesos);
    }
    final pad = math.max(500.0, (maxY - minY) * 0.15);

    final lowestDay =
        includeBurn ? forecast.lowestBurnDay : forecast.lowestCommittedDay;
    final endCentavos =
        includeBurn ? forecast.endBurnCentavos : forecast.endCommittedCentavos;
    final lowestCentavos = includeBurn
        ? lowestDay.burnRateBalanceCentavos
        : lowestDay.committedBalanceCentavos;

    final affordCentavos =
        MoneyFormatter.parsePesosToCentavos(_affordCtrl.text) ?? 0;
    final AffordabilityResult? affordResult = affordCentavos > 0
        ? ProjectionEngine.simulateAffordability(
            now: DateTime.now(),
            hypotheticalAmountCentavos: affordCentavos,
            purchaseDate:
                DateTime.now().add(Duration(days: _affordOffsetDays)),
            spendableBalanceCentavos: metrics.spendableBalanceCentavos,
            transactions: txs,
            budgets: budgets,
            recurringRules: rules,
            paydayMode: settings?.paydayMode ?? 'monthly',
            resetDay: settings?.paydayResetDay ?? 1,
          )
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Horizon & Mode Controls
        Row(
          children: [
            for (final days in [30, 60, 90]) ...[
              InkWell(
                onTap: () =>
                    ref.read(forecastHorizonProvider.notifier).state = days,
                borderRadius: BorderRadius.circular(99),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                  decoration: BoxDecoration(
                    color: horizon == days
                        ? vc.accent.withValues(alpha: 0.16)
                        : vc.surface,
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(
                      color: horizon == days ? vc.accent : vc.border,
                    ),
                  ),
                  child: Text(
                    '${days}d',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: horizon == days ? vc.accent : vc.textSecondary,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 6),
            ],
            const Spacer(),
            Flexible(
              child: InkWell(
                onTap: () => ref
                    .read(forecastIncludeBurnProvider.notifier)
                    .state = !includeBurn,
                borderRadius: BorderRadius.circular(99),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                  decoration: BoxDecoration(
                    color: vc.surface,
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(
                      color: includeBurn ? vc.accent : vc.border,
                    ),
                  ),
                  child: Text(
                    includeBurn ? 'With burn rate' : 'Committed only',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: includeBurn ? vc.accent : vc.textSecondary,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Forecast Chart Card
        VoidCard(
          padding: const EdgeInsets.fromLTRB(14, 16, 16, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Projected in $horizon days',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                        const SizedBox(height: 2),
                        AmountText(
                          endCentavos,
                          trimZeroDecimals: true,
                          masked: masked,
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                color: endCentavos < 0
                                    ? vc.expense
                                    : vc.textPrimary,
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Avg daily burn',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                        const SizedBox(height: 2),
                        AmountText(
                          forecast.avgDailyBurnCentavos,
                          trimZeroDecimals: true,
                          masked: masked,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              SizedBox(
                height: 185,
                child: LineChart(
                  LineChartData(
                    minY: minY - pad,
                    maxY: maxY + pad,
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      getDrawingHorizontalLine: (v) => FlLine(
                        color: v == 0
                            ? vc.expense.withValues(alpha: 0.45)
                            : vc.border,
                        strokeWidth: v == 0 ? 1.2 : 0.7,
                        dashArray: v == 0 ? [4, 4] : null,
                      ),
                    ),
                    titlesData: FlTitlesData(
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 52,
                          minIncluded: false,
                          maxIncluded: false,
                          getTitlesWidget: (v, _) => Text(
                            masked
                                ? '₱••'
                                : MoneyFormatter.format(
                                    (v * 100).round(),
                                    compact: true,
                                    trimZeroDecimals: true,
                                  ),
                            style: TextStyle(
                              fontSize: 10.5,
                              color: vc.textMuted,
                            ),
                          ),
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          minIncluded: false,
                          maxIncluded: false,
                          interval: (horizon / 3).roundToDouble(),
                          getTitlesWidget: (v, _) {
                            final idx = v.round();
                            if (idx < 0 || idx >= forecast.days.length) {
                              return const SizedBox.shrink();
                            }
                            return Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(
                                DateFormat('MMM d')
                                    .format(forecast.days[idx].date),
                                style: TextStyle(
                                  fontSize: 10.5,
                                  color: vc.textMuted,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    lineTouchData: LineTouchData(
                      touchTooltipData: LineTouchTooltipData(
                        getTooltipColor: (_) => vc.surfaceElevated,
                        getTooltipItems: (items) => items.map((spot) {
                          final day = forecast.days[spot.x.round()];
                          final bal = includeBurn
                              ? day.burnRateBalanceCentavos
                              : day.committedBalanceCentavos;
                          return LineTooltipItem(
                            '${DateFormat('MMM d').format(day.date)}\n${MoneyFormatter.format(bal, trimZeroDecimals: true, masked: masked)}',
                            TextStyle(
                              color: vc.textPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    lineBarsData: [
                      LineChartBarData(
                        spots: spots,
                        isCurved: true,
                        preventCurveOverShooting: true,
                        color: lowestCentavos < 0 ? vc.expense : vc.accent,
                        barWidth: 2.2,
                        dotData: const FlDotData(show: false),
                        belowBarData: BarAreaData(
                          show: true,
                          color: (lowestCentavos < 0 ? vc.expense : vc.accent)
                              .withValues(alpha: 0.1),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Divider(height: 1, color: vc.border),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Lowest point (${DateFormat('MMM d').format(lowestDay.date)})',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ),
                  const SizedBox(width: 8),
                  AmountText(
                    lowestCentavos,
                    trimZeroDecimals: true,
                    masked: masked,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: lowestCentavos < 0 ? vc.expense : vc.textPrimary,
                        ),
                  ),
                ],
              ),
              if (forecast.nextIncomeOccurrence != null) ...[
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Next income (${forecast.nextIncomeOccurrence!.rule.name})',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      DateFormat('MMM d')
                          .format(forecast.nextIncomeOccurrence!.dueDate),
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: vc.income),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),

        const SizedBox(height: 16),

        // "Can I Afford This?" Interactive Simulator
        VoidCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(LucideIcons.calculator, size: 18, color: vc.accent),
                  const SizedBox(width: 8),
                  Text(
                    'Can I afford this?',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'Test a purchase against your upcoming bills and 30-day cashflow.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _affordCtrl,
                onChanged: (_) => setState(() {}),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  prefixText: '₱ ',
                  hintText: 'Enter amount (e.g. 2,500)',
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                children: [
                  (0, 'Today'),
                  (3, 'In 3 days'),
                  (7, 'Next week'),
                  (14, 'In 2 weeks'),
                ].map((opt) {
                  final active = _affordOffsetDays == opt.$1;
                  return ChoiceChip(
                    selected: active,
                    label: Text(opt.$2),
                    onSelected: (_) =>
                        setState(() => _affordOffsetDays = opt.$1),
                  );
                }).toList(),
              ),
              if (affordResult != null) ...[
                const SizedBox(height: 14),
                Divider(height: 1, color: vc.border),
                const SizedBox(height: 12),
                _AffordabilityVerdictView(
                  result: affordResult,
                  masked: masked,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBudgetsView(BuildContext context) {
    final vc = context.vc;
    final masked = ref.watch(privacyMaskedProvider);
    final safe = ref.watch(safeToSpendProvider);
    final catBudgets = ref.watch(categoryBudgetStatusesProvider);
    final cats = ref.watch(categoriesStreamProvider).valueOrNull ?? const [];
    final catMap = {for (final c in cats) c.id: c};

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Overall Budget Card
        VoidCard(
          onTap: () => _showAddBudgetSheet(context, overallOnly: true),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    safe.usesOverallBudget
                        ? 'Overall cycle budget'
                        : 'Set an overall budget',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Icon(LucideIcons.pencil, size: 15, color: vc.textSecondary),
                ],
              ),
              const SizedBox(height: 8),
              if (safe.usesOverallBudget) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AmountText(
                      safe.spentInCycleCentavos,
                      trimZeroDecimals: true,
                      masked: masked,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(
                      'of ${MoneyFormatter.format(safe.totalPoolCentavos, trimZeroDecimals: true, masked: masked)}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                VoidProgressBar(
                  value: safe.progressRatio,
                  color: safe.isOverBudget ? vc.expense : vc.accent,
                ),
              ] else
                Text(
                  'Tap here to set a monthly or 15th/30th spending limit for your Safe-to-Spend meter.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Category budgets',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        if (catBudgets.isEmpty)
          VoidEmptyState(
            icon: LucideIcons.target,
            title: 'No category budgets yet',
            subtitle:
                'Track monthly limits for Food, Commute, or Shopping with live pace warnings.',
            actionLabel: 'Add category budget',
            onAction: () => _showAddBudgetSheet(context),
          )
        else
          ...catBudgets.map((status) {
            final cat = catMap[status.budget.categoryId];
            final barColor = status.status == BudgetPaceStatus.over
                ? vc.expense
                : status.status == BudgetPaceStatus.caution
                    ? vc.warning
                    : vc.accent;
            final statusText = status.status == BudgetPaceStatus.over
                ? 'Over budget'
                : status.status == BudgetPaceStatus.caution
                    ? 'Pace: ${MoneyFormatter.format(status.projectedEndCentavos, trimZeroDecimals: true, masked: masked)}'
                    : 'On track';

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: VoidCard(
                onTap: () => _confirmDeleteBudget(context, status.budget),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          VoidIcons.byKey(cat?.iconKey ?? 'tag'),
                          size: 16,
                          color: cat != null
                              ? VoidIcons.parseHex(cat.colorHex)
                              : vc.accent,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            cat?.name ?? status.budget.name,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: barColor.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Text(
                            statusText,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: barColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    VoidProgressBar(value: status.ratio, color: barColor),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${MoneyFormatter.format(status.spentCentavos, trimZeroDecimals: true, masked: masked)} spent',
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                        Text(
                          'Limit ${MoneyFormatter.format(status.budget.limitCentavos, trimZeroDecimals: true, masked: masked)}',
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }

  Widget _buildRecurringView(BuildContext context) {
    final vc = context.vc;
    final masked = ref.watch(privacyMaskedProvider);
    final rules =
        ref.watch(recurringRulesStreamProvider).valueOrNull ?? const [];
    final wallets = ref.watch(walletsStreamProvider).valueOrNull ?? const [];
    final walletMap = {for (final w in wallets) w.id: w};

    if (rules.isEmpty) {
      return VoidEmptyState(
        icon: LucideIcons.repeat,
        title: 'No recurring bills or income',
        subtitle:
            'Add rent, Wi-Fi, subscriptions, or your 15th & 30th sweldo to power accurate 30/60/90-day forecasts.',
        actionLabel: 'Add recurring rule',
        onAction: () => _showAddRecurringSheet(context),
      );
    }

    return Column(
      children: rules.map((r) {
        final isIncome = r.type == 'income';
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: VoidCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: (isIncome ? vc.income : vc.warning)
                            .withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        isIncome
                            ? LucideIcons.arrowDownLeft
                            : LucideIcons.calendarClock,
                        size: 17,
                        color: isIncome ? vc.income : vc.warning,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            r.name,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text(
                            '${RecurringSchedule.cadenceLabel(r.cadence)} · ${walletMap[r.walletId]?.name ?? 'Wallet'}',
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                        ],
                      ),
                    ),
                    AmountText(
                      isIncome ? r.amountCentavos : -r.amountCentavos,
                      showSign: true,
                      trimZeroDecimals: true,
                      masked: masked,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: isIncome ? vc.income : vc.textPrimary,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Divider(height: 1, color: vc.border),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      'Next: ${DateFormat('MMM d, yyyy').format(r.nextDueAt)}${r.autoPost ? ' · Auto' : ''}',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () async {
                        await ref
                            .read(databaseProvider)
                            .deleteRecurringRule(r.id);
                        await ref.read(widgetSyncProvider).syncAll();
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: vc.textMuted,
                        visualDensity: VisualDensity.compact,
                      ),
                      child: const Text('Remove'),
                    ),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(64, 34),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                      ),
                      onPressed: () async {
                        await ref
                            .read(ledgerServiceProvider)
                            .postRecurringOccurrence(r);
                        await ref.read(widgetSyncProvider).syncAll();
                        if (context.mounted) {
                          showVoidToast(context, 'Logged ${r.name}.');
                        }
                      },
                      child: const Text('Log now'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Future<void> _confirmDeleteBudget(BuildContext context, Budget b) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Remove "${b.name}" budget?'),
        content: const Text(
          'Your past transactions remain untouched.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(databaseProvider).deleteBudget(b.id);
      await ref.read(widgetSyncProvider).syncAll();
    }
  }

  Future<void> _showAddBudgetSheet(
    BuildContext context, {
    bool overallOnly = false,
  }) async {
    final cats = (ref.read(categoriesStreamProvider).valueOrNull ?? const [])
        .where((c) => c.type == 'expense')
        .toList();
    int? selectedCatId = overallOnly ? null : (cats.isNotEmpty ? cats.first.id : null);
    final limitCtrl = TextEditingController();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => Padding(
          padding: EdgeInsets.fromLTRB(
            18,
            16,
            18,
            MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                overallOnly ? 'Overall cycle budget' : 'New budget limit',
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              if (!overallOnly) ...[
                DropdownButtonFormField<int?>(
                  value: selectedCatId,
                  decoration: const InputDecoration(labelText: 'Scope'),
                  items: [
                    const DropdownMenuItem<int?>(
                      value: null,
                      child: Text('Overall cycle budget'),
                    ),
                    ...cats.map((c) => DropdownMenuItem<int?>(
                          value: c.id,
                          child: Text(c.name),
                        )),
                  ],
                  onChanged: (v) => setS(() => selectedCatId = v),
                ),
                const SizedBox(height: 12),
              ],
              TextField(
                controller: limitCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                autofocus: true,
                decoration: const InputDecoration(
                  prefixText: '₱ ',
                  labelText: 'Limit amount',
                  hintText: 'e.g. 5,000',
                ),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () async {
                  final limit =
                      MoneyFormatter.parsePesosToCentavos(limitCtrl.text) ?? 0;
                  if (limit <= 0) return;
                  final db = ref.read(databaseProvider);
                  final existing = await db.getAllBudgets();
                  final match = existing
                      .where((b) => b.categoryId == selectedCatId)
                      .cast<Budget?>()
                      .firstWhere((b) => b != null, orElse: () => null);
                  final name = selectedCatId == null
                      ? 'Overall Budget'
                      : cats.firstWhere((c) => c.id == selectedCatId).name;

                  if (match != null) {
                    await db.updateBudget(
                      match.copyWith(limitCentavos: limit, isActive: true),
                    );
                  } else {
                    await db.insertBudget(
                      BudgetsCompanion.insert(
                        name: name,
                        categoryId: Value(selectedCatId),
                        limitCentavos: limit,
                      ),
                    );
                  }
                  await ref.read(widgetSyncProvider).syncAll();
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: const Text('Save budget'),
              ),
            ],
          ),
        ),
      ),
    );
    limitCtrl.dispose();
  }

  Future<void> _showAddRecurringSheet(BuildContext context) async {
    final wallets = ref.read(walletsStreamProvider).valueOrNull ?? const [];
    final cats = ref.read(categoriesStreamProvider).valueOrNull ?? const [];
    if (wallets.isEmpty) return;

    final nameCtrl = TextEditingController();
    final amtCtrl = TextEditingController();
    var type = 'expense';
    var cadence = 'monthly';
    var walletId = wallets.first.id;
    var nextDue = DateTime.now().add(const Duration(days: 3));
    var autoPost = false;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => Padding(
          padding: EdgeInsets.fromLTRB(
            18,
            16,
            18,
            MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Add recurring rule',
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                VoidSegmentedControl<String>(
                  value: type,
                  options: const [
                    (value: 'expense', label: 'Bill / Expense'),
                    (value: 'income', label: 'Expected Income'),
                  ],
                  onChanged: (v) => setS(() => type = v),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameCtrl,
                  decoration: InputDecoration(
                    labelText: 'Title',
                    hintText: type == 'income'
                        ? 'e.g. Sweldo / Freelance Retainer'
                        : 'e.g. Meralco, PLDT Fiber, Rent',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: amtCtrl,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    prefixText: '₱ ',
                    labelText: 'Amount',
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: cadence,
                  decoration: const InputDecoration(labelText: 'Schedule'),
                  items: const [
                    DropdownMenuItem(value: 'monthly', child: Text('Monthly')),
                    DropdownMenuItem(
                      value: 'semi_monthly_15_30',
                      child: Text('15th & 30th (Sweldo)'),
                    ),
                    DropdownMenuItem(value: 'weekly', child: Text('Weekly')),
                    DropdownMenuItem(
                      value: 'biweekly',
                      child: Text('Every 2 weeks'),
                    ),
                    DropdownMenuItem(value: 'yearly', child: Text('Yearly')),
                  ],
                  onChanged: (v) {
                    if (v != null) setS(() => cadence = v);
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<int>(
                  value: walletId,
                  decoration: const InputDecoration(labelText: 'Wallet'),
                  items: wallets
                      .map((w) => DropdownMenuItem(
                            value: w.id,
                            child: Text(w.name),
                          ))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setS(() => walletId = v);
                  },
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: ctx,
                          initialDate: nextDue,
                          firstDate:
                              DateTime.now().subtract(const Duration(days: 30)),
                          lastDate:
                              DateTime.now().add(const Duration(days: 365)),
                        );
                        if (picked != null) setS(() => nextDue = picked);
                      },
                      icon: const Icon(LucideIcons.calendar, size: 16),
                      label: Text(
                        'Next due: ${DateFormat('MMM d, yyyy').format(nextDue)}',
                      ),
                    ),
                    Row(
                      children: [
                        const Text('Auto-post'),
                        Switch(
                          value: autoPost,
                          onChanged: (v) => setS(() => autoPost = v),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () async {
                    final amt =
                        MoneyFormatter.parsePesosToCentavos(amtCtrl.text) ?? 0;
                    if (nameCtrl.text.trim().isEmpty || amt <= 0) return;
                    final cat = cats
                        .where((c) => c.type == type)
                        .cast<Category?>()
                        .firstWhere((c) => c != null, orElse: () => null);
                    await ref.read(databaseProvider).insertRecurringRule(
                          RecurringRulesCompanion.insert(
                            name: nameCtrl.text.trim(),
                            type: type,
                            amountCentavos: amt,
                            walletId: walletId,
                            categoryId: Value(cat?.id),
                            cadence: Value(cadence),
                            nextDueAt: nextDue,
                            autoPost: Value(autoPost),
                          ),
                        );
                    await ref.read(widgetSyncProvider).syncAll();
                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                  child: const Text('Save recurring rule'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    nameCtrl.dispose();
    amtCtrl.dispose();
  }
}

class _AffordabilityVerdictView extends StatelessWidget {
  const _AffordabilityVerdictView({
    required this.result,
    required this.masked,
  });

  final AffordabilityResult result;
  final bool masked;

  @override
  Widget build(BuildContext context) {
    final vc = context.vc;
    final (label, color, icon) = switch (result.verdict) {
      AffordabilityVerdict.comfortable => (
          'Comfortable',
          vc.income,
          LucideIcons.circleCheck,
        ),
      AffordabilityVerdict.tight => (
          'Tight fit',
          vc.warning,
          LucideIcons.triangleAlert,
        ),
      AffordabilityVerdict.overdraft => (
          'Will overdraft',
          vc.expense,
          LucideIcons.circleAlert,
        ),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 17, color: color),
            const SizedBox(width: 7),
            Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(result.summary, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'New safe / day',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  AmountText(
                    result.newDailySafeCentavos,
                    trimZeroDecimals: true,
                    masked: masked,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '30d lowest (committed)',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  AmountText(
                    result.lowestCommitted30dCentavos,
                    trimZeroDecimals: true,
                    masked: masked,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: result.lowestCommitted30dCentavos < 0
                              ? vc.expense
                              : vc.textPrimary,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
