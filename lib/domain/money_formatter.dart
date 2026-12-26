import 'package:intl/intl.dart';

class MoneyFormatter {
  MoneyFormatter._();

  static final NumberFormat _decimalFmt = NumberFormat('#,##0.00', 'en_US');
  static final NumberFormat _wholeFmt = NumberFormat('#,##0', 'en_US');

  /// Formats integer centavos (e.g. 125050 -> "₱1,250.50").
  static String format(
    int centavos, {
    String symbol = '₱',
    bool showSign = false,
    bool trimZeroDecimals = false,
    bool compact = false,
    bool masked = false,
  }) {
    if (masked) {
      return '$symbol••••';
    }
    final isNeg = centavos < 0;
    final absCentavos = centavos.abs();
    final pesos = absCentavos / 100.0;

    final signPrefix = isNeg
        ? '-'
        : (showSign && centavos > 0 ? '+' : '');

    if (compact) {
      if (pesos >= 1000000) {
        final v = pesos / 1000000;
        return '$signPrefix$symbol${v.toStringAsFixed(v >= 10 ? 1 : 2)}M';
      }
      if (pesos >= 1000) {
        final v = pesos / 1000;
        final text = v == v.roundToDouble()
            ? v.toStringAsFixed(0)
            : v.toStringAsFixed(1);
        return '$signPrefix$symbol${text}k';
      }
    }

    if (trimZeroDecimals && absCentavos % 100 == 0) {
      return '$signPrefix$symbol${_wholeFmt.format(absCentavos ~/ 100)}';
    }
    return '$signPrefix$symbol${_decimalFmt.format(pesos)}';
  }

  /// Parses a user peso string (e.g. "1,250.50" or "500") into centavos.
  static int? parsePesosToCentavos(String raw) {
    final cleaned = raw.replaceAll(RegExp(r'[^0-9.\-]'), '');
    if (cleaned.isEmpty || cleaned == '.' || cleaned == '-') return null;
    final val = double.tryParse(cleaned);
    if (val == null || val.isNaN || val.isInfinite) return null;
    return (val * 100).round();
  }

  /// Evaluates a calculator keypad expression (supports +, -, ×/*, ÷/, decimals).
  /// Returns centavos, or null if invalid or division by zero.
  static int? evaluateExpressionToCentavos(String raw) {
    final expr = raw
        .replaceAll(' ', '')
        .replaceAll(',', '')
        .replaceAll('×', '*')
        .replaceAll('÷', '/');
    if (expr.isEmpty) return 0;

    // Trim trailing operator so partial expressions like "120+" still preview 120.
    var normalized = expr;
    while (normalized.isNotEmpty &&
        '+-*/.'.contains(normalized[normalized.length - 1])) {
      normalized = normalized.substring(0, normalized.length - 1);
    }
    if (normalized.isEmpty) return 0;

    final tokens = <String>[];
    final buf = StringBuffer();
    for (var i = 0; i < normalized.length; i++) {
      final ch = normalized[i];
      final isUnaryMinus =
          ch == '-' && (i == 0 || '+-*/'.contains(normalized[i - 1]));
      if ('0123456789.'.contains(ch) || isUnaryMinus) {
        buf.write(ch);
      } else if ('+-*/'.contains(ch)) {
        if (buf.isNotEmpty) {
          tokens.add(buf.toString());
          buf.clear();
        }
        tokens.add(ch);
      } else {
        return null;
      }
    }
    if (buf.isNotEmpty) {
      tokens.add(buf.toString());
    }
    if (tokens.isEmpty) return 0;

    // First pass: * and /
    final pass1 = <dynamic>[];
    final firstNum = double.tryParse(tokens.first);
    if (firstNum == null) return null;
    pass1.add(firstNum);

    var idx = 1;
    while (idx + 1 < tokens.length) {
      final op = tokens[idx];
      final rhs = double.tryParse(tokens[idx + 1]);
      if (rhs == null) return null;
      if (op == '*') {
        pass1[pass1.length - 1] = (pass1.last as double) * rhs;
      } else if (op == '/') {
        if (rhs == 0) return null;
        pass1[pass1.length - 1] = (pass1.last as double) / rhs;
      } else {
        pass1.add(op);
        pass1.add(rhs);
      }
      idx += 2;
    }

    // Second pass: + and -
    var acc = pass1.first as double;
    var j = 1;
    while (j + 1 < pass1.length) {
      final op = pass1[j] as String;
      final rhs = pass1[j + 1] as double;
      if (op == '+') {
        acc += rhs;
      } else if (op == '-') {
        acc -= rhs;
      }
      j += 2;
    }

    if (acc.isNaN || acc.isInfinite) return null;
    return (acc * 100).round();
  }
}
