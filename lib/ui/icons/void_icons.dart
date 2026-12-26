import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class VoidIcons {
  VoidIcons._();

  static const Map<String, IconData> _map = {
    'wallet': LucideIcons.wallet,
    'banknote': LucideIcons.banknote,
    'smartphone': LucideIcons.smartphone,
    'credit_card': LucideIcons.creditCard,
    'landmark': LucideIcons.landmark,
    'building_2': LucideIcons.building2,
    'utensils': LucideIcons.utensils,
    'coffee': LucideIcons.coffee,
    'shopping_cart': LucideIcons.shoppingCart,
    'car': LucideIcons.car,
    'zap': LucideIcons.zap,
    'wifi': LucideIcons.wifi,
    'home': LucideIcons.house,
    'shopping_bag': LucideIcons.shoppingBag,
    'heart_pulse': LucideIcons.heartPulse,
    'repeat': LucideIcons.repeat,
    'users': LucideIcons.users,
    'sparkles': LucideIcons.sparkles,
    'circle_ellipsis': LucideIcons.ellipsis,
    'briefcase': LucideIcons.briefcase,
    'laptop': LucideIcons.laptop,
    'hand_coins': LucideIcons.handCoins,
    'store': LucideIcons.store,
    'trending_up': LucideIcons.trendingUp,
    'gift': LucideIcons.gift,
    'plus_circle': LucideIcons.circlePlus,
    'piggy_bank': LucideIcons.piggyBank,
    'plane': LucideIcons.plane,
    'shield': LucideIcons.shieldCheck,
    'graduation_cap': LucideIcons.graduationCap,
    'smartphone_goal': LucideIcons.smartphone,
    'bike': LucideIcons.bike,
    'tag': LucideIcons.tag,
  };

  static IconData byKey(String key) => _map[key] ?? LucideIcons.circleDot;

  static const List<String> piggyIconKeys = [
    'piggy_bank',
    'plane',
    'shield',
    'home',
    'laptop',
    'smartphone_goal',
    'car',
    'graduation_cap',
    'gift',
  ];

  static const List<String> categoryIconKeys = [
    'utensils',
    'coffee',
    'shopping_cart',
    'car',
    'zap',
    'wifi',
    'home',
    'shopping_bag',
    'heart_pulse',
    'repeat',
    'users',
    'sparkles',
    'briefcase',
    'laptop',
    'hand_coins',
    'store',
    'gift',
    'tag',
  ];

  static Color parseHex(String hex, {Color fallback = const Color(0xFF10B981)}) {
    final cleaned = hex.replaceAll('#', '').trim();
    if (cleaned.length == 6) {
      final v = int.tryParse('FF$cleaned', radix: 16);
      if (v != null) return Color(v);
    } else if (cleaned.length == 8) {
      final v = int.tryParse(cleaned, radix: 16);
      if (v != null) return Color(v);
    }
    return fallback;
  }

  static String toHex(Color color) {
    final r = (color.r * 255).round().toRadixString(16).padLeft(2, '0');
    final g = (color.g * 255).round().toRadixString(16).padLeft(2, '0');
    final b = (color.b * 255).round().toRadixString(16).padLeft(2, '0');
    return '#${r.toUpperCase()}${g.toUpperCase()}${b.toUpperCase()}';
  }
}
