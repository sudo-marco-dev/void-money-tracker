import 'package:drift/drift.dart';

import '../data/db/app_database.dart';
import '../data/presets/ph_presets.dart';
import 'recurring_processor.dart';

class LedgerException implements Exception {
  LedgerException(this.message);
  final String message;

  @override
  String toString() => message;
}

class StarterWalletInput {
  const StarterWalletInput({
    required this.preset,
    required this.openingCentavos,
  });

  final WalletPreset preset;
  final int openingCentavos;
}

/// Handles atomic ledger mutations so wallet balances and transactions never drift.
class LedgerService {
  LedgerService(this.db);

  final AppDatabase db;

  Future<int> recordTransaction({
    required String type, // 'expense' | 'income' | 'transfer' | 'debt_repayment'
    required int amountCentavos,
    int feeCentavos = 0,
    required int walletId,
    int? toWalletId,
    int? categoryId,
    String note = '',
    DateTime? occurredAt,
    int? recurringRuleId,
    int? debtId,
  }) async {
    if (amountCentavos <= 0) {
      throw LedgerException('Amount must be greater than ₱0.');
    }
    if (feeCentavos < 0) {
      throw LedgerException('Fee cannot be negative.');
    }
    if (type == 'transfer') {
      if (toWalletId == null) {
        throw LedgerException('Pick a destination wallet for a transfer.');
      }
      if (toWalletId == walletId) {
        throw LedgerException('Source and destination wallets must differ.');
      }
    }

    return db.transaction(() async {
      final wallet = await db.getWalletById(walletId);
      if (wallet == null) {
        throw LedgerException('Selected wallet not found.');
      }

      if (type == 'expense') {
        await _adjustWalletBalance(walletId, -(amountCentavos + feeCentavos));
      } else if (type == 'income') {
        await _adjustWalletBalance(walletId, amountCentavos - feeCentavos);
      } else if (type == 'transfer') {
        final dest = await db.getWalletById(toWalletId!);
        if (dest == null) {
          throw LedgerException('Destination wallet not found.');
        }
        await _adjustWalletBalance(walletId, -(amountCentavos + feeCentavos));
        await _adjustWalletBalance(toWalletId, amountCentavos);
      } else if (type == 'debt_repayment') {
        // Handled explicitly in recordDebtRepayment which specifies sign; if called directly, treat as expense.
        await _adjustWalletBalance(walletId, -(amountCentavos + feeCentavos));
      } else {
        throw LedgerException('Unsupported transaction type: $type');
      }

      return db.into(db.transactions).insert(
            TransactionsCompanion.insert(
              type: type,
              amountCentavos: amountCentavos,
              feeCentavos: Value(feeCentavos),
              walletId: walletId,
              toWalletId: Value(toWalletId),
              categoryId: Value(categoryId),
              note: Value(note.trim()),
              occurredAt: occurredAt ?? DateTime.now(),
              recurringRuleId: Value(recurringRuleId),
              debtId: Value(debtId),
            ),
          );
    });
  }

  /// Updates an existing transaction by reversing its old balance delta and applying the new one atomically.
  Future<void> updateTransaction({
    required int transactionId,
    required String type,
    required int amountCentavos,
    int feeCentavos = 0,
    required int walletId,
    int? toWalletId,
    int? categoryId,
    String note = '',
    required DateTime occurredAt,
  }) async {
    if (amountCentavos <= 0) {
      throw LedgerException('Amount must be greater than ₱0.');
    }
    if (type == 'transfer' && (toWalletId == null || toWalletId == walletId)) {
      throw LedgerException('Pick a different destination wallet.');
    }

    await db.transaction(() async {
      final existing = await (db.select(db.transactions)
            ..where((t) => t.id.equals(transactionId)))
          .getSingleOrNull();
      if (existing == null) {
        throw LedgerException('Transaction not found.');
      }

      await _reverseTransactionEffect(existing);

      if (type == 'expense') {
        await _adjustWalletBalance(walletId, -(amountCentavos + feeCentavos));
      } else if (type == 'income') {
        await _adjustWalletBalance(walletId, amountCentavos - feeCentavos);
      } else if (type == 'transfer') {
        await _adjustWalletBalance(walletId, -(amountCentavos + feeCentavos));
        await _adjustWalletBalance(toWalletId!, amountCentavos);
      }

      await (db.update(db.transactions)..where((t) => t.id.equals(transactionId)))
          .write(
        TransactionsCompanion(
          type: Value(type),
          amountCentavos: Value(amountCentavos),
          feeCentavos: Value(feeCentavos),
          walletId: Value(walletId),
          toWalletId: Value(type == 'transfer' ? toWalletId : null),
          categoryId: Value(categoryId),
          note: Value(note.trim()),
          occurredAt: Value(occurredAt),
        ),
      );
    });
  }

