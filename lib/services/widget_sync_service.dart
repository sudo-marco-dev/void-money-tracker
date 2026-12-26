import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';

import '../data/db/app_database.dart';
import '../domain/money_formatter.dart';
import '../domain/piggy_bank_engine.dart';
import '../domain/projection_engine.dart';
import '../theme/void_theme.dart';

/// Pushes an offline JSON snapshot to Android SharedPreferences so all 4
/// native Jetpack Glance home-screen widgets stay synced in real time.
class WidgetSyncService {
  WidgetSyncService(this.db);

  final AppDatabase db;

  static const String snapshotKey = 'void_widget_snapshot';

  static const List<String> androidReceivers = [
    'com.sudomarco.voidmoney.widgets.QuickLogWidgetReceiver',
    'com.sudomarco.voidmoney.widgets.BalanceWalletsWidgetReceiver',
    'com.sudomarco.voidmoney.widgets.SafeToSpendWidgetReceiver',
    'com.sudomarco.voidmoney.widgets.PiggyBankWidgetReceiver',
  ];

  bool get _isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  Future<void> syncAll({bool? privacyMaskedOverride}) async {
    if (!_isAndroid) return;
    try {
      final settings = await db.getSettings();
      final wallets = await db.getActiveWallets();
      final txs = await db.getAllTransactions();
      final budgets = await db.getAllBudgets();
      final rules = await db.getAllRecurringRules();
      final piggies = await db.getAllPiggyBanks();
      final allocations = await db.getAllPiggyAllocations();
      final templates = await db.getAllTemplates();

      final totalBalance =
          wallets.fold<int>(0, (acc, w) => acc + w.balanceCentavos);
      final totalReserved = PiggyBankEngine.totalReserved(allocations);
      final spendableBalance = totalBalance - totalReserved;

      final safe = ProjectionEngine.computeSafeToSpend(
        now: DateTime.now(),
        spendableBalanceCentavos: spendableBalance,
        transactions: txs,
        budgets: budgets,
        recurringRules: rules,
        paydayMode: settings.paydayMode,
        resetDay: settings.paydayResetDay,
      );

      final summaries = PiggyBankEngine.summarize(piggies, allocations);
      PiggyBankSummary? pinned;
      for (final s in summaries) {
        if (s.bank.isPinnedWidget) {
          pinned = s;
          break;
        }
      }
      pinned ??= summaries.isNotEmpty ? summaries.first : null;

      final preset = accentPresetByKey(settings.accentKey);
      final accentHex =
          '#${(preset.darkColor.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

      final snapshot = {
        'updatedAt': DateTime.now().toIso8601String(),
        'accentHex': accentHex,
        'privacyMasked': privacyMaskedOverride ?? settings.privacyMaskDefault,
        'totalBalanceFormatted': MoneyFormatter.format(
          totalBalance,
          symbol: settings.currencySymbol,
          trimZeroDecimals: true,
        ),
        'spendableFormatted': MoneyFormatter.format(
          spendableBalance,
          symbol: settings.currencySymbol,
          trimZeroDecimals: true,
        ),
        'reservedFormatted': MoneyFormatter.format(
          totalReserved,
          symbol: settings.currencySymbol,
          trimZeroDecimals: true,
        ),
        'wallets': wallets.take(4).map((w) {
          return {
            'id': w.id,
            'name': w.name,
            'colorHex': w.colorHex,
            'balanceFormatted': MoneyFormatter.format(
              w.balanceCentavos,
              symbol: settings.currencySymbol,
              trimZeroDecimals: true,
            ),
          };
        }).toList(),
        'safeToSpend': {
          'dailyFormatted': MoneyFormatter.format(
            safe.dailySafeCentavos,
            symbol: settings.currencySymbol,
            trimZeroDecimals: true,
          ),
          'daysRemaining': safe.cycle.daysRemaining,
          'cycleLabel': safe.cycle.label,
          'progress': safe.progressRatio,
          'isOverBudget': safe.isOverBudget,
        },
        'pinnedPiggy': pinned == null
            ? null
            : {
                'id': pinned.bank.id,
                'name': pinned.bank.name,
                'colorHex': pinned.bank.colorHex,
                'savedFormatted': MoneyFormatter.format(
                  pinned.savedCentavos,
                  symbol: settings.currencySymbol,
                  trimZeroDecimals: true,
                ),
                'targetFormatted': MoneyFormatter.format(
                  pinned.bank.targetCentavos,
                  symbol: settings.currencySymbol,
                  trimZeroDecimals: true,
                ),
                'progress': pinned.progressRatio,
                'percent': (pinned.progressRatio * 100).round(),
              },
        'topTemplates': templates.take(2).map((t) {
          return {
            'id': t.id,
            'name': t.name,
            'type': t.type,
            'amountFormatted': MoneyFormatter.format(
              t.amountCentavos,
              symbol: settings.currencySymbol,
              trimZeroDecimals: true,
            ),
          };
        }).toList(),
      };

      await HomeWidget.saveWidgetData<String>(
        snapshotKey,
        jsonEncode(snapshot),
      );
      for (final qualifiedName in androidReceivers) {
        await HomeWidget.updateWidget(qualifiedAndroidName: qualifiedName);
      }
    } catch (e) {
      debugPrint('WidgetSyncService skipped: $e');
    }
  }
}
