import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../data/db/app_database.dart';
import '../../providers/app_providers.dart';
import '../../theme/void_theme.dart';
import '../../ui/components/void_components.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vc = context.vc;
    final settings = ref.watch(settingsStreamProvider).valueOrNull;
    final templates =
        ref.watch(templatesStreamProvider).valueOrNull ?? const [];

    if (settings == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Settings & backup')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 48),
        children: [
          // Appearance
          Text('Appearance', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          VoidCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Theme', style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: 8),
                VoidSegmentedControl<String>(
                  value: settings.themeMode,
                  options: const [
                    (value: 'dark', label: 'OLED Dark'),
                    (value: 'light', label: 'Crisp Light'),
                    (value: 'system', label: 'System'),
                  ],
                  onChanged: (v) async {
                    await ref
                        .read(databaseProvider)
                        .updateSettings(AppSettingsCompanion(themeMode: Value(v)));
                    await ref.read(widgetSyncProvider).syncAll();
                  },
                ),
                const SizedBox(height: 16),
                Text('Accent color',
                    style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: voidAccentPresets.map((preset) {
                    final active = settings.accentKey == preset.key;
                    final swatch = Theme.of(context).brightness ==
                            Brightness.dark
                        ? preset.darkColor
                        : preset.lightColor;
                    return InkWell(
                      onTap: () async {
                        await ref.read(databaseProvider).updateSettings(
                              AppSettingsCompanion(
                                accentKey: Value(preset.key),
                              ),
                            );
                        await ref.read(widgetSyncProvider).syncAll();
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: active
                              ? swatch.withValues(alpha: 0.16)
                              : vc.surfaceElevated,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: active ? swatch : vc.border,
                            width: active ? 1.5 : 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 14,
                              height: 14,
                              decoration: BoxDecoration(
                                color: swatch,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              preset.label,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight:
                                    active ? FontWeight.w600 : FontWeight.w500,
                                color: vc.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Cycle & Payday
          Text('Budget cycle', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          VoidCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                VoidSegmentedControl<String>(
                  value: settings.paydayMode,
                  options: const [
                    (value: 'monthly', label: 'Monthly'),
                    (value: 'semi_monthly_15_30', label: '15th & 30th'),
                  ],
                  onChanged: (v) async {
                    await ref.read(databaseProvider).updateSettings(
                          AppSettingsCompanion(paydayMode: Value(v)),
                        );
                    await ref.read(widgetSyncProvider).syncAll();
                  },
                ),
                if (settings.paydayMode == 'monthly') ...[
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Cycle start day',
                          style: Theme.of(context).textTheme.bodyLarge),
                      DropdownButton<int>(
                        value: settings.paydayResetDay,
                        underline: const SizedBox.shrink(),
                        dropdownColor: vc.surfaceElevated,
                        items: List.generate(28, (i) => i + 1)
                            .map((d) => DropdownMenuItem(
                                  value: d,
                                  child: Text('Day $d'),
                                ))
                            .toList(),
                        onChanged: (d) async {
                          if (d == null) return;
                          await ref.read(databaseProvider).updateSettings(
                                AppSettingsCompanion(paydayResetDay: Value(d)),
                              );
                          await ref.read(widgetSyncProvider).syncAll();
                        },
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Privacy & Security
          Text('Privacy & lock',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          VoidCard(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              children: [
                SwitchListTile(
                  secondary: Icon(LucideIcons.eyeOff,
                      size: 18, color: vc.textSecondary),
                  title: const Text('Hide balances on launch'),
                  value: settings.privacyMaskDefault,
                  onChanged: (v) async {
                    await ref.read(databaseProvider).updateSettings(
                          AppSettingsCompanion(privacyMaskDefault: Value(v)),
                        );
                    ref.read(privacyMaskedProvider.notifier).state = v;
                    await ref
                        .read(widgetSyncProvider)
                        .syncAll(privacyMaskedOverride: v);
                  },
                ),
                Divider(height: 1, color: vc.border),
                SwitchListTile(
                  secondary:
                      Icon(LucideIcons.lock, size: 18, color: vc.textSecondary),
                  title: const Text('4-digit PIN lock'),
                  subtitle: Text(
                    settings.pinEnabled ? 'Active' : 'Protect local ledger',
                  ),
                  value: settings.pinEnabled,
                  onChanged: (v) async {
                    if (v) {
                      await _setupPinDialog(context, ref);
                    } else {
                      await ref.read(appLockServiceProvider).clearPin();
                      await ref.read(databaseProvider).updateSettings(
                            const AppSettingsCompanion(
                              pinEnabled: Value(false),
                              biometricEnabled: Value(false),
                            ),
                          );
                    }
                  },
                ),
                if (settings.pinEnabled) ...[
                  Divider(height: 1, color: vc.border),
                  SwitchListTile(
                    secondary: Icon(
                      LucideIcons.fingerprintPattern,
                      size: 18,
                      color: vc.textSecondary,
                    ),
                    title: const Text('Biometric unlock'),
                    value: settings.biometricEnabled,
                    onChanged: (v) async {
                      if (v) {
                        final can = await ref
                            .read(appLockServiceProvider)
                            .canUseBiometrics();
                        if (!can) {
                          if (context.mounted) {
                            showVoidToast(
                              context,
                              'Biometrics unavailable on this device.',
                              isError: true,
                            );
                          }
                          return;
                        }
                      }
                      await ref.read(databaseProvider).updateSettings(
                            AppSettingsCompanion(biometricEnabled: Value(v)),
                          );
                    },
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Data Ownership (Local Backup, Restore, CSV, Statement)
          Text('Data & backups',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          VoidCard(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              children: [
                ListTile(
                  leading: Icon(LucideIcons.download,
                      size: 18, color: vc.accent),
                  title: const Text('Export full JSON backup'),
                  subtitle: const Text(
                    'All wallets, transactions, piggy banks, and settings',
                  ),
                  onTap: () => _exportJson(context, ref),
                ),
                Divider(height: 1, color: vc.border),
                ListTile(
                  leading: Icon(LucideIcons.upload,
                      size: 18, color: vc.textSecondary),
                  title: const Text('Restore from JSON backup'),
                  subtitle: const Text('Replaces current local ledger'),
                  onTap: () => _restoreJson(context, ref),
                ),
                Divider(height: 1, color: vc.border),
                ListTile(
                  leading: Icon(LucideIcons.fileSpreadsheet,
                      size: 18, color: vc.textSecondary),
                  title: const Text('Export transactions CSV'),
                  subtitle: const Text('Open in Google Sheets or Excel'),
                  onTap: () => _exportCsv(context, ref),
                ),
                Divider(height: 1, color: vc.border),
                ListTile(
                  leading: Icon(LucideIcons.fileText,
                      size: 18, color: vc.textSecondary),
                  title: const Text('Share monthly statement'),
                  subtitle: const Text('Plain-text income & expense summary'),
                  onTap: () => _shareStatement(context, ref),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Android Widgets Sync
          Text('Android widgets',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          VoidCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '4 Void Money home-screen widgets are included: Quick Log Bar (4x1), Balance & Wallets (4x2), Safe-to-Spend Pulse (2x2), and Piggy Bank Tracker (2x2).',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () async {
                    await ref.read(widgetSyncProvider).syncAll();
                    if (context.mounted) {
                      showVoidToast(
                        context,
                        'Synced latest balances to Android home widgets.',
                      );
                    }
                  },
                  icon: const Icon(LucideIcons.refreshCw, size: 15),
                  label: const Text('Refresh home widgets now'),
                ),
              ],
            ),
          ),

          if (templates.isNotEmpty) ...[
            const SizedBox(height: 18),
            Text('Quick templates',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            VoidCard(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Column(
                children: [
                  for (var i = 0; i < templates.length; i++) ...[
                    if (i > 0) Divider(height: 1, color: vc.border),
                    ListTile(
                      dense: true,
                      title: Text(templates[i].name),
                      subtitle: Text(
                        '${templates[i].type} · ₱${(templates[i].amountCentavos / 100).toStringAsFixed(0)}',
                      ),
                      trailing: IconButton(
                        icon: Icon(LucideIcons.trash2,
                            size: 16, color: vc.textMuted),
                        onPressed: () async {
                          await ref
                              .read(databaseProvider)
                              .deleteTemplate(templates[i].id);
                          await ref.read(widgetSyncProvider).syncAll();
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _setupPinDialog(BuildContext context, WidgetRef ref) async {
    final ctrl = TextEditingController();
    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Set 4-digit PIN'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          obscureText: true,
          maxLength: 4,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(hintText: 'Enter 4 digits'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              final pin = ctrl.text.trim();
              if (pin.length != 4 || int.tryParse(pin) == null) return;
              await ref.read(appLockServiceProvider).savePin(pin);
              await ref.read(databaseProvider).updateSettings(
                    const AppSettingsCompanion(pinEnabled: Value(true)),
                  );
              if (ctx.mounted) Navigator.pop(ctx, true);
            },
            child: const Text('Enable PIN'),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (saved == true && context.mounted) {
      showVoidToast(context, '4-digit PIN lock enabled.');
    }
  }

  Future<void> _exportJson(BuildContext context, WidgetRef ref) async {
    try {
      final json = await ref.read(backupServiceProvider).exportJson();
      final stamp = DateFormat('yyyyMMdd_HHmm').format(DateTime.now());
      final filename = 'void_money_backup_$stamp.json';
      if (kIsWeb) {
        if (context.mounted) {
          showVoidToast(context, 'Backup generated (${json.length} bytes).');
        }
        return;
      }
      final dir = await getTemporaryDirectory();
      final file = File(p.join(dir.path, filename));
      await file.writeAsString(json);
      await Share.shareXFiles([XFile(file.path)], text: 'Void Money Backup');
    } catch (e) {
      if (context.mounted) {
        showVoidToast(context, 'Export failed: $e', isError: true);
      }
    }
  }

  Future<void> _restoreJson(BuildContext context, WidgetRef ref) async {
    try {
      final picked = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
        withData: true,
      );
      if (picked == null || picked.files.isEmpty) return;
      final file = picked.files.first;
      String content;
      if (file.bytes != null) {
        content = utf8.decode(file.bytes!);
      } else if (file.path != null) {
        content = await File(file.path!).readAsString();
      } else {
        return;
      }
      await ref.read(backupServiceProvider).restoreJson(content);
      await ref.read(widgetSyncProvider).syncAll();
      if (context.mounted) {
        showVoidToast(context, 'Backup restored cleanly.');
      }
    } catch (e) {
      if (context.mounted) {
        showVoidToast(context, 'Restore failed: $e', isError: true);
      }
    }
  }

  Future<void> _exportCsv(BuildContext context, WidgetRef ref) async {
    try {
      final csv = await ref.read(backupServiceProvider).exportCsv();
      final stamp = DateFormat('yyyyMMdd').format(DateTime.now());
      if (kIsWeb) {
        if (context.mounted) {
          showVoidToast(context, 'CSV ready (${csv.split('\n').length - 1} rows).');
        }
        return;
      }
      final dir = await getTemporaryDirectory();
      final file = File(p.join(dir.path, 'void_money_transactions_$stamp.csv'));
      await file.writeAsString(csv);
      await Share.shareXFiles([XFile(file.path)], text: 'Void Money CSV');
    } catch (e) {
      if (context.mounted) {
        showVoidToast(context, 'CSV export failed: $e', isError: true);
      }
    }
  }

  Future<void> _shareStatement(BuildContext context, WidgetRef ref) async {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, 1);
    final end = DateTime(now.year, now.month + 1, 1);
    final statement =
        await ref.read(backupServiceProvider).buildPeriodStatement(start, end);
    if (kIsWeb) {
      if (context.mounted) {
        showDialog<void>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Monthly statement'),
            content: SingleChildScrollView(child: Text(statement)),
            actions: [
              FilledButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Close'),
              ),
            ],
          ),
        );
      }
      return;
    }
    await Share.share(statement, subject: 'Void Money Monthly Statement');
  }
}
