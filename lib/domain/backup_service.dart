import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:intl/intl.dart';

import '../data/db/app_database.dart';
import 'money_formatter.dart';

class BackupException implements Exception {
  BackupException(this.message);
  final String message;

  @override
  String toString() => message;
}

class BackupService {
  BackupService(this.db);

  final AppDatabase db;

  static const int currentBackupSchema = 1;

  /// Exports the entire local Void Money database into a versioned JSON snapshot.
  Future<String> exportJson() async {
    final settings = await db.getSettings();
    final wallets = await db.getAllWallets();
    final categories = await db.getAllCategories();
    final transactions = await db.getAllTransactions();
    final templates = await db.getAllTemplates();
    final budgets = await db.getAllBudgets();
    final recurring = await db.getAllRecurringRules();
    final piggies = await db.getAllPiggyBanks();
    final allocations = await db.getAllPiggyAllocations();
    final piggyLedger = await db.getAllPiggyLedger();
    final debts = await db.getAllDebts();

    final payload = {
      'app': 'void_money',
      'schemaVersion': currentBackupSchema,
      'exportedAt': DateTime.now().toIso8601String(),
      'settings': {
        'currencyCode': settings.currencyCode,
        'currencySymbol': settings.currencySymbol,
        'themeMode': settings.themeMode,
        'accentKey': settings.accentKey,
        'paydayMode': settings.paydayMode,
        'paydayResetDay': settings.paydayResetDay,
        'privacyMaskDefault': settings.privacyMaskDefault,
        'onboardingComplete': settings.onboardingComplete,
      },
      'wallets': wallets
          .map((w) => {
                'id': w.id,
                'name': w.name,
                'presetType': w.presetType,
                'balanceCentavos': w.balanceCentavos,
                'colorHex': w.colorHex,
                'iconKey': w.iconKey,
                'isArchived': w.isArchived,
                'sortOrder': w.sortOrder,
                'createdAt': w.createdAt.toIso8601String(),
              })
          .toList(),
      'categories': categories
          .map((c) => {
                'id': c.id,
                'name': c.name,
                'type': c.type,
                'iconKey': c.iconKey,
                'colorHex': c.colorHex,
                'parentId': c.parentId,
                'isDefault': c.isDefault,
                'sortOrder': c.sortOrder,
              })
          .toList(),
      'transactions': transactions
          .map((t) => {
                'id': t.id,
                'type': t.type,
                'amountCentavos': t.amountCentavos,
                'feeCentavos': t.feeCentavos,
                'walletId': t.walletId,
                'toWalletId': t.toWalletId,
                'categoryId': t.categoryId,
                'note': t.note,
                'occurredAt': t.occurredAt.toIso8601String(),
                'recurringRuleId': t.recurringRuleId,
                'debtId': t.debtId,
                'createdAt': t.createdAt.toIso8601String(),
              })
          .toList(),
      'templates': templates
          .map((t) => {
                'id': t.id,
                'name': t.name,
                'type': t.type,
                'amountCentavos': t.amountCentavos,
                'feeCentavos': t.feeCentavos,
                'walletId': t.walletId,
                'toWalletId': t.toWalletId,
                'categoryId': t.categoryId,
                'note': t.note,
                'useCount': t.useCount,
              })
          .toList(),
      'budgets': budgets
          .map((b) => {
                'id': b.id,
                'name': b.name,
                'categoryId': b.categoryId,
                'limitCentavos': b.limitCentavos,
                'period': b.period,
                'resetDay': b.resetDay,
                'isActive': b.isActive,
              })
          .toList(),
      'recurringRules': recurring
          .map((r) => {
                'id': r.id,
                'name': r.name,
                'type': r.type,
                'amountCentavos': r.amountCentavos,
                'walletId': r.walletId,
                'toWalletId': r.toWalletId,
                'categoryId': r.categoryId,
                'cadence': r.cadence,
                'nextDueAt': r.nextDueAt.toIso8601String(),
                'autoPost': r.autoPost,
                'isActive': r.isActive,
                'note': r.note,
              })
          .toList(),
      'piggyBanks': piggies
          .map((p) => {
                'id': p.id,
                'name': p.name,
                'iconKey': p.iconKey,
                'colorHex': p.colorHex,
                'targetCentavos': p.targetCentavos,
                'targetDate': p.targetDate?.toIso8601String(),
                'isCompleted': p.isCompleted,
                'isPinnedWidget': p.isPinnedWidget,
                'sortOrder': p.sortOrder,
                'createdAt': p.createdAt.toIso8601String(),
              })
          .toList(),
      'piggyAllocations': allocations
          .map((a) => {
                'id': a.id,
                'piggyBankId': a.piggyBankId,
                'walletId': a.walletId,
                'amountCentavos': a.amountCentavos,
                'updatedAt': a.updatedAt.toIso8601String(),
              })
          .toList(),
      'piggyLedger': piggyLedger
          .map((l) => {
                'id': l.id,
                'piggyBankId': l.piggyBankId,
                'walletId': l.walletId,
                'deltaCentavos': l.deltaCentavos,
                'note': l.note,
                'occurredAt': l.occurredAt.toIso8601String(),
              })
          .toList(),
      'debts': debts
          .map((d) => {
                'id': d.id,
                'personName': d.personName,
                'direction': d.direction,
                'principalCentavos': d.principalCentavos,
                'remainingCentavos': d.remainingCentavos,
                'dueDate': d.dueDate?.toIso8601String(),
                'note': d.note,
                'isSettled': d.isSettled,
                'createdAt': d.createdAt.toIso8601String(),
              })
          .toList(),
    };

    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  /// Validates and restores a Void Money JSON backup atomically.
  Future<void> restoreJson(String rawJson) async {
    final dynamic decoded;
    try {
      decoded = jsonDecode(rawJson);
    } catch (_) {
      throw BackupException('Invalid JSON file.');
    }
    if (decoded is! Map<String, dynamic> || decoded['app'] != 'void_money') {
      throw BackupException('This file is not a valid Void Money backup.');
    }
    final schema = decoded['schemaVersion'];
    if (schema is! int || schema > currentBackupSchema) {
      throw BackupException('Unsupported backup version: $schema');
    }

    await db.transaction(() async {
      // Clear child tables before parent tables to honor FK constraints.
      await db.delete(db.piggyLedger).go();
      await db.delete(db.piggyAllocations).go();
      await db.delete(db.piggyBanks).go();
      await db.delete(db.transactions).go();
      await db.delete(db.templates).go();
      await db.delete(db.budgets).go();
      await db.delete(db.recurringRules).go();
      await db.delete(db.debts).go();
      await db.delete(db.categories).go();
      await db.delete(db.wallets).go();

      for (final w in (decoded['wallets'] as List? ?? const [])) {
        final m = Map<String, dynamic>.from(w as Map);
        await db.into(db.wallets).insert(
              WalletsCompanion(
                id: Value(m['id'] as int),
                name: Value(m['name'] as String),
                presetType: Value((m['presetType'] as String?) ?? 'custom'),
                balanceCentavos: Value((m['balanceCentavos'] as int?) ?? 0),
                colorHex: Value((m['colorHex'] as String?) ?? '#10B981'),
                iconKey: Value((m['iconKey'] as String?) ?? 'wallet'),
                isArchived: Value((m['isArchived'] as bool?) ?? false),
                sortOrder: Value((m['sortOrder'] as int?) ?? 0),
                createdAt: Value(
                  DateTime.tryParse((m['createdAt'] as String?) ?? '') ??
                      DateTime.now(),
                ),
              ),
            );
      }

      for (final c in (decoded['categories'] as List? ?? const [])) {
        final m = Map<String, dynamic>.from(c as Map);
        await db.into(db.categories).insert(
              CategoriesCompanion(
                id: Value(m['id'] as int),
                name: Value(m['name'] as String),
                type: Value(m['type'] as String),
                iconKey: Value((m['iconKey'] as String?) ?? 'tag'),
                colorHex: Value((m['colorHex'] as String?) ?? '#94A3B8'),
                parentId: Value(m['parentId'] as int?),
                isDefault: Value((m['isDefault'] as bool?) ?? false),
                sortOrder: Value((m['sortOrder'] as int?) ?? 0),
              ),
            );
      }

      for (final d in (decoded['debts'] as List? ?? const [])) {
        final m = Map<String, dynamic>.from(d as Map);
        await db.into(db.debts).insert(
              DebtsCompanion(
                id: Value(m['id'] as int),
                personName: Value(m['personName'] as String),
                direction: Value(m['direction'] as String),
                principalCentavos: Value(m['principalCentavos'] as int),
                remainingCentavos: Value(m['remainingCentavos'] as int),
                dueDate: Value(m['dueDate'] != null
                    ? DateTime.tryParse(m['dueDate'] as String)
                    : null),
                note: Value((m['note'] as String?) ?? ''),
                isSettled: Value((m['isSettled'] as bool?) ?? false),
                createdAt: Value(
                  DateTime.tryParse((m['createdAt'] as String?) ?? '') ??
                      DateTime.now(),
                ),
              ),
            );
      }

      for (final r in (decoded['recurringRules'] as List? ?? const [])) {
        final m = Map<String, dynamic>.from(r as Map);
        await db.into(db.recurringRules).insert(
              RecurringRulesCompanion(
                id: Value(m['id'] as int),
                name: Value(m['name'] as String),
                type: Value(m['type'] as String),
                amountCentavos: Value(m['amountCentavos'] as int),
                walletId: Value(m['walletId'] as int),
                toWalletId: Value(m['toWalletId'] as int?),
                categoryId: Value(m['categoryId'] as int?),
                cadence: Value((m['cadence'] as String?) ?? 'monthly'),
                nextDueAt: Value(DateTime.parse(m['nextDueAt'] as String)),
                autoPost: Value((m['autoPost'] as bool?) ?? false),
                isActive: Value((m['isActive'] as bool?) ?? true),
                note: Value((m['note'] as String?) ?? ''),
              ),
            );
      }

      for (final b in (decoded['budgets'] as List? ?? const [])) {
        final m = Map<String, dynamic>.from(b as Map);
        await db.into(db.budgets).insert(
              BudgetsCompanion(
                id: Value(m['id'] as int),
                name: Value(m['name'] as String),
                categoryId: Value(m['categoryId'] as int?),
                limitCentavos: Value(m['limitCentavos'] as int),
                period: Value((m['period'] as String?) ?? 'monthly'),
                resetDay: Value((m['resetDay'] as int?) ?? 1),
                isActive: Value((m['isActive'] as bool?) ?? true),
              ),
            );
      }

      for (final t in (decoded['templates'] as List? ?? const [])) {
        final m = Map<String, dynamic>.from(t as Map);
        await db.into(db.templates).insert(
              TemplatesCompanion(
                id: Value(m['id'] as int),
                name: Value(m['name'] as String),
                type: Value(m['type'] as String),
                amountCentavos: Value(m['amountCentavos'] as int),
                feeCentavos: Value((m['feeCentavos'] as int?) ?? 0),
                walletId: Value(m['walletId'] as int),
                toWalletId: Value(m['toWalletId'] as int?),
                categoryId: Value(m['categoryId'] as int?),
                note: Value((m['note'] as String?) ?? ''),
                useCount: Value((m['useCount'] as int?) ?? 0),
              ),
            );
      }

      for (final t in (decoded['transactions'] as List? ?? const [])) {
        final m = Map<String, dynamic>.from(t as Map);
        await db.into(db.transactions).insert(
              TransactionsCompanion(
                id: Value(m['id'] as int),
                type: Value(m['type'] as String),
                amountCentavos: Value(m['amountCentavos'] as int),
                feeCentavos: Value((m['feeCentavos'] as int?) ?? 0),
                walletId: Value(m['walletId'] as int),
                toWalletId: Value(m['toWalletId'] as int?),
                categoryId: Value(m['categoryId'] as int?),
                note: Value((m['note'] as String?) ?? ''),
                occurredAt: Value(DateTime.parse(m['occurredAt'] as String)),
                recurringRuleId: Value(m['recurringRuleId'] as int?),
                debtId: Value(m['debtId'] as int?),
                createdAt: Value(
                  DateTime.tryParse((m['createdAt'] as String?) ?? '') ??
                      DateTime.now(),
                ),
              ),
            );
      }

      for (final p in (decoded['piggyBanks'] as List? ?? const [])) {
        final m = Map<String, dynamic>.from(p as Map);
        await db.into(db.piggyBanks).insert(
              PiggyBanksCompanion(
                id: Value(m['id'] as int),
                name: Value(m['name'] as String),
                iconKey: Value((m['iconKey'] as String?) ?? 'piggy_bank'),
                colorHex: Value((m['colorHex'] as String?) ?? '#10B981'),
                targetCentavos: Value(m['targetCentavos'] as int),
                targetDate: Value(m['targetDate'] != null
                    ? DateTime.tryParse(m['targetDate'] as String)
                    : null),
                isCompleted: Value((m['isCompleted'] as bool?) ?? false),
                isPinnedWidget: Value((m['isPinnedWidget'] as bool?) ?? false),
                sortOrder: Value((m['sortOrder'] as int?) ?? 0),
                createdAt: Value(
                  DateTime.tryParse((m['createdAt'] as String?) ?? '') ??
                      DateTime.now(),
                ),
              ),
            );
      }

      for (final a in (decoded['piggyAllocations'] as List? ?? const [])) {
        final m = Map<String, dynamic>.from(a as Map);
        await db.into(db.piggyAllocations).insert(
              PiggyAllocationsCompanion(
                id: Value(m['id'] as int),
                piggyBankId: Value(m['piggyBankId'] as int),
                walletId: Value(m['walletId'] as int),
                amountCentavos: Value(m['amountCentavos'] as int),
                updatedAt: Value(
                  DateTime.tryParse((m['updatedAt'] as String?) ?? '') ??
                      DateTime.now(),
                ),
              ),
            );
      }

      for (final l in (decoded['piggyLedger'] as List? ?? const [])) {
        final m = Map<String, dynamic>.from(l as Map);
        await db.into(db.piggyLedger).insert(
              PiggyLedgerCompanion(
                id: Value(m['id'] as int),
                piggyBankId: Value(m['piggyBankId'] as int),
                walletId: Value(m['walletId'] as int),
                deltaCentavos: Value(m['deltaCentavos'] as int),
                note: Value((m['note'] as String?) ?? ''),
                occurredAt: Value(
                  DateTime.tryParse((m['occurredAt'] as String?) ?? '') ??
                      DateTime.now(),
                ),
              ),
            );
      }

      if (decoded['settings'] is Map) {
        final s = Map<String, dynamic>.from(decoded['settings'] as Map);
        await db.updateSettings(
          AppSettingsCompanion(
            currencyCode: Value((s['currencyCode'] as String?) ?? 'PHP'),
            currencySymbol: Value((s['currencySymbol'] as String?) ?? '₱'),
            themeMode: Value((s['themeMode'] as String?) ?? 'dark'),
            accentKey: Value((s['accentKey'] as String?) ?? 'emerald'),
            paydayMode: Value((s['paydayMode'] as String?) ?? 'monthly'),
            paydayResetDay: Value((s['paydayResetDay'] as int?) ?? 1),
            privacyMaskDefault:
                Value((s['privacyMaskDefault'] as bool?) ?? false),
            onboardingComplete: Value((s['onboardingComplete'] as bool?) ?? true),
          ),
        );
      }
    });
  }

  /// Exports all transactions in RFC-4180 CSV format.
  Future<String> exportCsv() async {
    final wallets = {for (final w in await db.getAllWallets()) w.id: w.name};
    final cats = {for (final c in await db.getAllCategories()) c.id: c.name};
    final txs = await db.getAllTransactions();
    final fmt = DateFormat('yyyy-MM-dd HH:mm');

    final lines = <String>[
      'Date,Type,Amount (PHP),Fee (PHP),Wallet,To Wallet,Category,Note',
    ];
    for (final tx in txs) {
      lines.add([
        _csvCell(fmt.format(tx.occurredAt)),
        _csvCell(tx.type),
        (tx.amountCentavos / 100.0).toStringAsFixed(2),
        (tx.feeCentavos / 100.0).toStringAsFixed(2),
        _csvCell(wallets[tx.walletId] ?? ''),
        _csvCell(tx.toWalletId != null ? (wallets[tx.toWalletId!] ?? '') : ''),
        _csvCell(tx.categoryId != null ? (cats[tx.categoryId!] ?? '') : ''),
        _csvCell(tx.note),
      ].join(','));
    }
    return lines.join('\n');
  }

  /// Generates a clean readable income & expense statement for a date range.
  Future<String> buildPeriodStatement(DateTime start, DateTime end) async {
    final txs = await db.getAllTransactions();
    final cats = {for (final c in await db.getAllCategories()) c.id: c.name};
    final fmt = DateFormat('MMM d, yyyy');

    var income = 0;
    var expense = 0;
    final byCat = <String, int>{};

    for (final tx in txs) {
      if (tx.occurredAt.isBefore(start) || !tx.occurredAt.isBefore(end)) {
        continue;
      }
      if (tx.type == 'income') {
        income += tx.amountCentavos;
      } else if (tx.type == 'expense') {
        final out = tx.amountCentavos + tx.feeCentavos;
        expense += out;
        final catName =
            tx.categoryId != null ? (cats[tx.categoryId!] ?? 'Other') : 'Other';
        byCat[catName] = (byCat[catName] ?? 0) + out;
      } else if (tx.type == 'transfer' && tx.feeCentavos > 0) {
        expense += tx.feeCentavos;
        byCat['Transfer Fees'] = (byCat['Transfer Fees'] ?? 0) + tx.feeCentavos;
      }
    }

    final sortedCats = byCat.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final buf = StringBuffer()
      ..writeln('VOID MONEY — STATEMENT')
      ..writeln(
        'Period: ${fmt.format(start)} to ${fmt.format(end.subtract(const Duration(days: 1)))}',
      )
      ..writeln('----------------------------------------')
      ..writeln('Total Income:   ${MoneyFormatter.format(income)}')
      ..writeln('Total Expense:  ${MoneyFormatter.format(expense)}')
      ..writeln('Net Cashflow:   ${MoneyFormatter.format(income - expense, showSign: true)}')
      ..writeln('')
      ..writeln('EXPENSES BY CATEGORY');

    for (final e in sortedCats) {
      buf.writeln('  ${e.key}: ${MoneyFormatter.format(e.value)}');
    }
    return buf.toString();
  }

  static String _csvCell(String raw) {
    if (raw.contains(',') || raw.contains('"') || raw.contains('\n')) {
      return '"${raw.replaceAll('"', '""')}"';
    }
    return raw;
  }
}
