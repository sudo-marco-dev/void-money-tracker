import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../data/db/app_database.dart';
import '../../domain/money_formatter.dart';
import '../../domain/piggy_bank_engine.dart';
import '../../providers/app_providers.dart';
import '../../theme/void_theme.dart';
import '../../ui/components/void_components.dart';
import '../../ui/icons/void_icons.dart';

class VaultTab extends ConsumerStatefulWidget {
  const VaultTab({super.key});

  @override
  ConsumerState<VaultTab> createState() => _VaultTabState();
}

class _VaultTabState extends ConsumerState<VaultTab> {
  int _section = 0; // 0 = Piggy Banks, 1 = Utang / Debts
  String _debtFilter = 'owed_to_me';

  @override
  Widget build(BuildContext context) {
    final vc = context.vc;
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          titleSpacing: 18,
          title: Text('Vault', style: Theme.of(context).textTheme.titleLarge),
          actions: [
            TextButton.icon(
              onPressed: () {
                if (_section == 0) {
                  _showCreatePiggySheet(context);
                } else {
                  _showCreateDebtSheet(context);
                }
              },
              icon: const Icon(LucideIcons.plus, size: 15),
              label: Text(_section == 0 ? 'Piggy bank' : 'Add utang'),
              style: TextButton.styleFrom(foregroundColor: vc.accent),
            ),
            const SizedBox(width: 8),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
          sliver: SliverList.list(
            children: [
              VoidSegmentedControl<int>(
                value: _section,
                options: const [
                  (value: 0, label: 'Piggy banks'),
                  (value: 1, label: 'Utang & debts'),
                ],
                onChanged: (v) => setState(() => _section = v),
              ),
              const SizedBox(height: 16),
              if (_section == 0) _buildPiggyBanks(context),
              if (_section == 1) _buildDebts(context),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPiggyBanks(BuildContext context) {
    final vc = context.vc;
    final masked = ref.watch(privacyMaskedProvider);
    final summaries = ref.watch(piggySummariesProvider);
    final wallets = ref.watch(walletsStreamProvider).valueOrNull ?? const [];
    final walletMap = {for (final w in wallets) w.id: w};
    final metrics = ref.watch(portfolioMetricsProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        VoidCard(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total earmarked',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    const SizedBox(height: 4),
                    AmountText(
                      metrics.totalReservedCentavos,
                      trimZeroDecimals: true,
                      masked: masked,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Spendable left',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  const SizedBox(height: 4),
                  AmountText(
                    metrics.spendableBalanceCentavos,
                    trimZeroDecimals: true,
                    masked: masked,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(color: vc.accent),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        if (summaries.isEmpty)
          VoidEmptyState(
            icon: LucideIcons.piggyBank,
            title: 'No piggy banks yet',
            subtitle:
                'Reserve funds inside Cash, GCash, or SeaBank for an emergency fund, trip, or gadget without distorting real wallet balances.',
            actionLabel: 'Create piggy bank',
            onAction: () => _showCreatePiggySheet(context),
          )
        else
          ...summaries.map((item) {
            final bank = item.bank;
            final color = VoidIcons.parseHex(bank.colorHex);
            final pct = (item.progressRatio * 100).round();

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: VoidCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Icon(
                            VoidIcons.byKey(bank.iconKey),
                            size: 19,
                            color: color,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      bank.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                  ),
                                  if (bank.isCompleted) ...[
                                    const SizedBox(width: 6),
                                    Icon(
                                      LucideIcons.circleCheck,
                                      size: 15,
                                      color: vc.income,
                                    ),
                                  ],
                                ],
                              ),
                              Text(
                                bank.targetDate != null
                                    ? 'Target ${DateFormat('MMM d, yyyy').format(bank.targetDate!)}'
                                    : '$pct% of goal',
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: bank.isPinnedWidget
                              ? 'Pinned to Android widget'
                              : 'Pin to Android widget',
                          onPressed: () async {
                            await ref
                                .read(databaseProvider)
                                .pinPiggyBankForWidget(bank.id);
                            await ref.read(widgetSyncProvider).syncAll();
                            if (context.mounted) {
                              showVoidToast(
                                context,
                                'Pinned "${bank.name}" to Piggy Bank home widget.',
                              );
                            }
                          },
                          icon: Icon(
                            LucideIcons.pin,
                            size: 17,
                            color: bank.isPinnedWidget
                                ? vc.accent
                                : vc.textMuted,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AmountText(
                          item.savedCentavos,
                          trimZeroDecimals: true,
                          masked: masked,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        Text(
                          'of ${MoneyFormatter.format(bank.targetCentavos, trimZeroDecimals: true, masked: masked)}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    VoidProgressBar(value: item.progressRatio, color: color),

                    if (item.allocations.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: item.allocations.map((alloc) {
                          final w = walletMap[alloc.walletId];
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: vc.surfaceElevated,
                              borderRadius: BorderRadius.circular(99),
                              border: Border.all(color: vc.border),
                            ),
                            child: Text(
                              '${w?.name ?? 'Wallet'} · ${MoneyFormatter.format(alloc.amountCentavos, trimZeroDecimals: true, masked: masked)}',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: vc.textPrimary,
                                  ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],

                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () => _showTopUpSheet(context, item),
                            icon: const Icon(LucideIcons.plus, size: 15),
                            label: const Text('Top up'),
                            style: FilledButton.styleFrom(
                              minimumSize: const Size(0, 40),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: item.savedCentavos > 0
                                ? () => _showWithdrawSheet(context, item)
                                : null,
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(0, 40),
                            ),
                            child: const Text('Withdraw'),
                          ),
                        ),
                        const SizedBox(width: 6),
                        IconButton(
                          tooltip: 'More actions',
                          onPressed: () => _showPiggyMenu(context, item),
                          icon: Icon(
                            LucideIcons.ellipsisVertical,
                            size: 18,
                            color: vc.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }

  Widget _buildDebts(BuildContext context) {
    final vc = context.vc;
    final masked = ref.watch(privacyMaskedProvider);
    final allDebts = ref.watch(debtsStreamProvider).valueOrNull ?? const [];
    final filtered =
        allDebts.where((d) => d.direction == _debtFilter).toList();

    final owedToMeTotal = allDebts
        .where((d) => d.direction == 'owed_to_me' && !d.isSettled)
        .fold<int>(0, (acc, d) => acc + d.remainingCentavos);
    final iOweTotal = allDebts
        .where((d) => d.direction == 'i_owe' && !d.isSettled)
        .fold<int>(0, (acc, d) => acc + d.remainingCentavos);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        VoidCard(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Owed to me',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    const SizedBox(height: 4),
                    AmountText(
                      owedToMeTotal,
                      trimZeroDecimals: true,
                      masked: masked,
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(color: vc.income),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'I owe',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    const SizedBox(height: 4),
                    AmountText(
                      iOweTotal,
                      trimZeroDecimals: true,
                      masked: masked,
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(color: vc.expense),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        VoidSegmentedControl<String>(
          value: _debtFilter,
          options: const [
            (value: 'owed_to_me', label: 'Owed to me'),
            (value: 'i_owe', label: 'I owe'),
          ],
          onChanged: (v) => setState(() => _debtFilter = v),
        ),
        const SizedBox(height: 14),
        if (filtered.isEmpty)
          VoidEmptyState(
            icon: LucideIcons.handshake,
            title: _debtFilter == 'owed_to_me'
                ? 'Nobody owes you right now'
                : 'No unpaid debts',
            subtitle:
                'Track split bills, lent cash, or repayments directly against Cash or GCash.',
            actionLabel: 'Add utang record',
            onAction: () => _showCreateDebtSheet(context),
          )
        else
          ...filtered.map((debt) {
            final paid = debt.principalCentavos - debt.remainingCentavos;
            final ratio = debt.principalCentavos <= 0
                ? 1.0
                : (paid / debt.principalCentavos).clamp(0.0, 1.0);
            final accent =
                debt.direction == 'owed_to_me' ? vc.income : vc.expense;

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: VoidCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                debt.personName,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              if (debt.note.isNotEmpty || debt.dueDate != null)
                                Text(
                                  [
                                    if (debt.note.isNotEmpty) debt.note,
                                    if (debt.dueDate != null)
                                      'Due ${DateFormat('MMM d').format(debt.dueDate!)}',
                                  ].join(' · '),
                                  style:
                                      Theme.of(context).textTheme.labelMedium,
                                ),
                            ],
                          ),
                        ),
                        AmountText(
                          debt.remainingCentavos,
                          trimZeroDecimals: true,
                          masked: masked,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(
                                color: debt.isSettled ? vc.textMuted : accent,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    VoidProgressBar(value: ratio, color: accent),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            debt.isSettled
                                ? 'Settled'
                                : 'Paid ${MoneyFormatter.format(paid, trimZeroDecimals: true, masked: masked)} of ${MoneyFormatter.format(debt.principalCentavos, trimZeroDecimals: true, masked: masked)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (!debt.isSettled)
                              OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  minimumSize: const Size(0, 34),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                ),
                                onPressed: () =>
                                    _showRepaymentSheet(context, debt),
                                child: const Text('Pay'),
                              ),
                            IconButton(
                              onPressed: () async {
                                await ref
                                    .read(databaseProvider)
                                    .deleteDebt(debt.id);
                              },
                              icon: Icon(
                                LucideIcons.trash2,
                                size: 16,
                                color: vc.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }

  Future<void> _showCreatePiggySheet(BuildContext context) async {
    final nameCtrl = TextEditingController();
    final targetCtrl = TextEditingController();
    var iconKey = VoidIcons.piggyIconKeys.first;
    var colorHex = '#10B981';
    DateTime? targetDate;

    const palette = [
      '#10B981',
      '#38BDF8',
      '#F59E0B',
      '#EC4899',
      '#8B5CF6',
      '#F97316',
    ];

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => Padding(
          padding: EdgeInsets.fromLTRB(
            18,
            16,
            18,
            MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('New piggy bank',
                    style: Theme.of(ctx).textTheme.titleLarge),
                const SizedBox(height: 12),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Goal name',
                    hintText: 'e.g. Emergency Fund, Japan Trip, New Phone',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: targetCtrl,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    prefixText: '₱ ',
                    labelText: 'Target amount',
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: VoidIcons.piggyIconKeys.map((k) {
                    final active = k == iconKey;
                    return InkWell(
                      onTap: () => setS(() => iconKey = k),
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: active
                              ? ctx.vc.accent.withValues(alpha: 0.16)
                              : ctx.vc.surfaceElevated,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: active ? ctx.vc.accent : ctx.vc.border,
                          ),
                        ),
                        child: Icon(
                          VoidIcons.byKey(k),
                          size: 18,
                          color: active ? ctx.vc.accent : ctx.vc.textSecondary,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    ...palette.map((hex) {
                      final active = hex == colorHex;
                      return GestureDetector(
                        onTap: () => setS(() => colorHex = hex),
                        child: Container(
                          margin: const EdgeInsets.only(right: 10),
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: VoidIcons.parseHex(hex),
                            shape: BoxShape.circle,
                            border: active
                                ? Border.all(
                                    color: ctx.vc.textPrimary, width: 2.5)
                                : null,
                          ),
                        ),
                      );
                    }),
                    const Spacer(),
                    TextButton.icon(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: ctx,
                          initialDate:
                              DateTime.now().add(const Duration(days: 90)),
                          firstDate: DateTime.now(),
                          lastDate:
                              DateTime.now().add(const Duration(days: 3650)),
                        );
                        if (picked != null) setS(() => targetDate = picked);
                      },
                      icon: const Icon(LucideIcons.calendar, size: 15),
                      label: Text(
                        targetDate == null
                            ? 'Target date'
                            : DateFormat('MMM d, y').format(targetDate!),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () async {
                    final target =
                        MoneyFormatter.parsePesosToCentavos(targetCtrl.text) ??
                            0;
                    if (nameCtrl.text.trim().isEmpty || target <= 0) return;
                    await ref.read(piggyEngineProvider).createPiggyBank(
                          name: nameCtrl.text.trim(),
                          targetCentavos: target,
                          iconKey: iconKey,
                          colorHex: colorHex,
                          targetDate: targetDate,
                        );
                    await ref.read(widgetSyncProvider).syncAll();
                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                  child: const Text('Create piggy bank'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    nameCtrl.dispose();
    targetCtrl.dispose();
  }

  Future<void> _showTopUpSheet(
    BuildContext context,
    PiggyBankSummary summary,
  ) async {
    final wallets = ref.read(walletsStreamProvider).valueOrNull ?? const [];
    final allocs =
        ref.read(piggyAllocationsStreamProvider).valueOrNull ?? const [];
    if (wallets.isEmpty) return;

    var selectedWalletId = wallets.first.id;
    final amtCtrl = TextEditingController();
    final noteCtrl = TextEditingController();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) {
          final wallet = wallets.firstWhere((w) => w.id == selectedWalletId);
          final spendable = PiggyBankEngine.spendableForWallet(wallet, allocs);
          return Padding(
            padding: EdgeInsets.fromLTRB(
              18,
              16,
              18,
              MediaQuery.of(ctx).viewInsets.bottom + 20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Top up "${summary.bank.name}"',
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                const SizedBox(height: 6),
                Text(
                  'Earmark funds from a real wallet. Wallet balance stays accurate while Spendable decreases.',
                  style: Theme.of(ctx).textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int>(
                  value: selectedWalletId,
                  decoration: const InputDecoration(labelText: 'Source wallet'),
                  items: wallets.map((w) {
                    final sp = PiggyBankEngine.spendableForWallet(w, allocs);
                    return DropdownMenuItem(
                      value: w.id,
                      child: Text(
                        '${w.name} (${MoneyFormatter.format(sp, trimZeroDecimals: true)} spendable)',
                      ),
                    );
                  }).toList(),
                  onChanged: (v) {
                    if (v != null) setS(() => selectedWalletId = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: amtCtrl,
                  autofocus: true,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    prefixText: '₱ ',
                    labelText: 'Amount to reserve',
                    helperText:
                        'Available in ${wallet.name}: ${MoneyFormatter.format(spendable, trimZeroDecimals: true)}',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: noteCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Note (optional)',
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () async {
                    final amt =
                        MoneyFormatter.parsePesosToCentavos(amtCtrl.text) ?? 0;
                    try {
                      await ref.read(piggyEngineProvider).topUp(
                            piggyBankId: summary.bank.id,
                            walletId: selectedWalletId,
                            amountCentavos: amt,
                            note: noteCtrl.text.trim(),
                          );
                      await ref.read(widgetSyncProvider).syncAll();
                      if (ctx.mounted) {
                        Navigator.pop(ctx);
                        showVoidToast(
                          context,
                          'Earmarked ${MoneyFormatter.format(amt, trimZeroDecimals: true)} from ${wallet.name}.',
                        );
                      }
                    } catch (e) {
                      if (ctx.mounted) {
                        showVoidToast(ctx, e.toString(), isError: true);
                      }
                    }
                  },
                  child: const Text('Reserve into piggy bank'),
                ),
              ],
            ),
          );
        },
      ),
    );
    amtCtrl.dispose();
    noteCtrl.dispose();
  }

  Future<void> _showWithdrawSheet(
    BuildContext context,
    PiggyBankSummary summary,
  ) async {
    final wallets = ref.read(walletsStreamProvider).valueOrNull ?? const [];
    final walletMap = {for (final w in wallets) w.id: w};
    if (summary.allocations.isEmpty) return;

    var selectedWalletId = summary.allocations.first.walletId;
    final amtCtrl = TextEditingController();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) {
          final alloc = summary.allocations
              .firstWhere((a) => a.walletId == selectedWalletId);
          return Padding(
            padding: EdgeInsets.fromLTRB(
              18,
              16,
              18,
              MediaQuery.of(ctx).viewInsets.bottom + 20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Withdraw from "${summary.bank.name}"',
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int>(
                  value: selectedWalletId,
                  decoration:
                      const InputDecoration(labelText: 'Release back to wallet'),
                  items: summary.allocations.map((a) {
                    final wName = walletMap[a.walletId]?.name ?? 'Wallet';
                    return DropdownMenuItem(
                      value: a.walletId,
                      child: Text(
                        '$wName (${MoneyFormatter.format(a.amountCentavos, trimZeroDecimals: true)} reserved)',
                      ),
                    );
                  }).toList(),
                  onChanged: (v) {
                    if (v != null) setS(() => selectedWalletId = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: amtCtrl,
                  autofocus: true,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    prefixText: '₱ ',
                    labelText: 'Amount to release',
                    helperText:
                        'Max: ${MoneyFormatter.format(alloc.amountCentavos, trimZeroDecimals: true)}',
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () async {
                    final amt =
                        MoneyFormatter.parsePesosToCentavos(amtCtrl.text) ?? 0;
                    try {
                      await ref.read(piggyEngineProvider).withdraw(
                            piggyBankId: summary.bank.id,
                            walletId: selectedWalletId,
                            amountCentavos: amt,
                            note: 'Withdrawn to spendable',
                          );
                      await ref.read(widgetSyncProvider).syncAll();
                      if (ctx.mounted) {
                        Navigator.pop(ctx);
                        showVoidToast(
                          context,
                          'Released ${MoneyFormatter.format(amt, trimZeroDecimals: true)} back to spendable.',
                        );
                      }
                    } catch (e) {
                      if (ctx.mounted) {
                        showVoidToast(ctx, e.toString(), isError: true);
                      }
                    }
                  },
                  child: const Text('Release to spendable'),
                ),
              ],
            ),
          );
        },
      ),
    );
    amtCtrl.dispose();
  }

  Future<void> _showPiggyMenu(
    BuildContext context,
    PiggyBankSummary summary,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (summary.savedCentavos > 0)
              ListTile(
                leading: const Icon(LucideIcons.hammer),
                title: const Text('Break piggy bank (release all funds)'),
                onTap: () async {
                  final released = await ref
                      .read(piggyEngineProvider)
                      .breakPiggyBank(summary.bank.id);
                  await ref.read(widgetSyncProvider).syncAll();
                  if (ctx.mounted) {
                    Navigator.pop(ctx);
                    showVoidToast(
                      context,
                      'Released ${MoneyFormatter.format(released, trimZeroDecimals: true)} back to spendable.',
                    );
                  }
                },
              ),
            ListTile(
              leading: Icon(LucideIcons.trash2, color: ctx.vc.expense),
              title: Text(
                'Delete piggy bank',
                style: TextStyle(color: ctx.vc.expense),
              ),
              onTap: () async {
                await ref
                    .read(piggyEngineProvider)
                    .deletePiggyBank(summary.bank.id);
                await ref.read(widgetSyncProvider).syncAll();
                if (ctx.mounted) Navigator.pop(ctx);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showCreateDebtSheet(BuildContext context) async {
    final personCtrl = TextEditingController();
    final amtCtrl = TextEditingController();
    final noteCtrl = TextEditingController();
    var direction = _debtFilter;
    DateTime? dueDate;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => Padding(
          padding: EdgeInsets.fromLTRB(
            18,
            16,
            18,
            MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Add utang / debt',
                  style: Theme.of(ctx).textTheme.titleLarge),
              const SizedBox(height: 12),
              VoidSegmentedControl<String>(
                value: direction,
                options: const [
                  (value: 'owed_to_me', label: 'Owed to me'),
                  (value: 'i_owe', label: 'I owe'),
                ],
                onChanged: (v) => setS(() => direction = v),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: personCtrl,
                decoration: const InputDecoration(
                  labelText: 'Person',
                  hintText: 'e.g. Marco, Ate, Office Split',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: amtCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  prefixText: '₱ ',
                  labelText: 'Amount',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: noteCtrl,
                decoration: const InputDecoration(
                  labelText: 'Reason / note (optional)',
                  hintText: 'e.g. Dinner split, GCash lend',
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: ctx,
                      initialDate: DateTime.now().add(const Duration(days: 7)),
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 730)),
                    );
                    if (picked != null) setS(() => dueDate = picked);
                  },
                  icon: const Icon(LucideIcons.calendar, size: 15),
                  label: Text(
                    dueDate == null
                        ? 'Add due date (optional)'
                        : 'Due ${DateFormat('MMM d, y').format(dueDate!)}',
                  ),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () async {
                  final amt =
                      MoneyFormatter.parsePesosToCentavos(amtCtrl.text) ?? 0;
                  if (personCtrl.text.trim().isEmpty || amt <= 0) return;
                  await ref.read(databaseProvider).insertDebt(
                        DebtsCompanion.insert(
                          personName: personCtrl.text.trim(),
                          direction: direction,
                          principalCentavos: amt,
                          remainingCentavos: amt,
                          dueDate: Value(dueDate),
                          note: Value(noteCtrl.text.trim()),
                        ),
                      );
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: const Text('Save utang'),
              ),
            ],
          ),
        ),
      ),
    );
    personCtrl.dispose();
    amtCtrl.dispose();
    noteCtrl.dispose();
  }

  Future<void> _showRepaymentSheet(BuildContext context, Debt debt) async {
    final wallets = ref.read(walletsStreamProvider).valueOrNull ?? const [];
    if (wallets.isEmpty) return;

    var selectedWalletId = wallets.first.id;
    final amtCtrl = TextEditingController(
      text: (debt.remainingCentavos / 100.0).toStringAsFixed(
        debt.remainingCentavos % 100 == 0 ? 0 : 2,
      ),
    );

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => Padding(
          padding: EdgeInsets.fromLTRB(
            18,
            16,
            18,
            MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                debt.direction == 'owed_to_me'
                    ? 'Receive from ${debt.personName}'
                    : 'Repay ${debt.personName}',
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                value: selectedWalletId,
                decoration: InputDecoration(
                  labelText: debt.direction == 'owed_to_me'
                      ? 'Credit wallet'
                      : 'Pay from wallet',
                ),
                items: wallets
                    .map((w) => DropdownMenuItem(
                          value: w.id,
                          child: Text(w.name),
                        ))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setS(() => selectedWalletId = v);
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: amtCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  prefixText: '₱ ',
                  labelText: 'Repayment amount',
                  helperText:
                      'Remaining: ${MoneyFormatter.format(debt.remainingCentavos, trimZeroDecimals: true)}',
                ),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () async {
                  final amt =
                      MoneyFormatter.parsePesosToCentavos(amtCtrl.text) ?? 0;
                  try {
                    await ref.read(ledgerServiceProvider).recordDebtRepayment(
                          debtId: debt.id,
                          walletId: selectedWalletId,
                          amountCentavos: amt,
                        );
                    await ref.read(widgetSyncProvider).syncAll();
                    if (ctx.mounted) {
                      Navigator.pop(ctx);
                      showVoidToast(
                        context,
                        'Recorded ${MoneyFormatter.format(amt, trimZeroDecimals: true)} repayment.',
                      );
                    }
                  } catch (e) {
                    if (ctx.mounted) {
                      showVoidToast(ctx, e.toString(), isError: true);
                    }
                  }
                },
                child: const Text('Confirm payment'),
              ),
            ],
          ),
        ),
      ),
    );
    amtCtrl.dispose();
  }
}