  /// Deletes a transaction and restores wallet balances cleanly.
  Future<void> deleteTransaction(int transactionId) async {
    await db.transaction(() async {
      final existing = await (db.select(db.transactions)
            ..where((t) => t.id.equals(transactionId)))
          .getSingleOrNull();
      if (existing == null) return;

      await _reverseTransactionEffect(existing);
      await (db.delete(db.transactions)..where((t) => t.id.equals(transactionId)))
          .go();
    });
  }

  /// Records a partial or full Utang / Debt repayment and updates the chosen wallet atomically.
  Future<void> recordDebtRepayment({
    required int debtId,
    required int walletId,
    required int amountCentavos,
    String note = '',
    DateTime? occurredAt,
  }) async {
    if (amountCentavos <= 0) {
      throw LedgerException('Repayment amount must be greater than ₱0.');
    }

    await db.transaction(() async {
      final debt = await (db.select(db.debts)
            ..where((t) => t.id.equals(debtId)))
          .getSingleOrNull();
      if (debt == null) {
        throw LedgerException('Debt record not found.');
      }
      if (amountCentavos > debt.remainingCentavos) {
        throw LedgerException('Repayment exceeds remaining balance.');
      }

      final nextRemaining = debt.remainingCentavos - amountCentavos;
      final isOwedToMe = debt.direction == 'owed_to_me';
      // If friend repays me -> wallet increases (+). If I repay friend -> wallet decreases (-).
      await _adjustWalletBalance(
        walletId,
        isOwedToMe ? amountCentavos : -amountCentavos,
      );

      await (db.update(db.debts)..where((t) => t.id.equals(debtId))).write(
        DebtsCompanion(
          remainingCentavos: Value(nextRemaining),
          isSettled: Value(nextRemaining == 0),
        ),
      );

      final defaultLabel = isOwedToMe
          ? 'Repayment from ${debt.personName}'
          : 'Repayment to ${debt.personName}';
      await db.into(db.transactions).insert(
            TransactionsCompanion.insert(
              type: isOwedToMe ? 'income' : 'expense',
              amountCentavos: amountCentavos,
              feeCentavos: const Value(0),
              walletId: walletId,
              note: Value(note.trim().isEmpty ? defaultLabel : note.trim()),
              occurredAt: occurredAt ?? DateTime.now(),
              debtId: Value(debtId),
            ),
          );
    });
  }

  /// Logs a recurring rule occurrence and advances its nextDueAt date atomically.
  Future<int> postRecurringOccurrence(
    RecurringRule rule, {
    DateTime? occurredAt,
  }) async {
    return db.transaction(() async {
      final txId = await recordTransaction(
        type: rule.type,
        amountCentavos: rule.amountCentavos,
        walletId: rule.walletId,
        toWalletId: rule.toWalletId,
        categoryId: rule.categoryId,
        note: rule.note.isEmpty ? rule.name : rule.note,
        occurredAt: occurredAt ?? rule.nextDueAt,
        recurringRuleId: rule.id,
      );
      final nextDate =
          RecurringSchedule.advanceDueDate(rule.nextDueAt, rule.cadence);
      await (db.update(db.recurringRules)..where((t) => t.id.equals(rule.id)))
          .write(RecurringRulesCompanion(nextDueAt: Value(nextDate)));
      return txId;
    });
  }

  /// Auto-posts overdue recurring rules marked autoPost = true on app launch.
  Future<int> processAutoPostRecurring({DateTime? now}) async {
    final today = RecurringSchedule.dateOnly(now ?? DateTime.now());
    final rules = await db.getAllRecurringRules();
    var postedCount = 0;

    for (final rule in rules) {
      if (!rule.isActive || !rule.autoPost) continue;
      var cursor = rule;
      var guard = 0;
      while (!RecurringSchedule.dateOnly(cursor.nextDueAt).isAfter(today) &&
          guard < 24) {
        await postRecurringOccurrence(cursor, occurredAt: cursor.nextDueAt);
        postedCount++;
        final refreshed = await (db.select(db.recurringRules)
              ..where((t) => t.id.equals(rule.id)))
            .getSingleOrNull();
        if (refreshed == null) break;
        cursor = refreshed;
        guard++;
      }
    }
    return postedCount;
  }

