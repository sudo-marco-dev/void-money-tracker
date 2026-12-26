import 'package:flutter/material.dart';

class VoidAccentPreset {
  const VoidAccentPreset({
    required this.key,
    required this.label,
    required this.darkColor,
    required this.lightColor,
    required this.onDarkColor,
    required this.onLightColor,
  });

  final String key;
  final String label;
  final Color darkColor;
  final Color lightColor;
  final Color onDarkColor;
  final Color onLightColor;
}

const List<VoidAccentPreset> voidAccentPresets = [
  VoidAccentPreset(
    key: 'emerald',
    label: 'Emerald',
    darkColor: Color(0xFF10B981),
    lightColor: Color(0xFF059669),
    onDarkColor: Color(0xFF04140D),
    onLightColor: Color(0xFFFFFFFF),
  ),
  VoidAccentPreset(
    key: 'monochrome',
    label: 'Monochrome',
    darkColor: Color(0xFFF4F4F6),
    lightColor: Color(0xFF111216),
    onDarkColor: Color(0xFF050507),
    onLightColor: Color(0xFFFFFFFF),
  ),
  VoidAccentPreset(
    key: 'amber',
    label: 'Warm Amber',
    darkColor: Color(0xFFF59E0B),
    lightColor: Color(0xFFD97706),
    onDarkColor: Color(0xFF181002),
    onLightColor: Color(0xFFFFFFFF),
  ),
  VoidAccentPreset(
    key: 'cobalt',
    label: 'Cobalt',
    darkColor: Color(0xFF3B82F6),
    lightColor: Color(0xFF2563EB),
    onDarkColor: Color(0xFFFFFFFF),
    onLightColor: Color(0xFFFFFFFF),
  ),
];

VoidAccentPreset accentPresetByKey(String key) {
  return voidAccentPresets.firstWhere(
    (p) => p.key == key,
    orElse: () => voidAccentPresets.first,
  );
}

class VoidColors extends ThemeExtension<VoidColors> {
  const VoidColors({
    required this.canvas,
    required this.surface,
    required this.surfaceElevated,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.accent,
    required this.onAccent,
    required this.income,
    required this.expense,
    required this.transfer,
    required this.warning,
  });

  final Color canvas;
  final Color surface;
  final Color surfaceElevated;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color accent;
  final Color onAccent;
  final Color income;
  final Color expense;
  final Color transfer;
  final Color warning;

  @override
  VoidColors copyWith({
    Color? canvas,
    Color? surface,
    Color? surfaceElevated,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? accent,
    Color? onAccent,
    Color? income,
    Color? expense,
    Color? transfer,
    Color? warning,
  }) {
    return VoidColors(
      canvas: canvas ?? this.canvas,
      surface: surface ?? this.surface,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      border: border ?? this.border,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      income: income ?? this.income,
      expense: expense ?? this.expense,
      transfer: transfer ?? this.transfer,
      warning: warning ?? this.warning,
    );
  }

  @override
  VoidColors lerp(ThemeExtension<VoidColors>? other, double t) {
    if (other is! VoidColors) return this;
    return VoidColors(
      canvas: Color.lerp(canvas, other.canvas, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      border: Color.lerp(border, other.border, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      income: Color.lerp(income, other.income, t)!,
      expense: Color.lerp(expense, other.expense, t)!,
      transfer: Color.lerp(transfer, other.transfer, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
    );
  }
}

extension VoidThemeX on BuildContext {
  VoidColors get vc => Theme.of(this).extension<VoidColors>()!;
}

class VoidTheme {
  VoidTheme._();

  static const String fontFamily = 'PlusJakartaSans';

  static ThemeData build({
    required Brightness brightness,
    required String accentKey,
  }) {
    final isDark = brightness == Brightness.dark;
    final preset = accentPresetByKey(accentKey);

    final vc = isDark
        ? VoidColors(
            canvas: const Color(0xFF050507),
            surface: const Color(0xFF0E0E12),
            surfaceElevated: const Color(0xFF16161D),
            border: const Color(0xFF23232E),
            textPrimary: const Color(0xFFF4F4F6),
            textSecondary: const Color(0xFF9C9CAA),
            textMuted: const Color(0xFF6B6B78),
            accent: preset.darkColor,
            onAccent: preset.onDarkColor,
            income: const Color(0xFF22C55E),
            expense: const Color(0xFFF43F5E),
            transfer: const Color(0xFF38BDF8),
            warning: const Color(0xFFF59E0B),
          )
        : VoidColors(
            canvas: const Color(0xFFF6F7F9),
            surface: const Color(0xFFFFFFFF),
            surfaceElevated: const Color(0xFFEEF0F4),
            border: const Color(0xFFE2E5EC),
            textPrimary: const Color(0xFF0D0E12),
            textSecondary: const Color(0xFF565B6A),
            textMuted: const Color(0xFF838896),
            accent: preset.lightColor,
            onAccent: preset.onLightColor,
            income: const Color(0xFF16A34A),
            expense: const Color(0xFFE11D48),
            transfer: const Color(0xFF0284C7),
            warning: const Color(0xFFD97706),
          );

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: vc.accent,
      onPrimary: vc.onAccent,
      secondary: vc.accent,
      onSecondary: vc.onAccent,
      error: vc.expense,
      onError: Colors.white,
      surface: vc.surface,
      onSurface: vc.textPrimary,
      outline: vc.border,
    );

    final baseTextTheme = TextTheme(
      displaySmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.64,
        color: vc.textPrimary,
        height: 1.15,
      ),
      headlineMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 24,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.48,
        color: vc.textPrimary,
        height: 1.2,
      ),
      titleLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.25,
        color: vc.textPrimary,
        height: 1.25,
      ),
      titleMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: vc.textPrimary,
        height: 1.3,
      ),
      bodyLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: vc.textPrimary,
        height: 1.45,
      ),
      bodyMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 13.5,
        fontWeight: FontWeight.w400,
        color: vc.textSecondary,
        height: 1.45,
      ),
      labelLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: vc.textPrimary,
      ),
      labelMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: vc.textSecondary,
      ),
      labelSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: vc.textMuted,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: fontFamily,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: vc.canvas,
      canvasColor: vc.canvas,
      dividerColor: vc.border,
      textTheme: baseTextTheme,
      extensions: [vc],
      appBarTheme: AppBarTheme(
        backgroundColor: vc.canvas,
        foregroundColor: vc.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: baseTextTheme.titleLarge,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: vc.surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: vc.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: vc.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: vc.surfaceElevated,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: vc.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: vc.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: vc.accent, width: 1.5),
        ),
        hintStyle: TextStyle(color: vc.textMuted, fontSize: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: vc.accent,
          foregroundColor: vc.onAccent,
          minimumSize: const Size(44, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontWeight: FontWeight.w600,
            fontSize: 14.5,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: vc.textPrimary,
          side: BorderSide(color: vc.border),
          minimumSize: const Size(44, 46),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
