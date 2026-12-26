import '../data/db/app_database.dart';
import 'money_formatter.dart';
import 'projection_engine.dart';

class CategoryBreakdownItem {
  const CategoryBreakdownItem({
    required this.categoryId,
    required this.name,
    required this.iconKey,
    required this.colorHex,
    required this.totalCentavos,
    required this.share,
    required this.count,
  });

  final int? categoryId;
  final String name;
  final String iconKey;
  final String colorHex;
  final int totalCentavos;
  final double share;
  final int count;
}

class WalletShareItem {
  const WalletShareItem({
    required this.wallet,
    required this.spentCentavos,
    required this.share,
  });

  final Wallet wallet;
  final int spentCentavos;
  final double share;
}

class InsightBullet {
  const InsightBullet({
    required this.title,
    required this.detail,
    required this.isPositive,
  });

  final String title;
  final String detail;
  final bool isPositive;
}

class InsightsReport {
  const InsightsReport({
    required this.totalIncomeCentavos,
    required this.totalExpenseCentavos,
    required this.totalFeesCentavos,
    required this.netCentavos,
    required this.savingsRate,
    required this.categoryBreakdown,
    required this.walletBreakdown,
    required this.bullets,
  });

  final int totalIncomeCentavos;
  final int totalExpenseCentavos;
  final int totalFeesCentavos;
  final int netCentavos;
  final double savingsRate;
  final List<CategoryBreakdownItem> categoryBreakdown;
  final List<WalletShareItem> walletBreakdown;
  final List<InsightBullet> bullets;
}

class InsightsEngine {
  InsightsEngine._();

  /// Generates Tarsi-style concise post-save micro-feedback using concrete numbers.
  static String buildPostSaveFeedback({
    required String type,
    required int amountCentavos,
    required int feeCentavos,
    required String walletName,
    String? toWalletName,
    required SafeToSpendSummary safeSummary,
  }) {
    final amt = MoneyFormatter.format(amountCentavos, trimZeroDecimals: true);
    final safe = MoneyFormatter.format(
      safeSummary.dailySafeCentavos,
      trimZeroDecimals: true,
    );

    if (type == 'transfer') {
      final feeNote = feeCentavos > 0
          ? ' (${MoneyFormatter.format(feeCentavos, trimZeroDecimals: true)} fee)'
          : '';
      return 'Moved $amt from $walletName to ${toWalletName ?? 'wallet'}$feeNote.';
    }
    if (type == 'income') {
      return 'Added $amt to $walletName. Safe to spend today: $safe.';
    }
    if (safeSummary.isOverBudget) {
      return 'Logged $amt via $walletName. Over cycle budget by ${MoneyFormatter.format(safeSummary.remainingPoolCentavos.abs(), trimZeroDecimals: true)}.';
    }
    return 'Logged $amt via $walletName. Safe to spend today: $safe.';
  }

