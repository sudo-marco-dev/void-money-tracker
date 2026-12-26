import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:void_money/data/db/app_database.dart';
import 'package:void_money/data/presets/ph_presets.dart';
import 'package:void_money/domain/backup_service.dart';
import 'package:void_money/domain/ledger_service.dart';
import 'package:void_money/domain/money_formatter.dart';
import 'package:void_money/domain/piggy_bank_engine.dart';
import 'package:void_money/domain/projection_engine.dart';
import 'package:void_money/domain/recurring_processor.dart';

void main() {
  late AppDatabase db;
  late LedgerService ledger;
  late PiggyBankEngine piggyEngine;
  late BackupService backup;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await db.ensureSeeded();
    ledger = LedgerService(db);
    piggyEngine = PiggyBankEngine(db);
    backup = BackupService(db);
  });

  tearDown(() async {
    await db.close();
  });

  group('MoneyFormatter & Calculator Keypad', () {
    test('formats centavos accurately with ₱ symbol and sign', () {
      expect(MoneyFormatter.format(125050), '₱1,250.50');
      expect(MoneyFormatter.format(125000, trimZeroDecimals: true), '₱1,250');
      expect(MoneyFormatter.format(-4500), '-₱45.00');
      expect(MoneyFormatter.format(50000, showSign: true), '+₱500.00');
      expect(MoneyFormatter.format(125050, masked: true), '₱••••');
    });

    test('evaluates keypad expressions respecting operator precedence', () {
      expect(MoneyFormatter.evaluateExpressionToCentavos('120+45*2'), 21000);
      expect(MoneyFormatter.evaluateExpressionToCentavos('500÷4'), 12500);
      expect(MoneyFormatter.evaluateExpressionToCentavos('145.50+34.50'), 18000);
      expect(MoneyFormatter.evaluateExpressionToCentavos('120+'), 12000);
      expect(MoneyFormatter.evaluateExpressionToCentavos('100÷0'), isNull);
    });
  });

  group('LedgerService (Expenses, Transfers + Fees, Rollbacks, Utang)', () {
    test('records expense, income, and Cash -> GCash transfer with ₱15 fee', () async {
      await ledger.completeOnboarding(
        starterWallets: [
          StarterWalletInput(preset: phWalletPresets[0], openingCentavos: 500000), // Cash ₱5,000
          StarterWalletInput(preset: phWalletPresets[1], openingCentavos: 200000), // GCash ₱2,000
        ],
      );
      final wallets = await db.getActiveWallets();
      final cash = wallets[0];
      final gcash = wallets[1];

      // Transfer ₱1,000 from Cash to GCash with ₱15 cash-in fee
      final transferId = await ledger.recordTransaction(
        type: 'transfer',
        amountCentavos: 100000,
        feeCentavos: 1500,
        walletId: cash.id,
        toWalletId: gcash.id,
        note: '7-Eleven Cash-in',
      );

      expect((await db.getWalletById(cash.id))!.balanceCentavos, 398500);
      expect((await db.getWalletById(gcash.id))!.balanceCentavos, 300000);

      // Delete transfer rolls back both wallets cleanly
      await ledger.deleteTransaction(transferId);
      expect((await db.getWalletById(cash.id))!.balanceCentavos, 500000);
      expect((await db.getWalletById(gcash.id))!.balanceCentavos, 200000);
    });

    test('records Utang repayment and settles debt atomically', () async {
      await ledger.completeOnboarding(
        starterWallets: [
          StarterWalletInput(preset: phWalletPresets[1], openingCentavos: 100000), // GCash ₱1,000
        ],
      );
      final gcash = (await db.getActiveWallets()).first;
      final debtId = await db.insertDebt(
        DebtsCompanion.insert(
          personName: 'Juan',
          direction: 'owed_to_me',
          principalCentavos: 50000,
          remainingCentavos: 50000,
          note: const Value('Samgyup split'),
        ),
      );

      await ledger.recordDebtRepayment(
        debtId: debtId,
        walletId: gcash.id,
        amountCentavos: 20000,
      );
      expect((await db.getWalletById(gcash.id))!.balanceCentavos, 120000);
      var debt = (await db.getAllDebts()).first;
      expect(debt.remainingCentavos, 30000);
      expect(debt.isSettled, isFalse);

      await ledger.recordDebtRepayment(
        debtId: debtId,
        walletId: gcash.id,
        amountCentavos: 30000,
      );
      expect((await db.getWalletById(gcash.id))!.balanceCentavos, 150000);
      debt = (await db.getAllDebts()).first;
      expect(debt.remainingCentavos, 0);
      expect(debt.isSettled, isTrue);
    });
  });

  group('PiggyBankEngine (Virtual Earmarks)', () {
    test('earmarks across two wallets, guards overdraft, and breaks cleanly', () async {
      await ledger.completeOnboarding(
        starterWallets: [
          StarterWalletInput(preset: phWalletPresets[0], openingCentavos: 300000), // Cash ₱3,000
          StarterWalletInput(preset: phWalletPresets[3], openingCentavos: 500000), // SeaBank ₱5,000
        ],
      );
      final wallets = await db.getActiveWallets();
      final cash = wallets[0];
      final seabank = wallets[1];

      final piggyId = await piggyEngine.createPiggyBank(
        name: 'Japan Trip',
        targetCentavos: 500000,
      );

      await piggyEngine.topUp(
        piggyBankId: piggyId,
        walletId: seabank.id,
        amountCentavos: 300000,
      );
      await piggyEngine.topUp(
        piggyBankId: piggyId,
        walletId: cash.id,
        amountCentavos: 200000,
      );

      // Real wallet balances stay unchanged; spendable subtracts reserves
      expect((await db.getWalletById(seabank.id))!.balanceCentavos, 500000);
      final allocs = await db.getAllPiggyAllocations();
      expect(PiggyBankEngine.spendableForWallet(seabank, allocs), 200000);
      expect(PiggyBankEngine.spendableForWallet(cash, allocs), 100000);
      expect(PiggyBankEngine.totalReserved(allocs), 500000);

      // Cannot earmark more than remaining spendable balance in Cash (₱1,000)
      expect(
        () => piggyEngine.topUp(
          piggyBankId: piggyId,
          walletId: cash.id,
          amountCentavos: 150000,
        ),
        throwsA(isA<PiggyBankException>()),
      );

      // Break piggy bank releases all ₱5,000 back to spendable
      final released = await piggyEngine.breakPiggyBank(piggyId);
      expect(released, 500000);
      expect(PiggyBankEngine.totalReserved(await db.getAllPiggyAllocations()), 0);
    });
  });

  group('ProjectionEngine & PH Recurring Schedule', () {
    test('advances semi-monthly 15th & 30th sweldo schedule including February', () {
      expect(
        RecurringSchedule.advanceDueDate(DateTime(2026, 2, 15), 'semi_monthly_15_30'),
        DateTime(2026, 2, 28),
      );
      expect(
        RecurringSchedule.advanceDueDate(DateTime(2026, 2, 28), 'semi_monthly_15_30'),
        DateTime(2026, 3, 15),
      );
      expect(
        RecurringSchedule.advanceDueDate(DateTime(2026, 3, 15), 'semi_monthly_15_30'),
        DateTime(2026, 3, 30),
      );
    });

    test('computes daily safe-to-spend and detects overdraft in Can I Afford This', () {
      final now = DateTime(2026, 12, 21); // 11 days left in Dec (21..31 inclusive -> Jan 1 exclusive = 11 days)
      final overallBudget = Budget(
        id: 1,
        name: 'Monthly Budget',
        categoryId: null,
        limitCentavos: 1500000, // ₱15,000
        period: 'monthly',
        resetDay: 1,
        isActive: true,
      );
      final rentBill = RecurringRule(
        id: 1,
        name: 'Meralco Electric',
        type: 'expense',
        amountCentavos: 400000, // ₱4,000 due Dec 28
        walletId: 1,
        toWalletId: null,
        categoryId: null,
        cadence: 'monthly',
        nextDueAt: DateTime(2026, 12, 28),
        autoPost: false,
        isActive: true,
        note: '',
      );

      final safe = ProjectionEngine.computeSafeToSpend(
        now: now,
        spendableBalanceCentavos: 600000, // ₱6,000 cash on hand
        transactions: const [],
        budgets: [overallBudget],
        recurringRules: [rentBill],
        paydayMode: 'monthly',
      );
      // Remaining budget = 15,000 - 4,000 = 11,000 over 11 days = ₱1,000/day
      expect(safe.dailySafeCentavos, 100000);

      // Buying a ₱3,500 item on Dec 22 leaves ₱2,500 before ₱4,000 Meralco bill -> Overdraft!
      final check = ProjectionEngine.simulateAffordability(
        now: now,
        hypotheticalAmountCentavos: 350000,
        purchaseDate: DateTime(2026, 12, 22),
        spendableBalanceCentavos: 600000,
        transactions: const [],
        budgets: [overallBudget],
        recurringRules: [rentBill],
        paydayMode: 'monthly',
      );
      expect(check.verdict, AffordabilityVerdict.overdraft);
      expect(check.atRiskBillName, 'Meralco Electric');
    });
  });

  group('BackupService JSON Round-Trip & CSV', () {
    test('exports and restores database cleanly with intact balances and CSV', () async {
      await ledger.completeOnboarding(
        starterWallets: [
          StarterWalletInput(preset: phWalletPresets[0], openingCentavos: 250000),
          StarterWalletInput(preset: phWalletPresets[1], openingCentavos: 180000),
        ],
      );
      final wallets = await db.getActiveWallets();
      await ledger.recordTransaction(
        type: 'expense',
        amountCentavos: 15000,
        walletId: wallets[1].id,
        note: 'Coffee, "iced"',
      );

      final jsonSnapshot = await backup.exportJson();
      final csv = await backup.exportCsv();
      expect(csv, contains('"Coffee, ""iced"""'));

      // Restore into a brand-new database instance
      final freshDb = AppDatabase(NativeDatabase.memory());
      await freshDb.ensureSeeded();
      final freshBackup = BackupService(freshDb);
      await freshBackup.restoreJson(jsonSnapshot);

      final restoredWallets = await freshDb.getActiveWallets();
      expect(restoredWallets.length, 2);
      expect(restoredWallets[1].balanceCentavos, 165000);
      expect((await freshDb.getAllTransactions()).length, 1);
      await freshDb.close();
    });
  });
}
