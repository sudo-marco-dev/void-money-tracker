import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../domain/money_formatter.dart';
import '../../theme/void_theme.dart';

/// Base Void container. Declares elevation once via a crisp 1px hairline border.
class VoidCard extends StatelessWidget {
  const VoidCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.margin,
    this.borderRadius = 16,
    this.color,
    this.borderColor,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final Color? color;
  final Color? borderColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final vc = context.vc;
    final box = Container(
      margin: margin,
      decoration: BoxDecoration(
        color: color ?? vc.surface,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: borderColor ?? vc.border, width: 1),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(borderRadius),
        child: onTap == null
            ? Padding(padding: padding, child: child)
            : InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(borderRadius),
                child: Padding(padding: padding, child: child),
              ),
      ),
    );
    return box;
  }
}

/// Monetary figure with guaranteed tabular numerals and optional privacy mask.
class AmountText extends StatelessWidget {
  const AmountText(
    this.centavos, {
    super.key,
    this.style,
    this.symbol = '₱',
    this.showSign = false,
    this.trimZeroDecimals = false,
    this.compact = false,
    this.masked = false,
    this.textAlign,
  });

  final int centavos;
  final TextStyle? style;
  final String symbol;
  final bool showSign;
  final bool trimZeroDecimals;
  final bool compact;
  final bool masked;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    final base = style ?? Theme.of(context).textTheme.titleMedium!;
    final merged = base.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return Text(
      MoneyFormatter.format(
        centavos,
        symbol: symbol,
        showSign: showSign,
        trimZeroDecimals: trimZeroDecimals,
        compact: compact,
        masked: masked,
      ),
      style: merged,
      textAlign: textAlign,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}

/// Clean segmented pill selector with high-contrast active state.
class VoidSegmentedControl<T> extends StatelessWidget {
  const VoidSegmentedControl({
    super.key,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final T value;
  final List<({T value, String label})> options;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final vc = context.vc;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: vc.surfaceElevated,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: vc.border),
      ),
      child: Row(
        children: options.map((opt) {
          final active = opt.value == value;
          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onChanged(opt.value),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                curve: Curves.easeOutCubic,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: active ? vc.surface : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                  border: active ? Border.all(color: vc.border) : null,
                ),
                child: Text(
                  opt.label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                    color: active ? vc.textPrimary : vc.textSecondary,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

/// Hairline linear progress bar with smooth fill animation.
class VoidProgressBar extends StatelessWidget {
  const VoidProgressBar({
    super.key,
    required this.value,
    this.color,
    this.height = 6,
  });

  final double value;
  final Color? color;
  final double height;

  @override
  Widget build(BuildContext context) {
    final vc = context.vc;
    final clamped = value.clamp(0.0, 1.0);
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: Container(
        height: height,
        width: double.infinity,
        color: vc.surfaceElevated,
        child: FractionallySizedBox(
          alignment: Alignment.centerLeft,
          widthFactor: clamped,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              color: color ?? vc.accent,
              borderRadius: BorderRadius.circular(height),
            ),
          ),
        ),
      ),
    );
  }
}

/// Subtle Tarsi-style floating toast shown after logging transactions or actions.
void showVoidToast(
  BuildContext context,
  String message, {
  bool isError = false,
}) {
  final vc = context.vc;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        backgroundColor: vc.surfaceElevated,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            color: isError ? vc.expense : vc.border,
          ),
        ),
        duration: const Duration(milliseconds: 2800),
        content: Row(
          children: [
            Icon(
              isError ? LucideIcons.circleAlert : LucideIcons.circleCheck,
              size: 18,
              color: isError ? vc.expense : vc.accent,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: TextStyle(
                  color: vc.textPrimary,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
}

/// Reusable empty state widget with clear action button.
class VoidEmptyState extends StatelessWidget {
  const VoidEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final vc = context.vc;
    return VoidCard(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: vc.surfaceElevated,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: vc.border),
            ),
            child: Icon(icon, size: 20, color: vc.textSecondary),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 16),
            FilledButton(
              onPressed: onAction,
              child: Text(actionLabel!),
            ),
          ],
        ],
      ),
    );
  }
}

/// Minimal 4-Tab Dock with elevated center Quick-Add (+) button.
class VoidBottomDock extends StatelessWidget {
  const VoidBottomDock({
    super.key,
    required this.currentIndex,
    required this.onSelectTab,
    required this.onTapAdd,
  });

  final int currentIndex;
  final ValueChanged<int> onSelectTab;
  final VoidCallback onTapAdd;

  @override
  Widget build(BuildContext context) {
    final vc = context.vc;
    return Container(
      decoration: BoxDecoration(
        color: vc.surface,
        border: Border(top: BorderSide(color: vc.border, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 66,
          child: Row(
            children: [
              _DockItem(
                icon: LucideIcons.layoutGrid,
                label: 'Home',
                active: currentIndex == 0,
                onTap: () => onSelectTab(0),
              ),
              _DockItem(
                icon: LucideIcons.trendingUp,
                label: 'Plan',
                active: currentIndex == 1,
                onTap: () => onSelectTab(1),
              ),
              Expanded(
                child: Center(
                  child: Semantics(
                    button: true,
                    label: 'Quick add transaction',
                    child: InkWell(
                      onTap: onTapAdd,
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        width: 52,
                        height: 44,
                        decoration: BoxDecoration(
                          color: vc.accent,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          LucideIcons.plus,
                          color: vc.onAccent,
                          size: 22,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              _DockItem(
                icon: LucideIcons.piggyBank,
                label: 'Vault',
                active: currentIndex == 2,
                onTap: () => onSelectTab(2),
              ),
              _DockItem(
                icon: LucideIcons.pieChart,
                label: 'Insights',
                active: currentIndex == 3,
                onTap: () => onSelectTab(3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DockItem extends StatelessWidget {
  const _DockItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final vc = context.vc;
    final color = active ? vc.accent : vc.textMuted;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
