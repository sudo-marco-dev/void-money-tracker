import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../domain/insights_engine.dart';
import '../../providers/app_providers.dart';
import '../../theme/void_theme.dart';
import '../../ui/components/void_components.dart';
import '../../ui/icons/void_icons.dart';

class InsightsTab extends ConsumerStatefulWidget {
  const InsightsTab({super.key});

  @override
  ConsumerState<InsightsTab> createState() => _InsightsTabState();
}

class _InsightsTabState extends ConsumerState<InsightsTab> {
  String _range = 'month'; // '7d' | 'month' | '3m' | 'year'

  (DateTime, DateTime) _window() {
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    switch (_range) {
      case '7d':
        return (tomorrow.subtract(const Duration(days: 7)), tomorrow);
      case '3m':
        return (DateTime(now.year, now.month - 2, 1), tomorrow);
      case 'year':
        return (DateTime(now.year, 1, 1), tomorrow);
      case 'month':
      default:
        return (DateTime(now.year, now.month, 1), tomorrow);
    }
  }

  @override
  Widget build(BuildContext context) {
    final vc = context.vc;
    final masked = ref.watch(privacyMaskedProvider);
    final txs = ref.watch(transactionsStreamProvider).valueOrNull ?? const [];
    final cats = ref.watch(categoriesStreamProvider).valueOrNull ?? const [];
    final wallets = ref.watch(walletsStreamProvider).valueOrNull ?? const [];

    final (start, end) = _window();
    final report = InsightsEngine.compute(
      start: start,
      end: end,
      allTransactions: txs,
      categories: cats,
      wallets: wallets,
    );

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          titleSpacing: 18,
          title:
              Text('Insights', style: Theme.of(context).textTheme.titleLarge),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
          sliver: SliverList.list(
            children: [
              VoidSegmentedControl<String>(
                value: _range,
                options: const [
                  (value: '7d', label: '7D'),
                  (value: 'month', label: 'Month'),
                  (value: '3m', label: '3M'),
                  (value: 'year', label: 'Year'),
                ],
                onChanged: (v) => setState(() => _range = v),
              ),
              const SizedBox(height: 16),

              // Cashflow Summary Card
              VoidCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Net cashflow',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        if (report.totalIncomeCentavos > 0)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: (report.savingsRate >= 0
                                      ? vc.income
                                      : vc.expense)
                                  .withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Text(
                              '${(report.savingsRate * 100).round()}% saved',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: report.savingsRate >= 0
                                    ? vc.income
                                    : vc.expense,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    AmountText(
                      report.netCentavos,
                      showSign: true,
                      trimZeroDecimals: true,
                      masked: masked,
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(
                            color: report.netCentavos >= 0
                                ? vc.income
                                : vc.expense,
                          ),
                    ),
                    const SizedBox(height: 14),
                    Divider(height: 1, color: vc.border),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Income',
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                              const SizedBox(height: 2),
                              AmountText(
                                report.totalIncomeCentavos,
                                trimZeroDecimals: true,
                                masked: masked,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(color: vc.income),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Expenses',
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                              const SizedBox(height: 2),
                              AmountText(
                                report.totalExpenseCentavos,
                                trimZeroDecimals: true,
                                masked: masked,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(color: vc.expense),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Category Breakdown Donut + Ranked Bars
              if (report.categoryBreakdown.isEmpty)
                const VoidEmptyState(
                  icon: LucideIcons.pieChart,
                  title: 'No spending data in this period',
                  subtitle:
                      'Log a few expenses to see your category breakdown and honest spending insights.',
                )
              else ...[
                VoidCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Spending by category',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 170,
                        child: PieChart(
                          PieChartData(
                            sectionsSpace: 2,
                            centerSpaceRadius: 48,
                            sections: report.categoryBreakdown.take(6).map((c) {
                              return PieChartSectionData(
                                value: c.totalCentavos.toDouble(),
                                color: VoidIcons.parseHex(c.colorHex),
                                radius: 24,
                                showTitle: false,
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      ...report.categoryBreakdown.map((item) {
                        final col = VoidIcons.parseHex(item.colorHex);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    VoidIcons.byKey(item.iconKey),
                                    size: 15,
                                    color: col,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      item.name,
                                      style:
                                          Theme.of(context).textTheme.bodyLarge,
                                    ),
                                  ),
                                  Text(
                                    '${(item.share * 100).round()}% · ',
                                    style:
                                        Theme.of(context).textTheme.labelMedium,
                                  ),
                                  AmountText(
                                    item.totalCentavos,
                                    trimZeroDecimals: true,
                                    masked: masked,
                                    style:
                                        Theme.of(context).textTheme.labelLarge,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              VoidProgressBar(
                                value: item.share,
                                color: col,
                                height: 5,
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),

                if (report.walletBreakdown.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  VoidCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Spending by wallet',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 12),
                        ...report.walletBreakdown.map((w) {
                          final col = VoidIcons.parseHex(w.wallet.colorHex);
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 8,
                                      height: 8,
                                      decoration: BoxDecoration(
                                        color: col,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        w.wallet.name,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge,
                                      ),
                                    ),
                                    AmountText(
                                      w.spentCentavos,
                                      trimZeroDecimals: true,
                                      masked: masked,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 5),
                                VoidProgressBar(
                                  value: w.share,
                                  color: col,
                                  height: 5,
                                ),
                              ],
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ],
              ],

              // Honest Offline Insights
              if (report.bullets.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  'Honest notes',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                VoidCard(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    children: [
                      for (var i = 0; i < report.bullets.length; i++) ...[
                        if (i > 0) Divider(height: 1, color: vc.border),
                        ListTile(
                          leading: Icon(
                            report.bullets[i].isPositive
                                ? LucideIcons.trendingUp
                                : LucideIcons.info,
                            size: 18,
                            color: report.bullets[i].isPositive
                                ? vc.income
                                : vc.accent,
                          ),
                          title: Text(
                            report.bullets[i].title,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          subtitle: Text(
                            report.bullets[i].detail,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