  /// Computes offline analytics and rule-based honest insights for [start, end).
  static InsightsReport compute({
    required DateTime start,
    required DateTime end,
    required List<Transaction> allTransactions,
    required List<Category> categories,
    required List<Wallet> wallets,
  }) {
    final catMap = {for (final c in categories) c.id: c};
    final walletMap = {for (final w in wallets) w.id: w};

    final periodDuration = end.difference(start);
    final prevStart = start.subtract(periodDuration);

    var income = 0;
    var expense = 0;
    var fees = 0;
    var prevExpense = 0;

    final catTotals = <int?, int>{};
    final catCounts = <int?, int>{};
    final walletTotals = <int, int>{};

    for (final tx in allTransactions) {
      final inCurrent =
          !tx.occurredAt.isBefore(start) && tx.occurredAt.isBefore(end);
      final inPrev =
          !tx.occurredAt.isBefore(prevStart) && tx.occurredAt.isBefore(start);

      if (inPrev) {
        if (tx.type == 'expense') {
          prevExpense += tx.amountCentavos + tx.feeCentavos;
        } else if (tx.type == 'transfer') {
          prevExpense += tx.feeCentavos;
        }
      }

      if (!inCurrent) continue;

      if (tx.type == 'income') {
        income += tx.amountCentavos;
        fees += tx.feeCentavos;
      } else if (tx.type == 'expense') {
        final totalOut = tx.amountCentavos + tx.feeCentavos;
        expense += totalOut;
        fees += tx.feeCentavos;
        catTotals[tx.categoryId] = (catTotals[tx.categoryId] ?? 0) + totalOut;
        catCounts[tx.categoryId] = (catCounts[tx.categoryId] ?? 0) + 1;
        walletTotals[tx.walletId] = (walletTotals[tx.walletId] ?? 0) + totalOut;
      } else if (tx.type == 'transfer' && tx.feeCentavos > 0) {
        expense += tx.feeCentavos;
        fees += tx.feeCentavos;
        walletTotals[tx.walletId] =
            (walletTotals[tx.walletId] ?? 0) + tx.feeCentavos;
      }
    }

    final net = income - expense;
    final savingsRate = income <= 0 ? 0.0 : (net / income).clamp(-1.0, 1.0);

    final catItems = catTotals.entries.map((e) {
      final cat = e.key != null ? catMap[e.key!] : null;
      return CategoryBreakdownItem(
        categoryId: e.key,
        name: cat?.name ?? 'Uncategorized',
        iconKey: cat?.iconKey ?? 'circle_ellipsis',
        colorHex: cat?.colorHex ?? '#94A3B8',
        totalCentavos: e.value,
        share: expense <= 0 ? 0 : e.value / expense,
        count: catCounts[e.key] ?? 0,
      );
    }).toList()
      ..sort((a, b) => b.totalCentavos.compareTo(a.totalCentavos));

    final walletItems = walletTotals.entries
        .where((e) => walletMap.containsKey(e.key))
        .map((e) => WalletShareItem(
              wallet: walletMap[e.key]!,
              spentCentavos: e.value,
              share: expense <= 0 ? 0 : e.value / expense,
            ))
        .toList()
      ..sort((a, b) => b.spentCentavos.compareTo(a.spentCentavos));

    final bullets = <InsightBullet>[];
    if (catItems.isNotEmpty) {
      final top = catItems.first;
      bullets.add(
        InsightBullet(
          title: 'Top category: ${top.name}',
          detail:
              '${MoneyFormatter.format(top.totalCentavos, trimZeroDecimals: true)} across ${top.count} entries (${(top.share * 100).round()}% of spending).',
          isPositive: false,
        ),
      );
    }
    if (prevExpense > 0 && expense > 0) {
      final pct = (((expense - prevExpense) / prevExpense) * 100).round();
      if (pct < 0) {
        bullets.add(
          InsightBullet(
            title: 'Spending down ${pct.abs()}%',
            detail:
                'You spent ${MoneyFormatter.format(prevExpense - expense, trimZeroDecimals: true)} less than the previous period.',
            isPositive: true,
          ),
        );
      } else if (pct > 0) {
        bullets.add(
          InsightBullet(
            title: 'Spending up $pct%',
            detail:
                'You spent ${MoneyFormatter.format(expense - prevExpense, trimZeroDecimals: true)} more than the previous period.',
            isPositive: false,
          ),
        );
      }
    }
    if (fees > 0) {
      bullets.add(
        InsightBullet(
          title: 'Transfer & transaction fees',
          detail:
              '${MoneyFormatter.format(fees, trimZeroDecimals: true)} went to cash-in or transfer fees in this period.',
          isPositive: false,
        ),
      );
    }
    if (income > 0) {
      final ratePct = (savingsRate * 100).round();
      bullets.add(
        InsightBullet(
          title: ratePct >= 20 ? 'Healthy savings rate ($ratePct%)' : 'Savings rate ($ratePct%)',
          detail: net >= 0
              ? 'Net saved ${MoneyFormatter.format(net, trimZeroDecimals: true)} out of ${MoneyFormatter.format(income, trimZeroDecimals: true)} income.'
              : 'Expenses exceeded income by ${MoneyFormatter.format(net.abs(), trimZeroDecimals: true)}.',
          isPositive: ratePct >= 20,
        ),
      );
    }

    return InsightsReport(
      totalIncomeCentavos: income,
      totalExpenseCentavos: expense,
      totalFeesCentavos: fees,
      netCentavos: net,
      savingsRate: savingsRate,
      categoryBreakdown: catItems,
      walletBreakdown: walletItems,
      bullets: bullets,
    );
  }
}
