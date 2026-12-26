import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../data/db/app_database.dart';
import '../../domain/insights_engine.dart';
import '../../domain/money_formatter.dart';
import '../../domain/piggy_bank_engine.dart';
import '../../domain/projection_engine.dart';
import '../../providers/app_providers.dart';
import '../../theme/void_theme.dart';
import '../../ui/components/void_components.dart';
import '../../ui/icons/void_icons.dart';

Future<void> showQuickAddSheet(
  BuildContext context, {
  String initialType = 'expense',
  int? templateId,
  Transaction? editingTransaction,
}) async {
  final feedback = await showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) => QuickAddSheet(
      initialType: editingTransaction?.type ?? initialType,
      initialTemplateId: templateId,
      editingTransaction: editingTransaction,
    ),
  );
  if (feedback != null && feedback.isNotEmpty && context.mounted) {
    showVoidToast(context, feedback);
  }
}

class QuickAddSheet extends ConsumerStatefulWidget {
  const QuickAddSheet({
    super.key,
    this.initialType = 'expense',
    this.initialTemplateId,
    this.editingTransaction,
  });

  final String initialType;
  final int? initialTemplateId;
  final Transaction? editingTransaction;

  @override
  ConsumerState<QuickAddSheet> createState() => _QuickAddSheetState();
}

