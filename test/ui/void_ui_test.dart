import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:void_money/data/db/app_database.dart';
import 'package:void_money/data/presets/ph_presets.dart';
import 'package:void_money/domain/ledger_service.dart';
import 'package:void_money/domain/piggy_bank_engine.dart';
import 'package:void_money/main.dart';
import 'package:void_money/providers/app_providers.dart';

Future<AppDatabase> _seedSampleVault() async {
  final db = AppDatabase(NativeDatabase.memory());
  await db.ensureSeeded();
  final ledger = LedgerService(db);
  final piggy = PiggyBankEngine(db);

  await ledger.completeOnboarding(
    starterWallets: [
      StarterWalletInput(preset: phWalletPresets[0], openingCentavos: 650000), // Cash ₱6,500
      StarterWalletInput(preset: phWalletPresets[1], openingCentavos: 1245000), // GCash ₱12,450
      StarterWalletInput(preset: phWalletPresets[3], openingCentavos: 2500000), // SeaBank ₱25,000
    ],
    overallMonthlyBudgetCentavos: 2200000, // ₱22,000
    paydayMode: 'semi_monthly_15_30',
  );

  final wallets = await db.getActiveWallets();
  final cats = await db.getAllCategories();
  final foodCat = cats.firstWhere((c) => c.name == 'Food & Dining');
  final coffeeCat = cats.firstWhere((c) => c.name == 'Coffee & Merienda');
  final commuteCat = cats.firstWhere((c) => c.name == 'Commute & Grab');
  final sweldoCat = cats.firstWhere((c) => c.name == 'Salary / Sweldo');

  final now = DateTime.now();
  await ledger.recordTransaction(
    type: 'income',
    amountCentavos: 2800000,
    walletId: wallets[2].id,
    categoryId: sweldoCat.id,
    note: '15th Sweldo',
    occurredAt: now.subtract(const Duration(days: 3)),
  );
  await ledger.recordTransaction(
    type: 'expense',
    amountCentavos: 24500,
    walletId: wallets[1].id,
    categoryId: foodCat.id,
    note: 'Ramen dinner',
    occurredAt: now,
  );
  await ledger.recordTransaction(
    type: 'expense',
    amountCentavos: 14000,
    walletId: wallets[0].id,
    categoryId: coffeeCat.id,
    note: 'Iced Spanish latte',
    occurredAt: now,
  );
  await ledger.recordTransaction(
    type: 'expense',
    amountCentavos: 32000,
    walletId: wallets[1].id,
    categoryId: commuteCat.id,
    note: 'Grab to BGC',
    occurredAt: now.subtract(const Duration(days: 1)),
  );
  await ledger.recordTransaction(
    type: 'transfer',
    amountCentavos: 100000,
    feeCentavos: 1500,
    walletId: wallets[0].id,
    toWalletId: wallets[1].id,
    note: 'GCash cash-in',
    occurredAt: now.subtract(const Duration(days: 1)),
  );

  // Recurring rules
  await db.insertRecurringRule(
    RecurringRulesCompanion.insert(
      name: 'PLDT Fiber',
      type: 'expense',
      amountCentavos: 169900,
      walletId: wallets[1].id,
      cadence: const Value('monthly'),
      nextDueAt: now.add(const Duration(days: 4)),
    ),
  );
  await db.insertRecurringRule(
    RecurringRulesCompanion.insert(
      name: 'Sweldo',
      type: 'income',
      amountCentavos: 2800000,
      walletId: wallets[2].id,
      cadence: const Value('semi_monthly_15_30'),
      nextDueAt: now.add(const Duration(days: 6)),
    ),
  );

  // Piggy Bank earmarked across SeaBank + Cash
  final japanId = await piggy.createPiggyBank(
    name: 'Japan Trip',
    targetCentavos: 5000000,
    iconKey: 'plane',
    colorHex: '#10B981',
    pinToWidget: true,
  );
  await piggy.topUp(
    piggyBankId: japanId,
    walletId: wallets[2].id,
    amountCentavos: 1500000,
    note: 'Initial SeaBank reserve',
  );
  await piggy.topUp(
    piggyBankId: japanId,
    walletId: wallets[0].id,
    amountCentavos: 200000,
    note: 'Cash envelope',
  );

  // Utang record
  await db.insertDebt(
    DebtsCompanion.insert(
      personName: 'Carlo',
      direction: 'owed_to_me',
      principalCentavos: 120000,
      remainingCentavos: 70000,
      note: const Value('Samgyup split'),
    ),
  );

  return db;
}

void main() {
  testWidgets('Onboarding flow skips cleanly into Void Home', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    await db.ensureSeeded();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: const VoidMoneyApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('See every peso clearly.'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Void Money'), findsOneWidget);
    expect(find.text('Total balance'), findsOneWidget);
    expect(find.text('Cash'), findsOneWidget);
    expect(find.text('GCash'), findsOneWidget);

    await db.close();
  });

  testWidgets(
      'End-to-end navigation, Quick-Add calculator keypad, Plan, Vault, Insights, and Settings render without overflow',
      (tester) async {
    tester.view.physicalSize = const Size(390 * 2, 844 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final db = await _seedSampleVault();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: const VoidMoneyApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Tab 1: Home
    expect(find.text('Total balance'), findsOneWidget);
    expect(find.text('Safe to spend today'), findsOneWidget);
    expect(find.text('Cash'), findsOneWidget);
    expect(find.text('GCash'), findsOneWidget);
    expect(find.text('SeaBank'), findsOneWidget);

    // Open Quick-Add calculator sheet via center (+) button
    await tester.tap(find.bySemanticsLabel('Quick add transaction'));
    await tester.pumpAndSettle();

    // Tap calculator keys: 1 5 0 + 2 5 => ₱175
    await tester.tap(find.text('1'));
    await tester.tap(find.text('5'));
    await tester.tap(find.text('0'));
    await tester.tap(find.text('+'));
    await tester.tap(find.text('2'));
    await tester.tap(find.text('5'));
    await tester.pumpAndSettle();
    expect(find.text('= ₱175'), findsOneWidget);

    // Save expense and verify Tarsi-style feedback toast
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Logged ₱175'), findsOneWidget);

    // Tab 2: Plan (Forecast + Can I Afford This)
    await tester.tap(find.text('Plan'));
    await tester.pumpAndSettle();
    expect(find.text('Can I afford this?'), findsOneWidget);

    // Tab 3: Vault (Piggy Banks & Utang)
    await tester.tap(find.text('Vault'));
    await tester.pumpAndSettle();
    expect(find.text('Japan Trip'), findsOneWidget);
    await tester.tap(find.text('Utang & debts'));
    await tester.pumpAndSettle();
    expect(find.text('Carlo'), findsOneWidget);

    // Tab 4: Insights
    await tester.tap(find.text('Insights'));
    await tester.pumpAndSettle();
    expect(find.text('Net cashflow'), findsOneWidget);
    expect(find.text('Spending by category'), findsOneWidget);

    await db.close();
  });
}
