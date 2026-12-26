import 'dart:io';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:void_money/data/db/app_database.dart';
import 'package:void_money/data/presets/ph_presets.dart';
import 'package:void_money/domain/ledger_service.dart';
import 'package:void_money/domain/piggy_bank_engine.dart';
import 'package:void_money/main.dart';
import 'package:void_money/providers/app_providers.dart';

Future<void> _loadAppFonts() async {
  final jakarta = FontLoader('PlusJakartaSans');
  for (final w in ['400', '500', '600', '700', '800']) {
    final bytes = File('assets/fonts/PlusJakartaSans-$w.ttf').readAsBytesSync();
    jakarta.addFont(Future.value(ByteData.view(bytes.buffer)));
  }
  await jakarta.load();

  // Load Lucide icon font bundled by lucide_icons_flutter
  final lucideData = await rootBundle.load(
    'packages/lucide_icons_flutter/assets/lucide.ttf',
  );
  final lucideLoader = FontLoader('packages/lucide_icons_flutter/Lucide');
  lucideLoader.addFont(Future.value(lucideData));
  await lucideLoader.load();
}

Future<AppDatabase> _seedShowcaseDb({String themeMode = 'dark'}) async {
  final db = AppDatabase(NativeDatabase.memory());
  await db.ensureSeeded();
  final ledger = LedgerService(db);
  final piggy = PiggyBankEngine(db);

  await ledger.completeOnboarding(
    starterWallets: [
      StarterWalletInput(preset: phWalletPresets[0], openingCentavos: 650000),
      StarterWalletInput(preset: phWalletPresets[1], openingCentavos: 1245000),
      StarterWalletInput(preset: phWalletPresets[3], openingCentavos: 2500000),
    ],
    overallMonthlyBudgetCentavos: 2200000,
    paydayMode: 'semi_monthly_15_30',
  );

  await db.updateSettings(AppSettingsCompanion(themeMode: Value(themeMode)));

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
  );
  await piggy.topUp(
    piggyBankId: japanId,
    walletId: wallets[0].id,
    amountCentavos: 200000,
  );

  final efId = await piggy.createPiggyBank(
    name: 'Emergency Fund',
    targetCentavos: 10000000,
    iconKey: 'shield',
    colorHex: '#38BDF8',
  );
  await piggy.topUp(
    piggyBankId: efId,
    walletId: wallets[2].id,
    amountCentavos: 600000,
  );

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
  testWidgets('Capture Void Money OLED Dark & Crisp Light screenshots',
      (tester) async {
    await _loadAppFonts();
    tester.view.physicalSize = const Size(390 * 2, 844 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final db = await _seedShowcaseDb(themeMode: 'dark');
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: const VoidMoneyApp(),
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(VoidMoneyApp),
      matchesGoldenFile('goldens/01_home_dark.png'),
    );

    // Quick-Add Keypad Sheet
    await tester.tap(find.bySemanticsLabel('Quick add transaction'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('1'));
    await tester.tap(find.text('4'));
    await tester.tap(find.text('5'));
    await tester.tap(find.text('+'));
    await tester.tap(find.text('3'));
    await tester.tap(find.text('5'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(VoidMoneyApp),
      matchesGoldenFile('goldens/02_quick_add_dark.png'),
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    // Dismiss toast before capturing clean tab screenshots
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // Plan Tab (Forecast + Can I Afford This)
    await tester.tap(find.text('Plan'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(VoidMoneyApp),
      matchesGoldenFile('goldens/03_plan_forecast_dark.png'),
    );

    // Vault Tab (Piggy Banks)
    await tester.tap(find.text('Vault'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(VoidMoneyApp),
      matchesGoldenFile('goldens/04_vault_piggy_dark.png'),
    );

    // Insights Tab
    await tester.tap(find.text('Insights'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(VoidMoneyApp),
      matchesGoldenFile('goldens/05_insights_dark.png'),
    );

    // Switch to Crisp Light Mode and capture Home
    await db.updateSettings(const AppSettingsCompanion(themeMode: Value('light')));
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(VoidMoneyApp),
      matchesGoldenFile('goldens/06_home_light.png'),
    );

    await db.close();
  });
}
