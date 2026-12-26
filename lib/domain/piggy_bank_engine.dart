import 'package:drift/drift.dart';

import '../data/db/app_database.dart';

class PiggyBankException implements Exception {
  PiggyBankException(this.message);
  final String message;

  @override
  String toString() => message;
}

class PiggyBankSummary {
  const PiggyBankSummary({
    required this.bank,
    required this.savedCentavos,
    required this.allocations,
  });

  final PiggyBank bank;
  final int savedCentavos;
  final List<PiggyAllocation> allocations;

  double get progressRatio {
    if (bank.targetCentavos <= 0) return 0;
    return (savedCentavos / bank.targetCentavos).clamp(0.0, 1.0);
  }

  int get remainingCentavos =>
      (bank.targetCentavos - savedCentavos).clamp(0, bank.targetCentavos);
}

/// Manages Virtual Earmark Piggy Banks linked to real Cash/GCash/Bank wallets.
/// Real wallet balances remain truthful; spendable balance subtracts earmarks.
class PiggyBankEngine {
  PiggyBankEngine(this.db);

  final AppDatabase db;

  static int reservedForWallet(
    int walletId,
    List<PiggyAllocation> allocations,
  ) {
    var sum = 0;
    for (final a in allocations) {
      if (a.walletId == walletId) {
        sum += a.amountCentavos;
      }
    }
    return sum;
  }

  static int totalReserved(List<PiggyAllocation> allocations) {
    var sum = 0;
    for (final a in allocations) {
      sum += a.amountCentavos;
    }
    return sum;
  }

  static int spendableForWallet(
    Wallet wallet,
    List<PiggyAllocation> allocations,
  ) {
    return wallet.balanceCentavos - reservedForWallet(wallet.id, allocations);
  }

  static List<PiggyBankSummary> summarize(
    List<PiggyBank> banks,
    List<PiggyAllocation> allocations,
  ) {
    final byBank = <int, List<PiggyAllocation>>{};
    for (final a in allocations) {
      if (a.amountCentavos <= 0) continue;
      byBank.putIfAbsent(a.piggyBankId, () => []).add(a);
    }
    return banks.map((b) {
      final list = byBank[b.id] ?? const <PiggyAllocation>[];
      final saved = list.fold<int>(0, (acc, e) => acc + e.amountCentavos);
      return PiggyBankSummary(
        bank: b,
        savedCentavos: saved,
        allocations: list,
      );
    }).toList();
  }

  Future<int> createPiggyBank({
    required String name,
    required int targetCentavos,
    String iconKey = 'piggy_bank',
    String colorHex = '#10B981',
    DateTime? targetDate,
    bool pinToWidget = false,
  }) async {
    if (targetCentavos <= 0) {
      throw PiggyBankException('Target amount must be greater than ₱0.');
    }
    final existing = await db.getAllPiggyBanks();
    final shouldPin = pinToWidget || existing.isEmpty;
    final id = await db.insertPiggyBank(
      PiggyBanksCompanion.insert(
        name: name.trim(),
        targetCentavos: targetCentavos,
        iconKey: Value(iconKey),
        colorHex: Value(colorHex),
        targetDate: Value(targetDate),
        isPinnedWidget: Value(shouldPin),
        sortOrder: Value(existing.length),
      ),
    );
    if (shouldPin && existing.isNotEmpty) {
      await db.pinPiggyBankForWidget(id);
    }
    return id;
  }

  /// Reserves [amountCentavos] from [walletId] into [piggyBankId].
  /// Guards that [amountCentavos] does not exceed wallet's current spendable balance.
  Future<void> topUp({
    required int piggyBankId,
    required int walletId,
    required int amountCentavos,
    String note = '',
  }) async {
    if (amountCentavos <= 0) {
      throw PiggyBankException('Top-up amount must be greater than ₱0.');
    }

    await db.transaction(() async {
      final wallet = await db.getWalletById(walletId);
      if (wallet == null) {
        throw PiggyBankException('Selected wallet no longer exists.');
      }
      final allAllocations = await db.getAllPiggyAllocations();
      final spendable = spendableForWallet(wallet, allAllocations);
      if (amountCentavos > spendable) {
        throw PiggyBankException(
          'Only ₱${(spendable / 100).toStringAsFixed(2)} is spendable in ${wallet.name}.',
        );
      }

      final existing = await (db.select(db.piggyAllocations)
            ..where((t) =>
                t.piggyBankId.equals(piggyBankId) & t.walletId.equals(walletId)))
          .getSingleOrNull();

      if (existing == null) {
        await db.into(db.piggyAllocations).insert(
              PiggyAllocationsCompanion.insert(
                piggyBankId: piggyBankId,
                walletId: walletId,
                amountCentavos: Value(amountCentavos),
              ),
            );
      } else {
        await (db.update(db.piggyAllocations)
              ..where((t) => t.id.equals(existing.id)))
            .write(
          PiggyAllocationsCompanion(
            amountCentavos: Value(existing.amountCentavos + amountCentavos),
            updatedAt: Value(DateTime.now()),
          ),
        );
      }

      await db.into(db.piggyLedger).insert(
            PiggyLedgerCompanion.insert(
              piggyBankId: piggyBankId,
              walletId: walletId,
              deltaCentavos: amountCentavos,
              note: Value(note),
            ),
          );

      await _syncCompletionFlag(piggyBankId);
    });
  }

