import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../data/presets/ph_presets.dart';
import '../../domain/ledger_service.dart';
import '../../domain/money_formatter.dart';
import '../../providers/app_providers.dart';
import '../../theme/void_theme.dart';
import '../../ui/components/void_components.dart';
import '../../ui/icons/void_icons.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  int _step = 0;
  final Set<String> _selectedPresets = {'cash', 'gcash'};
  final Map<String, TextEditingController> _balanceCtrls = {};
  final TextEditingController _budgetCtrl = TextEditingController();
  String _paydayMode = 'monthly';
  int _resetDay = 1;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    for (final p in phWalletPresets) {
      _balanceCtrls[p.presetType] = TextEditingController();
    }
  }

  @override
  void dispose() {
    for (final c in _balanceCtrls.values) {
      c.dispose();
    }
    _budgetCtrl.dispose();
    super.dispose();
  }

  Future<void> _finish({bool skipped = false}) async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      final chosenPresets = skipped
          ? phWalletPresets.where((p) => p.defaultSelected).toList()
          : phWalletPresets
              .where((p) => _selectedPresets.contains(p.presetType))
              .toList();

      final starterWallets = chosenPresets.map((preset) {
        final raw = skipped ? '' : (_balanceCtrls[preset.presetType]?.text ?? '');
        final centavos = MoneyFormatter.parsePesosToCentavos(raw) ?? 0;
        return StarterWalletInput(
          preset: preset,
          openingCentavos: centavos < 0 ? 0 : centavos,
        );
      }).toList();

      final budgetCentavos = skipped
          ? null
          : MoneyFormatter.parsePesosToCentavos(_budgetCtrl.text);

      await ref.read(ledgerServiceProvider).completeOnboarding(
            starterWallets: starterWallets,
            overallMonthlyBudgetCentavos:
                (budgetCentavos != null && budgetCentavos > 0)
                    ? budgetCentavos
                    : null,
            paydayMode: _paydayMode,
            paydayResetDay: _resetDay,
          );
      await ref.read(widgetSyncProvider).syncAll();
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final vc = context.vc;
    return Scaffold(
      backgroundColor: vc.canvas,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: List.generate(3, (i) {
                      final active = i <= _step;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(right: 6),
                        width: i == _step ? 24 : 8,
                        height: 5,
                        decoration: BoxDecoration(
                          color: active ? vc.accent : vc.border,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      );
                    }),
                  ),
                  TextButton(
                    onPressed: _saving ? null : () => _finish(skipped: true),
                    child: Text(
                      'Skip',
                      style: TextStyle(color: vc.textSecondary),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: _step == 0
                      ? _buildWelcomeStep(context)
                      : _step == 1
                          ? _buildWalletsStep(context)
                          : _buildBudgetStep(context),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  if (_step > 0) ...[
                    OutlinedButton(
                      onPressed: _saving
                          ? null
                          : () => setState(() => _step -= 1),
                      child: const Text('Back'),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: FilledButton(
                      onPressed: _saving
                          ? null
                          : () {
                              if (_step < 2) {
                                setState(() => _step += 1);
                              } else {
                                _finish();
                              }
                            },
                      child: Text(
                        _saving
                            ? 'Setting up...'
                            : _step == 0
                                ? 'Set up my wallets'
                                : _step == 1
                                    ? 'Continue'
                                    : 'Enter Void Money',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeStep(BuildContext context) {
    final vc = context.vc;
    return ListView(
      key: const ValueKey('step0'),
      children: [
        const SizedBox(height: 20),
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: vc.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: vc.border),
          ),
          child: Icon(LucideIcons.walletMinimal, color: vc.accent, size: 28),
        ),
        const SizedBox(height: 24),
        Text(
          'See every peso clearly.',
          style: Theme.of(context).textTheme.displaySmall,
        ),
        const SizedBox(height: 12),
        Text(
          'Void Money keeps your Cash, GCash, savings piggy banks, and 30-day cashflow forecast offline on your phone. No account, no cloud tracking.',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: vc.textSecondary,
              ),
        ),
        const SizedBox(height: 32),
        _FeatureRow(
          icon: LucideIcons.wifiOff,
          title: 'Offline by default',
          detail: 'All data stays in a local SQLite vault with JSON and CSV backup.',
        ),
        const SizedBox(height: 14),
        _FeatureRow(
          icon: LucideIcons.piggyBank,
          title: 'Virtual earmark piggy banks',
          detail: 'Reserve savings across Cash and digital banks while keeping real balances accurate.',
        ),
        const SizedBox(height: 14),
        _FeatureRow(
          icon: LucideIcons.trendingUp,
          title: 'Daily safe-to-spend & forecast',
          detail: 'Know what you can safely spend today and test purchases before you buy.',
        ),
      ],
    );
  }

  Widget _buildWalletsStep(BuildContext context) {
    final vc = context.vc;
    return ListView(
      key: const ValueKey('step1'),
      children: [
        Text(
          'Pick your starting wallets',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 6),
        Text(
          'Tap the wallets you use and enter their current balances (optional).',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 18),
        ...phWalletPresets.map((preset) {
          final selected = _selectedPresets.contains(preset.presetType);
          final dotColor = VoidIcons.parseHex(preset.colorHex);
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: VoidCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              borderColor: selected ? vc.accent : vc.border,
              onTap: () {
                setState(() {
                  if (selected && _selectedPresets.length > 1) {
                    _selectedPresets.remove(preset.presetType);
                  } else {
                    _selectedPresets.add(preset.presetType);
                  }
                });
              },
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: dotColor.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          VoidIcons.byKey(preset.iconKey),
                          size: 18,
                          color: dotColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              preset.name,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              preset.subtitle,
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        selected
                            ? LucideIcons.circleCheck
                            : LucideIcons.circle,
                        size: 20,
                        color: selected ? vc.accent : vc.textMuted,
                      ),
                    ],
                  ),
                  if (selected) ...[
                    const SizedBox(height: 10),
                    TextField(
                      controller: _balanceCtrls[preset.presetType],
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        prefixText: '₱ ',
                        hintText: 'Current ${preset.name} balance (0.00)',
                        isDense: true,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildBudgetStep(BuildContext context) {
    final vc = context.vc;
    return ListView(
      key: const ValueKey('step2'),
      children: [
        Text(
          'Set your cycle & budget',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 6),
        Text(
          'Powers your Daily Safe-to-Spend meter. You can adjust this anytime in Plan.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 20),
        Text(
          'Payday cycle',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        VoidSegmentedControl<String>(
          value: _paydayMode,
          options: const [
            (value: 'monthly', label: 'Monthly'),
            (value: 'semi_monthly_15_30', label: '15th & 30th'),
          ],
          onChanged: (v) => setState(() => _paydayMode = v),
        ),
        if (_paydayMode == 'monthly') ...[
          const SizedBox(height: 16),
          VoidCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Reset day of month',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                DropdownButton<int>(
                  value: _resetDay,
                  underline: const SizedBox.shrink(),
                  dropdownColor: vc.surfaceElevated,
                  items: List.generate(28, (i) => i + 1)
                      .map((d) => DropdownMenuItem(
                            value: d,
                            child: Text('Day $d'),
                          ))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _resetDay = v);
                  },
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 20),
        Text(
          _paydayMode == 'semi_monthly_15_30'
              ? 'Target budget per payday cycle (optional)'
              : 'Monthly overall budget (optional)',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _budgetCtrl,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            prefixText: '₱ ',
            hintText: 'e.g. 15,000',
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Leave blank to base Safe-to-Spend directly on your Spendable Balance minus upcoming bills.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({
    required this.icon,
    required this.title,
    required this.detail,
  });

  final IconData icon;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final vc = context.vc;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: vc.surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: vc.border),
          ),
          child: Icon(icon, size: 18, color: vc.accent),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 2),
              Text(detail, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}
