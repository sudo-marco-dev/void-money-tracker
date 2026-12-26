import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../providers/app_providers.dart';
import '../../theme/void_theme.dart';

class AppLockScreen extends ConsumerStatefulWidget {
  const AppLockScreen({
    super.key,
    required this.biometricEnabled,
    required this.onUnlocked,
  });

  final bool biometricEnabled;
  final VoidCallback onUnlocked;

  @override
  ConsumerState<AppLockScreen> createState() => _AppLockScreenState();
}

class _AppLockScreenState extends ConsumerState<AppLockScreen> {
  String _pin = '';
  String? _error;

  @override
  void initState() {
    super.initState();
    if (widget.biometricEnabled) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _tryBiometric());
    }
  }

  Future<void> _tryBiometric() async {
    final ok = await ref.read(appLockServiceProvider).authenticateBiometric();
    if (ok && mounted) {
      widget.onUnlocked();
    }
  }

  Future<void> _tapDigit(String digit) async {
    if (_pin.length >= 4) return;
    HapticFeedback.lightImpact();
    setState(() {
      _pin += digit;
      _error = null;
    });
    if (_pin.length == 4) {
      final valid = await ref.read(appLockServiceProvider).verifyPin(_pin);
      if (!mounted) return;
      if (valid) {
        widget.onUnlocked();
      } else {
        HapticFeedback.heavyImpact();
        setState(() {
          _pin = '';
          _error = 'Incorrect PIN. Try again.';
        });
      }
    }
  }

  void _backspace() {
    if (_pin.isEmpty) return;
    HapticFeedback.selectionClick();
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  @override
  Widget build(BuildContext context) {
    final vc = context.vc;
    return Scaffold(
      backgroundColor: vc.canvas,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: vc.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: vc.border),
                ),
                child: Icon(LucideIcons.lock, color: vc.accent, size: 22),
              ),
              const SizedBox(height: 18),
              Text(
                'Unlock Void Money',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                _error ?? 'Enter your 4-digit PIN',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: _error != null ? vc.expense : vc.textSecondary,
                    ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, (i) {
                  final filled = i < _pin.length;
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: filled ? vc.accent : Colors.transparent,
                      border: Border.all(
                        color: filled ? vc.accent : vc.border,
                        width: 1.5,
                      ),
                    ),
                  );
                }),
              ),
              const Spacer(),
              _PinGrid(
                onDigit: _tapDigit,
                onBackspace: _backspace,
                showBiometric: widget.biometricEnabled,
                onBiometric: _tryBiometric,
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _PinGrid extends StatelessWidget {
  const _PinGrid({
    required this.onDigit,
    required this.onBackspace,
    required this.showBiometric,
    required this.onBiometric,
  });

  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;
  final bool showBiometric;
  final VoidCallback onBiometric;

  @override
  Widget build(BuildContext context) {
    final rows = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
    ];
    return Column(
      children: [
        ...rows.map((r) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: r
                    .map((d) => _PinKey(label: d, onTap: () => onDigit(d)))
                    .toList(),
              ),
            )),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            showBiometric
                ? _PinKey(
                    icon: LucideIcons.fingerprintPattern,
                    onTap: onBiometric,
                  )
                : const SizedBox(width: 72, height: 60),
            _PinKey(label: '0', onTap: () => onDigit('0')),
            _PinKey(icon: LucideIcons.delete, onTap: onBackspace),
          ],
        ),
      ],
    );
  }
}

class _PinKey extends StatelessWidget {
  const _PinKey({this.label, this.icon, required this.onTap});

  final String? label;
  final IconData? icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final vc = context.vc;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 72,
        height: 60,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: vc.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: vc.border),
        ),
        child: label != null
            ? Text(
                label!,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: vc.textPrimary,
                ),
              )
            : Icon(icon, size: 22, color: vc.textPrimary),
      ),
    );
  }
}
