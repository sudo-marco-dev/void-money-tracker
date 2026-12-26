import 'package:drift/drift.dart';

import '../presets/ph_presets.dart';
import 'db_connection.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Wallets,
    Categories,
    Transactions,
    Templates,
    Budgets,
    RecurringRules,
    PiggyBanks,
    PiggyAllocations,
    PiggyLedger,
    Debts,
    AppSettings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? openVoidDatabase());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await ensureSeeded();
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  /// Idempotently seeds settings and default PH categories on first launch.
  Future<void> ensureSeeded() async {
    final existingSettings = await (select(appSettings)
          ..where((t) => t.id.equals(1)))
        .getSingleOrNull();
    if (existingSettings == null) {
      await into(appSettings).insert(
        const AppSettingsCompanion(
          id: Value(1),
          currencyCode: Value('PHP'),
          currencySymbol: Value('₱'),
          themeMode: Value('dark'),
          accentKey: Value('emerald'),
          paydayMode: Value('monthly'),
          paydayResetDay: Value(1),
          privacyMaskDefault: Value(false),
          pinEnabled: Value(false),
          biometricEnabled: Value(false),
          onboardingComplete: Value(false),
        ),
      );
    }

    final catCount = await categories.count().getSingle();
    if (catCount == 0) {
      await batch((b) {
        for (var i = 0; i < defaultCategories.length; i++) {
          final c = defaultCategories[i];
          b.insert(
            categories,
            CategoriesCompanion.insert(
              name: c.name,
              type: c.type,
              iconKey: Value(c.iconKey),
              colorHex: Value(c.colorHex),
              isDefault: const Value(true),
              sortOrder: Value(i),
            ),
          );
        }
      });
    }
  }

  // --- Settings ---
  Stream<AppSetting> watchSettings() {
    return (select(appSettings)..where((t) => t.id.equals(1))).watchSingle();
  }

  Future<AppSetting> getSettings() async {
    await ensureSeeded();
    return (select(appSettings)..where((t) => t.id.equals(1))).getSingle();
  }

  Future<void> updateSettings(AppSettingsCompanion companion) {
    return (update(appSettings)..where((t) => t.id.equals(1))).write(companion);
  }

  // --- Wallets ---
  Stream<List<Wallet>> watchActiveWallets() {
    return (select(wallets)
          ..where((t) => t.isArchived.equals(false))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder), (t) => OrderingTerm.asc(t.id)]))
        .watch();
  }

  Future<List<Wallet>> getActiveWallets() {
    return (select(wallets)
          ..where((t) => t.isArchived.equals(false))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder), (t) => OrderingTerm.asc(t.id)]))
        .get();
  }

  Future<List<Wallet>> getAllWallets() {
    return (select(wallets)
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder), (t) => OrderingTerm.asc(t.id)]))
        .get();
  }

  Future<Wallet?> getWalletById(int id) {
    return (select(wallets)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<int> insertWallet(WalletsCompanion entry) {
    return into(wallets).insert(entry);
  }

  Future<bool> updateWallet(Wallet entry) {
    return update(wallets).replace(entry);
  }

  // --- Categories ---
  Stream<List<Category>> watchCategories({String? type}) {
    final query = select(categories)
      ..orderBy([(t) => OrderingTerm.asc(t.sortOrder), (t) => OrderingTerm.asc(t.id)]);
    if (type != null) {
      query.where((t) => t.type.equals(type));
    }
    return query.watch();
  }

  Future<List<Category>> getAllCategories() {
    return (select(categories)
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder), (t) => OrderingTerm.asc(t.id)]))
        .get();
  }

  Future<int> insertCategory(CategoriesCompanion entry) {
    return into(categories).insert(entry);
  }

  Future<int> deleteCategory(int id) {
    return (delete(categories)..where((t) => t.id.equals(id))).go();
  }

  // --- Transactions ---
  Stream<List<Transaction>> watchAllTransactions() {
    return (select(transactions)
          ..orderBy([
            (t) => OrderingTerm.desc(t.occurredAt),
            (t) => OrderingTerm.desc(t.id),
          ]))
        .watch();
  }

  Future<List<Transaction>> getAllTransactions() {
    return (select(transactions)
          ..orderBy([
            (t) => OrderingTerm.desc(t.occurredAt),
            (t) => OrderingTerm.desc(t.id),
          ]))
        .get();
  }

  Stream<List<Transaction>> watchTransactionsInRange(
    DateTime start,
    DateTime end,
  ) {
    return (select(transactions)
          ..where((t) =>
              t.occurredAt.isBiggerOrEqualValue(start) &
              t.occurredAt.isSmallerThanValue(end))
          ..orderBy([
            (t) => OrderingTerm.desc(t.occurredAt),
            (t) => OrderingTerm.desc(t.id),
          ]))
        .watch();
  }

  // --- Templates ---
  Stream<List<Template>> watchTemplates() {
    return (select(templates)
          ..orderBy([
            (t) => OrderingTerm.desc(t.useCount),
            (t) => OrderingTerm.asc(t.id),
          ]))
        .watch();
  }

  Future<List<Template>> getAllTemplates() {
    return (select(templates)
          ..orderBy([
            (t) => OrderingTerm.desc(t.useCount),
            (t) => OrderingTerm.asc(t.id),
          ]))
        .get();
  }

  Future<int> insertTemplate(TemplatesCompanion entry) {
    return into(templates).insert(entry);
  }

  Future<int> deleteTemplate(int id) {
    return (delete(templates)..where((t) => t.id.equals(id))).go();
  }

  Future<void> incrementTemplateUse(int id) async {
    final row =
        await (select(templates)..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row != null) {
      await (update(templates)..where((t) => t.id.equals(id))).write(
        TemplatesCompanion(useCount: Value(row.useCount + 1)),
      );
    }
  }

  // --- Budgets ---
  Stream<List<Budget>> watchActiveBudgets() {
    return (select(budgets)
          ..where((t) => t.isActive.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .watch();
  }

  Future<List<Budget>> getAllBudgets() => select(budgets).get();

  Future<int> insertBudget(BudgetsCompanion entry) => into(budgets).insert(entry);

  Future<void> updateBudget(Budget entry) => update(budgets).replace(entry);

  Future<int> deleteBudget(int id) =>
      (delete(budgets)..where((t) => t.id.equals(id))).go();

  // --- Recurring Rules ---
  Stream<List<RecurringRule>> watchRecurringRules() {
    return (select(recurringRules)
          ..orderBy([(t) => OrderingTerm.asc(t.nextDueAt)]))
        .watch();
  }

  Future<List<RecurringRule>> getAllRecurringRules() =>
      (select(recurringRules)..orderBy([(t) => OrderingTerm.asc(t.nextDueAt)]))
          .get();

  Future<int> insertRecurringRule(RecurringRulesCompanion entry) =>
      into(recurringRules).insert(entry);

  Future<void> updateRecurringRule(RecurringRule entry) =>
      update(recurringRules).replace(entry);

  Future<int> deleteRecurringRule(int id) =>
      (delete(recurringRules)..where((t) => t.id.equals(id))).go();

  // --- Piggy Banks & Allocations ---
  Stream<List<PiggyBank>> watchPiggyBanks() {
    return (select(piggyBanks)
          ..orderBy([
            (t) => OrderingTerm.asc(t.isCompleted),
            (t) => OrderingTerm.asc(t.sortOrder),
            (t) => OrderingTerm.asc(t.id),
          ]))
        .watch();
  }

  Future<List<PiggyBank>> getAllPiggyBanks() => select(piggyBanks).get();

  Stream<List<PiggyAllocation>> watchAllPiggyAllocations() {
    return select(piggyAllocations).watch();
  }

  Future<List<PiggyAllocation>> getAllPiggyAllocations() =>
      select(piggyAllocations).get();

  Stream<List<PiggyLedgerData>> watchPiggyLedger(int piggyBankId) {
    return (select(piggyLedger)
          ..where((t) => t.piggyBankId.equals(piggyBankId))
          ..orderBy([(t) => OrderingTerm.desc(t.occurredAt)]))
        .watch();
  }

  Future<List<PiggyLedgerData>> getAllPiggyLedger() => select(piggyLedger).get();

  Future<int> insertPiggyBank(PiggyBanksCompanion entry) =>
      into(piggyBanks).insert(entry);

  Future<void> updatePiggyBank(PiggyBank entry) =>
      update(piggyBanks).replace(entry);

  Future<void> pinPiggyBankForWidget(int piggyBankId) async {
    await transaction(() async {
      await update(piggyBanks).write(
        const PiggyBanksCompanion(isPinnedWidget: Value(false)),
      );
      await (update(piggyBanks)..where((t) => t.id.equals(piggyBankId))).write(
        const PiggyBanksCompanion(isPinnedWidget: Value(true)),
      );
    });
  }

  // --- Debts (Utang) ---
  Stream<List<Debt>> watchDebts() {
    return (select(debts)
          ..orderBy([
            (t) => OrderingTerm.asc(t.isSettled),
            (t) => OrderingTerm.asc(t.dueDate),
            (t) => OrderingTerm.desc(t.createdAt),
          ]))
        .watch();
  }

  Future<List<Debt>> getAllDebts() => select(debts).get();

  Future<int> insertDebt(DebtsCompanion entry) => into(debts).insert(entry);

  Future<void> updateDebt(Debt entry) => update(debts).replace(entry);

  Future<int> deleteDebt(int id) =>
      (delete(debts)..where((t) => t.id.equals(id))).go();
}
