class WalletPreset {
  const WalletPreset({
    required this.presetType,
    required this.name,
    required this.colorHex,
    required this.iconKey,
    required this.subtitle,
    this.defaultSelected = false,
  });

  final String presetType;
  final String name;
  final String colorHex;
  final String iconKey;
  final String subtitle;
  final bool defaultSelected;
}

class CategorySeed {
  const CategorySeed({
    required this.name,
    required this.type,
    required this.iconKey,
    required this.colorHex,
  });

  final String name;
  final String type;
  final String iconKey;
  final String colorHex;
}

const List<WalletPreset> phWalletPresets = [
  WalletPreset(
    presetType: 'cash',
    name: 'Cash',
    colorHex: '#10B981',
    iconKey: 'banknote',
    subtitle: 'Physical wallet & bills',
    defaultSelected: true,
  ),
  WalletPreset(
    presetType: 'gcash',
    name: 'GCash',
    colorHex: '#007DFE',
    iconKey: 'smartphone',
    subtitle: 'E-wallet & QR payments',
    defaultSelected: true,
  ),
  WalletPreset(
    presetType: 'maya',
    name: 'Maya',
    colorHex: '#00B25A',
    iconKey: 'credit_card',
    subtitle: 'E-wallet & savings',
  ),
  WalletPreset(
    presetType: 'seabank',
    name: 'SeaBank',
    colorHex: '#F26522',
    iconKey: 'landmark',
    subtitle: 'Digital bank',
  ),
  WalletPreset(
    presetType: 'gotyme',
    name: 'GoTyme',
    colorHex: '#06B6D4',
    iconKey: 'landmark',
    subtitle: 'GoSave & debit',
  ),
  WalletPreset(
    presetType: 'bpi',
    name: 'BPI',
    colorHex: '#DC2626',
    iconKey: 'building_2',
    subtitle: 'Bank account',
  ),
  WalletPreset(
    presetType: 'bdo',
    name: 'BDO',
    colorHex: '#2563EB',
    iconKey: 'building_2',
    subtitle: 'Bank account',
  ),
];

const List<CategorySeed> defaultCategories = [
  // Expenses
  CategorySeed(
    name: 'Food & Dining',
    type: 'expense',
    iconKey: 'utensils',
    colorHex: '#F97316',
  ),
  CategorySeed(
    name: 'Coffee & Merienda',
    type: 'expense',
    iconKey: 'coffee',
    colorHex: '#D97706',
  ),
  CategorySeed(
    name: 'Groceries',
    type: 'expense',
    iconKey: 'shopping_cart',
    colorHex: '#22C55E',
  ),
  CategorySeed(
    name: 'Commute & Grab',
    type: 'expense',
    iconKey: 'car',
    colorHex: '#38BDF8',
  ),
  CategorySeed(
    name: 'Bills & Utilities',
    type: 'expense',
    iconKey: 'zap',
    colorHex: '#EAB308',
  ),
  CategorySeed(
    name: 'Load & Internet',
    type: 'expense',
    iconKey: 'wifi',
    colorHex: '#06B6D4',
  ),
  CategorySeed(
    name: 'Rent & Home',
    type: 'expense',
    iconKey: 'home',
    colorHex: '#6366F1',
  ),
  CategorySeed(
    name: 'Shopping',
    type: 'expense',
    iconKey: 'shopping_bag',
    colorHex: '#EC4899',
  ),
  CategorySeed(
    name: 'Health & Pharmacy',
    type: 'expense',
    iconKey: 'heart_pulse',
    colorHex: '#F43F5E',
  ),
  CategorySeed(
    name: 'Subscriptions',
    type: 'expense',
    iconKey: 'repeat',
    colorHex: '#8B5CF6',
  ),
  CategorySeed(
    name: 'Family & Padala',
    type: 'expense',
    iconKey: 'users',
    colorHex: '#14B8A6',
  ),
  CategorySeed(
    name: 'Leisure & Social',
    type: 'expense',
    iconKey: 'sparkles',
    colorHex: '#A855F7',
  ),
  CategorySeed(
    name: 'Other Expense',
    type: 'expense',
    iconKey: 'circle_ellipsis',
    colorHex: '#94A3B8',
  ),

  // Income
  CategorySeed(
    name: 'Salary / Sweldo',
    type: 'income',
    iconKey: 'briefcase',
    colorHex: '#10B981',
  ),
  CategorySeed(
    name: 'Freelance & Sideline',
    type: 'income',
    iconKey: 'laptop',
    colorHex: '#22C55E',
  ),
  CategorySeed(
    name: 'Allowance',
    type: 'income',
    iconKey: 'hand_coins',
    colorHex: '#34D399',
  ),
  CategorySeed(
    name: 'Business & Sales',
    type: 'income',
    iconKey: 'store',
    colorHex: '#06B6D4',
  ),
  CategorySeed(
    name: 'Interest & Cashback',
    type: 'income',
    iconKey: 'trending_up',
    colorHex: '#38BDF8',
  ),
  CategorySeed(
    name: 'Gift & Refund',
    type: 'income',
    iconKey: 'gift',
    colorHex: '#F59E0B',
  ),
  CategorySeed(
    name: 'Other Income',
    type: 'income',
    iconKey: 'plus_circle',
    colorHex: '#94A3B8',
  ),
];