  /// Releases [amountCentavos] from [piggyBankId] back to [walletId]'s spendable balance.
  Future<void> withdraw({
    required int piggyBankId,
    required int walletId,
    required int amountCentavos,
    String note = '',
  }) async {
    if (amountCentavos <= 0) {
      throw PiggyBankException('Withdrawal amount must be greater than ₱0.');
    }

    await db.transaction(() async {
      final existing = await (db.select(db.piggyAllocations)
            ..where((t) =>
                t.piggyBankId.equals(piggyBankId) & t.walletId.equals(walletId)))
          .getSingleOrNull();

      if (existing == null || existing.amountCentavos < amountCentavos) {
        throw PiggyBankException(
          'Not enough reserved funds in this wallet to withdraw.',
        );
      }

      final nextAmount = existing.amountCentavos - amountCentavos;
      if (nextAmount == 0) {
        await (db.delete(db.piggyAllocations)
              ..where((t) => t.id.equals(existing.id)))
            .go();
      } else {
        await (db.update(db.piggyAllocations)
              ..where((t) => t.id.equals(existing.id)))
            .write(
          PiggyAllocationsCompanion(
            amountCentavos: Value(nextAmount),
            updatedAt: Value(DateTime.now()),
          ),
        );
      }

      await db.into(db.piggyLedger).insert(
            PiggyLedgerCompanion.insert(
              piggyBankId: piggyBankId,
              walletId: walletId,
              deltaCentavos: -amountCentavos,
              note: Value(note),
            ),
          );

      await _syncCompletionFlag(piggyBankId);
    });
  }

  /// Breaks a Piggy Bank, releasing every linked wallet's earmarked funds back to spendable.
  Future<int> breakPiggyBank(
    int piggyBankId, {
    String note = 'Released piggy bank',
  }) async {
    var releasedTotal = 0;
    await db.transaction(() async {
      final rows = await (db.select(db.piggyAllocations)
            ..where((t) => t.piggyBankId.equals(piggyBankId)))
          .get();
      for (final row in rows) {
        if (row.amountCentavos <= 0) continue;
        releasedTotal += row.amountCentavos;
        await db.into(db.piggyLedger).insert(
              PiggyLedgerCompanion.insert(
                piggyBankId: piggyBankId,
                walletId: row.walletId,
                deltaCentavos: -row.amountCentavos,
                note: Value(note),
              ),
            );
      }
      await (db.delete(db.piggyAllocations)
            ..where((t) => t.piggyBankId.equals(piggyBankId)))
          .go();
      await (db.update(db.piggyBanks)..where((t) => t.id.equals(piggyBankId)))
          .write(const PiggyBanksCompanion(isCompleted: Value(false)));
    });
    return releasedTotal;
  }

  Future<void> deletePiggyBank(int piggyBankId) async {
    await db.transaction(() async {
      await (db.delete(db.piggyAllocations)
            ..where((t) => t.piggyBankId.equals(piggyBankId)))
          .go();
      await (db.delete(db.piggyLedger)
            ..where((t) => t.piggyBankId.equals(piggyBankId)))
          .go();
      await (db.delete(db.piggyBanks)..where((t) => t.id.equals(piggyBankId)))
          .go();
    });
  }

  Future<void> _syncCompletionFlag(int piggyBankId) async {
    final bank = await (db.select(db.piggyBanks)
          ..where((t) => t.id.equals(piggyBankId)))
        .getSingleOrNull();
    if (bank == null) return;
    final rows = await (db.select(db.piggyAllocations)
          ..where((t) => t.piggyBankId.equals(piggyBankId)))
        .get();
    final saved = rows.fold<int>(0, (acc, e) => acc + e.amountCentavos);
    final completed = saved >= bank.targetCentavos;
    if (completed != bank.isCompleted) {
      await (db.update(db.piggyBanks)..where((t) => t.id.equals(piggyBankId)))
          .write(PiggyBanksCompanion(isCompleted: Value(completed)));
    }
  }
}