  /// Sets up starter wallets, optional overall monthly budget, and default templates from Onboarding.
  Future<void> completeOnboarding({
    required List<StarterWalletInput> starterWallets,
    int? overallMonthlyBudgetCentavos,
    String paydayMode = 'monthly',
    int paydayResetDay = 1,
  }) async {
    await db.ensureSeeded();
    await db.transaction(() async {
      final existingWallets = await db.getAllWallets();
      if (existingWallets.isEmpty) {
        final chosen = starterWallets.isEmpty
            ? [
                StarterWalletInput(
                  preset: phWalletPresets[0],
                  openingCentavos: 0,
                ),
                StarterWalletInput(
                  preset: phWalletPresets[1],
                  openingCentavos: 0,
                ),
              ]
            : starterWallets;

        int? cashId;
        int? gcashId;
        for (var i = 0; i < chosen.length; i++) {
          final item = chosen[i];
          final id = await db.insertWallet(
            WalletsCompanion.insert(
              name: item.preset.name,
              presetType: Value(item.preset.presetType),
              balanceCentavos: Value(item.openingCentavos),
              colorHex: Value(item.preset.colorHex),
              iconKey: Value(item.preset.iconKey),
              sortOrder: Value(i),
            ),
          );
          if (item.preset.presetType == 'cash') cashId = id;
          if (item.preset.presetType == 'gcash') gcashId = id;
        }

        // Seed 3 helpful quick templates
        final cats = await db.getAllCategories();
        int? findCat(String name) => cats
            .where((c) => c.name == name)
            .map((c) => c.id)
            .cast<int?>()
            .firstWhere((id) => id != null, orElse: () => null);

        final firstWalletId = gcashId ?? cashId ?? 1;
        await db.insertTemplate(
          TemplatesCompanion.insert(
            name: 'Coffee',
            type: 'expense',
            amountCentavos: 12000,
            walletId: firstWalletId,
            categoryId: Value(findCat('Coffee & Merienda')),
            note: const Value('Coffee'),
          ),
        );
        await db.insertTemplate(
          TemplatesCompanion.insert(
            name: 'Lunch',
            type: 'expense',
            amountCentavos: 15000,
            walletId: cashId ?? firstWalletId,
            categoryId: Value(findCat('Food & Dining')),
            note: const Value('Lunch'),
          ),
        );
        if (cashId != null && gcashId != null) {
          await db.insertTemplate(
            TemplatesCompanion.insert(
              name: 'GCash Cash-In',
              type: 'transfer',
              amountCentavos: 100000,
              feeCentavos: const Value(1500),
              walletId: cashId,
              toWalletId: Value(gcashId),
              note: const Value('Cash-in to GCash'),
            ),
          );
        }
      }

      if (overallMonthlyBudgetCentavos != null &&
          overallMonthlyBudgetCentavos > 0) {
        final existingBudgets = await db.getAllBudgets();
        final overall = existingBudgets
            .where((b) => b.categoryId == null)
            .cast<Budget?>()
            .firstWhere((b) => b != null, orElse: () => null);
        if (overall == null) {
          await db.insertBudget(
            BudgetsCompanion.insert(
              name: 'Overall Budget',
              limitCentavos: overallMonthlyBudgetCentavos,
              period: Value(paydayMode == 'semi_monthly_15_30'
                  ? 'payday'
                  : 'monthly'),
              resetDay: Value(paydayResetDay),
            ),
          );
        }
      }

      await db.updateSettings(
        AppSettingsCompanion(
          paydayMode: Value(paydayMode),
          paydayResetDay: Value(paydayResetDay),
          onboardingComplete: const Value(true),
        ),
      );
    });
  }

  Future<void> _reverseTransactionEffect(Transaction tx) async {
    if (tx.type == 'expense') {
      await _adjustWalletBalance(
        tx.walletId,
        tx.amountCentavos + tx.feeCentavos,
      );
    } else if (tx.type == 'income') {
      await _adjustWalletBalance(
        tx.walletId,
        -(tx.amountCentavos - tx.feeCentavos),
      );
    } else if (tx.type == 'transfer') {
      await _adjustWalletBalance(
        tx.walletId,
        tx.amountCentavos + tx.feeCentavos,
      );
      if (tx.toWalletId != null) {
        await _adjustWalletBalance(tx.toWalletId!, -tx.amountCentavos);
      }
    }
  }

  Future<void> _adjustWalletBalance(int walletId, int deltaCentavos) async {
    final wallet = await db.getWalletById(walletId);
    if (wallet == null) return;
    await (db.update(db.wallets)..where((t) => t.id.equals(walletId))).write(
      WalletsCompanion(
        balanceCentavos: Value(wallet.balanceCentavos + deltaCentavos),
      ),
    );
  }
}
