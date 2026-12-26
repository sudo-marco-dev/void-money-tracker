import 'package:drift/drift.dart';

class Wallets extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 60)();
  TextColumn get presetType => text().withDefault(const Constant('custom'))();
  IntColumn get balanceCentavos => integer().withDefault(const Constant(0))();
  TextColumn get colorHex => text().withDefault(const Constant('#10B981'))();
  TextColumn get iconKey => text().withDefault(const Constant('wallet'))();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 60)();
  /// 'expense' or 'income'
  TextColumn get type => text()();
  TextColumn get iconKey => text().withDefault(const Constant('tag'))();
  TextColumn get colorHex => text().withDefault(const Constant('#94A3B8'))();
  IntColumn get parentId => integer().nullable()();
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

class Transactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  /// 'expense', 'income', 'transfer', 'debt_repayment'
  TextColumn get type => text()();
  IntColumn get amountCentavos => integer()();
  IntColumn get feeCentavos => integer().withDefault(const Constant(0))();
  IntColumn get walletId => integer().references(Wallets, #id)();
  IntColumn get toWalletId => integer().nullable().references(Wallets, #id)();
  IntColumn get categoryId =>
      integer().nullable().references(Categories, #id)();
  TextColumn get note => text().withDefault(const Constant(''))();
  DateTimeColumn get occurredAt => dateTime()();
  IntColumn get recurringRuleId => integer().nullable()();
  IntColumn get debtId => integer().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class Templates extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 60)();
  TextColumn get type => text()();
  IntColumn get amountCentavos => integer()();
  IntColumn get feeCentavos => integer().withDefault(const Constant(0))();
  IntColumn get walletId => integer().references(Wallets, #id)();
  IntColumn get toWalletId => integer().nullable().references(Wallets, #id)();
  IntColumn get categoryId =>
      integer().nullable().references(Categories, #id)();
  TextColumn get note => text().withDefault(const Constant(''))();
  IntColumn get useCount => integer().withDefault(const Constant(0))();
}

class Budgets extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 60)();
  /// Null means overall monthly/payday budget.
  IntColumn get categoryId =>
      integer().nullable().references(Categories, #id)();
  IntColumn get limitCentavos => integer()();
  /// 'monthly' or 'payday'
  TextColumn get period => text().withDefault(const Constant('monthly'))();
  IntColumn get resetDay => integer().withDefault(const Constant(1))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}

class RecurringRules extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  /// 'expense', 'income', 'transfer'
  TextColumn get type => text()();
  IntColumn get amountCentavos => integer()();
  IntColumn get walletId => integer().references(Wallets, #id)();
  IntColumn get toWalletId => integer().nullable().references(Wallets, #id)();
  IntColumn get categoryId =>
      integer().nullable().references(Categories, #id)();
  /// 'daily', 'weekly', 'biweekly', 'semi_monthly_15_30', 'monthly', 'yearly'
  TextColumn get cadence => text().withDefault(const Constant('monthly'))();
  DateTimeColumn get nextDueAt => dateTime()();
  BoolColumn get autoPost => boolean().withDefault(const Constant(false))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get note => text().withDefault(const Constant(''))();
}

class PiggyBanks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 60)();
  TextColumn get iconKey => text().withDefault(const Constant('piggy_bank'))();
  TextColumn get colorHex => text().withDefault(const Constant('#10B981'))();
  IntColumn get targetCentavos => integer()();
  DateTimeColumn get targetDate => dateTime().nullable()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  BoolColumn get isPinnedWidget =>
      boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class PiggyAllocations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get piggyBankId => integer().references(PiggyBanks, #id)();
  IntColumn get walletId => integer().references(Wallets, #id)();
  IntColumn get amountCentavos => integer().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {piggyBankId, walletId},
      ];
}

class PiggyLedger extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get piggyBankId => integer().references(PiggyBanks, #id)();
  IntColumn get walletId => integer().references(Wallets, #id)();
  /// Positive = top-up earmark, negative = withdraw / break.
  IntColumn get deltaCentavos => integer()();
  TextColumn get note => text().withDefault(const Constant(''))();
  DateTimeColumn get occurredAt => dateTime().withDefault(currentDateAndTime)();
}

class Debts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get personName => text().withLength(min: 1, max: 80)();
  /// 'owed_to_me' or 'i_owe'
  TextColumn get direction => text()();
  IntColumn get principalCentavos => integer()();
  IntColumn get remainingCentavos => integer()();
  DateTimeColumn get dueDate => dateTime().nullable()();
  TextColumn get note => text().withDefault(const Constant(''))();
  BoolColumn get isSettled => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class AppSettings extends Table {
  IntColumn get id => integer()();
  TextColumn get currencyCode => text().withDefault(const Constant('PHP'))();
  TextColumn get currencySymbol => text().withDefault(const Constant('₱'))();
  /// 'dark', 'light', 'system'
  TextColumn get themeMode => text().withDefault(const Constant('dark'))();
  /// 'emerald', 'monochrome', 'amber', 'cobalt'
  TextColumn get accentKey => text().withDefault(const Constant('emerald'))();
  /// 'monthly' (resetDay 1..28) or 'semi_monthly_15_30'
  TextColumn get paydayMode => text().withDefault(const Constant('monthly'))();
  IntColumn get paydayResetDay => integer().withDefault(const Constant(1))();
  BoolColumn get privacyMaskDefault =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get pinEnabled => boolean().withDefault(const Constant(false))();
  BoolColumn get biometricEnabled =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get onboardingComplete =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
