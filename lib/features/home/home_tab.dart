import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../data/db/app_database.dart';
import '../../data/presets/ph_presets.dart';
import '../../domain/money_formatter.dart';
import '../../domain/piggy_bank_engine.dart';
import '../../domain/recurring_processor.dart';
import '../../providers/app_providers.dart';
import '../../theme/void_theme.dart';
import '../../ui/components/void_components.dart';
import '../../ui/icons/void_icons.dart';
import '../quick_add/quick_add_sheet.dart';
import '../settings/settings_screen.dart';

class HomeTab extends ConsumerWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vc = context.vc;
    final masked = ref.watch(privacyMaskedProvider);
    final metrics = ref.watch(portfolioMetricsProvider);
    final safe = ref.watch(safeToSpendProvider);
    final wallets = ref.watch(walletsStreamProvider).valueOrNull ?? const [];
    final allocations =
        ref.watch(piggyAllocationsStreamProvider).valueOrNull ?? const [];
    final categories =
        ref.watch(categoriesStreamProvider).valueOrNull ?? const [];
    final txs = ref.watch(transactionsStreamProvider).valueOrNull ?? const [];
    final rules =
        ref.watch(recurringRulesStreamProvider).valueOrNull ?? const [];

    final catMap = {for (final c in categories) c.id: c};
    final walletMap = {for (final w in wallets) w.id: w};

    final today = RecurringSchedule.dateOnly(DateTime.now());
    final dueSoon = RecurringSchedule.expandOccurrences(
      rules: rules,
      from: today,
      until: today.add(const Duration(days: 7)),
    ).take(4).toList();

    // Group recent transactions by date (up to 30 recent items on Home)
    final recentTxs = txs.take(30).toList();
    final grouped = <DateTime, List<Transaction>>{};
    for (final tx in recentTxs) {
      final key = RecurringSchedule.dateOnly(tx.occurredAt);
      grouped.putIfAbsent(key, () => []).add(tx);
    }
    final sortedDays = grouped.keys.toList()..sort((a, b) => b.compareTo(a));

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          titleSpacing: 18,
          title: Row(
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: vc.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: vc.border),
                ),
                child: Icon(
                  LucideIcons.walletMinimal,
                  size: 14,
                  color: vc.accent,
                ),
              ),
              const SizedBox(width: 9),
              Flexible(
                child: Text(
                  'Void Money',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: masked ? 'Show balances' : 'Hide balances',
              onPressed: () async {
                final next = !masked;
                ref.read(privacyMaskedProvider.notifier).state = next;
                await ref
                    .read(widgetSyncProvider)
                    .syncAll(privacyMaskedOverride: next);
              },
              icon: Icon(
                masked ? LucideIcons.eyeOff : LucideIcons.eye,
                size: 19,
                color: vc.textSecondary,
              ),
            ),
            IconButton(
              tooltip: 'Search transactions',
              onPressed: () => _openSearchSheet(context, ref),
              icon: Icon(
                LucideIcons.search,
                size: 19,
                color: vc.textSecondary,
              ),
            ),
            IconButton(
              tooltip: 'Settings & backup',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const SettingsScreen(),
                  ),
                );
              },
              icon: Icon(
                LucideIcons.settings2,
                size: 19,
                color: vc.textSecondary,
              ),
            ),
            const SizedBox(width: 6),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
          sliver: SliverList.list(
            children: [
              // Hero Balance Card
              VoidCard(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            'Total balance',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: vc.surfaceElevated,
                            borderRadius: BorderRadius.circular(99),
                            border: Border.all(color: vc.border),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Today ',
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                              AmountText(
                                metrics.todayNetCentavos,
                                showSign: true,
                                trimZeroDecimals: true,
                                masked: masked,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: metrics.todayNetCentavos > 0
                                      ? vc.income
                                      : metrics.todayNetCentavos < 0
                                          ? vc.expense
                                          : vc.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    AmountText(
                      metrics.totalBalanceCentavos,
                      masked: masked,
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    const SizedBox(height: 14),
                    Divider(height: 1, color: vc.border),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Spendable now',
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                              const SizedBox(height: 2),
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
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'In piggy banks',
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                              const SizedBox(height: 2),
                              AmountText(
                                metrics.totalReservedCentavos,
                                trimZeroDecimals: true,
                                masked: masked,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Wallets Header + Strip
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Wallets', style: Theme.of(context).textTheme.titleMedium),
                  TextButton.icon(
                    onPressed: () => _showAddWalletSheet(context, ref),
                    icon: const Icon(LucideIcons.plus, size: 15),
                    label: const Text('Add wallet'),
                    style: TextButton.styleFrom(
                      foregroundColor: vc.accent,
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 108,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: wallets.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (_, i) {
                    final w = wallets[i];
                    final reserved =
                        PiggyBankEngine.reservedForWallet(w.id, allocations);
                    final dotColor = VoidIcons.parseHex(w.colorHex);
                    return SizedBox(
                      width: 152,
                      child: VoidCard(
                        padding: const EdgeInsets.all(13),
                        onTap: () => _showEditWalletSheet(context, ref, w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 26,
                                  height: 26,
                                  decoration: BoxDecoration(
                                    color: dotColor.withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    VoidIcons.byKey(w.iconKey),
                                    size: 14,
                                    color: dotColor,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    w.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style:
                                        Theme.of(context).textTheme.labelLarge,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AmountText(
                                  w.balanceCentavos,
                                  trimZeroDecimals: true,
                                  masked: masked,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(fontSize: 16),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  reserved > 0
                                      ? '${MoneyFormatter.format(reserved, trimZeroDecimals: true, masked: masked)} reserved'
                                      : 'All spendable',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),

              // Daily Safe-to-Spend Pulse Card
              VoidCard(
                onTap: () => ref.read(activeTabProvider.notifier).state = 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            'Safe to spend today',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            '${safe.cycle.daysRemaining}d left · ${safe.cycle.label}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.right,
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        AmountText(
                          safe.dailySafeCentavos,
                          trimZeroDecimals: true,
                          masked: masked,
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                color:
                                    safe.isOverBudget ? vc.expense : vc.textPrimary,
                              ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '/ day',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    VoidProgressBar(
                      value: safe.progressRatio,
                      color: safe.isOverBudget ? vc.expense : vc.accent,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            'Spent ${MoneyFormatter.format(safe.spentInCycleCentavos, trimZeroDecimals: true, masked: masked)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            safe.upcomingBillsCentavos > 0
                                ? '${MoneyFormatter.format(safe.upcomingBillsCentavos, trimZeroDecimals: true, masked: masked)} bills due'
                                : 'Tap to forecast →',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.right,
                            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                  color: safe.upcomingBillsCentavos > 0
                                      ? vc.warning
                                      : vc.accent,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Upcoming Due Soon Strip (if any)
              if (dueSoon.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text('Due soon', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                VoidCard(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    children: [
                      for (var i = 0; i < dueSoon.length; i++) ...[
                        if (i > 0) Divider(height: 1, color: vc.border),
                        ListTile(
                          dense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 2,
                          ),
                          leading: Icon(
                            dueSoon[i].rule.type == 'income'
                                ? LucideIcons.arrowDownLeft
                                : LucideIcons.calendarClock,
                            size: 18,
                            color: dueSoon[i].rule.type == 'income'
                                ? vc.income
                                : vc.warning,
                          ),
                          title: Text(
                            dueSoon[i].rule.name,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          subtitle: Text(
                            'Due ${DateFormat('MMM d').format(dueSoon[i].dueDate)} · ${MoneyFormatter.format(dueSoon[i].rule.amountCentavos, trimZeroDecimals: true, masked: masked)}',
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                          trailing: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(64, 34),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                            ),
                            onPressed: () async {
                              await ref
                                  .read(ledgerServiceProvider)
                                  .postRecurringOccurrence(dueSoon[i].rule);
                              await ref.read(widgetSyncProvider).syncAll();
                              if (context.mounted) {
                                showVoidToast(
                                  context,
                                  'Logged ${dueSoon[i].rule.name}.',
                                );
                              }
                            },
                            child: const Text('Log'),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 18),

              // Recent Activity
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent activity',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  if (txs.isNotEmpty)
                    Text(
                      '${txs.length} total',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                ],
              ),
              const SizedBox(height: 8),
              if (recentTxs.isEmpty)
                VoidEmptyState(
                  icon: LucideIcons.receiptText,
                  title: 'No transactions yet',
                  subtitle:
                      'Tap the + button below to log your first Cash or GCash expense, income, or transfer.',
                  actionLabel: 'Log first entry',
                  onAction: () => showQuickAddSheet(context),
                )
              else
                ...sortedDays.map((day) {
                  final items = grouped[day]!;
                  var dayNet = 0;
                  for (final t in items) {
                    if (t.type == 'income') {
                      dayNet += t.amountCentavos;
                    } else if (t.type == 'expense') {
                      dayNet -= (t.amountCentavos + t.feeCentavos);
                    } else if (t.type == 'transfer') {
                      dayNet -= t.feeCentavos;
                    }
                  }
                  final label = day == today
                      ? 'Today'
                      : day == today.subtract(const Duration(days: 1))
                          ? 'Yesterday'
                          : DateFormat('EEE, MMM d').format(day);

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: VoidCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  label,
                                  style: Theme.of(context).textTheme.labelMedium,
                                ),
                                AmountText(
                                  dayNet,
                                  showSign: true,
                                  trimZeroDecimals: true,
                                  masked: masked,
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium
                                      ?.copyWith(
                                        color: dayNet > 0
                                            ? vc.income
                                            : dayNet < 0
                                                ? vc.expense
                                                : vc.textMuted,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          Divider(height: 1, color: vc.border),
                          for (var idx = 0; idx < items.length; idx++) ...[
                            if (idx > 0)
                              Divider(
                                height: 1,
                                indent: 56,
                                color: vc.border,
                              ),
                            _TransactionRow(
                              tx: items[idx],
                              category: items[idx].categoryId != null
                                  ? catMap[items[idx].categoryId!]
                                  : null,
                              wallet: walletMap[items[idx].walletId],
                              toWallet: items[idx].toWalletId != null
                                  ? walletMap[items[idx].toWalletId!]
                                  : null,
                              masked: masked,
                              onTap: () => showQuickAddSheet(
                                context,
                                editingTransaction: items[idx],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                }),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _showAddWalletSheet(BuildContext context, WidgetRef ref) async {
    final nameCtrl = TextEditingController();
    final balanceCtrl = TextEditingController();
    var selectedPreset = phWalletPresets.first;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            final vc = ctx.vc;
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
                  Text('Add wallet', style: Theme.of(ctx).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: phWalletPresets.map((p) {
                      final active = p.presetType == selectedPreset.presetType;
                      final col = VoidIcons.parseHex(p.colorHex);
                      return ChoiceChip(
                        selected: active,
                        label: Text(p.name),
                        avatar: Icon(VoidIcons.byKey(p.iconKey),
                            size: 14, color: col),
                        onSelected: (_) {
                          setModalState(() {
                            selectedPreset = p;
                            nameCtrl.text = p.name;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Wallet name',
                      hintText: 'e.g. GCash, Maya, BPI Payroll',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: balanceCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      prefixText: '₱ ',
                      labelText: 'Opening balance',
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: vc.accent),
                    onPressed: () async {
                      final name = nameCtrl.text.trim().isEmpty
                          ? selectedPreset.name
                          : nameCtrl.text.trim();
                      final centavos =
                          MoneyFormatter.parsePesosToCentavos(balanceCtrl.text) ??
                              0;
                      await ref.read(databaseProvider).insertWallet(
                            WalletsCompanion.insert(
                              name: name,
                              presetType: Value(selectedPreset.presetType),
                              balanceCentavos: Value(centavos),
                              colorHex: Value(selectedPreset.colorHex),
                              iconKey: Value(selectedPreset.iconKey),
                            ),
                          );
                      await ref.read(widgetSyncProvider).syncAll();
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                    child: const Text('Save wallet'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
    nameCtrl.dispose();
    balanceCtrl.dispose();
  }

  Future<void> _showEditWalletSheet(
    BuildContext context,
    WidgetRef ref,
    Wallet wallet,
  ) async {
    final nameCtrl = TextEditingController(text: wallet.name);
    final balCtrl = TextEditingController(
      text: (wallet.balanceCentavos / 100.0).toStringAsFixed(2),
    );
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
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
            Text('Edit ${wallet.name}',
                style: Theme.of(ctx).textTheme.titleLarge),
            const SizedBox(height: 12),
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Wallet name'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: balCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                prefixText: '₱ ',
                labelText: 'Adjust balance',
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                OutlinedButton(
                  onPressed: () async {
                    await ref.read(databaseProvider).updateWallet(
                          wallet.copyWith(isArchived: true),
                        );
                    await ref.read(widgetSyncProvider).syncAll();
                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                  child: const Text('Archive'),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton(
                    onPressed: () async {
                      final centavos =
                          MoneyFormatter.parsePesosToCentavos(balCtrl.text) ??
                              wallet.balanceCentavos;
                      await ref.read(databaseProvider).updateWallet(
                            wallet.copyWith(
                              name: nameCtrl.text.trim().isEmpty
                                  ? wallet.name
                                  : nameCtrl.text.trim(),
                              balanceCentavos: centavos,
                            ),
                          );
                      await ref.read(widgetSyncProvider).syncAll();
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                    child: const Text('Save changes'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
    nameCtrl.dispose();
    balCtrl.dispose();
  }

  Future<void> _openSearchSheet(BuildContext context, WidgetRef ref) async {
    final queryCtrl = TextEditingController();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => Consumer(
        builder: (ctx, innerRef, _) {
          final txs =
              innerRef.watch(transactionsStreamProvider).valueOrNull ?? const [];
          final cats =
              innerRef.watch(categoriesStreamProvider).valueOrNull ?? const [];
          final wallets =
              innerRef.watch(walletsStreamProvider).valueOrNull ?? const [];
          final masked = innerRef.watch(privacyMaskedProvider);
          final catMap = {for (final c in cats) c.id: c};
          final walletMap = {for (final w in wallets) w.id: w};

          return StatefulBuilder(
            builder: (ctx, setS) {
              final q = queryCtrl.text.trim().toLowerCase();
              final matches = txs.where((t) {
                if (q.isEmpty) return true;
                final catName = (catMap[t.categoryId]?.name ?? '').toLowerCase();
                final wName = (walletMap[t.walletId]?.name ?? '').toLowerCase();
                return t.note.toLowerCase().contains(q) ||
                    catName.contains(q) ||
                    wName.contains(q);
              }).toList();

              return SizedBox(
                height: MediaQuery.of(ctx).size.height * 0.82,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                  child: Column(
                    children: [
                      TextField(
                        controller: queryCtrl,
                        autofocus: true,
                        onChanged: (_) => setS(() {}),
                        decoration: const InputDecoration(
                          prefixIcon: Icon(LucideIcons.search, size: 18),
                          hintText: 'Search by note, category, or wallet',
                        ),
                      ),
                      const SizedBox(height: 12),
                      Expanded(
                        child: ListView.separated(
                          itemCount: matches.length,
                          separatorBuilder: (_, __) =>
                              Divider(height: 1, color: ctx.vc.border),
                          itemBuilder: (_, i) {
                            final tx = matches[i];
                            return _TransactionRow(
                              tx: tx,
                              category: tx.categoryId != null
                                  ? catMap[tx.categoryId!]
                                  : null,
                              wallet: walletMap[tx.walletId],
                              toWallet: tx.toWalletId != null
                                  ? walletMap[tx.toWalletId!]
                                  : null,
                              masked: masked,
                              onTap: () {
                                Navigator.pop(ctx);
                                showQuickAddSheet(
                                  context,
                                  editingTransaction: tx,
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
    queryCtrl.dispose();
  }
}

class _TransactionRow extends StatelessWidget {
  const _TransactionRow({
    required this.tx,
    required this.category,
    required this.wallet,
    required this.toWallet,
    required this.masked,
    required this.onTap,
  });

  final Transaction tx;
  final Category? category;
  final Wallet? wallet;
  final Wallet? toWallet;
  final bool masked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final vc = context.vc;
    final isTransfer = tx.type == 'transfer';
    final isIncome = tx.type == 'income';

    final title = isTransfer
        ? '${wallet?.name ?? 'Wallet'} → ${toWallet?.name ?? 'Wallet'}'
        : (tx.note.isNotEmpty
            ? tx.note
            : (category?.name ?? (isIncome ? 'Income' : 'Expense')));

    final subtitleParts = <String>[];
    if (!isTransfer && category != null && tx.note.isNotEmpty) {
      subtitleParts.add(category!.name);
    }
    if (!isTransfer && wallet != null) {
      subtitleParts.add(wallet!.name);
    }
    if (isTransfer && tx.feeCentavos > 0) {
      subtitleParts.add(
        'Fee ${MoneyFormatter.format(tx.feeCentavos, trimZeroDecimals: true, masked: masked)}',
      );
    }
    if (isTransfer && tx.note.isNotEmpty) {
      subtitleParts.add(tx.note);
    }

    final iconColor = isTransfer
        ? vc.transfer
        : category != null
            ? VoidIcons.parseHex(category!.colorHex)
            : (isIncome ? vc.income : vc.expense);

    final amountColor = isTransfer
        ? vc.transfer
        : isIncome
            ? vc.income
            : vc.textPrimary;

    final displayCentavos = isIncome
        ? tx.amountCentavos
        : isTransfer
            ? tx.amountCentavos
            : -tx.amountCentavos;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                isTransfer
                    ? LucideIcons.arrowLeftRight
                    : VoidIcons.byKey(category?.iconKey ?? 'tag'),
                size: 16,
                color: iconColor,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  if (subtitleParts.isNotEmpty)
                    Text(
                      subtitleParts.join(' · '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            AmountText(
              displayCentavos,
              showSign: !isTransfer,
              trimZeroDecimals: true,
              masked: masked,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: amountColor,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