class _QuickAddSheetState extends ConsumerState<QuickAddSheet> {
  late String _type;
  String _expression = '';
  int? _walletId;
  int? _toWalletId;
  int? _categoryId;
  int _feeCentavos = 0;
  DateTime _occurredAt = DateTime.now();
  final TextEditingController _noteCtrl = TextEditingController();
  bool _saveAsTemplate = false;
  bool _submitting = false;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _type = widget.initialType == 'debt_repayment'
        ? 'expense'
        : widget.initialType;
    final edit = widget.editingTransaction;
    if (edit != null) {
      _expression = (edit.amountCentavos / 100.0)
          .toStringAsFixed(edit.amountCentavos % 100 == 0 ? 0 : 2);
      _walletId = edit.walletId;
      _toWalletId = edit.toWalletId;
      _categoryId = edit.categoryId;
      _feeCentavos = edit.feeCentavos;
      _occurredAt = edit.occurredAt;
      _noteCtrl.text = edit.note;
    }
  }

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  void _ensureDefaults(
    List<Wallet> wallets,
    List<Category> categories,
    List<Template> templates,
  ) {
    if (_initialized) return;
    if (wallets.isEmpty) return;

    if (widget.initialTemplateId != null && widget.editingTransaction == null) {
      final tmpl = templates
          .where((t) => t.id == widget.initialTemplateId)
          .cast<Template?>()
          .firstWhere((t) => t != null, orElse: () => null);
      if (tmpl != null) {
        _applyTemplate(tmpl);
        _initialized = true;
        return;
      }
    }

    _walletId ??= wallets.first.id;
    if (wallets.length > 1) {
      _toWalletId ??= wallets.firstWhere((w) => w.id != _walletId).id;
    }
    if (_categoryId == null && _type != 'transfer') {
      final matching = categories.where((c) => c.type == _type).toList();
      if (matching.isNotEmpty) {
        _categoryId = matching.first.id;
      }
    }
    _initialized = true;
  }

  void _applyTemplate(Template tmpl) {
    HapticFeedback.selectionClick();
    setState(() {
      _type = tmpl.type;
      _expression = (tmpl.amountCentavos / 100.0)
          .toStringAsFixed(tmpl.amountCentavos % 100 == 0 ? 0 : 2);
      _walletId = tmpl.walletId;
      _toWalletId = tmpl.toWalletId;
      _categoryId = tmpl.categoryId;
      _feeCentavos = tmpl.feeCentavos;
      _noteCtrl.text = tmpl.note;
    });
    ref.read(databaseProvider).incrementTemplateUse(tmpl.id);
  }

  void _tapKey(String key) {
    HapticFeedback.lightImpact();
    setState(() {
      if (key == '⌫') {
        if (_expression.isNotEmpty) {
          _expression = _expression.substring(0, _expression.length - 1);
        }
        return;
      }
      if (key == 'C') {
        _expression = '';
        return;
      }
      if ('+-×÷'.contains(key)) {
        if (_expression.isEmpty) return;
        final last = _expression[_expression.length - 1];
        if ('+-×÷'.contains(last)) {
          _expression = '${_expression.substring(0, _expression.length - 1)}$key';
        } else {
          _expression += key;
        }
        return;
      }
      if (key == '.') {
        // Prevent duplicate decimal within the current number segment
        final parts = _expression.split(RegExp(r'[+\-×÷]'));
        if (parts.isNotEmpty && parts.last.contains('.')) return;
        _expression += _expression.isEmpty ? '0.' : '.';
        return;
      }
      if (_expression.length >= 18) return;
      _expression += key;
    });
  }

  Future<void> _pickFeeDialog() async {
    final ctrl = TextEditingController(
      text: _feeCentavos > 0 ? (_feeCentavos / 100.0).toStringAsFixed(2) : '',
    );
    final res = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Transfer / Cash-in fee'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [0, 1000, 1500, 2000, 2500].map((c) {
                return ActionChip(
                  label: Text(
                    c == 0 ? 'Free' : MoneyFormatter.format(c, trimZeroDecimals: true),
                  ),
                  onPressed: () => Navigator.pop(ctx, c),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: ctrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                prefixText: '₱ ',
                hintText: 'Custom fee (e.g. 15)',
              ),
              autofocus: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final parsed =
                  MoneyFormatter.parsePesosToCentavos(ctrl.text) ?? 0;
              Navigator.pop(ctx, parsed < 0 ? 0 : parsed);
            },
            child: const Text('Apply'),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (res != null && mounted) {
      setState(() => _feeCentavos = res);
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _occurredAt,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && mounted) {
      setState(() {
        _occurredAt = DateTime(
          picked.year,
          picked.month,
          picked.day,
          _occurredAt.hour,
          _occurredAt.minute,
        );
      });
    }
  }

  Future<void> _submit(List<Wallet> wallets) async {
    if (_submitting) return;
    final amountCentavos =
        MoneyFormatter.evaluateExpressionToCentavos(_expression);
    if (amountCentavos == null || amountCentavos <= 0) {
      showVoidToast(context, 'Enter an amount greater than ₱0.', isError: true);
      return;
    }
    if (_walletId == null) {
      showVoidToast(context, 'Select a wallet first.', isError: true);
      return;
    }
    if (_type == 'transfer' &&
        (_toWalletId == null || _toWalletId == _walletId)) {
      showVoidToast(
        context,
        'Choose a different destination wallet.',
        isError: true,
      );
      return;
    }

    setState(() => _submitting = true);
    try {
      final ledger = ref.read(ledgerServiceProvider);
      final db = ref.read(databaseProvider);

      if (widget.editingTransaction != null) {
        await ledger.updateTransaction(
          transactionId: widget.editingTransaction!.id,
          type: _type,
          amountCentavos: amountCentavos,
          feeCentavos: _type == 'transfer' ? _feeCentavos : 0,
          walletId: _walletId!,
          toWalletId: _type == 'transfer' ? _toWalletId : null,
          categoryId: _type == 'transfer' ? null : _categoryId,
          note: _noteCtrl.text,
          occurredAt: _occurredAt,
        );
      } else {
        await ledger.recordTransaction(
          type: _type,
          amountCentavos: amountCentavos,
          feeCentavos: _type == 'transfer' ? _feeCentavos : 0,
          walletId: _walletId!,
          toWalletId: _type == 'transfer' ? _toWalletId : null,
          categoryId: _type == 'transfer' ? null : _categoryId,
          note: _noteCtrl.text,
          occurredAt: _occurredAt,
        );

        if (_saveAsTemplate) {
          final tmplName = _noteCtrl.text.trim().isNotEmpty
              ? _noteCtrl.text.trim()
              : (_type == 'transfer'
                  ? 'Quick Transfer'
                  : 'Quick ${_type[0].toUpperCase()}${_type.substring(1)}');
          await db.insertTemplate(
            TemplatesCompanion.insert(
              name: tmplName.length > 40 ? tmplName.substring(0, 40) : tmplName,
              type: _type,
              amountCentavos: amountCentavos,
              feeCentavos: Value(_type == 'transfer' ? _feeCentavos : 0),
              walletId: _walletId!,
              toWalletId: Value(_type == 'transfer' ? _toWalletId : null),
              categoryId: Value(_type == 'transfer' ? null : _categoryId),
              note: Value(_noteCtrl.text.trim()),
            ),
          );
        }
      }

      // Compute fresh safe-to-spend for honest Tarsi-style feedback toast
      final updatedWallets = await db.getActiveWallets();
      final allocations = await db.getAllPiggyAllocations();
      final txs = await db.getAllTransactions();
      final budgets = await db.getAllBudgets();
      final rules = await db.getAllRecurringRules();
      final settings = await db.getSettings();
      final totalBal =
          updatedWallets.fold<int>(0, (acc, w) => acc + w.balanceCentavos);
      final spendable = totalBal - PiggyBankEngine.totalReserved(allocations);
      final safe = ProjectionEngine.computeSafeToSpend(
        now: DateTime.now(),
        spendableBalanceCentavos: spendable,
        transactions: txs,
        budgets: budgets,
        recurringRules: rules,
        paydayMode: settings.paydayMode,
        resetDay: settings.paydayResetDay,
      );

      unawaited(ref.read(widgetSyncProvider).syncAll());

      final fromWalletName = wallets
              .where((w) => w.id == _walletId)
              .map((w) => w.name)
              .firstOrNull ??
          'Wallet';
      final toWalletName = _toWalletId == null
          ? null
          : wallets
              .where((w) => w.id == _toWalletId)
              .map((w) => w.name)
              .firstOrNull;

      final feedback = InsightsEngine.buildPostSaveFeedback(
        type: _type,
        amountCentavos: amountCentavos,
        feeCentavos: _type == 'transfer' ? _feeCentavos : 0,
        walletName: fromWalletName,
        toWalletName: toWalletName,
        safeSummary: safe,
      );

      if (mounted) {
        Navigator.pop(context, feedback);
      }
    } catch (e) {
      if (mounted) {
        showVoidToast(context, e.toString(), isError: true);
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _deleteEditing() async {
    final edit = widget.editingTransaction;
    if (edit == null) return;
    await ref.read(ledgerServiceProvider).deleteTransaction(edit.id);
    unawaited(ref.read(widgetSyncProvider).syncAll());
    if (mounted) {
      Navigator.pop(
        context,
        'Transaction deleted and wallet balance restored.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final vc = context.vc;
    final wallets = ref.watch(walletsStreamProvider).valueOrNull ?? const [];
    final categories =
        ref.watch(categoriesStreamProvider).valueOrNull ?? const [];
    final templates =
        ref.watch(templatesStreamProvider).valueOrNull ?? const [];
    _ensureDefaults(wallets, categories, templates);

    final filteredCategories =
        categories.where((c) => c.type == _type).toList();
    final evaluated =
        MoneyFormatter.evaluateExpressionToCentavos(_expression);
    final hasOperator = RegExp(r'[+\-×÷]').hasMatch(_expression);
    final accentColor = _type == 'income'
        ? vc.income
        : _type == 'transfer'
            ? vc.transfer
            : vc.expense;

    return Container(
      decoration: BoxDecoration(
        color: vc.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(top: BorderSide(color: vc.border)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Drag handle + edit delete button
              Row(
                children: [
                  const SizedBox(width: 40),
                  Expanded(
                    child: Center(
                      child: Container(
                        width: 36,
                        height: 4,
                        decoration: BoxDecoration(
                          color: vc.border,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                    ),
                  ),
                  if (widget.editingTransaction != null)
                    IconButton(
                      onPressed: _deleteEditing,
                      icon: Icon(LucideIcons.trash2, size: 18, color: vc.expense),
                      tooltip: 'Delete transaction',
                    )
                  else
                    const SizedBox(width: 40),
                ],
              ),
              const SizedBox(height: 6),

              // Expense | Income | Transfer segmented toggle
              VoidSegmentedControl<String>(
                value: _type,
                options: const [
                  (value: 'expense', label: 'Expense'),
                  (value: 'income', label: 'Income'),
                  (value: 'transfer', label: 'Transfer'),
                ],
                onChanged: (next) {
                  setState(() {
                    _type = next;
                    if (next != 'transfer') {
                      final matching =
                          categories.where((c) => c.type == next).toList();
                      _categoryId =
                          matching.isNotEmpty ? matching.first.id : null;
                    } else if (wallets.length > 1 &&
                        (_toWalletId == null || _toWalletId == _walletId)) {
                      _toWalletId =
                          wallets.firstWhere((w) => w.id != _walletId).id;
                    }
                  });
                },
              ),

              // Quick templates strip
              if (templates.isNotEmpty && widget.editingTransaction == null) ...[
                const SizedBox(height: 10),
                SizedBox(
                  height: 34,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: templates.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (_, i) {
                      final t = templates[i];
                      return InkWell(
                        onTap: () => _applyTemplate(t),
                        borderRadius: BorderRadius.circular(99),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: vc.surfaceElevated,
                            borderRadius: BorderRadius.circular(99),
                            border: Border.all(color: vc.border),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(LucideIcons.zap, size: 13, color: vc.accent),
                              const SizedBox(width: 5),
                              Text(
                                '${t.name} · ${MoneyFormatter.format(t.amountCentavos, trimZeroDecimals: true)}',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: vc.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],

              const SizedBox(height: 12),

              // Large tabular amount display
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: vc.canvas,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: vc.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: accentColor.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            _type == 'income'
                                ? '+ Income'
                                : _type == 'transfer'
                                    ? 'Transfer'
                                    : '- Expense',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: accentColor,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            _expression.isEmpty ? '₱0' : '₱$_expression',
                            textAlign: TextAlign.right,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.6,
                              color: _expression.isEmpty
                                  ? vc.textMuted
                                  : vc.textPrimary,
                              fontFeatures: const [FontFeature.tabularFigures()],
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (hasOperator) ...[
                      const SizedBox(height: 2),
                      Text(
                        evaluated == null
                            ? 'Invalid expression'
                            : '= ${MoneyFormatter.format(evaluated, trimZeroDecimals: true)}',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: evaluated == null ? vc.expense : vc.accent,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Wallet selector (single or From -> To + Fee)
              if (_type == 'transfer') ...[
                Row(
                  children: [
                    Expanded(
                      child: _WalletDropdown(
                        label: 'From',
                        wallets: wallets,
                        selectedId: _walletId,
                        onChanged: (id) => setState(() => _walletId = id),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Icon(
                        LucideIcons.arrowRight,
                        size: 16,
                        color: vc.textMuted,
                      ),
                    ),
                    Expanded(
                      child: _WalletDropdown(
                        label: 'To',
                        wallets: wallets,
                        selectedId: _toWalletId,
                        onChanged: (id) => setState(() => _toWalletId = id),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                InkWell(
                  onTap: _pickFeeDialog,
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: vc.surfaceElevated,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: _feeCentavos > 0 ? vc.warning : vc.border,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          LucideIcons.receipt,
                          size: 15,
                          color: _feeCentavos > 0 ? vc.warning : vc.textSecondary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _feeCentavos > 0
                              ? 'Transfer fee: ${MoneyFormatter.format(_feeCentavos, trimZeroDecimals: true)}'
                              : 'Add transfer / cash-in fee (optional)',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: _feeCentavos > 0
                                ? vc.textPrimary
                                : vc.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ] else ...[
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: wallets.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (_, i) {
                      final w = wallets[i];
                      final selected = w.id == _walletId;
                      final dot = VoidIcons.parseHex(w.colorHex);
                      return InkWell(
                        onTap: () => setState(() => _walletId = w.id),
                        borderRadius: BorderRadius.circular(99),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: selected
                                ? vc.accent.withValues(alpha: 0.14)
                                : vc.surfaceElevated,
                            borderRadius: BorderRadius.circular(99),
                            border: Border.all(
                              color: selected ? vc.accent : vc.border,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: dot,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 7),
                              Text(
                                w.name,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: selected
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                  color: vc.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                // Category chips
                SizedBox(
                  height: 38,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: filteredCategories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (_, i) {
                      final c = filteredCategories[i];
                      final selected = c.id == _categoryId;
                      final col = VoidIcons.parseHex(c.colorHex);
                      return InkWell(
                        onTap: () => setState(() => _categoryId = c.id),
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 11),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: selected
                                ? col.withValues(alpha: 0.18)
                                : vc.surfaceElevated,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: selected ? col : vc.border,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                VoidIcons.byKey(c.iconKey),
                                size: 14,
                                color: selected ? col : vc.textSecondary,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                c.name,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: selected
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                  color: vc.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],

              const SizedBox(height: 10),

              // Note + Date + Save as Template row
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _noteCtrl,
                      decoration: const InputDecoration(
                        hintText: 'Add a note (optional)',
                        isDense: true,
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: _pickDate,
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      height: 40,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: vc.surfaceElevated,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: vc.border),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            LucideIcons.calendar,
                            size: 14,
                            color: vc.textSecondary,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            DateFormat('MMM d').format(_occurredAt),
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w500,
                              color: vc.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (widget.editingTransaction == null) ...[
                    const SizedBox(width: 6),
                    InkWell(
                      onTap: () =>
                          setState(() => _saveAsTemplate = !_saveAsTemplate),
                      borderRadius: BorderRadius.circular(10),
                      child: Tooltip(
                        message: 'Save as quick template',
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: _saveAsTemplate
                                ? vc.accent.withValues(alpha: 0.16)
                                : vc.surfaceElevated,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: _saveAsTemplate ? vc.accent : vc.border,
                            ),
                          ),
                          child: Icon(
                            LucideIcons.bookmark,
                            size: 16,
                            color:
                                _saveAsTemplate ? vc.accent : vc.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),

              const SizedBox(height: 12),

              // Built-in Calculator Keypad
              _CalculatorKeypad(
                onKey: _tapKey,
                onSave: _submitting ? null : () => _submit(wallets),
                saveLabel: widget.editingTransaction != null ? 'Update' : 'Save',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WalletDropdown extends StatelessWidget {
  const _WalletDropdown({
    required this.label,
    required this.wallets,
    required this.selectedId,
    required this.onChanged,
  });

  final String label;
  final List<Wallet> wallets;
  final int? selectedId;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final vc = context.vc;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: vc.surfaceElevated,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: vc.border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: wallets.any((w) => w.id == selectedId) ? selectedId : null,
          isExpanded: true,
          dropdownColor: vc.surfaceElevated,
          hint: Text(label, style: TextStyle(color: vc.textMuted, fontSize: 13)),
          items: wallets
              .map((w) => DropdownMenuItem(
                    value: w.id,
                    child: Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: VoidIcons.parseHex(w.colorHex),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 7),
                        Expanded(
                          child: Text(
                            w.name,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              color: vc.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _CalculatorKeypad extends StatelessWidget {
  const _CalculatorKeypad({
    required this.onKey,
    required this.onSave,
    required this.saveLabel,
  });

  final ValueChanged<String> onKey;
  final VoidCallback? onSave;
  final String saveLabel;

  @override
  Widget build(BuildContext context) {
    final vc = context.vc;
    const rows = [
      ['7', '8', '9', '÷'],
      ['4', '5', '6', '×'],
      ['1', '2', '3', '-'],
      ['.', '0', '⌫', '+'],
    ];

    return Column(
      children: [
        ...rows.map((r) => Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: Row(
                children: r.map((k) {
                  final isOp = '+-×÷⌫'.contains(k);
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3.5),
                      child: InkWell(
                        onTap: () => onKey(k),
                        onLongPress: k == '⌫' ? () => onKey('C') : null,
                        borderRadius: BorderRadius.circular(11),
                        child: Container(
                          height: 46,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isOp ? vc.surfaceElevated : vc.canvas,
                            borderRadius: BorderRadius.circular(11),
                            border: Border.all(color: vc.border),
                          ),
                          child: k == '⌫'
                              ? Icon(
                                  LucideIcons.delete,
                                  size: 18,
                                  color: vc.textSecondary,
                                )
                              : Text(
                                  k,
                                  style: TextStyle(
                                    fontSize: isOp ? 20 : 19,
                                    fontWeight: FontWeight.w600,
                                    color: isOp ? vc.accent : vc.textPrimary,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            )),
        const SizedBox(height: 2),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: FilledButton.icon(
            onPressed: onSave,
            icon: const Icon(LucideIcons.check, size: 18),
            label: Text(saveLabel),
          ),
        ),
      ],
    );
  }
}
