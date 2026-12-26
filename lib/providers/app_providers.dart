import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/db/app_database.dart';
import '../domain/backup_service.dart';
import '../domain/ledger_service.dart';
import '../domain/piggy_bank_engine.dart';
import '../domain/projection_engine.dart';
import '../domain/recurring_processor.dart';
import '../services/app_lock_service.dart';
import '../services/widget_sync_service.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final ledgerServiceProvider = Provider<LedgerService>((ref) {
  return LedgerService(ref.watch(databaseProvider));
});

final piggyEngineProvider = Provider<PiggyBankEngine>((ref) {
  return PiggyBankEngine(ref.watch(databaseProvider));
});

final backupServiceProvider = Provider<BackupService>((ref) {
  return BackupService(ref.watch(databaseProvider));
});

final widgetSyncProvider = Provider<WidgetSyncService>((ref) {
  return WidgetSyncService(ref.watch(databaseProvider));
});

final appLockServiceProvider = Provider<AppLockService>((ref) {
  return AppLockService();
});

// --- Reactive DB Streams ---
final settingsStreamProvider = StreamProvider<AppSetting>((ref) async* {
  final db = ref.watch(databaseProvider);
  await db.ensureSeeded();
  yield* db.watchSettings();
});

final walletsStreamProvider = StreamProvider<List<Wallet>>((ref) {
  return ref.watch(databaseProvider).watchActiveWallets();
});

final categoriesStreamProvider = StreamProvider<List<Category>>((ref) {
  return ref.watch(databaseProvider).watchCategories();
});

final transactionsStreamProvider = StreamProvider<List<Transaction>>((ref) {
  return ref.watch(databaseProvider).watchAllTransactions();
});

final templatesStreamProvider = StreamProvider<List<Template>>((ref) {
  return ref.watch(databaseProvider).watchTemplates();
});

final budgetsStreamProvider = StreamProvider<List<Budget>>((ref) {
  return ref.watch(databaseProvider).watchActiveBudgets();
});

final recurringRulesStreamProvider = StreamProvider<List<RecurringRule>>((ref) {
  return ref.watch(databaseProvider).watchRecurringRules();
});

final piggyBanksStreamProvider = StreamProvider<List<PiggyBank>>((ref) {
  return ref.watch(databaseProvider).watchPiggyBanks();
});

final piggyAllocationsStreamProvider =
    StreamProvider<List<PiggyAllocation>>((ref) {
  return ref.watch(databaseProvider).watchAllPiggyAllocations();
});

final debtsStreamProvider = StreamProvider<List<Debt>>((ref) {
  return ref.watch(databaseProvider).watchDebts();
});

// --- UI Ephemeral State ---
final privacyMaskedProvider = StateProvider<bool>((ref) => false);

final activeTabProvider = StateProvider<int>((ref) => 0);

final forecastHorizonProvider = StateProvider<int>((ref) => 30);

final forecastIncludeBurnProvider = StateProvider<bool>((ref) => true);

// --- Derived Financial Metrics ---
class PortfolioMetrics {
  const PortfolioMetrics({
    required this.totalBalanceCentavos,
    required this.totalReservedCentavos,
    required this.spendableBalanceCentavos,
    required this.todayIncomeCentavos,
    required this.todayExpenseCentavos,
  });

  final int totalBalanceCentavos;
  final int totalReservedCentavos;
  final int spendableBalanceCentavos;
  final int todayIncomeCentavos;
  final int todayExpenseCentavos;

  int get todayNetCentavos => todayIncomeCentavos - todayExpenseCentavos;
}

final portfolioMetricsProvider = Provider<PortfolioMetrics>((ref) {
  final wallets = ref.watch(walletsStreamProvider).valueOrNull ?? const [];
  final allocations =
      ref.watch(piggyAllocationsStreamProvider).valueOrNull ?? const [];
  final txs = ref.watch(transactionsStreamProvider).valueOrNull ?? const [];

  final total = wallets.fold<int>(0, (acc, w) => acc + w.balanceCentavos);
  final reserved = PiggyBankEngine.totalReserved(allocations);
  final spendable = total - reserved;

  final today = RecurringSchedule.dateOnly(DateTime.now());
  var todayInc = 0;
  var todayExp = 0;
  for (final tx in txs) {
    final d = RecurringSchedule.dateOnly(tx.occurredAt);
    if (d != today) continue;
    if (tx.type == 'income') {
      todayInc += tx.amountCentavos;
    } else if (tx.type == 'expense') {
      todayExp += tx.amountCentavos + tx.feeCentavos;
    } else if (tx.type == 'transfer' && tx.feeCentavos > 0) {
      todayExp += tx.feeCentavos;
    }
  }

  return PortfolioMetrics(
    totalBalanceCentavos: total,
    totalReservedCentavos: reserved,
    spendableBalanceCentavos: spendable,
    todayIncomeCentavos: todayInc,
    todayExpenseCentavos: todayExp,
  );
});

final safeToSpendProvider = Provider<SafeToSpendSummary>((ref) {
  final metrics = ref.watch(portfolioMetricsProvider);
  final txs = ref.watch(transactionsStreamProvider).valueOrNull ?? const [];
  final budgets = ref.watch(budgetsStreamProvider).valueOrNull ?? const [];
  final rules = ref.watch(recurringRulesStreamProvider).valueOrNull ?? const [];
  final settings = ref.watch(settingsStreamProvider).valueOrNull;

  return ProjectionEngine.computeSafeToSpend(
    now: DateTime.now(),
    spendableBalanceCentavos: metrics.spendableBalanceCentavos,
    transactions: txs,
    budgets: budgets,
    recurringRules: rules,
    paydayMode: settings?.paydayMode ?? 'monthly',
    resetDay: settings?.paydayResetDay ?? 1,
  );
});

final piggySummariesProvider = Provider<List<PiggyBankSummary>>((ref) {
  final banks = ref.watch(piggyBanksStreamProvider).valueOrNull ?? const [];
  final allocs =
      ref.watch(piggyAllocationsStreamProvider).valueOrNull ?? const [];
  return PiggyBankEngine.summarize(banks, allocs);
});

final balanceForecastProvider = Provider<BalanceForecast>((ref) {
  final horizon = ref.watch(forecastHorizonProvider);
  final metrics = ref.watch(portfolioMetricsProvider);
  final txs = ref.watch(transactionsStreamProvider).valueOrNull ?? const [];
  final rules = ref.watch(recurringRulesStreamProvider).valueOrNull ?? const [];

  return ProjectionEngine.computeForecast(
    now: DateTime.now(),
    horizonDays: horizon,
    startingSpendableCentavos: metrics.spendableBalanceCentavos,
    transactions: txs,
    recurringRules: rules,
  );
});

final categoryBudgetStatusesProvider =
    Provider<List<CategoryBudgetStatus>>((ref) {
  final budgets = ref.watch(budgetsStreamProvider).valueOrNull ?? const [];
  final txs = ref.watch(transactionsStreamProvider).valueOrNull ?? const [];
  final settings = ref.watch(settingsStreamProvider).valueOrNull;

  return ProjectionEngine.computeCategoryBudgets(
    now: DateTime.now(),
    budgets: budgets,
    transactions: txs,
    paydayMode: settings?.paydayMode ?? 'monthly',
    resetDay: settings?.paydayResetDay ?? 1,
  );
});
