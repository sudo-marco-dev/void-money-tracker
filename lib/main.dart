import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_widget/home_widget.dart';

import 'data/db/app_database.dart';
import 'features/home/home_tab.dart';
import 'features/insights/insights_tab.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/plan/plan_tab.dart';
import 'features/quick_add/quick_add_sheet.dart';
import 'features/settings/app_lock_screen.dart';
import 'features/vault/vault_tab.dart';
import 'providers/app_providers.dart';
import 'theme/void_theme.dart';
import 'ui/components/void_components.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  runApp(const ProviderScope(child: VoidMoneyApp()));
}

class VoidMoneyApp extends ConsumerWidget {
  const VoidMoneyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsStreamProvider).valueOrNull;
    final accentKey = settings?.accentKey ?? 'emerald';
    final themeMode = switch (settings?.themeMode) {
      'light' => ThemeMode.light,
      'system' => ThemeMode.system,
      _ => ThemeMode.dark,
    };

    return MaterialApp(
      title: 'Void Money',
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: VoidTheme.build(
        brightness: Brightness.light,
        accentKey: accentKey,
      ),
      darkTheme: VoidTheme.build(
        brightness: Brightness.dark,
        accentKey: accentKey,
      ),
      home: const _RootGate(),
    );
  }
}

class _RootGate extends ConsumerStatefulWidget {
  const _RootGate();

  @override
  ConsumerState<_RootGate> createState() => _RootGateState();
}

class _RootGateState extends ConsumerState<_RootGate> {
  bool _unlocked = false;
  bool _bootstrapped = false;

  void _bootstrapOnce(AppSetting settings) {
    if (_bootstrapped) return;
    _bootstrapped = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (settings.privacyMaskDefault) {
        ref.read(privacyMaskedProvider.notifier).state = true;
      }
      if (settings.onboardingComplete) {
        final posted = await ref
            .read(ledgerServiceProvider)
            .processAutoPostRecurring();
        if (posted > 0 || true) {
          await ref.read(widgetSyncProvider).syncAll();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final settingsAsync = ref.watch(settingsStreamProvider);
    return settingsAsync.when(
      loading: () => Scaffold(
        backgroundColor: context.vc.canvas,
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (err, _) => Scaffold(
        backgroundColor: context.vc.canvas,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Could not open local vault: $err'),
          ),
        ),
      ),
      data: (settings) {
        _bootstrapOnce(settings);
        if (settings.pinEnabled && !_unlocked) {
          return AppLockScreen(
            biometricEnabled: settings.biometricEnabled,
            onUnlocked: () => setState(() => _unlocked = true),
          );
        }
        if (!settings.onboardingComplete) {
          return const OnboardingScreen();
        }
        return const VoidShell();
      },
    );
  }
}

class VoidShell extends ConsumerStatefulWidget {
  const VoidShell({super.key});

  @override
  ConsumerState<VoidShell> createState() => _VoidShellState();
}

class _VoidShellState extends ConsumerState<VoidShell> {
  StreamSubscription<Uri?>? _widgetUriSub;

  @override
  void initState() {
    super.initState();
    _initWidgetDeepLinks();
  }

  Future<void> _initWidgetDeepLinks() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    try {
      final initialUri = await HomeWidget.initiallyLaunchedFromHomeWidget();
      if (initialUri != null && mounted) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _handleWidgetUri(initialUri);
        });
      }
      _widgetUriSub = HomeWidget.widgetClicked.listen((uri) {
        if (uri != null && mounted) {
          _handleWidgetUri(uri);
        }
      });
    } catch (e) {
      debugPrint('Widget deep-link listener skipped: $e');
    }
  }

  void _handleWidgetUri(Uri uri) {
    if (uri.scheme != 'voidmoney') return;
    if (uri.host == 'add') {
      final type = uri.queryParameters['type'] ?? 'expense';
      final tmplId = int.tryParse(uri.queryParameters['templateId'] ?? '');
      showQuickAddSheet(
        context,
        initialType: type,
        templateId: tmplId,
      );
    } else if (uri.host == 'plan') {
      ref.read(activeTabProvider.notifier).state = 1;
    } else if (uri.host == 'vault' || uri.host == 'piggy') {
      ref.read(activeTabProvider.notifier).state = 2;
    }
  }

  @override
  void dispose() {
    _widgetUriSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tab = ref.watch(activeTabProvider);
    final screens = const [
      HomeTab(),
      PlanTab(),
      VaultTab(),
      InsightsTab(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: tab,
        children: screens,
      ),
      bottomNavigationBar: VoidBottomDock(
        currentIndex: tab,
        onSelectTab: (i) => ref.read(activeTabProvider.notifier).state = i,
        onTapAdd: () => showQuickAddSheet(context),
      ),
    );
  }
}
