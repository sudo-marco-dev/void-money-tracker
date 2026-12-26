// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $WalletsTable extends Wallets with TableInfo<$WalletsTable, Wallet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WalletsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 60),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _presetTypeMeta =
      const VerificationMeta('presetType');
  @override
  late final GeneratedColumn<String> presetType = GeneratedColumn<String>(
      'preset_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('custom'));
  static const VerificationMeta _balanceCentavosMeta =
      const VerificationMeta('balanceCentavos');
  @override
  late final GeneratedColumn<int> balanceCentavos = GeneratedColumn<int>(
      'balance_centavos', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _colorHexMeta =
      const VerificationMeta('colorHex');
  @override
  late final GeneratedColumn<String> colorHex = GeneratedColumn<String>(
      'color_hex', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('#10B981'));
  static const VerificationMeta _iconKeyMeta =
      const VerificationMeta('iconKey');
  @override
  late final GeneratedColumn<String> iconKey = GeneratedColumn<String>(
      'icon_key', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('wallet'));
  static const VerificationMeta _isArchivedMeta =
      const VerificationMeta('isArchived');
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
      'is_archived', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_archived" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        presetType,
        balanceCentavos,
        colorHex,
        iconKey,
        isArchived,
        sortOrder,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wallets';
  @override
  VerificationContext validateIntegrity(Insertable<Wallet> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('preset_type')) {
      context.handle(
          _presetTypeMeta,
          presetType.isAcceptableOrUnknown(
              data['preset_type']!, _presetTypeMeta));
    }
    if (data.containsKey('balance_centavos')) {
      context.handle(
          _balanceCentavosMeta,
          balanceCentavos.isAcceptableOrUnknown(
              data['balance_centavos']!, _balanceCentavosMeta));
    }
    if (data.containsKey('color_hex')) {
      context.handle(_colorHexMeta,
          colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta));
    }
    if (data.containsKey('icon_key')) {
      context.handle(_iconKeyMeta,
          iconKey.isAcceptableOrUnknown(data['icon_key']!, _iconKeyMeta));
    }
    if (data.containsKey('is_archived')) {
      context.handle(
          _isArchivedMeta,
          isArchived.isAcceptableOrUnknown(
              data['is_archived']!, _isArchivedMeta));
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Wallet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Wallet(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      presetType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}preset_type'])!,
      balanceCentavos: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}balance_centavos'])!,
      colorHex: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}color_hex'])!,
      iconKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}icon_key'])!,
      isArchived: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_archived'])!,
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $WalletsTable createAlias(String alias) {
    return $WalletsTable(attachedDatabase, alias);
  }
}

class Wallet extends DataClass implements Insertable<Wallet> {
  final int id;
  final String name;
  final String presetType;
  final int balanceCentavos;
  final String colorHex;
  final String iconKey;
  final bool isArchived;
  final int sortOrder;
  final DateTime createdAt;
  const Wallet(
      {required this.id,
      required this.name,
      required this.presetType,
      required this.balanceCentavos,
      required this.colorHex,
      required this.iconKey,
      required this.isArchived,
      required this.sortOrder,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['preset_type'] = Variable<String>(presetType);
    map['balance_centavos'] = Variable<int>(balanceCentavos);
    map['color_hex'] = Variable<String>(colorHex);
    map['icon_key'] = Variable<String>(iconKey);
    map['is_archived'] = Variable<bool>(isArchived);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  WalletsCompanion toCompanion(bool nullToAbsent) {
    return WalletsCompanion(
      id: Value(id),
      name: Value(name),
      presetType: Value(presetType),
      balanceCentavos: Value(balanceCentavos),
      colorHex: Value(colorHex),
      iconKey: Value(iconKey),
      isArchived: Value(isArchived),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
    );
  }

  factory Wallet.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Wallet(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      presetType: serializer.fromJson<String>(json['presetType']),
      balanceCentavos: serializer.fromJson<int>(json['balanceCentavos']),
      colorHex: serializer.fromJson<String>(json['colorHex']),
      iconKey: serializer.fromJson<String>(json['iconKey']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'presetType': serializer.toJson<String>(presetType),
      'balanceCentavos': serializer.toJson<int>(balanceCentavos),
      'colorHex': serializer.toJson<String>(colorHex),
      'iconKey': serializer.toJson<String>(iconKey),
      'isArchived': serializer.toJson<bool>(isArchived),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Wallet copyWith(
          {int? id,
          String? name,
          String? presetType,
          int? balanceCentavos,
          String? colorHex,
          String? iconKey,
          bool? isArchived,
          int? sortOrder,
          DateTime? createdAt}) =>
      Wallet(
        id: id ?? this.id,
        name: name ?? this.name,
        presetType: presetType ?? this.presetType,
        balanceCentavos: balanceCentavos ?? this.balanceCentavos,
        colorHex: colorHex ?? this.colorHex,
        iconKey: iconKey ?? this.iconKey,
        isArchived: isArchived ?? this.isArchived,
        sortOrder: sortOrder ?? this.sortOrder,
        createdAt: createdAt ?? this.createdAt,
      );
  Wallet copyWithCompanion(WalletsCompanion data) {
    return Wallet(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      presetType:
          data.presetType.present ? data.presetType.value : this.presetType,
      balanceCentavos: data.balanceCentavos.present
          ? data.balanceCentavos.value
          : this.balanceCentavos,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      iconKey: data.iconKey.present ? data.iconKey.value : this.iconKey,
      isArchived:
          data.isArchived.present ? data.isArchived.value : this.isArchived,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Wallet(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('presetType: $presetType, ')
          ..write('balanceCentavos: $balanceCentavos, ')
          ..write('colorHex: $colorHex, ')
          ..write('iconKey: $iconKey, ')
          ..write('isArchived: $isArchived, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, presetType, balanceCentavos,
      colorHex, iconKey, isArchived, sortOrder, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Wallet &&
          other.id == this.id &&
          other.name == this.name &&
          other.presetType == this.presetType &&
          other.balanceCentavos == this.balanceCentavos &&
          other.colorHex == this.colorHex &&
          other.iconKey == this.iconKey &&
          other.isArchived == this.isArchived &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt);
}

class WalletsCompanion extends UpdateCompanion<Wallet> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> presetType;
  final Value<int> balanceCentavos;
  final Value<String> colorHex;
  final Value<String> iconKey;
  final Value<bool> isArchived;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  const WalletsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.presetType = const Value.absent(),
    this.balanceCentavos = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.iconKey = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  WalletsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.presetType = const Value.absent(),
    this.balanceCentavos = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.iconKey = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Wallet> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? presetType,
    Expression<int>? balanceCentavos,
    Expression<String>? colorHex,
    Expression<String>? iconKey,
    Expression<bool>? isArchived,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (presetType != null) 'preset_type': presetType,
      if (balanceCentavos != null) 'balance_centavos': balanceCentavos,
      if (colorHex != null) 'color_hex': colorHex,
      if (iconKey != null) 'icon_key': iconKey,
      if (isArchived != null) 'is_archived': isArchived,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  WalletsCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? presetType,
      Value<int>? balanceCentavos,
      Value<String>? colorHex,
      Value<String>? iconKey,
      Value<bool>? isArchived,
      Value<int>? sortOrder,
      Value<DateTime>? createdAt}) {
    return WalletsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      presetType: presetType ?? this.presetType,
      balanceCentavos: balanceCentavos ?? this.balanceCentavos,
      colorHex: colorHex ?? this.colorHex,
      iconKey: iconKey ?? this.iconKey,
      isArchived: isArchived ?? this.isArchived,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (presetType.present) {
      map['preset_type'] = Variable<String>(presetType.value);
    }
    if (balanceCentavos.present) {
      map['balance_centavos'] = Variable<int>(balanceCentavos.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<String>(colorHex.value);
    }
    if (iconKey.present) {
      map['icon_key'] = Variable<String>(iconKey.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WalletsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('presetType: $presetType, ')
          ..write('balanceCentavos: $balanceCentavos, ')
          ..write('colorHex: $colorHex, ')
          ..write('iconKey: $iconKey, ')
          ..write('isArchived: $isArchived, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, Category> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 60),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _iconKeyMeta =
      const VerificationMeta('iconKey');
  @override
  late final GeneratedColumn<String> iconKey = GeneratedColumn<String>(
      'icon_key', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('tag'));
  static const VerificationMeta _colorHexMeta =
      const VerificationMeta('colorHex');
  @override
  late final GeneratedColumn<String> colorHex = GeneratedColumn<String>(
      'color_hex', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('#94A3B8'));
  static const VerificationMeta _parentIdMeta =
      const VerificationMeta('parentId');
  @override
  late final GeneratedColumn<int> parentId = GeneratedColumn<int>(
      'parent_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _isDefaultMeta =
      const VerificationMeta('isDefault');
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
      'is_default', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_default" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, type, iconKey, colorHex, parentId, isDefault, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(Insertable<Category> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('icon_key')) {
      context.handle(_iconKeyMeta,
          iconKey.isAcceptableOrUnknown(data['icon_key']!, _iconKeyMeta));
    }
    if (data.containsKey('color_hex')) {
      context.handle(_colorHexMeta,
          colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta));
    }
    if (data.containsKey('parent_id')) {
      context.handle(_parentIdMeta,
          parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta));
    }
    if (data.containsKey('is_default')) {
      context.handle(_isDefaultMeta,
          isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta));
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Category map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Category(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      iconKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}icon_key'])!,
      colorHex: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}color_hex'])!,
      parentId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}parent_id']),
      isDefault: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_default'])!,
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class Category extends DataClass implements Insertable<Category> {
  final int id;
  final String name;

  /// 'expense' or 'income'
  final String type;
  final String iconKey;
  final String colorHex;
  final int? parentId;
  final bool isDefault;
  final int sortOrder;
  const Category(
      {required this.id,
      required this.name,
      required this.type,
      required this.iconKey,
      required this.colorHex,
      this.parentId,
      required this.isDefault,
      required this.sortOrder});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['icon_key'] = Variable<String>(iconKey);
    map['color_hex'] = Variable<String>(colorHex);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<int>(parentId);
    }
    map['is_default'] = Variable<bool>(isDefault);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      iconKey: Value(iconKey),
      colorHex: Value(colorHex),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      isDefault: Value(isDefault),
      sortOrder: Value(sortOrder),
    );
  }

  factory Category.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Category(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      iconKey: serializer.fromJson<String>(json['iconKey']),
      colorHex: serializer.fromJson<String>(json['colorHex']),
      parentId: serializer.fromJson<int?>(json['parentId']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'iconKey': serializer.toJson<String>(iconKey),
      'colorHex': serializer.toJson<String>(colorHex),
      'parentId': serializer.toJson<int?>(parentId),
      'isDefault': serializer.toJson<bool>(isDefault),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  Category copyWith(
          {int? id,
          String? name,
          String? type,
          String? iconKey,
          String? colorHex,
          Value<int?> parentId = const Value.absent(),
          bool? isDefault,
          int? sortOrder}) =>
      Category(
        id: id ?? this.id,
        name: name ?? this.name,
        type: type ?? this.type,
        iconKey: iconKey ?? this.iconKey,
        colorHex: colorHex ?? this.colorHex,
        parentId: parentId.present ? parentId.value : this.parentId,
        isDefault: isDefault ?? this.isDefault,
        sortOrder: sortOrder ?? this.sortOrder,
      );
  Category copyWithCompanion(CategoriesCompanion data) {
    return Category(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      iconKey: data.iconKey.present ? data.iconKey.value : this.iconKey,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Category(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('iconKey: $iconKey, ')
          ..write('colorHex: $colorHex, ')
          ..write('parentId: $parentId, ')
          ..write('isDefault: $isDefault, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, name, type, iconKey, colorHex, parentId, isDefault, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Category &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.iconKey == this.iconKey &&
          other.colorHex == this.colorHex &&
          other.parentId == this.parentId &&
          other.isDefault == this.isDefault &&
          other.sortOrder == this.sortOrder);
}

class CategoriesCompanion extends UpdateCompanion<Category> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> type;
  final Value<String> iconKey;
  final Value<String> colorHex;
  final Value<int?> parentId;
  final Value<bool> isDefault;
  final Value<int> sortOrder;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.iconKey = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.parentId = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  CategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String type,
    this.iconKey = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.parentId = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.sortOrder = const Value.absent(),
  })  : name = Value(name),
        type = Value(type);
  static Insertable<Category> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? iconKey,
    Expression<String>? colorHex,
    Expression<int>? parentId,
    Expression<bool>? isDefault,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (iconKey != null) 'icon_key': iconKey,
      if (colorHex != null) 'color_hex': colorHex,
      if (parentId != null) 'parent_id': parentId,
      if (isDefault != null) 'is_default': isDefault,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  CategoriesCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? type,
      Value<String>? iconKey,
      Value<String>? colorHex,
      Value<int?>? parentId,
      Value<bool>? isDefault,
      Value<int>? sortOrder}) {
    return CategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      iconKey: iconKey ?? this.iconKey,
      colorHex: colorHex ?? this.colorHex,
      parentId: parentId ?? this.parentId,
      isDefault: isDefault ?? this.isDefault,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (iconKey.present) {
      map['icon_key'] = Variable<String>(iconKey.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<String>(colorHex.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<int>(parentId.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('iconKey: $iconKey, ')
          ..write('colorHex: $colorHex, ')
          ..write('parentId: $parentId, ')
          ..write('isDefault: $isDefault, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $TransactionsTable extends Transactions
    with TableInfo<$TransactionsTable, Transaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountCentavosMeta =
      const VerificationMeta('amountCentavos');
  @override
  late final GeneratedColumn<int> amountCentavos = GeneratedColumn<int>(
      'amount_centavos', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _feeCentavosMeta =
      const VerificationMeta('feeCentavos');
  @override
  late final GeneratedColumn<int> feeCentavos = GeneratedColumn<int>(
      'fee_centavos', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _walletIdMeta =
      const VerificationMeta('walletId');
  @override
  late final GeneratedColumn<int> walletId = GeneratedColumn<int>(
      'wallet_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _toWalletIdMeta =
      const VerificationMeta('toWalletId');
  @override
  late final GeneratedColumn<int> toWalletId = GeneratedColumn<int>(
      'to_wallet_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _categoryIdMeta =
      const VerificationMeta('categoryId');
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
      'category_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _occurredAtMeta =
      const VerificationMeta('occurredAt');
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
      'occurred_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _recurringRuleIdMeta =
      const VerificationMeta('recurringRuleId');
  @override
  late final GeneratedColumn<int> recurringRuleId = GeneratedColumn<int>(
      'recurring_rule_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _debtIdMeta = const VerificationMeta('debtId');
  @override
  late final GeneratedColumn<int> debtId = GeneratedColumn<int>(
      'debt_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        type,
        amountCentavos,
        feeCentavos,
        walletId,
        toWalletId,
        categoryId,
        note,
        occurredAt,
        recurringRuleId,
        debtId,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(Insertable<Transaction> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('amount_centavos')) {
      context.handle(
          _amountCentavosMeta,
          amountCentavos.isAcceptableOrUnknown(
              data['amount_centavos']!, _amountCentavosMeta));
    } else if (isInserting) {
      context.missing(_amountCentavosMeta);
    }
    if (data.containsKey('fee_centavos')) {
      context.handle(
          _feeCentavosMeta,
          feeCentavos.isAcceptableOrUnknown(
              data['fee_centavos']!, _feeCentavosMeta));
    }
    if (data.containsKey('wallet_id')) {
      context.handle(_walletIdMeta,
          walletId.isAcceptableOrUnknown(data['wallet_id']!, _walletIdMeta));
    } else if (isInserting) {
      context.missing(_walletIdMeta);
    }
    if (data.containsKey('to_wallet_id')) {
      context.handle(
          _toWalletIdMeta,
          toWalletId.isAcceptableOrUnknown(
              data['to_wallet_id']!, _toWalletIdMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(
          _categoryIdMeta,
          categoryId.isAcceptableOrUnknown(
              data['category_id']!, _categoryIdMeta));
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
          _occurredAtMeta,
          occurredAt.isAcceptableOrUnknown(
              data['occurred_at']!, _occurredAtMeta));
    } else if (isInserting) {
      context.missing(_occurredAtMeta);
    }
    if (data.containsKey('recurring_rule_id')) {
      context.handle(
          _recurringRuleIdMeta,
          recurringRuleId.isAcceptableOrUnknown(
              data['recurring_rule_id']!, _recurringRuleIdMeta));
    }
    if (data.containsKey('debt_id')) {
      context.handle(_debtIdMeta,
          debtId.isAcceptableOrUnknown(data['debt_id']!, _debtIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Transaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Transaction(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      amountCentavos: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_centavos'])!,
      feeCentavos: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}fee_centavos'])!,
      walletId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}wallet_id'])!,
      toWalletId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}to_wallet_id']),
      categoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}category_id']),
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note'])!,
      occurredAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}occurred_at'])!,
      recurringRuleId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}recurring_rule_id']),
      debtId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}debt_id']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }
}

class Transaction extends DataClass implements Insertable<Transaction> {
  final int id;

  /// 'expense', 'income', 'transfer', 'debt_repayment'
  final String type;
  final int amountCentavos;
  final int feeCentavos;
  final int walletId;
  final int? toWalletId;
  final int? categoryId;
  final String note;
  final DateTime occurredAt;
  final int? recurringRuleId;
  final int? debtId;
  final DateTime createdAt;
  const Transaction(
      {required this.id,
      required this.type,
      required this.amountCentavos,
      required this.feeCentavos,
      required this.walletId,
      this.toWalletId,
      this.categoryId,
      required this.note,
      required this.occurredAt,
      this.recurringRuleId,
      this.debtId,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['type'] = Variable<String>(type);
    map['amount_centavos'] = Variable<int>(amountCentavos);
    map['fee_centavos'] = Variable<int>(feeCentavos);
    map['wallet_id'] = Variable<int>(walletId);
    if (!nullToAbsent || toWalletId != null) {
      map['to_wallet_id'] = Variable<int>(toWalletId);
    }
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<int>(categoryId);
    }
    map['note'] = Variable<String>(note);
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    if (!nullToAbsent || recurringRuleId != null) {
      map['recurring_rule_id'] = Variable<int>(recurringRuleId);
    }
    if (!nullToAbsent || debtId != null) {
      map['debt_id'] = Variable<int>(debtId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      id: Value(id),
      type: Value(type),
      amountCentavos: Value(amountCentavos),
      feeCentavos: Value(feeCentavos),
      walletId: Value(walletId),
      toWalletId: toWalletId == null && nullToAbsent
          ? const Value.absent()
          : Value(toWalletId),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      note: Value(note),
      occurredAt: Value(occurredAt),
      recurringRuleId: recurringRuleId == null && nullToAbsent
          ? const Value.absent()
          : Value(recurringRuleId),
      debtId:
          debtId == null && nullToAbsent ? const Value.absent() : Value(debtId),
      createdAt: Value(createdAt),
    );
  }

  factory Transaction.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Transaction(
      id: serializer.fromJson<int>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      amountCentavos: serializer.fromJson<int>(json['amountCentavos']),
      feeCentavos: serializer.fromJson<int>(json['feeCentavos']),
      walletId: serializer.fromJson<int>(json['walletId']),
      toWalletId: serializer.fromJson<int?>(json['toWalletId']),
      categoryId: serializer.fromJson<int?>(json['categoryId']),
      note: serializer.fromJson<String>(json['note']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
      recurringRuleId: serializer.fromJson<int?>(json['recurringRuleId']),
      debtId: serializer.fromJson<int?>(json['debtId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'type': serializer.toJson<String>(type),
      'amountCentavos': serializer.toJson<int>(amountCentavos),
      'feeCentavos': serializer.toJson<int>(feeCentavos),
      'walletId': serializer.toJson<int>(walletId),
      'toWalletId': serializer.toJson<int?>(toWalletId),
      'categoryId': serializer.toJson<int?>(categoryId),
      'note': serializer.toJson<String>(note),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
      'recurringRuleId': serializer.toJson<int?>(recurringRuleId),
      'debtId': serializer.toJson<int?>(debtId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Transaction copyWith(
          {int? id,
          String? type,
          int? amountCentavos,
          int? feeCentavos,
          int? walletId,
          Value<int?> toWalletId = const Value.absent(),
          Value<int?> categoryId = const Value.absent(),
          String? note,
          DateTime? occurredAt,
          Value<int?> recurringRuleId = const Value.absent(),
          Value<int?> debtId = const Value.absent(),
          DateTime? createdAt}) =>
      Transaction(
        id: id ?? this.id,
        type: type ?? this.type,
        amountCentavos: amountCentavos ?? this.amountCentavos,
        feeCentavos: feeCentavos ?? this.feeCentavos,
        walletId: walletId ?? this.walletId,
        toWalletId: toWalletId.present ? toWalletId.value : this.toWalletId,
        categoryId: categoryId.present ? categoryId.value : this.categoryId,
        note: note ?? this.note,
        occurredAt: occurredAt ?? this.occurredAt,
        recurringRuleId: recurringRuleId.present
            ? recurringRuleId.value
            : this.recurringRuleId,
        debtId: debtId.present ? debtId.value : this.debtId,
        createdAt: createdAt ?? this.createdAt,
      );
  Transaction copyWithCompanion(TransactionsCompanion data) {
    return Transaction(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      amountCentavos: data.amountCentavos.present
          ? data.amountCentavos.value
          : this.amountCentavos,
      feeCentavos:
          data.feeCentavos.present ? data.feeCentavos.value : this.feeCentavos,
      walletId: data.walletId.present ? data.walletId.value : this.walletId,
      toWalletId:
          data.toWalletId.present ? data.toWalletId.value : this.toWalletId,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      note: data.note.present ? data.note.value : this.note,
      occurredAt:
          data.occurredAt.present ? data.occurredAt.value : this.occurredAt,
      recurringRuleId: data.recurringRuleId.present
          ? data.recurringRuleId.value
          : this.recurringRuleId,
      debtId: data.debtId.present ? data.debtId.value : this.debtId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Transaction(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('amountCentavos: $amountCentavos, ')
          ..write('feeCentavos: $feeCentavos, ')
          ..write('walletId: $walletId, ')
          ..write('toWalletId: $toWalletId, ')
          ..write('categoryId: $categoryId, ')
          ..write('note: $note, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('recurringRuleId: $recurringRuleId, ')
          ..write('debtId: $debtId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      type,
      amountCentavos,
      feeCentavos,
      walletId,
      toWalletId,
      categoryId,
      note,
      occurredAt,
      recurringRuleId,
      debtId,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transaction &&
          other.id == this.id &&
          other.type == this.type &&
          other.amountCentavos == this.amountCentavos &&
          other.feeCentavos == this.feeCentavos &&
          other.walletId == this.walletId &&
          other.toWalletId == this.toWalletId &&
          other.categoryId == this.categoryId &&
          other.note == this.note &&
          other.occurredAt == this.occurredAt &&
          other.recurringRuleId == this.recurringRuleId &&
          other.debtId == this.debtId &&
          other.createdAt == this.createdAt);
}

class TransactionsCompanion extends UpdateCompanion<Transaction> {
  final Value<int> id;
  final Value<String> type;
  final Value<int> amountCentavos;
  final Value<int> feeCentavos;
  final Value<int> walletId;
  final Value<int?> toWalletId;
  final Value<int?> categoryId;
  final Value<String> note;
  final Value<DateTime> occurredAt;
  final Value<int?> recurringRuleId;
  final Value<int?> debtId;
  final Value<DateTime> createdAt;
  const TransactionsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.amountCentavos = const Value.absent(),
    this.feeCentavos = const Value.absent(),
    this.walletId = const Value.absent(),
    this.toWalletId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.note = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.recurringRuleId = const Value.absent(),
    this.debtId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  TransactionsCompanion.insert({
    this.id = const Value.absent(),
    required String type,
    required int amountCentavos,
    this.feeCentavos = const Value.absent(),
    required int walletId,
    this.toWalletId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime occurredAt,
    this.recurringRuleId = const Value.absent(),
    this.debtId = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : type = Value(type),
        amountCentavos = Value(amountCentavos),
        walletId = Value(walletId),
        occurredAt = Value(occurredAt);
  static Insertable<Transaction> custom({
    Expression<int>? id,
    Expression<String>? type,
    Expression<int>? amountCentavos,
    Expression<int>? feeCentavos,
    Expression<int>? walletId,
    Expression<int>? toWalletId,
    Expression<int>? categoryId,
    Expression<String>? note,
    Expression<DateTime>? occurredAt,
    Expression<int>? recurringRuleId,
    Expression<int>? debtId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (amountCentavos != null) 'amount_centavos': amountCentavos,
      if (feeCentavos != null) 'fee_centavos': feeCentavos,
      if (walletId != null) 'wallet_id': walletId,
      if (toWalletId != null) 'to_wallet_id': toWalletId,
      if (categoryId != null) 'category_id': categoryId,
      if (note != null) 'note': note,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (recurringRuleId != null) 'recurring_rule_id': recurringRuleId,
      if (debtId != null) 'debt_id': debtId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  TransactionsCompanion copyWith(
      {Value<int>? id,
      Value<String>? type,
      Value<int>? amountCentavos,
      Value<int>? feeCentavos,
      Value<int>? walletId,
      Value<int?>? toWalletId,
      Value<int?>? categoryId,
      Value<String>? note,
      Value<DateTime>? occurredAt,
      Value<int?>? recurringRuleId,
      Value<int?>? debtId,
      Value<DateTime>? createdAt}) {
    return TransactionsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      amountCentavos: amountCentavos ?? this.amountCentavos,
      feeCentavos: feeCentavos ?? this.feeCentavos,
      walletId: walletId ?? this.walletId,
      toWalletId: toWalletId ?? this.toWalletId,
      categoryId: categoryId ?? this.categoryId,
      note: note ?? this.note,
      occurredAt: occurredAt ?? this.occurredAt,
      recurringRuleId: recurringRuleId ?? this.recurringRuleId,
      debtId: debtId ?? this.debtId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (amountCentavos.present) {
      map['amount_centavos'] = Variable<int>(amountCentavos.value);
    }
    if (feeCentavos.present) {
      map['fee_centavos'] = Variable<int>(feeCentavos.value);
    }
    if (walletId.present) {
      map['wallet_id'] = Variable<int>(walletId.value);
    }
    if (toWalletId.present) {
      map['to_wallet_id'] = Variable<int>(toWalletId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    if (recurringRuleId.present) {
      map['recurring_rule_id'] = Variable<int>(recurringRuleId.value);
    }
    if (debtId.present) {
      map['debt_id'] = Variable<int>(debtId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('amountCentavos: $amountCentavos, ')
          ..write('feeCentavos: $feeCentavos, ')
          ..write('walletId: $walletId, ')
          ..write('toWalletId: $toWalletId, ')
          ..write('categoryId: $categoryId, ')
          ..write('note: $note, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('recurringRuleId: $recurringRuleId, ')
          ..write('debtId: $debtId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $TemplatesTable extends Templates
    with TableInfo<$TemplatesTable, Template> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TemplatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 60),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountCentavosMeta =
      const VerificationMeta('amountCentavos');
  @override
  late final GeneratedColumn<int> amountCentavos = GeneratedColumn<int>(
      'amount_centavos', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _feeCentavosMeta =
      const VerificationMeta('feeCentavos');
  @override
  late final GeneratedColumn<int> feeCentavos = GeneratedColumn<int>(
      'fee_centavos', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _walletIdMeta =
      const VerificationMeta('walletId');
  @override
  late final GeneratedColumn<int> walletId = GeneratedColumn<int>(
      'wallet_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _toWalletIdMeta =
      const VerificationMeta('toWalletId');
  @override
  late final GeneratedColumn<int> toWalletId = GeneratedColumn<int>(
      'to_wallet_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _categoryIdMeta =
      const VerificationMeta('categoryId');
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
      'category_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _useCountMeta =
      const VerificationMeta('useCount');
  @override
  late final GeneratedColumn<int> useCount = GeneratedColumn<int>(
      'use_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        type,
        amountCentavos,
        feeCentavos,
        walletId,
        toWalletId,
        categoryId,
        note,
        useCount
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'templates';
  @override
  VerificationContext validateIntegrity(Insertable<Template> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('amount_centavos')) {
      context.handle(
          _amountCentavosMeta,
          amountCentavos.isAcceptableOrUnknown(
              data['amount_centavos']!, _amountCentavosMeta));
    } else if (isInserting) {
      context.missing(_amountCentavosMeta);
    }
    if (data.containsKey('fee_centavos')) {
      context.handle(
          _feeCentavosMeta,
          feeCentavos.isAcceptableOrUnknown(
              data['fee_centavos']!, _feeCentavosMeta));
    }
    if (data.containsKey('wallet_id')) {
      context.handle(_walletIdMeta,
          walletId.isAcceptableOrUnknown(data['wallet_id']!, _walletIdMeta));
    } else if (isInserting) {
      context.missing(_walletIdMeta);
    }
    if (data.containsKey('to_wallet_id')) {
      context.handle(
          _toWalletIdMeta,
          toWalletId.isAcceptableOrUnknown(
              data['to_wallet_id']!, _toWalletIdMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(
          _categoryIdMeta,
          categoryId.isAcceptableOrUnknown(
              data['category_id']!, _categoryIdMeta));
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('use_count')) {
      context.handle(_useCountMeta,
          useCount.isAcceptableOrUnknown(data['use_count']!, _useCountMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Template map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Template(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      amountCentavos: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_centavos'])!,
      feeCentavos: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}fee_centavos'])!,
      walletId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}wallet_id'])!,
      toWalletId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}to_wallet_id']),
      categoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}category_id']),
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note'])!,
      useCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}use_count'])!,
    );
  }

  @override
  $TemplatesTable createAlias(String alias) {
    return $TemplatesTable(attachedDatabase, alias);
  }
}

class Template extends DataClass implements Insertable<Template> {
  final int id;
  final String name;
  final String type;
  final int amountCentavos;
  final int feeCentavos;
  final int walletId;
  final int? toWalletId;
  final int? categoryId;
  final String note;
  final int useCount;
  const Template(
      {required this.id,
      required this.name,
      required this.type,
      required this.amountCentavos,
      required this.feeCentavos,
      required this.walletId,
      this.toWalletId,
      this.categoryId,
      required this.note,
      required this.useCount});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['amount_centavos'] = Variable<int>(amountCentavos);
    map['fee_centavos'] = Variable<int>(feeCentavos);
    map['wallet_id'] = Variable<int>(walletId);
    if (!nullToAbsent || toWalletId != null) {
      map['to_wallet_id'] = Variable<int>(toWalletId);
    }
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<int>(categoryId);
    }
    map['note'] = Variable<String>(note);
    map['use_count'] = Variable<int>(useCount);
    return map;
  }

  TemplatesCompanion toCompanion(bool nullToAbsent) {
    return TemplatesCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      amountCentavos: Value(amountCentavos),
      feeCentavos: Value(feeCentavos),
      walletId: Value(walletId),
      toWalletId: toWalletId == null && nullToAbsent
          ? const Value.absent()
          : Value(toWalletId),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      note: Value(note),
      useCount: Value(useCount),
    );
  }

  factory Template.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Template(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      amountCentavos: serializer.fromJson<int>(json['amountCentavos']),
      feeCentavos: serializer.fromJson<int>(json['feeCentavos']),
      walletId: serializer.fromJson<int>(json['walletId']),
      toWalletId: serializer.fromJson<int?>(json['toWalletId']),
      categoryId: serializer.fromJson<int?>(json['categoryId']),
      note: serializer.fromJson<String>(json['note']),
      useCount: serializer.fromJson<int>(json['useCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'amountCentavos': serializer.toJson<int>(amountCentavos),
      'feeCentavos': serializer.toJson<int>(feeCentavos),
      'walletId': serializer.toJson<int>(walletId),
      'toWalletId': serializer.toJson<int?>(toWalletId),
      'categoryId': serializer.toJson<int?>(categoryId),
      'note': serializer.toJson<String>(note),
      'useCount': serializer.toJson<int>(useCount),
    };
  }

  Template copyWith(
          {int? id,
          String? name,
          String? type,
          int? amountCentavos,
          int? feeCentavos,
          int? walletId,
          Value<int?> toWalletId = const Value.absent(),
          Value<int?> categoryId = const Value.absent(),
          String? note,
          int? useCount}) =>
      Template(
        id: id ?? this.id,
        name: name ?? this.name,
        type: type ?? this.type,
        amountCentavos: amountCentavos ?? this.amountCentavos,
        feeCentavos: feeCentavos ?? this.feeCentavos,
        walletId: walletId ?? this.walletId,
        toWalletId: toWalletId.present ? toWalletId.value : this.toWalletId,
        categoryId: categoryId.present ? categoryId.value : this.categoryId,
        note: note ?? this.note,
        useCount: useCount ?? this.useCount,
      );
  Template copyWithCompanion(TemplatesCompanion data) {
    return Template(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      amountCentavos: data.amountCentavos.present
          ? data.amountCentavos.value
          : this.amountCentavos,
      feeCentavos:
          data.feeCentavos.present ? data.feeCentavos.value : this.feeCentavos,
      walletId: data.walletId.present ? data.walletId.value : this.walletId,
      toWalletId:
          data.toWalletId.present ? data.toWalletId.value : this.toWalletId,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      note: data.note.present ? data.note.value : this.note,
      useCount: data.useCount.present ? data.useCount.value : this.useCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Template(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('amountCentavos: $amountCentavos, ')
          ..write('feeCentavos: $feeCentavos, ')
          ..write('walletId: $walletId, ')
          ..write('toWalletId: $toWalletId, ')
          ..write('categoryId: $categoryId, ')
          ..write('note: $note, ')
          ..write('useCount: $useCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, type, amountCentavos, feeCentavos,
      walletId, toWalletId, categoryId, note, useCount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Template &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.amountCentavos == this.amountCentavos &&
          other.feeCentavos == this.feeCentavos &&
          other.walletId == this.walletId &&
          other.toWalletId == this.toWalletId &&
          other.categoryId == this.categoryId &&
          other.note == this.note &&
          other.useCount == this.useCount);
}

class TemplatesCompanion extends UpdateCompanion<Template> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> type;
  final Value<int> amountCentavos;
  final Value<int> feeCentavos;
  final Value<int> walletId;
  final Value<int?> toWalletId;
  final Value<int?> categoryId;
  final Value<String> note;
  final Value<int> useCount;
  const TemplatesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.amountCentavos = const Value.absent(),
    this.feeCentavos = const Value.absent(),
    this.walletId = const Value.absent(),
    this.toWalletId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.note = const Value.absent(),
    this.useCount = const Value.absent(),
  });
  TemplatesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String type,
    required int amountCentavos,
    this.feeCentavos = const Value.absent(),
    required int walletId,
    this.toWalletId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.note = const Value.absent(),
    this.useCount = const Value.absent(),
  })  : name = Value(name),
        type = Value(type),
        amountCentavos = Value(amountCentavos),
        walletId = Value(walletId);
  static Insertable<Template> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<int>? amountCentavos,
    Expression<int>? feeCentavos,
    Expression<int>? walletId,
    Expression<int>? toWalletId,
    Expression<int>? categoryId,
    Expression<String>? note,
    Expression<int>? useCount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (amountCentavos != null) 'amount_centavos': amountCentavos,
      if (feeCentavos != null) 'fee_centavos': feeCentavos,
      if (walletId != null) 'wallet_id': walletId,
      if (toWalletId != null) 'to_wallet_id': toWalletId,
      if (categoryId != null) 'category_id': categoryId,
      if (note != null) 'note': note,
      if (useCount != null) 'use_count': useCount,
    });
  }

  TemplatesCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? type,
      Value<int>? amountCentavos,
      Value<int>? feeCentavos,
      Value<int>? walletId,
      Value<int?>? toWalletId,
      Value<int?>? categoryId,
      Value<String>? note,
      Value<int>? useCount}) {
    return TemplatesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      amountCentavos: amountCentavos ?? this.amountCentavos,
      feeCentavos: feeCentavos ?? this.feeCentavos,
      walletId: walletId ?? this.walletId,
      toWalletId: toWalletId ?? this.toWalletId,
      categoryId: categoryId ?? this.categoryId,
      note: note ?? this.note,
      useCount: useCount ?? this.useCount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (amountCentavos.present) {
      map['amount_centavos'] = Variable<int>(amountCentavos.value);
    }
    if (feeCentavos.present) {
      map['fee_centavos'] = Variable<int>(feeCentavos.value);
    }
    if (walletId.present) {
      map['wallet_id'] = Variable<int>(walletId.value);
    }
    if (toWalletId.present) {
      map['to_wallet_id'] = Variable<int>(toWalletId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (useCount.present) {
      map['use_count'] = Variable<int>(useCount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TemplatesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('amountCentavos: $amountCentavos, ')
          ..write('feeCentavos: $feeCentavos, ')
          ..write('walletId: $walletId, ')
          ..write('toWalletId: $toWalletId, ')
          ..write('categoryId: $categoryId, ')
          ..write('note: $note, ')
          ..write('useCount: $useCount')
          ..write(')'))
        .toString();
  }
}

class $BudgetsTable extends Budgets with TableInfo<$BudgetsTable, Budget> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BudgetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 60),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _categoryIdMeta =
      const VerificationMeta('categoryId');
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
      'category_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _limitCentavosMeta =
      const VerificationMeta('limitCentavos');
  @override
  late final GeneratedColumn<int> limitCentavos = GeneratedColumn<int>(
      'limit_centavos', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _periodMeta = const VerificationMeta('period');
  @override
  late final GeneratedColumn<String> period = GeneratedColumn<String>(
      'period', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('monthly'));
  static const VerificationMeta _resetDayMeta =
      const VerificationMeta('resetDay');
  @override
  late final GeneratedColumn<int> resetDay = GeneratedColumn<int>(
      'reset_day', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, categoryId, limitCentavos, period, resetDay, isActive];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'budgets';
  @override
  VerificationContext validateIntegrity(Insertable<Budget> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
          _categoryIdMeta,
          categoryId.isAcceptableOrUnknown(
              data['category_id']!, _categoryIdMeta));
    }
    if (data.containsKey('limit_centavos')) {
      context.handle(
          _limitCentavosMeta,
          limitCentavos.isAcceptableOrUnknown(
              data['limit_centavos']!, _limitCentavosMeta));
    } else if (isInserting) {
      context.missing(_limitCentavosMeta);
    }
    if (data.containsKey('period')) {
      context.handle(_periodMeta,
          period.isAcceptableOrUnknown(data['period']!, _periodMeta));
    }
    if (data.containsKey('reset_day')) {
      context.handle(_resetDayMeta,
          resetDay.isAcceptableOrUnknown(data['reset_day']!, _resetDayMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Budget map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Budget(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      categoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}category_id']),
      limitCentavos: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}limit_centavos'])!,
      period: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}period'])!,
      resetDay: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}reset_day'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
    );
  }

  @override
  $BudgetsTable createAlias(String alias) {
    return $BudgetsTable(attachedDatabase, alias);
  }
}

class Budget extends DataClass implements Insertable<Budget> {
  final int id;
  final String name;

  /// Null means overall monthly/payday budget.
  final int? categoryId;
  final int limitCentavos;

  /// 'monthly' or 'payday'
  final String period;
  final int resetDay;
  final bool isActive;
  const Budget(
      {required this.id,
      required this.name,
      this.categoryId,
      required this.limitCentavos,
      required this.period,
      required this.resetDay,
      required this.isActive});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<int>(categoryId);
    }
    map['limit_centavos'] = Variable<int>(limitCentavos);
    map['period'] = Variable<String>(period);
    map['reset_day'] = Variable<int>(resetDay);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  BudgetsCompanion toCompanion(bool nullToAbsent) {
    return BudgetsCompanion(
      id: Value(id),
      name: Value(name),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      limitCentavos: Value(limitCentavos),
      period: Value(period),
      resetDay: Value(resetDay),
      isActive: Value(isActive),
    );
  }

  factory Budget.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Budget(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      categoryId: serializer.fromJson<int?>(json['categoryId']),
      limitCentavos: serializer.fromJson<int>(json['limitCentavos']),
      period: serializer.fromJson<String>(json['period']),
      resetDay: serializer.fromJson<int>(json['resetDay']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'categoryId': serializer.toJson<int?>(categoryId),
      'limitCentavos': serializer.toJson<int>(limitCentavos),
      'period': serializer.toJson<String>(period),
      'resetDay': serializer.toJson<int>(resetDay),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  Budget copyWith(
          {int? id,
          String? name,
          Value<int?> categoryId = const Value.absent(),
          int? limitCentavos,
          String? period,
          int? resetDay,
          bool? isActive}) =>
      Budget(
        id: id ?? this.id,
        name: name ?? this.name,
        categoryId: categoryId.present ? categoryId.value : this.categoryId,
        limitCentavos: limitCentavos ?? this.limitCentavos,
        period: period ?? this.period,
        resetDay: resetDay ?? this.resetDay,
        isActive: isActive ?? this.isActive,
      );
  Budget copyWithCompanion(BudgetsCompanion data) {
    return Budget(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      limitCentavos: data.limitCentavos.present
          ? data.limitCentavos.value
          : this.limitCentavos,
      period: data.period.present ? data.period.value : this.period,
      resetDay: data.resetDay.present ? data.resetDay.value : this.resetDay,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Budget(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('categoryId: $categoryId, ')
          ..write('limitCentavos: $limitCentavos, ')
          ..write('period: $period, ')
          ..write('resetDay: $resetDay, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, name, categoryId, limitCentavos, period, resetDay, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Budget &&
          other.id == this.id &&
          other.name == this.name &&
          other.categoryId == this.categoryId &&
          other.limitCentavos == this.limitCentavos &&
          other.period == this.period &&
          other.resetDay == this.resetDay &&
          other.isActive == this.isActive);
}

class BudgetsCompanion extends UpdateCompanion<Budget> {
  final Value<int> id;
  final Value<String> name;
  final Value<int?> categoryId;
  final Value<int> limitCentavos;
  final Value<String> period;
  final Value<int> resetDay;
  final Value<bool> isActive;
  const BudgetsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.limitCentavos = const Value.absent(),
    this.period = const Value.absent(),
    this.resetDay = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  BudgetsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.categoryId = const Value.absent(),
    required int limitCentavos,
    this.period = const Value.absent(),
    this.resetDay = const Value.absent(),
    this.isActive = const Value.absent(),
  })  : name = Value(name),
        limitCentavos = Value(limitCentavos);
  static Insertable<Budget> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? categoryId,
    Expression<int>? limitCentavos,
    Expression<String>? period,
    Expression<int>? resetDay,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (categoryId != null) 'category_id': categoryId,
      if (limitCentavos != null) 'limit_centavos': limitCentavos,
      if (period != null) 'period': period,
      if (resetDay != null) 'reset_day': resetDay,
      if (isActive != null) 'is_active': isActive,
    });
  }

  BudgetsCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<int?>? categoryId,
      Value<int>? limitCentavos,
      Value<String>? period,
      Value<int>? resetDay,
      Value<bool>? isActive}) {
    return BudgetsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      categoryId: categoryId ?? this.categoryId,
      limitCentavos: limitCentavos ?? this.limitCentavos,
      period: period ?? this.period,
      resetDay: resetDay ?? this.resetDay,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (limitCentavos.present) {
      map['limit_centavos'] = Variable<int>(limitCentavos.value);
    }
    if (period.present) {
      map['period'] = Variable<String>(period.value);
    }
    if (resetDay.present) {
      map['reset_day'] = Variable<int>(resetDay.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BudgetsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('categoryId: $categoryId, ')
          ..write('limitCentavos: $limitCentavos, ')
          ..write('period: $period, ')
          ..write('resetDay: $resetDay, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $RecurringRulesTable extends RecurringRules
    with TableInfo<$RecurringRulesTable, RecurringRule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecurringRulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 80),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountCentavosMeta =
      const VerificationMeta('amountCentavos');
  @override
  late final GeneratedColumn<int> amountCentavos = GeneratedColumn<int>(
      'amount_centavos', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _walletIdMeta =
      const VerificationMeta('walletId');
  @override
  late final GeneratedColumn<int> walletId = GeneratedColumn<int>(
      'wallet_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _toWalletIdMeta =
      const VerificationMeta('toWalletId');
  @override
  late final GeneratedColumn<int> toWalletId = GeneratedColumn<int>(
      'to_wallet_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _categoryIdMeta =
      const VerificationMeta('categoryId');
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
      'category_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _cadenceMeta =
      const VerificationMeta('cadence');
  @override
  late final GeneratedColumn<String> cadence = GeneratedColumn<String>(
      'cadence', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('monthly'));
  static const VerificationMeta _nextDueAtMeta =
      const VerificationMeta('nextDueAt');
  @override
  late final GeneratedColumn<DateTime> nextDueAt = GeneratedColumn<DateTime>(
      'next_due_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _autoPostMeta =
      const VerificationMeta('autoPost');
  @override
  late final GeneratedColumn<bool> autoPost = GeneratedColumn<bool>(
      'auto_post', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("auto_post" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        type,
        amountCentavos,
        walletId,
        toWalletId,
        categoryId,
        cadence,
        nextDueAt,
        autoPost,
        isActive,
        note
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recurring_rules';
  @override
  VerificationContext validateIntegrity(Insertable<RecurringRule> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('amount_centavos')) {
      context.handle(
          _amountCentavosMeta,
          amountCentavos.isAcceptableOrUnknown(
              data['amount_centavos']!, _amountCentavosMeta));
    } else if (isInserting) {
      context.missing(_amountCentavosMeta);
    }
    if (data.containsKey('wallet_id')) {
      context.handle(_walletIdMeta,
          walletId.isAcceptableOrUnknown(data['wallet_id']!, _walletIdMeta));
    } else if (isInserting) {
      context.missing(_walletIdMeta);
    }
    if (data.containsKey('to_wallet_id')) {
      context.handle(
          _toWalletIdMeta,
          toWalletId.isAcceptableOrUnknown(
              data['to_wallet_id']!, _toWalletIdMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(
          _categoryIdMeta,
          categoryId.isAcceptableOrUnknown(
              data['category_id']!, _categoryIdMeta));
    }
    if (data.containsKey('cadence')) {
      context.handle(_cadenceMeta,
          cadence.isAcceptableOrUnknown(data['cadence']!, _cadenceMeta));
    }
    if (data.containsKey('next_due_at')) {
      context.handle(
          _nextDueAtMeta,
          nextDueAt.isAcceptableOrUnknown(
              data['next_due_at']!, _nextDueAtMeta));
    } else if (isInserting) {
      context.missing(_nextDueAtMeta);
    }
    if (data.containsKey('auto_post')) {
      context.handle(_autoPostMeta,
          autoPost.isAcceptableOrUnknown(data['auto_post']!, _autoPostMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecurringRule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecurringRule(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      amountCentavos: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_centavos'])!,
      walletId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}wallet_id'])!,
      toWalletId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}to_wallet_id']),
      categoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}category_id']),
      cadence: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cadence'])!,
      nextDueAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}next_due_at'])!,
      autoPost: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}auto_post'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note'])!,
    );
  }

  @override
  $RecurringRulesTable createAlias(String alias) {
    return $RecurringRulesTable(attachedDatabase, alias);
  }
}

class RecurringRule extends DataClass implements Insertable<RecurringRule> {
  final int id;
  final String name;

  /// 'expense', 'income', 'transfer'
  final String type;
  final int amountCentavos;
  final int walletId;
  final int? toWalletId;
  final int? categoryId;

  /// 'daily', 'weekly', 'biweekly', 'semi_monthly_15_30', 'monthly', 'yearly'
  final String cadence;
  final DateTime nextDueAt;
  final bool autoPost;
  final bool isActive;
  final String note;
  const RecurringRule(
      {required this.id,
      required this.name,
      required this.type,
      required this.amountCentavos,
      required this.walletId,
      this.toWalletId,
      this.categoryId,
      required this.cadence,
      required this.nextDueAt,
      required this.autoPost,
      required this.isActive,
      required this.note});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['amount_centavos'] = Variable<int>(amountCentavos);
    map['wallet_id'] = Variable<int>(walletId);
    if (!nullToAbsent || toWalletId != null) {
      map['to_wallet_id'] = Variable<int>(toWalletId);
    }
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<int>(categoryId);
    }
    map['cadence'] = Variable<String>(cadence);
    map['next_due_at'] = Variable<DateTime>(nextDueAt);
    map['auto_post'] = Variable<bool>(autoPost);
    map['is_active'] = Variable<bool>(isActive);
    map['note'] = Variable<String>(note);
    return map;
  }

  RecurringRulesCompanion toCompanion(bool nullToAbsent) {
    return RecurringRulesCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      amountCentavos: Value(amountCentavos),
      walletId: Value(walletId),
      toWalletId: toWalletId == null && nullToAbsent
          ? const Value.absent()
          : Value(toWalletId),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      cadence: Value(cadence),
      nextDueAt: Value(nextDueAt),
      autoPost: Value(autoPost),
      isActive: Value(isActive),
      note: Value(note),
    );
  }

  factory RecurringRule.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecurringRule(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      amountCentavos: serializer.fromJson<int>(json['amountCentavos']),
      walletId: serializer.fromJson<int>(json['walletId']),
      toWalletId: serializer.fromJson<int?>(json['toWalletId']),
      categoryId: serializer.fromJson<int?>(json['categoryId']),
      cadence: serializer.fromJson<String>(json['cadence']),
      nextDueAt: serializer.fromJson<DateTime>(json['nextDueAt']),
      autoPost: serializer.fromJson<bool>(json['autoPost']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      note: serializer.fromJson<String>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'amountCentavos': serializer.toJson<int>(amountCentavos),
      'walletId': serializer.toJson<int>(walletId),
      'toWalletId': serializer.toJson<int?>(toWalletId),
      'categoryId': serializer.toJson<int?>(categoryId),
      'cadence': serializer.toJson<String>(cadence),
      'nextDueAt': serializer.toJson<DateTime>(nextDueAt),
      'autoPost': serializer.toJson<bool>(autoPost),
      'isActive': serializer.toJson<bool>(isActive),
      'note': serializer.toJson<String>(note),
    };
  }

  RecurringRule copyWith(
          {int? id,
          String? name,
          String? type,
          int? amountCentavos,
          int? walletId,
          Value<int?> toWalletId = const Value.absent(),
          Value<int?> categoryId = const Value.absent(),
          String? cadence,
          DateTime? nextDueAt,
          bool? autoPost,
          bool? isActive,
          String? note}) =>
      RecurringRule(
        id: id ?? this.id,
        name: name ?? this.name,
        type: type ?? this.type,
        amountCentavos: amountCentavos ?? this.amountCentavos,
        walletId: walletId ?? this.walletId,
        toWalletId: toWalletId.present ? toWalletId.value : this.toWalletId,
        categoryId: categoryId.present ? categoryId.value : this.categoryId,
        cadence: cadence ?? this.cadence,
        nextDueAt: nextDueAt ?? this.nextDueAt,
        autoPost: autoPost ?? this.autoPost,
        isActive: isActive ?? this.isActive,
        note: note ?? this.note,
      );
  RecurringRule copyWithCompanion(RecurringRulesCompanion data) {
    return RecurringRule(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      amountCentavos: data.amountCentavos.present
          ? data.amountCentavos.value
          : this.amountCentavos,
      walletId: data.walletId.present ? data.walletId.value : this.walletId,
      toWalletId:
          data.toWalletId.present ? data.toWalletId.value : this.toWalletId,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      cadence: data.cadence.present ? data.cadence.value : this.cadence,
      nextDueAt: data.nextDueAt.present ? data.nextDueAt.value : this.nextDueAt,
      autoPost: data.autoPost.present ? data.autoPost.value : this.autoPost,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecurringRule(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('amountCentavos: $amountCentavos, ')
          ..write('walletId: $walletId, ')
          ..write('toWalletId: $toWalletId, ')
          ..write('categoryId: $categoryId, ')
          ..write('cadence: $cadence, ')
          ..write('nextDueAt: $nextDueAt, ')
          ..write('autoPost: $autoPost, ')
          ..write('isActive: $isActive, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, type, amountCentavos, walletId,
      toWalletId, categoryId, cadence, nextDueAt, autoPost, isActive, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecurringRule &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.amountCentavos == this.amountCentavos &&
          other.walletId == this.walletId &&
          other.toWalletId == this.toWalletId &&
          other.categoryId == this.categoryId &&
          other.cadence == this.cadence &&
          other.nextDueAt == this.nextDueAt &&
          other.autoPost == this.autoPost &&
          other.isActive == this.isActive &&
          other.note == this.note);
}

class RecurringRulesCompanion extends UpdateCompanion<RecurringRule> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> type;
  final Value<int> amountCentavos;
  final Value<int> walletId;
  final Value<int?> toWalletId;
  final Value<int?> categoryId;
  final Value<String> cadence;
  final Value<DateTime> nextDueAt;
  final Value<bool> autoPost;
  final Value<bool> isActive;
  final Value<String> note;
  const RecurringRulesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.amountCentavos = const Value.absent(),
    this.walletId = const Value.absent(),
    this.toWalletId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.cadence = const Value.absent(),
    this.nextDueAt = const Value.absent(),
    this.autoPost = const Value.absent(),
    this.isActive = const Value.absent(),
    this.note = const Value.absent(),
  });
  RecurringRulesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String type,
    required int amountCentavos,
    required int walletId,
    this.toWalletId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.cadence = const Value.absent(),
    required DateTime nextDueAt,
    this.autoPost = const Value.absent(),
    this.isActive = const Value.absent(),
    this.note = const Value.absent(),
  })  : name = Value(name),
        type = Value(type),
        amountCentavos = Value(amountCentavos),
        walletId = Value(walletId),
        nextDueAt = Value(nextDueAt);
  static Insertable<RecurringRule> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<int>? amountCentavos,
    Expression<int>? walletId,
    Expression<int>? toWalletId,
    Expression<int>? categoryId,
    Expression<String>? cadence,
    Expression<DateTime>? nextDueAt,
    Expression<bool>? autoPost,
    Expression<bool>? isActive,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (amountCentavos != null) 'amount_centavos': amountCentavos,
      if (walletId != null) 'wallet_id': walletId,
      if (toWalletId != null) 'to_wallet_id': toWalletId,
      if (categoryId != null) 'category_id': categoryId,
      if (cadence != null) 'cadence': cadence,
      if (nextDueAt != null) 'next_due_at': nextDueAt,
      if (autoPost != null) 'auto_post': autoPost,
      if (isActive != null) 'is_active': isActive,
      if (note != null) 'note': note,
    });
  }

  RecurringRulesCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? type,
      Value<int>? amountCentavos,
      Value<int>? walletId,
      Value<int?>? toWalletId,
      Value<int?>? categoryId,
      Value<String>? cadence,
      Value<DateTime>? nextDueAt,
      Value<bool>? autoPost,
      Value<bool>? isActive,
      Value<String>? note}) {
    return RecurringRulesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      amountCentavos: amountCentavos ?? this.amountCentavos,
      walletId: walletId ?? this.walletId,
      toWalletId: toWalletId ?? this.toWalletId,
      categoryId: categoryId ?? this.categoryId,
      cadence: cadence ?? this.cadence,
      nextDueAt: nextDueAt ?? this.nextDueAt,
      autoPost: autoPost ?? this.autoPost,
      isActive: isActive ?? this.isActive,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (amountCentavos.present) {
      map['amount_centavos'] = Variable<int>(amountCentavos.value);
    }
    if (walletId.present) {
      map['wallet_id'] = Variable<int>(walletId.value);
    }
    if (toWalletId.present) {
      map['to_wallet_id'] = Variable<int>(toWalletId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (cadence.present) {
      map['cadence'] = Variable<String>(cadence.value);
    }
    if (nextDueAt.present) {
      map['next_due_at'] = Variable<DateTime>(nextDueAt.value);
    }
    if (autoPost.present) {
      map['auto_post'] = Variable<bool>(autoPost.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecurringRulesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('amountCentavos: $amountCentavos, ')
          ..write('walletId: $walletId, ')
          ..write('toWalletId: $toWalletId, ')
          ..write('categoryId: $categoryId, ')
          ..write('cadence: $cadence, ')
          ..write('nextDueAt: $nextDueAt, ')
          ..write('autoPost: $autoPost, ')
          ..write('isActive: $isActive, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $PiggyBanksTable extends PiggyBanks
    with TableInfo<$PiggyBanksTable, PiggyBank> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PiggyBanksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 60),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _iconKeyMeta =
      const VerificationMeta('iconKey');
  @override
  late final GeneratedColumn<String> iconKey = GeneratedColumn<String>(
      'icon_key', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('piggy_bank'));
  static const VerificationMeta _colorHexMeta =
      const VerificationMeta('colorHex');
  @override
  late final GeneratedColumn<String> colorHex = GeneratedColumn<String>(
      'color_hex', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('#10B981'));
  static const VerificationMeta _targetCentavosMeta =
      const VerificationMeta('targetCentavos');
  @override
  late final GeneratedColumn<int> targetCentavos = GeneratedColumn<int>(
      'target_centavos', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _targetDateMeta =
      const VerificationMeta('targetDate');
  @override
  late final GeneratedColumn<DateTime> targetDate = GeneratedColumn<DateTime>(
      'target_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _isCompletedMeta =
      const VerificationMeta('isCompleted');
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
      'is_completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_completed" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isPinnedWidgetMeta =
      const VerificationMeta('isPinnedWidget');
  @override
  late final GeneratedColumn<bool> isPinnedWidget = GeneratedColumn<bool>(
      'is_pinned_widget', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_pinned_widget" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        iconKey,
        colorHex,
        targetCentavos,
        targetDate,
        isCompleted,
        isPinnedWidget,
        sortOrder,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'piggy_banks';
  @override
  VerificationContext validateIntegrity(Insertable<PiggyBank> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('icon_key')) {
      context.handle(_iconKeyMeta,
          iconKey.isAcceptableOrUnknown(data['icon_key']!, _iconKeyMeta));
    }
    if (data.containsKey('color_hex')) {
      context.handle(_colorHexMeta,
          colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta));
    }
    if (data.containsKey('target_centavos')) {
      context.handle(
          _targetCentavosMeta,
          targetCentavos.isAcceptableOrUnknown(
              data['target_centavos']!, _targetCentavosMeta));
    } else if (isInserting) {
      context.missing(_targetCentavosMeta);
    }
    if (data.containsKey('target_date')) {
      context.handle(
          _targetDateMeta,
          targetDate.isAcceptableOrUnknown(
              data['target_date']!, _targetDateMeta));
    }
    if (data.containsKey('is_completed')) {
      context.handle(
          _isCompletedMeta,
          isCompleted.isAcceptableOrUnknown(
              data['is_completed']!, _isCompletedMeta));
    }
    if (data.containsKey('is_pinned_widget')) {
      context.handle(
          _isPinnedWidgetMeta,
          isPinnedWidget.isAcceptableOrUnknown(
              data['is_pinned_widget']!, _isPinnedWidgetMeta));
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PiggyBank map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PiggyBank(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      iconKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}icon_key'])!,
      colorHex: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}color_hex'])!,
      targetCentavos: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}target_centavos'])!,
      targetDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}target_date']),
      isCompleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_completed'])!,
      isPinnedWidget: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_pinned_widget'])!,
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $PiggyBanksTable createAlias(String alias) {
    return $PiggyBanksTable(attachedDatabase, alias);
  }
}

class PiggyBank extends DataClass implements Insertable<PiggyBank> {
  final int id;
  final String name;
  final String iconKey;
  final String colorHex;
  final int targetCentavos;
  final DateTime? targetDate;
  final bool isCompleted;
  final bool isPinnedWidget;
  final int sortOrder;
  final DateTime createdAt;
  const PiggyBank(
      {required this.id,
      required this.name,
      required this.iconKey,
      required this.colorHex,
      required this.targetCentavos,
      this.targetDate,
      required this.isCompleted,
      required this.isPinnedWidget,
      required this.sortOrder,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['icon_key'] = Variable<String>(iconKey);
    map['color_hex'] = Variable<String>(colorHex);
    map['target_centavos'] = Variable<int>(targetCentavos);
    if (!nullToAbsent || targetDate != null) {
      map['target_date'] = Variable<DateTime>(targetDate);
    }
    map['is_completed'] = Variable<bool>(isCompleted);
    map['is_pinned_widget'] = Variable<bool>(isPinnedWidget);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PiggyBanksCompanion toCompanion(bool nullToAbsent) {
    return PiggyBanksCompanion(
      id: Value(id),
      name: Value(name),
      iconKey: Value(iconKey),
      colorHex: Value(colorHex),
      targetCentavos: Value(targetCentavos),
      targetDate: targetDate == null && nullToAbsent
          ? const Value.absent()
          : Value(targetDate),
      isCompleted: Value(isCompleted),
      isPinnedWidget: Value(isPinnedWidget),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
    );
  }

  factory PiggyBank.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PiggyBank(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      iconKey: serializer.fromJson<String>(json['iconKey']),
      colorHex: serializer.fromJson<String>(json['colorHex']),
      targetCentavos: serializer.fromJson<int>(json['targetCentavos']),
      targetDate: serializer.fromJson<DateTime?>(json['targetDate']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      isPinnedWidget: serializer.fromJson<bool>(json['isPinnedWidget']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'iconKey': serializer.toJson<String>(iconKey),
      'colorHex': serializer.toJson<String>(colorHex),
      'targetCentavos': serializer.toJson<int>(targetCentavos),
      'targetDate': serializer.toJson<DateTime?>(targetDate),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'isPinnedWidget': serializer.toJson<bool>(isPinnedWidget),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PiggyBank copyWith(
          {int? id,
          String? name,
          String? iconKey,
          String? colorHex,
          int? targetCentavos,
          Value<DateTime?> targetDate = const Value.absent(),
          bool? isCompleted,
          bool? isPinnedWidget,
          int? sortOrder,
          DateTime? createdAt}) =>
      PiggyBank(
        id: id ?? this.id,
        name: name ?? this.name,
        iconKey: iconKey ?? this.iconKey,
        colorHex: colorHex ?? this.colorHex,
        targetCentavos: targetCentavos ?? this.targetCentavos,
        targetDate: targetDate.present ? targetDate.value : this.targetDate,
        isCompleted: isCompleted ?? this.isCompleted,
        isPinnedWidget: isPinnedWidget ?? this.isPinnedWidget,
        sortOrder: sortOrder ?? this.sortOrder,
        createdAt: createdAt ?? this.createdAt,
      );
  PiggyBank copyWithCompanion(PiggyBanksCompanion data) {
    return PiggyBank(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      iconKey: data.iconKey.present ? data.iconKey.value : this.iconKey,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      targetCentavos: data.targetCentavos.present
          ? data.targetCentavos.value
          : this.targetCentavos,
      targetDate:
          data.targetDate.present ? data.targetDate.value : this.targetDate,
      isCompleted:
          data.isCompleted.present ? data.isCompleted.value : this.isCompleted,
      isPinnedWidget: data.isPinnedWidget.present
          ? data.isPinnedWidget.value
          : this.isPinnedWidget,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PiggyBank(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('iconKey: $iconKey, ')
          ..write('colorHex: $colorHex, ')
          ..write('targetCentavos: $targetCentavos, ')
          ..write('targetDate: $targetDate, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('isPinnedWidget: $isPinnedWidget, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, iconKey, colorHex, targetCentavos,
      targetDate, isCompleted, isPinnedWidget, sortOrder, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PiggyBank &&
          other.id == this.id &&
          other.name == this.name &&
          other.iconKey == this.iconKey &&
          other.colorHex == this.colorHex &&
          other.targetCentavos == this.targetCentavos &&
          other.targetDate == this.targetDate &&
          other.isCompleted == this.isCompleted &&
          other.isPinnedWidget == this.isPinnedWidget &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt);
}

class PiggyBanksCompanion extends UpdateCompanion<PiggyBank> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> iconKey;
  final Value<String> colorHex;
  final Value<int> targetCentavos;
  final Value<DateTime?> targetDate;
  final Value<bool> isCompleted;
  final Value<bool> isPinnedWidget;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  const PiggyBanksCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.iconKey = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.targetCentavos = const Value.absent(),
    this.targetDate = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.isPinnedWidget = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  PiggyBanksCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.iconKey = const Value.absent(),
    this.colorHex = const Value.absent(),
    required int targetCentavos,
    this.targetDate = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.isPinnedWidget = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : name = Value(name),
        targetCentavos = Value(targetCentavos);
  static Insertable<PiggyBank> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? iconKey,
    Expression<String>? colorHex,
    Expression<int>? targetCentavos,
    Expression<DateTime>? targetDate,
    Expression<bool>? isCompleted,
    Expression<bool>? isPinnedWidget,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (iconKey != null) 'icon_key': iconKey,
      if (colorHex != null) 'color_hex': colorHex,
      if (targetCentavos != null) 'target_centavos': targetCentavos,
      if (targetDate != null) 'target_date': targetDate,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (isPinnedWidget != null) 'is_pinned_widget': isPinnedWidget,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  PiggyBanksCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? iconKey,
      Value<String>? colorHex,
      Value<int>? targetCentavos,
      Value<DateTime?>? targetDate,
      Value<bool>? isCompleted,
      Value<bool>? isPinnedWidget,
      Value<int>? sortOrder,
      Value<DateTime>? createdAt}) {
    return PiggyBanksCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      iconKey: iconKey ?? this.iconKey,
      colorHex: colorHex ?? this.colorHex,
      targetCentavos: targetCentavos ?? this.targetCentavos,
      targetDate: targetDate ?? this.targetDate,
      isCompleted: isCompleted ?? this.isCompleted,
      isPinnedWidget: isPinnedWidget ?? this.isPinnedWidget,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (iconKey.present) {
      map['icon_key'] = Variable<String>(iconKey.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<String>(colorHex.value);
    }
    if (targetCentavos.present) {
      map['target_centavos'] = Variable<int>(targetCentavos.value);
    }
    if (targetDate.present) {
      map['target_date'] = Variable<DateTime>(targetDate.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (isPinnedWidget.present) {
      map['is_pinned_widget'] = Variable<bool>(isPinnedWidget.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PiggyBanksCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('iconKey: $iconKey, ')
          ..write('colorHex: $colorHex, ')
          ..write('targetCentavos: $targetCentavos, ')
          ..write('targetDate: $targetDate, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('isPinnedWidget: $isPinnedWidget, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $PiggyAllocationsTable extends PiggyAllocations
    with TableInfo<$PiggyAllocationsTable, PiggyAllocation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PiggyAllocationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _piggyBankIdMeta =
      const VerificationMeta('piggyBankId');
  @override
  late final GeneratedColumn<int> piggyBankId = GeneratedColumn<int>(
      'piggy_bank_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _walletIdMeta =
      const VerificationMeta('walletId');
  @override
  late final GeneratedColumn<int> walletId = GeneratedColumn<int>(
      'wallet_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _amountCentavosMeta =
      const VerificationMeta('amountCentavos');
  @override
  late final GeneratedColumn<int> amountCentavos = GeneratedColumn<int>(
      'amount_centavos', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, piggyBankId, walletId, amountCentavos, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'piggy_allocations';
  @override
  VerificationContext validateIntegrity(Insertable<PiggyAllocation> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('piggy_bank_id')) {
      context.handle(
          _piggyBankIdMeta,
          piggyBankId.isAcceptableOrUnknown(
              data['piggy_bank_id']!, _piggyBankIdMeta));
    } else if (isInserting) {
      context.missing(_piggyBankIdMeta);
    }
    if (data.containsKey('wallet_id')) {
      context.handle(_walletIdMeta,
          walletId.isAcceptableOrUnknown(data['wallet_id']!, _walletIdMeta));
    } else if (isInserting) {
      context.missing(_walletIdMeta);
    }
    if (data.containsKey('amount_centavos')) {
      context.handle(
          _amountCentavosMeta,
          amountCentavos.isAcceptableOrUnknown(
              data['amount_centavos']!, _amountCentavosMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {piggyBankId, walletId},
      ];
  @override
  PiggyAllocation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PiggyAllocation(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      piggyBankId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}piggy_bank_id'])!,
      walletId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}wallet_id'])!,
      amountCentavos: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_centavos'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $PiggyAllocationsTable createAlias(String alias) {
    return $PiggyAllocationsTable(attachedDatabase, alias);
  }
}

class PiggyAllocation extends DataClass implements Insertable<PiggyAllocation> {
  final int id;
  final int piggyBankId;
  final int walletId;
  final int amountCentavos;
  final DateTime updatedAt;
  const PiggyAllocation(
      {required this.id,
      required this.piggyBankId,
      required this.walletId,
      required this.amountCentavos,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['piggy_bank_id'] = Variable<int>(piggyBankId);
    map['wallet_id'] = Variable<int>(walletId);
    map['amount_centavos'] = Variable<int>(amountCentavos);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PiggyAllocationsCompanion toCompanion(bool nullToAbsent) {
    return PiggyAllocationsCompanion(
      id: Value(id),
      piggyBankId: Value(piggyBankId),
      walletId: Value(walletId),
      amountCentavos: Value(amountCentavos),
      updatedAt: Value(updatedAt),
    );
  }

  factory PiggyAllocation.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PiggyAllocation(
      id: serializer.fromJson<int>(json['id']),
      piggyBankId: serializer.fromJson<int>(json['piggyBankId']),
      walletId: serializer.fromJson<int>(json['walletId']),
      amountCentavos: serializer.fromJson<int>(json['amountCentavos']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'piggyBankId': serializer.toJson<int>(piggyBankId),
      'walletId': serializer.toJson<int>(walletId),
      'amountCentavos': serializer.toJson<int>(amountCentavos),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PiggyAllocation copyWith(
          {int? id,
          int? piggyBankId,
          int? walletId,
          int? amountCentavos,
          DateTime? updatedAt}) =>
      PiggyAllocation(
        id: id ?? this.id,
        piggyBankId: piggyBankId ?? this.piggyBankId,
        walletId: walletId ?? this.walletId,
        amountCentavos: amountCentavos ?? this.amountCentavos,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  PiggyAllocation copyWithCompanion(PiggyAllocationsCompanion data) {
    return PiggyAllocation(
      id: data.id.present ? data.id.value : this.id,
      piggyBankId:
          data.piggyBankId.present ? data.piggyBankId.value : this.piggyBankId,
      walletId: data.walletId.present ? data.walletId.value : this.walletId,
      amountCentavos: data.amountCentavos.present
          ? data.amountCentavos.value
          : this.amountCentavos,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PiggyAllocation(')
          ..write('id: $id, ')
          ..write('piggyBankId: $piggyBankId, ')
          ..write('walletId: $walletId, ')
          ..write('amountCentavos: $amountCentavos, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, piggyBankId, walletId, amountCentavos, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PiggyAllocation &&
          other.id == this.id &&
          other.piggyBankId == this.piggyBankId &&
          other.walletId == this.walletId &&
          other.amountCentavos == this.amountCentavos &&
          other.updatedAt == this.updatedAt);
}

class PiggyAllocationsCompanion extends UpdateCompanion<PiggyAllocation> {
  final Value<int> id;
  final Value<int> piggyBankId;
  final Value<int> walletId;
  final Value<int> amountCentavos;
  final Value<DateTime> updatedAt;
  const PiggyAllocationsCompanion({
    this.id = const Value.absent(),
    this.piggyBankId = const Value.absent(),
    this.walletId = const Value.absent(),
    this.amountCentavos = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  PiggyAllocationsCompanion.insert({
    this.id = const Value.absent(),
    required int piggyBankId,
    required int walletId,
    this.amountCentavos = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : piggyBankId = Value(piggyBankId),
        walletId = Value(walletId);
  static Insertable<PiggyAllocation> custom({
    Expression<int>? id,
    Expression<int>? piggyBankId,
    Expression<int>? walletId,
    Expression<int>? amountCentavos,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (piggyBankId != null) 'piggy_bank_id': piggyBankId,
      if (walletId != null) 'wallet_id': walletId,
      if (amountCentavos != null) 'amount_centavos': amountCentavos,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  PiggyAllocationsCompanion copyWith(
      {Value<int>? id,
      Value<int>? piggyBankId,
      Value<int>? walletId,
      Value<int>? amountCentavos,
      Value<DateTime>? updatedAt}) {
    return PiggyAllocationsCompanion(
      id: id ?? this.id,
      piggyBankId: piggyBankId ?? this.piggyBankId,
      walletId: walletId ?? this.walletId,
      amountCentavos: amountCentavos ?? this.amountCentavos,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (piggyBankId.present) {
      map['piggy_bank_id'] = Variable<int>(piggyBankId.value);
    }
    if (walletId.present) {
      map['wallet_id'] = Variable<int>(walletId.value);
    }
    if (amountCentavos.present) {
      map['amount_centavos'] = Variable<int>(amountCentavos.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PiggyAllocationsCompanion(')
          ..write('id: $id, ')
          ..write('piggyBankId: $piggyBankId, ')
          ..write('walletId: $walletId, ')
          ..write('amountCentavos: $amountCentavos, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $PiggyLedgerTable extends PiggyLedger
    with TableInfo<$PiggyLedgerTable, PiggyLedgerData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PiggyLedgerTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _piggyBankIdMeta =
      const VerificationMeta('piggyBankId');
  @override
  late final GeneratedColumn<int> piggyBankId = GeneratedColumn<int>(
      'piggy_bank_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _walletIdMeta =
      const VerificationMeta('walletId');
  @override
  late final GeneratedColumn<int> walletId = GeneratedColumn<int>(
      'wallet_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _deltaCentavosMeta =
      const VerificationMeta('deltaCentavos');
  @override
  late final GeneratedColumn<int> deltaCentavos = GeneratedColumn<int>(
      'delta_centavos', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _occurredAtMeta =
      const VerificationMeta('occurredAt');
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
      'occurred_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, piggyBankId, walletId, deltaCentavos, note, occurredAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'piggy_ledger';
  @override
  VerificationContext validateIntegrity(Insertable<PiggyLedgerData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('piggy_bank_id')) {
      context.handle(
          _piggyBankIdMeta,
          piggyBankId.isAcceptableOrUnknown(
              data['piggy_bank_id']!, _piggyBankIdMeta));
    } else if (isInserting) {
      context.missing(_piggyBankIdMeta);
    }
    if (data.containsKey('wallet_id')) {
      context.handle(_walletIdMeta,
          walletId.isAcceptableOrUnknown(data['wallet_id']!, _walletIdMeta));
    } else if (isInserting) {
      context.missing(_walletIdMeta);
    }
    if (data.containsKey('delta_centavos')) {
      context.handle(
          _deltaCentavosMeta,
          deltaCentavos.isAcceptableOrUnknown(
              data['delta_centavos']!, _deltaCentavosMeta));
    } else if (isInserting) {
      context.missing(_deltaCentavosMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
          _occurredAtMeta,
          occurredAt.isAcceptableOrUnknown(
              data['occurred_at']!, _occurredAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PiggyLedgerData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PiggyLedgerData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      piggyBankId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}piggy_bank_id'])!,
      walletId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}wallet_id'])!,
      deltaCentavos: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}delta_centavos'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note'])!,
      occurredAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}occurred_at'])!,
    );
  }

  @override
  $PiggyLedgerTable createAlias(String alias) {
    return $PiggyLedgerTable(attachedDatabase, alias);
  }
}

class PiggyLedgerData extends DataClass implements Insertable<PiggyLedgerData> {
  final int id;
  final int piggyBankId;
  final int walletId;

  /// Positive = top-up earmark, negative = withdraw / break.
  final int deltaCentavos;
  final String note;
  final DateTime occurredAt;
  const PiggyLedgerData(
      {required this.id,
      required this.piggyBankId,
      required this.walletId,
      required this.deltaCentavos,
      required this.note,
      required this.occurredAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['piggy_bank_id'] = Variable<int>(piggyBankId);
    map['wallet_id'] = Variable<int>(walletId);
    map['delta_centavos'] = Variable<int>(deltaCentavos);
    map['note'] = Variable<String>(note);
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    return map;
  }

  PiggyLedgerCompanion toCompanion(bool nullToAbsent) {
    return PiggyLedgerCompanion(
      id: Value(id),
      piggyBankId: Value(piggyBankId),
      walletId: Value(walletId),
      deltaCentavos: Value(deltaCentavos),
      note: Value(note),
      occurredAt: Value(occurredAt),
    );
  }

  factory PiggyLedgerData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PiggyLedgerData(
      id: serializer.fromJson<int>(json['id']),
      piggyBankId: serializer.fromJson<int>(json['piggyBankId']),
      walletId: serializer.fromJson<int>(json['walletId']),
      deltaCentavos: serializer.fromJson<int>(json['deltaCentavos']),
      note: serializer.fromJson<String>(json['note']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'piggyBankId': serializer.toJson<int>(piggyBankId),
      'walletId': serializer.toJson<int>(walletId),
      'deltaCentavos': serializer.toJson<int>(deltaCentavos),
      'note': serializer.toJson<String>(note),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
    };
  }

  PiggyLedgerData copyWith(
          {int? id,
          int? piggyBankId,
          int? walletId,
          int? deltaCentavos,
          String? note,
          DateTime? occurredAt}) =>
      PiggyLedgerData(
        id: id ?? this.id,
        piggyBankId: piggyBankId ?? this.piggyBankId,
        walletId: walletId ?? this.walletId,
        deltaCentavos: deltaCentavos ?? this.deltaCentavos,
        note: note ?? this.note,
        occurredAt: occurredAt ?? this.occurredAt,
      );
  PiggyLedgerData copyWithCompanion(PiggyLedgerCompanion data) {
    return PiggyLedgerData(
      id: data.id.present ? data.id.value : this.id,
      piggyBankId:
          data.piggyBankId.present ? data.piggyBankId.value : this.piggyBankId,
      walletId: data.walletId.present ? data.walletId.value : this.walletId,
      deltaCentavos: data.deltaCentavos.present
          ? data.deltaCentavos.value
          : this.deltaCentavos,
      note: data.note.present ? data.note.value : this.note,
      occurredAt:
          data.occurredAt.present ? data.occurredAt.value : this.occurredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PiggyLedgerData(')
          ..write('id: $id, ')
          ..write('piggyBankId: $piggyBankId, ')
          ..write('walletId: $walletId, ')
          ..write('deltaCentavos: $deltaCentavos, ')
          ..write('note: $note, ')
          ..write('occurredAt: $occurredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, piggyBankId, walletId, deltaCentavos, note, occurredAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PiggyLedgerData &&
          other.id == this.id &&
          other.piggyBankId == this.piggyBankId &&
          other.walletId == this.walletId &&
          other.deltaCentavos == this.deltaCentavos &&
          other.note == this.note &&
          other.occurredAt == this.occurredAt);
}

class PiggyLedgerCompanion extends UpdateCompanion<PiggyLedgerData> {
  final Value<int> id;
  final Value<int> piggyBankId;
  final Value<int> walletId;
  final Value<int> deltaCentavos;
  final Value<String> note;
  final Value<DateTime> occurredAt;
  const PiggyLedgerCompanion({
    this.id = const Value.absent(),
    this.piggyBankId = const Value.absent(),
    this.walletId = const Value.absent(),
    this.deltaCentavos = const Value.absent(),
    this.note = const Value.absent(),
    this.occurredAt = const Value.absent(),
  });
  PiggyLedgerCompanion.insert({
    this.id = const Value.absent(),
    required int piggyBankId,
    required int walletId,
    required int deltaCentavos,
    this.note = const Value.absent(),
    this.occurredAt = const Value.absent(),
  })  : piggyBankId = Value(piggyBankId),
        walletId = Value(walletId),
        deltaCentavos = Value(deltaCentavos);
  static Insertable<PiggyLedgerData> custom({
    Expression<int>? id,
    Expression<int>? piggyBankId,
    Expression<int>? walletId,
    Expression<int>? deltaCentavos,
    Expression<String>? note,
    Expression<DateTime>? occurredAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (piggyBankId != null) 'piggy_bank_id': piggyBankId,
      if (walletId != null) 'wallet_id': walletId,
      if (deltaCentavos != null) 'delta_centavos': deltaCentavos,
      if (note != null) 'note': note,
      if (occurredAt != null) 'occurred_at': occurredAt,
    });
  }

  PiggyLedgerCompanion copyWith(
      {Value<int>? id,
      Value<int>? piggyBankId,
      Value<int>? walletId,
      Value<int>? deltaCentavos,
      Value<String>? note,
      Value<DateTime>? occurredAt}) {
    return PiggyLedgerCompanion(
      id: id ?? this.id,
      piggyBankId: piggyBankId ?? this.piggyBankId,
      walletId: walletId ?? this.walletId,
      deltaCentavos: deltaCentavos ?? this.deltaCentavos,
      note: note ?? this.note,
      occurredAt: occurredAt ?? this.occurredAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (piggyBankId.present) {
      map['piggy_bank_id'] = Variable<int>(piggyBankId.value);
    }
    if (walletId.present) {
      map['wallet_id'] = Variable<int>(walletId.value);
    }
    if (deltaCentavos.present) {
      map['delta_centavos'] = Variable<int>(deltaCentavos.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PiggyLedgerCompanion(')
          ..write('id: $id, ')
          ..write('piggyBankId: $piggyBankId, ')
          ..write('walletId: $walletId, ')
          ..write('deltaCentavos: $deltaCentavos, ')
          ..write('note: $note, ')
          ..write('occurredAt: $occurredAt')
          ..write(')'))
        .toString();
  }
}

class $DebtsTable extends Debts with TableInfo<$DebtsTable, Debt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DebtsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _personNameMeta =
      const VerificationMeta('personName');
  @override
  late final GeneratedColumn<String> personName = GeneratedColumn<String>(
      'person_name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 80),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _directionMeta =
      const VerificationMeta('direction');
  @override
  late final GeneratedColumn<String> direction = GeneratedColumn<String>(
      'direction', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _principalCentavosMeta =
      const VerificationMeta('principalCentavos');
  @override
  late final GeneratedColumn<int> principalCentavos = GeneratedColumn<int>(
      'principal_centavos', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _remainingCentavosMeta =
      const VerificationMeta('remainingCentavos');
  @override
  late final GeneratedColumn<int> remainingCentavos = GeneratedColumn<int>(
      'remaining_centavos', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _dueDateMeta =
      const VerificationMeta('dueDate');
  @override
  late final GeneratedColumn<DateTime> dueDate = GeneratedColumn<DateTime>(
      'due_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _isSettledMeta =
      const VerificationMeta('isSettled');
  @override
  late final GeneratedColumn<bool> isSettled = GeneratedColumn<bool>(
      'is_settled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_settled" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        personName,
        direction,
        principalCentavos,
        remainingCentavos,
        dueDate,
        note,
        isSettled,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'debts';
  @override
  VerificationContext validateIntegrity(Insertable<Debt> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('person_name')) {
      context.handle(
          _personNameMeta,
          personName.isAcceptableOrUnknown(
              data['person_name']!, _personNameMeta));
    } else if (isInserting) {
      context.missing(_personNameMeta);
    }
    if (data.containsKey('direction')) {
      context.handle(_directionMeta,
          direction.isAcceptableOrUnknown(data['direction']!, _directionMeta));
    } else if (isInserting) {
      context.missing(_directionMeta);
    }
    if (data.containsKey('principal_centavos')) {
      context.handle(
          _principalCentavosMeta,
          principalCentavos.isAcceptableOrUnknown(
              data['principal_centavos']!, _principalCentavosMeta));
    } else if (isInserting) {
      context.missing(_principalCentavosMeta);
    }
    if (data.containsKey('remaining_centavos')) {
      context.handle(
          _remainingCentavosMeta,
          remainingCentavos.isAcceptableOrUnknown(
              data['remaining_centavos']!, _remainingCentavosMeta));
    } else if (isInserting) {
      context.missing(_remainingCentavosMeta);
    }
    if (data.containsKey('due_date')) {
      context.handle(_dueDateMeta,
          dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta));
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('is_settled')) {
      context.handle(_isSettledMeta,
          isSettled.isAcceptableOrUnknown(data['is_settled']!, _isSettledMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Debt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Debt(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      personName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}person_name'])!,
      direction: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}direction'])!,
      principalCentavos: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}principal_centavos'])!,
      remainingCentavos: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}remaining_centavos'])!,
      dueDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}due_date']),
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note'])!,
      isSettled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_settled'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $DebtsTable createAlias(String alias) {
    return $DebtsTable(attachedDatabase, alias);
  }
}

class Debt extends DataClass implements Insertable<Debt> {
  final int id;
  final String personName;

  /// 'owed_to_me' or 'i_owe'
  final String direction;
  final int principalCentavos;
  final int remainingCentavos;
  final DateTime? dueDate;
  final String note;
  final bool isSettled;
  final DateTime createdAt;
  const Debt(
      {required this.id,
      required this.personName,
      required this.direction,
      required this.principalCentavos,
      required this.remainingCentavos,
      this.dueDate,
      required this.note,
      required this.isSettled,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['person_name'] = Variable<String>(personName);
    map['direction'] = Variable<String>(direction);
    map['principal_centavos'] = Variable<int>(principalCentavos);
    map['remaining_centavos'] = Variable<int>(remainingCentavos);
    if (!nullToAbsent || dueDate != null) {
      map['due_date'] = Variable<DateTime>(dueDate);
    }
    map['note'] = Variable<String>(note);
    map['is_settled'] = Variable<bool>(isSettled);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DebtsCompanion toCompanion(bool nullToAbsent) {
    return DebtsCompanion(
      id: Value(id),
      personName: Value(personName),
      direction: Value(direction),
      principalCentavos: Value(principalCentavos),
      remainingCentavos: Value(remainingCentavos),
      dueDate: dueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDate),
      note: Value(note),
      isSettled: Value(isSettled),
      createdAt: Value(createdAt),
    );
  }

  factory Debt.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Debt(
      id: serializer.fromJson<int>(json['id']),
      personName: serializer.fromJson<String>(json['personName']),
      direction: serializer.fromJson<String>(json['direction']),
      principalCentavos: serializer.fromJson<int>(json['principalCentavos']),
      remainingCentavos: serializer.fromJson<int>(json['remainingCentavos']),
      dueDate: serializer.fromJson<DateTime?>(json['dueDate']),
      note: serializer.fromJson<String>(json['note']),
      isSettled: serializer.fromJson<bool>(json['isSettled']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'personName': serializer.toJson<String>(personName),
      'direction': serializer.toJson<String>(direction),
      'principalCentavos': serializer.toJson<int>(principalCentavos),
      'remainingCentavos': serializer.toJson<int>(remainingCentavos),
      'dueDate': serializer.toJson<DateTime?>(dueDate),
      'note': serializer.toJson<String>(note),
      'isSettled': serializer.toJson<bool>(isSettled),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Debt copyWith(
          {int? id,
          String? personName,
          String? direction,
          int? principalCentavos,
          int? remainingCentavos,
          Value<DateTime?> dueDate = const Value.absent(),
          String? note,
          bool? isSettled,
          DateTime? createdAt}) =>
      Debt(
        id: id ?? this.id,
        personName: personName ?? this.personName,
        direction: direction ?? this.direction,
        principalCentavos: principalCentavos ?? this.principalCentavos,
        remainingCentavos: remainingCentavos ?? this.remainingCentavos,
        dueDate: dueDate.present ? dueDate.value : this.dueDate,
        note: note ?? this.note,
        isSettled: isSettled ?? this.isSettled,
        createdAt: createdAt ?? this.createdAt,
      );
  Debt copyWithCompanion(DebtsCompanion data) {
    return Debt(
      id: data.id.present ? data.id.value : this.id,
      personName:
          data.personName.present ? data.personName.value : this.personName,
      direction: data.direction.present ? data.direction.value : this.direction,
      principalCentavos: data.principalCentavos.present
          ? data.principalCentavos.value
          : this.principalCentavos,
      remainingCentavos: data.remainingCentavos.present
          ? data.remainingCentavos.value
          : this.remainingCentavos,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      note: data.note.present ? data.note.value : this.note,
      isSettled: data.isSettled.present ? data.isSettled.value : this.isSettled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Debt(')
          ..write('id: $id, ')
          ..write('personName: $personName, ')
          ..write('direction: $direction, ')
          ..write('principalCentavos: $principalCentavos, ')
          ..write('remainingCentavos: $remainingCentavos, ')
          ..write('dueDate: $dueDate, ')
          ..write('note: $note, ')
          ..write('isSettled: $isSettled, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, personName, direction, principalCentavos,
      remainingCentavos, dueDate, note, isSettled, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Debt &&
          other.id == this.id &&
          other.personName == this.personName &&
          other.direction == this.direction &&
          other.principalCentavos == this.principalCentavos &&
          other.remainingCentavos == this.remainingCentavos &&
          other.dueDate == this.dueDate &&
          other.note == this.note &&
          other.isSettled == this.isSettled &&
          other.createdAt == this.createdAt);
}

class DebtsCompanion extends UpdateCompanion<Debt> {
  final Value<int> id;
  final Value<String> personName;
  final Value<String> direction;
  final Value<int> principalCentavos;
  final Value<int> remainingCentavos;
  final Value<DateTime?> dueDate;
  final Value<String> note;
  final Value<bool> isSettled;
  final Value<DateTime> createdAt;
  const DebtsCompanion({
    this.id = const Value.absent(),
    this.personName = const Value.absent(),
    this.direction = const Value.absent(),
    this.principalCentavos = const Value.absent(),
    this.remainingCentavos = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.note = const Value.absent(),
    this.isSettled = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  DebtsCompanion.insert({
    this.id = const Value.absent(),
    required String personName,
    required String direction,
    required int principalCentavos,
    required int remainingCentavos,
    this.dueDate = const Value.absent(),
    this.note = const Value.absent(),
    this.isSettled = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : personName = Value(personName),
        direction = Value(direction),
        principalCentavos = Value(principalCentavos),
        remainingCentavos = Value(remainingCentavos);
  static Insertable<Debt> custom({
    Expression<int>? id,
    Expression<String>? personName,
    Expression<String>? direction,
    Expression<int>? principalCentavos,
    Expression<int>? remainingCentavos,
    Expression<DateTime>? dueDate,
    Expression<String>? note,
    Expression<bool>? isSettled,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (personName != null) 'person_name': personName,
      if (direction != null) 'direction': direction,
      if (principalCentavos != null) 'principal_centavos': principalCentavos,
      if (remainingCentavos != null) 'remaining_centavos': remainingCentavos,
      if (dueDate != null) 'due_date': dueDate,
      if (note != null) 'note': note,
      if (isSettled != null) 'is_settled': isSettled,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  DebtsCompanion copyWith(
      {Value<int>? id,
      Value<String>? personName,
      Value<String>? direction,
      Value<int>? principalCentavos,
      Value<int>? remainingCentavos,
      Value<DateTime?>? dueDate,
      Value<String>? note,
      Value<bool>? isSettled,
      Value<DateTime>? createdAt}) {
    return DebtsCompanion(
      id: id ?? this.id,
      personName: personName ?? this.personName,
      direction: direction ?? this.direction,
      principalCentavos: principalCentavos ?? this.principalCentavos,
      remainingCentavos: remainingCentavos ?? this.remainingCentavos,
      dueDate: dueDate ?? this.dueDate,
      note: note ?? this.note,
      isSettled: isSettled ?? this.isSettled,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (personName.present) {
      map['person_name'] = Variable<String>(personName.value);
    }
    if (direction.present) {
      map['direction'] = Variable<String>(direction.value);
    }
    if (principalCentavos.present) {
      map['principal_centavos'] = Variable<int>(principalCentavos.value);
    }
    if (remainingCentavos.present) {
      map['remaining_centavos'] = Variable<int>(remainingCentavos.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (isSettled.present) {
      map['is_settled'] = Variable<bool>(isSettled.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DebtsCompanion(')
          ..write('id: $id, ')
          ..write('personName: $personName, ')
          ..write('direction: $direction, ')
          ..write('principalCentavos: $principalCentavos, ')
          ..write('remainingCentavos: $remainingCentavos, ')
          ..write('dueDate: $dueDate, ')
          ..write('note: $note, ')
          ..write('isSettled: $isSettled, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _currencyCodeMeta =
      const VerificationMeta('currencyCode');
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
      'currency_code', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('PHP'));
  static const VerificationMeta _currencySymbolMeta =
      const VerificationMeta('currencySymbol');
  @override
  late final GeneratedColumn<String> currencySymbol = GeneratedColumn<String>(
      'currency_symbol', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('₱'));
  static const VerificationMeta _themeModeMeta =
      const VerificationMeta('themeMode');
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
      'theme_mode', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('dark'));
  static const VerificationMeta _accentKeyMeta =
      const VerificationMeta('accentKey');
  @override
  late final GeneratedColumn<String> accentKey = GeneratedColumn<String>(
      'accent_key', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('emerald'));
  static const VerificationMeta _paydayModeMeta =
      const VerificationMeta('paydayMode');
  @override
  late final GeneratedColumn<String> paydayMode = GeneratedColumn<String>(
      'payday_mode', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('monthly'));
  static const VerificationMeta _paydayResetDayMeta =
      const VerificationMeta('paydayResetDay');
  @override
  late final GeneratedColumn<int> paydayResetDay = GeneratedColumn<int>(
      'payday_reset_day', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _privacyMaskDefaultMeta =
      const VerificationMeta('privacyMaskDefault');
  @override
  late final GeneratedColumn<bool> privacyMaskDefault = GeneratedColumn<bool>(
      'privacy_mask_default', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("privacy_mask_default" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _pinEnabledMeta =
      const VerificationMeta('pinEnabled');
  @override
  late final GeneratedColumn<bool> pinEnabled = GeneratedColumn<bool>(
      'pin_enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("pin_enabled" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _biometricEnabledMeta =
      const VerificationMeta('biometricEnabled');
  @override
  late final GeneratedColumn<bool> biometricEnabled = GeneratedColumn<bool>(
      'biometric_enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("biometric_enabled" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _onboardingCompleteMeta =
      const VerificationMeta('onboardingComplete');
  @override
  late final GeneratedColumn<bool> onboardingComplete = GeneratedColumn<bool>(
      'onboarding_complete', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("onboarding_complete" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        currencyCode,
        currencySymbol,
        themeMode,
        accentKey,
        paydayMode,
        paydayResetDay,
        privacyMaskDefault,
        pinEnabled,
        biometricEnabled,
        onboardingComplete
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(Insertable<AppSetting> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('currency_code')) {
      context.handle(
          _currencyCodeMeta,
          currencyCode.isAcceptableOrUnknown(
              data['currency_code']!, _currencyCodeMeta));
    }
    if (data.containsKey('currency_symbol')) {
      context.handle(
          _currencySymbolMeta,
          currencySymbol.isAcceptableOrUnknown(
              data['currency_symbol']!, _currencySymbolMeta));
    }
    if (data.containsKey('theme_mode')) {
      context.handle(_themeModeMeta,
          themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta));
    }
    if (data.containsKey('accent_key')) {
      context.handle(_accentKeyMeta,
          accentKey.isAcceptableOrUnknown(data['accent_key']!, _accentKeyMeta));
    }
    if (data.containsKey('payday_mode')) {
      context.handle(
          _paydayModeMeta,
          paydayMode.isAcceptableOrUnknown(
              data['payday_mode']!, _paydayModeMeta));
    }
    if (data.containsKey('payday_reset_day')) {
      context.handle(
          _paydayResetDayMeta,
          paydayResetDay.isAcceptableOrUnknown(
              data['payday_reset_day']!, _paydayResetDayMeta));
    }
    if (data.containsKey('privacy_mask_default')) {
      context.handle(
          _privacyMaskDefaultMeta,
          privacyMaskDefault.isAcceptableOrUnknown(
              data['privacy_mask_default']!, _privacyMaskDefaultMeta));
    }
    if (data.containsKey('pin_enabled')) {
      context.handle(
          _pinEnabledMeta,
          pinEnabled.isAcceptableOrUnknown(
              data['pin_enabled']!, _pinEnabledMeta));
    }
    if (data.containsKey('biometric_enabled')) {
      context.handle(
          _biometricEnabledMeta,
          biometricEnabled.isAcceptableOrUnknown(
              data['biometric_enabled']!, _biometricEnabledMeta));
    }
    if (data.containsKey('onboarding_complete')) {
      context.handle(
          _onboardingCompleteMeta,
          onboardingComplete.isAcceptableOrUnknown(
              data['onboarding_complete']!, _onboardingCompleteMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      currencyCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}currency_code'])!,
      currencySymbol: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}currency_symbol'])!,
      themeMode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}theme_mode'])!,
      accentKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}accent_key'])!,
      paydayMode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payday_mode'])!,
      paydayResetDay: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}payday_reset_day'])!,
      privacyMaskDefault: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}privacy_mask_default'])!,
      pinEnabled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}pin_enabled'])!,
      biometricEnabled: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}biometric_enabled'])!,
      onboardingComplete: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}onboarding_complete'])!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final int id;
  final String currencyCode;
  final String currencySymbol;

  /// 'dark', 'light', 'system'
  final String themeMode;

  /// 'emerald', 'monochrome', 'amber', 'cobalt'
  final String accentKey;

  /// 'monthly' (resetDay 1..28) or 'semi_monthly_15_30'
  final String paydayMode;
  final int paydayResetDay;
  final bool privacyMaskDefault;
  final bool pinEnabled;
  final bool biometricEnabled;
  final bool onboardingComplete;
  const AppSetting(
      {required this.id,
      required this.currencyCode,
      required this.currencySymbol,
      required this.themeMode,
      required this.accentKey,
      required this.paydayMode,
      required this.paydayResetDay,
      required this.privacyMaskDefault,
      required this.pinEnabled,
      required this.biometricEnabled,
      required this.onboardingComplete});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['currency_code'] = Variable<String>(currencyCode);
    map['currency_symbol'] = Variable<String>(currencySymbol);
    map['theme_mode'] = Variable<String>(themeMode);
    map['accent_key'] = Variable<String>(accentKey);
    map['payday_mode'] = Variable<String>(paydayMode);
    map['payday_reset_day'] = Variable<int>(paydayResetDay);
    map['privacy_mask_default'] = Variable<bool>(privacyMaskDefault);
    map['pin_enabled'] = Variable<bool>(pinEnabled);
    map['biometric_enabled'] = Variable<bool>(biometricEnabled);
    map['onboarding_complete'] = Variable<bool>(onboardingComplete);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      currencyCode: Value(currencyCode),
      currencySymbol: Value(currencySymbol),
      themeMode: Value(themeMode),
      accentKey: Value(accentKey),
      paydayMode: Value(paydayMode),
      paydayResetDay: Value(paydayResetDay),
      privacyMaskDefault: Value(privacyMaskDefault),
      pinEnabled: Value(pinEnabled),
      biometricEnabled: Value(biometricEnabled),
      onboardingComplete: Value(onboardingComplete),
    );
  }

  factory AppSetting.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      id: serializer.fromJson<int>(json['id']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      currencySymbol: serializer.fromJson<String>(json['currencySymbol']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      accentKey: serializer.fromJson<String>(json['accentKey']),
      paydayMode: serializer.fromJson<String>(json['paydayMode']),
      paydayResetDay: serializer.fromJson<int>(json['paydayResetDay']),
      privacyMaskDefault: serializer.fromJson<bool>(json['privacyMaskDefault']),
      pinEnabled: serializer.fromJson<bool>(json['pinEnabled']),
      biometricEnabled: serializer.fromJson<bool>(json['biometricEnabled']),
      onboardingComplete: serializer.fromJson<bool>(json['onboardingComplete']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'currencySymbol': serializer.toJson<String>(currencySymbol),
      'themeMode': serializer.toJson<String>(themeMode),
      'accentKey': serializer.toJson<String>(accentKey),
      'paydayMode': serializer.toJson<String>(paydayMode),
      'paydayResetDay': serializer.toJson<int>(paydayResetDay),
      'privacyMaskDefault': serializer.toJson<bool>(privacyMaskDefault),
      'pinEnabled': serializer.toJson<bool>(pinEnabled),
      'biometricEnabled': serializer.toJson<bool>(biometricEnabled),
      'onboardingComplete': serializer.toJson<bool>(onboardingComplete),
    };
  }

  AppSetting copyWith(
          {int? id,
          String? currencyCode,
          String? currencySymbol,
          String? themeMode,
          String? accentKey,
          String? paydayMode,
          int? paydayResetDay,
          bool? privacyMaskDefault,
          bool? pinEnabled,
          bool? biometricEnabled,
          bool? onboardingComplete}) =>
      AppSetting(
        id: id ?? this.id,
        currencyCode: currencyCode ?? this.currencyCode,
        currencySymbol: currencySymbol ?? this.currencySymbol,
        themeMode: themeMode ?? this.themeMode,
        accentKey: accentKey ?? this.accentKey,
        paydayMode: paydayMode ?? this.paydayMode,
        paydayResetDay: paydayResetDay ?? this.paydayResetDay,
        privacyMaskDefault: privacyMaskDefault ?? this.privacyMaskDefault,
        pinEnabled: pinEnabled ?? this.pinEnabled,
        biometricEnabled: biometricEnabled ?? this.biometricEnabled,
        onboardingComplete: onboardingComplete ?? this.onboardingComplete,
      );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      id: data.id.present ? data.id.value : this.id,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      currencySymbol: data.currencySymbol.present
          ? data.currencySymbol.value
          : this.currencySymbol,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      accentKey: data.accentKey.present ? data.accentKey.value : this.accentKey,
      paydayMode:
          data.paydayMode.present ? data.paydayMode.value : this.paydayMode,
      paydayResetDay: data.paydayResetDay.present
          ? data.paydayResetDay.value
          : this.paydayResetDay,
      privacyMaskDefault: data.privacyMaskDefault.present
          ? data.privacyMaskDefault.value
          : this.privacyMaskDefault,
      pinEnabled:
          data.pinEnabled.present ? data.pinEnabled.value : this.pinEnabled,
      biometricEnabled: data.biometricEnabled.present
          ? data.biometricEnabled.value
          : this.biometricEnabled,
      onboardingComplete: data.onboardingComplete.present
          ? data.onboardingComplete.value
          : this.onboardingComplete,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('id: $id, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('currencySymbol: $currencySymbol, ')
          ..write('themeMode: $themeMode, ')
          ..write('accentKey: $accentKey, ')
          ..write('paydayMode: $paydayMode, ')
          ..write('paydayResetDay: $paydayResetDay, ')
          ..write('privacyMaskDefault: $privacyMaskDefault, ')
          ..write('pinEnabled: $pinEnabled, ')
          ..write('biometricEnabled: $biometricEnabled, ')
          ..write('onboardingComplete: $onboardingComplete')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      currencyCode,
      currencySymbol,
      themeMode,
      accentKey,
      paydayMode,
      paydayResetDay,
      privacyMaskDefault,
      pinEnabled,
      biometricEnabled,
      onboardingComplete);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.id == this.id &&
          other.currencyCode == this.currencyCode &&
          other.currencySymbol == this.currencySymbol &&
          other.themeMode == this.themeMode &&
          other.accentKey == this.accentKey &&
          other.paydayMode == this.paydayMode &&
          other.paydayResetDay == this.paydayResetDay &&
          other.privacyMaskDefault == this.privacyMaskDefault &&
          other.pinEnabled == this.pinEnabled &&
          other.biometricEnabled == this.biometricEnabled &&
          other.onboardingComplete == this.onboardingComplete);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<int> id;
  final Value<String> currencyCode;
  final Value<String> currencySymbol;
  final Value<String> themeMode;
  final Value<String> accentKey;
  final Value<String> paydayMode;
  final Value<int> paydayResetDay;
  final Value<bool> privacyMaskDefault;
  final Value<bool> pinEnabled;
  final Value<bool> biometricEnabled;
  final Value<bool> onboardingComplete;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.currencySymbol = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.accentKey = const Value.absent(),
    this.paydayMode = const Value.absent(),
    this.paydayResetDay = const Value.absent(),
    this.privacyMaskDefault = const Value.absent(),
    this.pinEnabled = const Value.absent(),
    this.biometricEnabled = const Value.absent(),
    this.onboardingComplete = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.currencySymbol = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.accentKey = const Value.absent(),
    this.paydayMode = const Value.absent(),
    this.paydayResetDay = const Value.absent(),
    this.privacyMaskDefault = const Value.absent(),
    this.pinEnabled = const Value.absent(),
    this.biometricEnabled = const Value.absent(),
    this.onboardingComplete = const Value.absent(),
  });
  static Insertable<AppSetting> custom({
    Expression<int>? id,
    Expression<String>? currencyCode,
    Expression<String>? currencySymbol,
    Expression<String>? themeMode,
    Expression<String>? accentKey,
    Expression<String>? paydayMode,
    Expression<int>? paydayResetDay,
    Expression<bool>? privacyMaskDefault,
    Expression<bool>? pinEnabled,
    Expression<bool>? biometricEnabled,
    Expression<bool>? onboardingComplete,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (currencySymbol != null) 'currency_symbol': currencySymbol,
      if (themeMode != null) 'theme_mode': themeMode,
      if (accentKey != null) 'accent_key': accentKey,
      if (paydayMode != null) 'payday_mode': paydayMode,
      if (paydayResetDay != null) 'payday_reset_day': paydayResetDay,
      if (privacyMaskDefault != null)
        'privacy_mask_default': privacyMaskDefault,
      if (pinEnabled != null) 'pin_enabled': pinEnabled,
      if (biometricEnabled != null) 'biometric_enabled': biometricEnabled,
      if (onboardingComplete != null) 'onboarding_complete': onboardingComplete,
    });
  }

  AppSettingsCompanion copyWith(
      {Value<int>? id,
      Value<String>? currencyCode,
      Value<String>? currencySymbol,
      Value<String>? themeMode,
      Value<String>? accentKey,
      Value<String>? paydayMode,
      Value<int>? paydayResetDay,
      Value<bool>? privacyMaskDefault,
      Value<bool>? pinEnabled,
      Value<bool>? biometricEnabled,
      Value<bool>? onboardingComplete}) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      currencyCode: currencyCode ?? this.currencyCode,
      currencySymbol: currencySymbol ?? this.currencySymbol,
      themeMode: themeMode ?? this.themeMode,
      accentKey: accentKey ?? this.accentKey,
      paydayMode: paydayMode ?? this.paydayMode,
      paydayResetDay: paydayResetDay ?? this.paydayResetDay,
      privacyMaskDefault: privacyMaskDefault ?? this.privacyMaskDefault,
      pinEnabled: pinEnabled ?? this.pinEnabled,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      onboardingComplete: onboardingComplete ?? this.onboardingComplete,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (currencySymbol.present) {
      map['currency_symbol'] = Variable<String>(currencySymbol.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (accentKey.present) {
      map['accent_key'] = Variable<String>(accentKey.value);
    }
    if (paydayMode.present) {
      map['payday_mode'] = Variable<String>(paydayMode.value);
    }
    if (paydayResetDay.present) {
      map['payday_reset_day'] = Variable<int>(paydayResetDay.value);
    }
    if (privacyMaskDefault.present) {
      map['privacy_mask_default'] = Variable<bool>(privacyMaskDefault.value);
    }
    if (pinEnabled.present) {
      map['pin_enabled'] = Variable<bool>(pinEnabled.value);
    }
    if (biometricEnabled.present) {
      map['biometric_enabled'] = Variable<bool>(biometricEnabled.value);
    }
    if (onboardingComplete.present) {
      map['onboarding_complete'] = Variable<bool>(onboardingComplete.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('currencySymbol: $currencySymbol, ')
          ..write('themeMode: $themeMode, ')
          ..write('accentKey: $accentKey, ')
          ..write('paydayMode: $paydayMode, ')
          ..write('paydayResetDay: $paydayResetDay, ')
          ..write('privacyMaskDefault: $privacyMaskDefault, ')
          ..write('pinEnabled: $pinEnabled, ')
          ..write('biometricEnabled: $biometricEnabled, ')
          ..write('onboardingComplete: $onboardingComplete')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $WalletsTable wallets = $WalletsTable(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $TemplatesTable templates = $TemplatesTable(this);
  late final $BudgetsTable budgets = $BudgetsTable(this);
  late final $RecurringRulesTable recurringRules = $RecurringRulesTable(this);
  late final $PiggyBanksTable piggyBanks = $PiggyBanksTable(this);
  late final $PiggyAllocationsTable piggyAllocations =
      $PiggyAllocationsTable(this);
  late final $PiggyLedgerTable piggyLedger = $PiggyLedgerTable(this);
  late final $DebtsTable debts = $DebtsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        wallets,
        categories,
        transactions,
        templates,
        budgets,
        recurringRules,
        piggyBanks,
        piggyAllocations,
        piggyLedger,
        debts,
        appSettings
      ];
}

typedef $$WalletsTableCreateCompanionBuilder = WalletsCompanion Function({
  Value<int> id,
  required String name,
  Value<String> presetType,
  Value<int> balanceCentavos,
  Value<String> colorHex,
  Value<String> iconKey,
  Value<bool> isArchived,
  Value<int> sortOrder,
  Value<DateTime> createdAt,
});
typedef $$WalletsTableUpdateCompanionBuilder = WalletsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> presetType,
  Value<int> balanceCentavos,
  Value<String> colorHex,
  Value<String> iconKey,
  Value<bool> isArchived,
  Value<int> sortOrder,
  Value<DateTime> createdAt,
});

class $$WalletsTableFilterComposer
    extends Composer<_$AppDatabase, $WalletsTable> {
  $$WalletsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get presetType => $composableBuilder(
      column: $table.presetType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get balanceCentavos => $composableBuilder(
      column: $table.balanceCentavos,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get colorHex => $composableBuilder(
      column: $table.colorHex, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get iconKey => $composableBuilder(
      column: $table.iconKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$WalletsTableOrderingComposer
    extends Composer<_$AppDatabase, $WalletsTable> {
  $$WalletsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get presetType => $composableBuilder(
      column: $table.presetType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get balanceCentavos => $composableBuilder(
      column: $table.balanceCentavos,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get colorHex => $composableBuilder(
      column: $table.colorHex, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get iconKey => $composableBuilder(
      column: $table.iconKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$WalletsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WalletsTable> {
  $$WalletsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get presetType => $composableBuilder(
      column: $table.presetType, builder: (column) => column);

  GeneratedColumn<int> get balanceCentavos => $composableBuilder(
      column: $table.balanceCentavos, builder: (column) => column);

  GeneratedColumn<String> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<String> get iconKey =>
      $composableBuilder(column: $table.iconKey, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$WalletsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WalletsTable,
    Wallet,
    $$WalletsTableFilterComposer,
    $$WalletsTableOrderingComposer,
    $$WalletsTableAnnotationComposer,
    $$WalletsTableCreateCompanionBuilder,
    $$WalletsTableUpdateCompanionBuilder,
    (Wallet, BaseReferences<_$AppDatabase, $WalletsTable, Wallet>),
    Wallet,
    PrefetchHooks Function()> {
  $$WalletsTableTableManager(_$AppDatabase db, $WalletsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WalletsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WalletsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WalletsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> presetType = const Value.absent(),
            Value<int> balanceCentavos = const Value.absent(),
            Value<String> colorHex = const Value.absent(),
            Value<String> iconKey = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              WalletsCompanion(
            id: id,
            name: name,
            presetType: presetType,
            balanceCentavos: balanceCentavos,
            colorHex: colorHex,
            iconKey: iconKey,
            isArchived: isArchived,
            sortOrder: sortOrder,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            Value<String> presetType = const Value.absent(),
            Value<int> balanceCentavos = const Value.absent(),
            Value<String> colorHex = const Value.absent(),
            Value<String> iconKey = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              WalletsCompanion.insert(
            id: id,
            name: name,
            presetType: presetType,
            balanceCentavos: balanceCentavos,
            colorHex: colorHex,
            iconKey: iconKey,
            isArchived: isArchived,
            sortOrder: sortOrder,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$WalletsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WalletsTable,
    Wallet,
    $$WalletsTableFilterComposer,
    $$WalletsTableOrderingComposer,
    $$WalletsTableAnnotationComposer,
    $$WalletsTableCreateCompanionBuilder,
    $$WalletsTableUpdateCompanionBuilder,
    (Wallet, BaseReferences<_$AppDatabase, $WalletsTable, Wallet>),
    Wallet,
    PrefetchHooks Function()>;
typedef $$CategoriesTableCreateCompanionBuilder = CategoriesCompanion Function({
  Value<int> id,
  required String name,
  required String type,
  Value<String> iconKey,
  Value<String> colorHex,
  Value<int?> parentId,
  Value<bool> isDefault,
  Value<int> sortOrder,
});
typedef $$CategoriesTableUpdateCompanionBuilder = CategoriesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> type,
  Value<String> iconKey,
  Value<String> colorHex,
  Value<int?> parentId,
  Value<bool> isDefault,
  Value<int> sortOrder,
});

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get iconKey => $composableBuilder(
      column: $table.iconKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get colorHex => $composableBuilder(
      column: $table.colorHex, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get parentId => $composableBuilder(
      column: $table.parentId, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDefault => $composableBuilder(
      column: $table.isDefault, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get iconKey => $composableBuilder(
      column: $table.iconKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get colorHex => $composableBuilder(
      column: $table.colorHex, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get parentId => $composableBuilder(
      column: $table.parentId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDefault => $composableBuilder(
      column: $table.isDefault, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get iconKey =>
      $composableBuilder(column: $table.iconKey, builder: (column) => column);

  GeneratedColumn<String> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<int> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$CategoriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CategoriesTable,
    Category,
    $$CategoriesTableFilterComposer,
    $$CategoriesTableOrderingComposer,
    $$CategoriesTableAnnotationComposer,
    $$CategoriesTableCreateCompanionBuilder,
    $$CategoriesTableUpdateCompanionBuilder,
    (Category, BaseReferences<_$AppDatabase, $CategoriesTable, Category>),
    Category,
    PrefetchHooks Function()> {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<String> iconKey = const Value.absent(),
            Value<String> colorHex = const Value.absent(),
            Value<int?> parentId = const Value.absent(),
            Value<bool> isDefault = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
          }) =>
              CategoriesCompanion(
            id: id,
            name: name,
            type: type,
            iconKey: iconKey,
            colorHex: colorHex,
            parentId: parentId,
            isDefault: isDefault,
            sortOrder: sortOrder,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required String type,
            Value<String> iconKey = const Value.absent(),
            Value<String> colorHex = const Value.absent(),
            Value<int?> parentId = const Value.absent(),
            Value<bool> isDefault = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
          }) =>
              CategoriesCompanion.insert(
            id: id,
            name: name,
            type: type,
            iconKey: iconKey,
            colorHex: colorHex,
            parentId: parentId,
            isDefault: isDefault,
            sortOrder: sortOrder,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CategoriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CategoriesTable,
    Category,
    $$CategoriesTableFilterComposer,
    $$CategoriesTableOrderingComposer,
    $$CategoriesTableAnnotationComposer,
    $$CategoriesTableCreateCompanionBuilder,
    $$CategoriesTableUpdateCompanionBuilder,
    (Category, BaseReferences<_$AppDatabase, $CategoriesTable, Category>),
    Category,
    PrefetchHooks Function()>;
typedef $$TransactionsTableCreateCompanionBuilder = TransactionsCompanion
    Function({
  Value<int> id,
  required String type,
  required int amountCentavos,
  Value<int> feeCentavos,
  required int walletId,
  Value<int?> toWalletId,
  Value<int?> categoryId,
  Value<String> note,
  required DateTime occurredAt,
  Value<int?> recurringRuleId,
  Value<int?> debtId,
  Value<DateTime> createdAt,
});
typedef $$TransactionsTableUpdateCompanionBuilder = TransactionsCompanion
    Function({
  Value<int> id,
  Value<String> type,
  Value<int> amountCentavos,
  Value<int> feeCentavos,
  Value<int> walletId,
  Value<int?> toWalletId,
  Value<int?> categoryId,
  Value<String> note,
  Value<DateTime> occurredAt,
  Value<int?> recurringRuleId,
  Value<int?> debtId,
  Value<DateTime> createdAt,
});

class $$TransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amountCentavos => $composableBuilder(
      column: $table.amountCentavos,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get feeCentavos => $composableBuilder(
      column: $table.feeCentavos, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get walletId => $composableBuilder(
      column: $table.walletId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get toWalletId => $composableBuilder(
      column: $table.toWalletId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
      column: $table.occurredAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get recurringRuleId => $composableBuilder(
      column: $table.recurringRuleId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get debtId => $composableBuilder(
      column: $table.debtId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$TransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amountCentavos => $composableBuilder(
      column: $table.amountCentavos,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get feeCentavos => $composableBuilder(
      column: $table.feeCentavos, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get walletId => $composableBuilder(
      column: $table.walletId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get toWalletId => $composableBuilder(
      column: $table.toWalletId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
      column: $table.occurredAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get recurringRuleId => $composableBuilder(
      column: $table.recurringRuleId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get debtId => $composableBuilder(
      column: $table.debtId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$TransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get amountCentavos => $composableBuilder(
      column: $table.amountCentavos, builder: (column) => column);

  GeneratedColumn<int> get feeCentavos => $composableBuilder(
      column: $table.feeCentavos, builder: (column) => column);

  GeneratedColumn<int> get walletId =>
      $composableBuilder(column: $table.walletId, builder: (column) => column);

  GeneratedColumn<int> get toWalletId => $composableBuilder(
      column: $table.toWalletId, builder: (column) => column);

  GeneratedColumn<int> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
      column: $table.occurredAt, builder: (column) => column);

  GeneratedColumn<int> get recurringRuleId => $composableBuilder(
      column: $table.recurringRuleId, builder: (column) => column);

  GeneratedColumn<int> get debtId =>
      $composableBuilder(column: $table.debtId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$TransactionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TransactionsTable,
    Transaction,
    $$TransactionsTableFilterComposer,
    $$TransactionsTableOrderingComposer,
    $$TransactionsTableAnnotationComposer,
    $$TransactionsTableCreateCompanionBuilder,
    $$TransactionsTableUpdateCompanionBuilder,
    (
      Transaction,
      BaseReferences<_$AppDatabase, $TransactionsTable, Transaction>
    ),
    Transaction,
    PrefetchHooks Function()> {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<int> amountCentavos = const Value.absent(),
            Value<int> feeCentavos = const Value.absent(),
            Value<int> walletId = const Value.absent(),
            Value<int?> toWalletId = const Value.absent(),
            Value<int?> categoryId = const Value.absent(),
            Value<String> note = const Value.absent(),
            Value<DateTime> occurredAt = const Value.absent(),
            Value<int?> recurringRuleId = const Value.absent(),
            Value<int?> debtId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              TransactionsCompanion(
            id: id,
            type: type,
            amountCentavos: amountCentavos,
            feeCentavos: feeCentavos,
            walletId: walletId,
            toWalletId: toWalletId,
            categoryId: categoryId,
            note: note,
            occurredAt: occurredAt,
            recurringRuleId: recurringRuleId,
            debtId: debtId,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String type,
            required int amountCentavos,
            Value<int> feeCentavos = const Value.absent(),
            required int walletId,
            Value<int?> toWalletId = const Value.absent(),
            Value<int?> categoryId = const Value.absent(),
            Value<String> note = const Value.absent(),
            required DateTime occurredAt,
            Value<int?> recurringRuleId = const Value.absent(),
            Value<int?> debtId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              TransactionsCompanion.insert(
            id: id,
            type: type,
            amountCentavos: amountCentavos,
            feeCentavos: feeCentavos,
            walletId: walletId,
            toWalletId: toWalletId,
            categoryId: categoryId,
            note: note,
            occurredAt: occurredAt,
            recurringRuleId: recurringRuleId,
            debtId: debtId,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TransactionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TransactionsTable,
    Transaction,
    $$TransactionsTableFilterComposer,
    $$TransactionsTableOrderingComposer,
    $$TransactionsTableAnnotationComposer,
    $$TransactionsTableCreateCompanionBuilder,
    $$TransactionsTableUpdateCompanionBuilder,
    (
      Transaction,
      BaseReferences<_$AppDatabase, $TransactionsTable, Transaction>
    ),
    Transaction,
    PrefetchHooks Function()>;
typedef $$TemplatesTableCreateCompanionBuilder = TemplatesCompanion Function({
  Value<int> id,
  required String name,
  required String type,
  required int amountCentavos,
  Value<int> feeCentavos,
  required int walletId,
  Value<int?> toWalletId,
  Value<int?> categoryId,
  Value<String> note,
  Value<int> useCount,
});
typedef $$TemplatesTableUpdateCompanionBuilder = TemplatesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> type,
  Value<int> amountCentavos,
  Value<int> feeCentavos,
  Value<int> walletId,
  Value<int?> toWalletId,
  Value<int?> categoryId,
  Value<String> note,
  Value<int> useCount,
});

class $$TemplatesTableFilterComposer
    extends Composer<_$AppDatabase, $TemplatesTable> {
  $$TemplatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amountCentavos => $composableBuilder(
      column: $table.amountCentavos,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get feeCentavos => $composableBuilder(
      column: $table.feeCentavos, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get walletId => $composableBuilder(
      column: $table.walletId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get toWalletId => $composableBuilder(
      column: $table.toWalletId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get useCount => $composableBuilder(
      column: $table.useCount, builder: (column) => ColumnFilters(column));
}

class $$TemplatesTableOrderingComposer
    extends Composer<_$AppDatabase, $TemplatesTable> {
  $$TemplatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amountCentavos => $composableBuilder(
      column: $table.amountCentavos,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get feeCentavos => $composableBuilder(
      column: $table.feeCentavos, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get walletId => $composableBuilder(
      column: $table.walletId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get toWalletId => $composableBuilder(
      column: $table.toWalletId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get useCount => $composableBuilder(
      column: $table.useCount, builder: (column) => ColumnOrderings(column));
}

class $$TemplatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TemplatesTable> {
  $$TemplatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get amountCentavos => $composableBuilder(
      column: $table.amountCentavos, builder: (column) => column);

  GeneratedColumn<int> get feeCentavos => $composableBuilder(
      column: $table.feeCentavos, builder: (column) => column);

  GeneratedColumn<int> get walletId =>
      $composableBuilder(column: $table.walletId, builder: (column) => column);

  GeneratedColumn<int> get toWalletId => $composableBuilder(
      column: $table.toWalletId, builder: (column) => column);

  GeneratedColumn<int> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get useCount =>
      $composableBuilder(column: $table.useCount, builder: (column) => column);
}

class $$TemplatesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TemplatesTable,
    Template,
    $$TemplatesTableFilterComposer,
    $$TemplatesTableOrderingComposer,
    $$TemplatesTableAnnotationComposer,
    $$TemplatesTableCreateCompanionBuilder,
    $$TemplatesTableUpdateCompanionBuilder,
    (Template, BaseReferences<_$AppDatabase, $TemplatesTable, Template>),
    Template,
    PrefetchHooks Function()> {
  $$TemplatesTableTableManager(_$AppDatabase db, $TemplatesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TemplatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TemplatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TemplatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<int> amountCentavos = const Value.absent(),
            Value<int> feeCentavos = const Value.absent(),
            Value<int> walletId = const Value.absent(),
            Value<int?> toWalletId = const Value.absent(),
            Value<int?> categoryId = const Value.absent(),
            Value<String> note = const Value.absent(),
            Value<int> useCount = const Value.absent(),
          }) =>
              TemplatesCompanion(
            id: id,
            name: name,
            type: type,
            amountCentavos: amountCentavos,
            feeCentavos: feeCentavos,
            walletId: walletId,
            toWalletId: toWalletId,
            categoryId: categoryId,
            note: note,
            useCount: useCount,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required String type,
            required int amountCentavos,
            Value<int> feeCentavos = const Value.absent(),
            required int walletId,
            Value<int?> toWalletId = const Value.absent(),
            Value<int?> categoryId = const Value.absent(),
            Value<String> note = const Value.absent(),
            Value<int> useCount = const Value.absent(),
          }) =>
              TemplatesCompanion.insert(
            id: id,
            name: name,
            type: type,
            amountCentavos: amountCentavos,
            feeCentavos: feeCentavos,
            walletId: walletId,
            toWalletId: toWalletId,
            categoryId: categoryId,
            note: note,
            useCount: useCount,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TemplatesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TemplatesTable,
    Template,
    $$TemplatesTableFilterComposer,
    $$TemplatesTableOrderingComposer,
    $$TemplatesTableAnnotationComposer,
    $$TemplatesTableCreateCompanionBuilder,
    $$TemplatesTableUpdateCompanionBuilder,
    (Template, BaseReferences<_$AppDatabase, $TemplatesTable, Template>),
    Template,
    PrefetchHooks Function()>;
typedef $$BudgetsTableCreateCompanionBuilder = BudgetsCompanion Function({
  Value<int> id,
  required String name,
  Value<int?> categoryId,
  required int limitCentavos,
  Value<String> period,
  Value<int> resetDay,
  Value<bool> isActive,
});
typedef $$BudgetsTableUpdateCompanionBuilder = BudgetsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<int?> categoryId,
  Value<int> limitCentavos,
  Value<String> period,
  Value<int> resetDay,
  Value<bool> isActive,
});

class $$BudgetsTableFilterComposer
    extends Composer<_$AppDatabase, $BudgetsTable> {
  $$BudgetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get limitCentavos => $composableBuilder(
      column: $table.limitCentavos, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get period => $composableBuilder(
      column: $table.period, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get resetDay => $composableBuilder(
      column: $table.resetDay, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));
}

class $$BudgetsTableOrderingComposer
    extends Composer<_$AppDatabase, $BudgetsTable> {
  $$BudgetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get limitCentavos => $composableBuilder(
      column: $table.limitCentavos,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get period => $composableBuilder(
      column: $table.period, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get resetDay => $composableBuilder(
      column: $table.resetDay, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));
}

class $$BudgetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BudgetsTable> {
  $$BudgetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => column);

  GeneratedColumn<int> get limitCentavos => $composableBuilder(
      column: $table.limitCentavos, builder: (column) => column);

  GeneratedColumn<String> get period =>
      $composableBuilder(column: $table.period, builder: (column) => column);

  GeneratedColumn<int> get resetDay =>
      $composableBuilder(column: $table.resetDay, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);
}

class $$BudgetsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $BudgetsTable,
    Budget,
    $$BudgetsTableFilterComposer,
    $$BudgetsTableOrderingComposer,
    $$BudgetsTableAnnotationComposer,
    $$BudgetsTableCreateCompanionBuilder,
    $$BudgetsTableUpdateCompanionBuilder,
    (Budget, BaseReferences<_$AppDatabase, $BudgetsTable, Budget>),
    Budget,
    PrefetchHooks Function()> {
  $$BudgetsTableTableManager(_$AppDatabase db, $BudgetsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BudgetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BudgetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BudgetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int?> categoryId = const Value.absent(),
            Value<int> limitCentavos = const Value.absent(),
            Value<String> period = const Value.absent(),
            Value<int> resetDay = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
          }) =>
              BudgetsCompanion(
            id: id,
            name: name,
            categoryId: categoryId,
            limitCentavos: limitCentavos,
            period: period,
            resetDay: resetDay,
            isActive: isActive,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            Value<int?> categoryId = const Value.absent(),
            required int limitCentavos,
            Value<String> period = const Value.absent(),
            Value<int> resetDay = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
          }) =>
              BudgetsCompanion.insert(
            id: id,
            name: name,
            categoryId: categoryId,
            limitCentavos: limitCentavos,
            period: period,
            resetDay: resetDay,
            isActive: isActive,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$BudgetsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $BudgetsTable,
    Budget,
    $$BudgetsTableFilterComposer,
    $$BudgetsTableOrderingComposer,
    $$BudgetsTableAnnotationComposer,
    $$BudgetsTableCreateCompanionBuilder,
    $$BudgetsTableUpdateCompanionBuilder,
    (Budget, BaseReferences<_$AppDatabase, $BudgetsTable, Budget>),
    Budget,
    PrefetchHooks Function()>;
typedef $$RecurringRulesTableCreateCompanionBuilder = RecurringRulesCompanion
    Function({
  Value<int> id,
  required String name,
  required String type,
  required int amountCentavos,
  required int walletId,
  Value<int?> toWalletId,
  Value<int?> categoryId,
  Value<String> cadence,
  required DateTime nextDueAt,
  Value<bool> autoPost,
  Value<bool> isActive,
  Value<String> note,
});
typedef $$RecurringRulesTableUpdateCompanionBuilder = RecurringRulesCompanion
    Function({
  Value<int> id,
  Value<String> name,
  Value<String> type,
  Value<int> amountCentavos,
  Value<int> walletId,
  Value<int?> toWalletId,
  Value<int?> categoryId,
  Value<String> cadence,
  Value<DateTime> nextDueAt,
  Value<bool> autoPost,
  Value<bool> isActive,
  Value<String> note,
});

class $$RecurringRulesTableFilterComposer
    extends Composer<_$AppDatabase, $RecurringRulesTable> {
  $$RecurringRulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amountCentavos => $composableBuilder(
      column: $table.amountCentavos,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get walletId => $composableBuilder(
      column: $table.walletId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get toWalletId => $composableBuilder(
      column: $table.toWalletId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cadence => $composableBuilder(
      column: $table.cadence, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get nextDueAt => $composableBuilder(
      column: $table.nextDueAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get autoPost => $composableBuilder(
      column: $table.autoPost, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));
}

class $$RecurringRulesTableOrderingComposer
    extends Composer<_$AppDatabase, $RecurringRulesTable> {
  $$RecurringRulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amountCentavos => $composableBuilder(
      column: $table.amountCentavos,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get walletId => $composableBuilder(
      column: $table.walletId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get toWalletId => $composableBuilder(
      column: $table.toWalletId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cadence => $composableBuilder(
      column: $table.cadence, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get nextDueAt => $composableBuilder(
      column: $table.nextDueAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get autoPost => $composableBuilder(
      column: $table.autoPost, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));
}

class $$RecurringRulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecurringRulesTable> {
  $$RecurringRulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get amountCentavos => $composableBuilder(
      column: $table.amountCentavos, builder: (column) => column);

  GeneratedColumn<int> get walletId =>
      $composableBuilder(column: $table.walletId, builder: (column) => column);

  GeneratedColumn<int> get toWalletId => $composableBuilder(
      column: $table.toWalletId, builder: (column) => column);

  GeneratedColumn<int> get categoryId => $composableBuilder(
      column: $table.categoryId, builder: (column) => column);

  GeneratedColumn<String> get cadence =>
      $composableBuilder(column: $table.cadence, builder: (column) => column);

  GeneratedColumn<DateTime> get nextDueAt =>
      $composableBuilder(column: $table.nextDueAt, builder: (column) => column);

  GeneratedColumn<bool> get autoPost =>
      $composableBuilder(column: $table.autoPost, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$RecurringRulesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RecurringRulesTable,
    RecurringRule,
    $$RecurringRulesTableFilterComposer,
    $$RecurringRulesTableOrderingComposer,
    $$RecurringRulesTableAnnotationComposer,
    $$RecurringRulesTableCreateCompanionBuilder,
    $$RecurringRulesTableUpdateCompanionBuilder,
    (
      RecurringRule,
      BaseReferences<_$AppDatabase, $RecurringRulesTable, RecurringRule>
    ),
    RecurringRule,
    PrefetchHooks Function()> {
  $$RecurringRulesTableTableManager(
      _$AppDatabase db, $RecurringRulesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecurringRulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecurringRulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecurringRulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<int> amountCentavos = const Value.absent(),
            Value<int> walletId = const Value.absent(),
            Value<int?> toWalletId = const Value.absent(),
            Value<int?> categoryId = const Value.absent(),
            Value<String> cadence = const Value.absent(),
            Value<DateTime> nextDueAt = const Value.absent(),
            Value<bool> autoPost = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<String> note = const Value.absent(),
          }) =>
              RecurringRulesCompanion(
            id: id,
            name: name,
            type: type,
            amountCentavos: amountCentavos,
            walletId: walletId,
            toWalletId: toWalletId,
            categoryId: categoryId,
            cadence: cadence,
            nextDueAt: nextDueAt,
            autoPost: autoPost,
            isActive: isActive,
            note: note,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required String type,
            required int amountCentavos,
            required int walletId,
            Value<int?> toWalletId = const Value.absent(),
            Value<int?> categoryId = const Value.absent(),
            Value<String> cadence = const Value.absent(),
            required DateTime nextDueAt,
            Value<bool> autoPost = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<String> note = const Value.absent(),
          }) =>
              RecurringRulesCompanion.insert(
            id: id,
            name: name,
            type: type,
            amountCentavos: amountCentavos,
            walletId: walletId,
            toWalletId: toWalletId,
            categoryId: categoryId,
            cadence: cadence,
            nextDueAt: nextDueAt,
            autoPost: autoPost,
            isActive: isActive,
            note: note,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$RecurringRulesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $RecurringRulesTable,
    RecurringRule,
    $$RecurringRulesTableFilterComposer,
    $$RecurringRulesTableOrderingComposer,
    $$RecurringRulesTableAnnotationComposer,
    $$RecurringRulesTableCreateCompanionBuilder,
    $$RecurringRulesTableUpdateCompanionBuilder,
    (
      RecurringRule,
      BaseReferences<_$AppDatabase, $RecurringRulesTable, RecurringRule>
    ),
    RecurringRule,
    PrefetchHooks Function()>;
typedef $$PiggyBanksTableCreateCompanionBuilder = PiggyBanksCompanion Function({
  Value<int> id,
  required String name,
  Value<String> iconKey,
  Value<String> colorHex,
  required int targetCentavos,
  Value<DateTime?> targetDate,
  Value<bool> isCompleted,
  Value<bool> isPinnedWidget,
  Value<int> sortOrder,
  Value<DateTime> createdAt,
});
typedef $$PiggyBanksTableUpdateCompanionBuilder = PiggyBanksCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> iconKey,
  Value<String> colorHex,
  Value<int> targetCentavos,
  Value<DateTime?> targetDate,
  Value<bool> isCompleted,
  Value<bool> isPinnedWidget,
  Value<int> sortOrder,
  Value<DateTime> createdAt,
});

class $$PiggyBanksTableFilterComposer
    extends Composer<_$AppDatabase, $PiggyBanksTable> {
  $$PiggyBanksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get iconKey => $composableBuilder(
      column: $table.iconKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get colorHex => $composableBuilder(
      column: $table.colorHex, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get targetCentavos => $composableBuilder(
      column: $table.targetCentavos,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get targetDate => $composableBuilder(
      column: $table.targetDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isPinnedWidget => $composableBuilder(
      column: $table.isPinnedWidget,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$PiggyBanksTableOrderingComposer
    extends Composer<_$AppDatabase, $PiggyBanksTable> {
  $$PiggyBanksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get iconKey => $composableBuilder(
      column: $table.iconKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get colorHex => $composableBuilder(
      column: $table.colorHex, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get targetCentavos => $composableBuilder(
      column: $table.targetCentavos,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get targetDate => $composableBuilder(
      column: $table.targetDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isPinnedWidget => $composableBuilder(
      column: $table.isPinnedWidget,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$PiggyBanksTableAnnotationComposer
    extends Composer<_$AppDatabase, $PiggyBanksTable> {
  $$PiggyBanksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get iconKey =>
      $composableBuilder(column: $table.iconKey, builder: (column) => column);

  GeneratedColumn<String> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<int> get targetCentavos => $composableBuilder(
      column: $table.targetCentavos, builder: (column) => column);

  GeneratedColumn<DateTime> get targetDate => $composableBuilder(
      column: $table.targetDate, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => column);

  GeneratedColumn<bool> get isPinnedWidget => $composableBuilder(
      column: $table.isPinnedWidget, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$PiggyBanksTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PiggyBanksTable,
    PiggyBank,
    $$PiggyBanksTableFilterComposer,
    $$PiggyBanksTableOrderingComposer,
    $$PiggyBanksTableAnnotationComposer,
    $$PiggyBanksTableCreateCompanionBuilder,
    $$PiggyBanksTableUpdateCompanionBuilder,
    (PiggyBank, BaseReferences<_$AppDatabase, $PiggyBanksTable, PiggyBank>),
    PiggyBank,
    PrefetchHooks Function()> {
  $$PiggyBanksTableTableManager(_$AppDatabase db, $PiggyBanksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PiggyBanksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PiggyBanksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PiggyBanksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> iconKey = const Value.absent(),
            Value<String> colorHex = const Value.absent(),
            Value<int> targetCentavos = const Value.absent(),
            Value<DateTime?> targetDate = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<bool> isPinnedWidget = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              PiggyBanksCompanion(
            id: id,
            name: name,
            iconKey: iconKey,
            colorHex: colorHex,
            targetCentavos: targetCentavos,
            targetDate: targetDate,
            isCompleted: isCompleted,
            isPinnedWidget: isPinnedWidget,
            sortOrder: sortOrder,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            Value<String> iconKey = const Value.absent(),
            Value<String> colorHex = const Value.absent(),
            required int targetCentavos,
            Value<DateTime?> targetDate = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<bool> isPinnedWidget = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              PiggyBanksCompanion.insert(
            id: id,
            name: name,
            iconKey: iconKey,
            colorHex: colorHex,
            targetCentavos: targetCentavos,
            targetDate: targetDate,
            isCompleted: isCompleted,
            isPinnedWidget: isPinnedWidget,
            sortOrder: sortOrder,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PiggyBanksTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PiggyBanksTable,
    PiggyBank,
    $$PiggyBanksTableFilterComposer,
    $$PiggyBanksTableOrderingComposer,
    $$PiggyBanksTableAnnotationComposer,
    $$PiggyBanksTableCreateCompanionBuilder,
    $$PiggyBanksTableUpdateCompanionBuilder,
    (PiggyBank, BaseReferences<_$AppDatabase, $PiggyBanksTable, PiggyBank>),
    PiggyBank,
    PrefetchHooks Function()>;
typedef $$PiggyAllocationsTableCreateCompanionBuilder
    = PiggyAllocationsCompanion Function({
  Value<int> id,
  required int piggyBankId,
  required int walletId,
  Value<int> amountCentavos,
  Value<DateTime> updatedAt,
});
typedef $$PiggyAllocationsTableUpdateCompanionBuilder
    = PiggyAllocationsCompanion Function({
  Value<int> id,
  Value<int> piggyBankId,
  Value<int> walletId,
  Value<int> amountCentavos,
  Value<DateTime> updatedAt,
});

class $$PiggyAllocationsTableFilterComposer
    extends Composer<_$AppDatabase, $PiggyAllocationsTable> {
  $$PiggyAllocationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get piggyBankId => $composableBuilder(
      column: $table.piggyBankId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get walletId => $composableBuilder(
      column: $table.walletId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amountCentavos => $composableBuilder(
      column: $table.amountCentavos,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$PiggyAllocationsTableOrderingComposer
    extends Composer<_$AppDatabase, $PiggyAllocationsTable> {
  $$PiggyAllocationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get piggyBankId => $composableBuilder(
      column: $table.piggyBankId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get walletId => $composableBuilder(
      column: $table.walletId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amountCentavos => $composableBuilder(
      column: $table.amountCentavos,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$PiggyAllocationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PiggyAllocationsTable> {
  $$PiggyAllocationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get piggyBankId => $composableBuilder(
      column: $table.piggyBankId, builder: (column) => column);

  GeneratedColumn<int> get walletId =>
      $composableBuilder(column: $table.walletId, builder: (column) => column);

  GeneratedColumn<int> get amountCentavos => $composableBuilder(
      column: $table.amountCentavos, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$PiggyAllocationsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PiggyAllocationsTable,
    PiggyAllocation,
    $$PiggyAllocationsTableFilterComposer,
    $$PiggyAllocationsTableOrderingComposer,
    $$PiggyAllocationsTableAnnotationComposer,
    $$PiggyAllocationsTableCreateCompanionBuilder,
    $$PiggyAllocationsTableUpdateCompanionBuilder,
    (
      PiggyAllocation,
      BaseReferences<_$AppDatabase, $PiggyAllocationsTable, PiggyAllocation>
    ),
    PiggyAllocation,
    PrefetchHooks Function()> {
  $$PiggyAllocationsTableTableManager(
      _$AppDatabase db, $PiggyAllocationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PiggyAllocationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PiggyAllocationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PiggyAllocationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> piggyBankId = const Value.absent(),
            Value<int> walletId = const Value.absent(),
            Value<int> amountCentavos = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              PiggyAllocationsCompanion(
            id: id,
            piggyBankId: piggyBankId,
            walletId: walletId,
            amountCentavos: amountCentavos,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int piggyBankId,
            required int walletId,
            Value<int> amountCentavos = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              PiggyAllocationsCompanion.insert(
            id: id,
            piggyBankId: piggyBankId,
            walletId: walletId,
            amountCentavos: amountCentavos,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PiggyAllocationsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PiggyAllocationsTable,
    PiggyAllocation,
    $$PiggyAllocationsTableFilterComposer,
    $$PiggyAllocationsTableOrderingComposer,
    $$PiggyAllocationsTableAnnotationComposer,
    $$PiggyAllocationsTableCreateCompanionBuilder,
    $$PiggyAllocationsTableUpdateCompanionBuilder,
    (
      PiggyAllocation,
      BaseReferences<_$AppDatabase, $PiggyAllocationsTable, PiggyAllocation>
    ),
    PiggyAllocation,
    PrefetchHooks Function()>;
typedef $$PiggyLedgerTableCreateCompanionBuilder = PiggyLedgerCompanion
    Function({
  Value<int> id,
  required int piggyBankId,
  required int walletId,
  required int deltaCentavos,
  Value<String> note,
  Value<DateTime> occurredAt,
});
typedef $$PiggyLedgerTableUpdateCompanionBuilder = PiggyLedgerCompanion
    Function({
  Value<int> id,
  Value<int> piggyBankId,
  Value<int> walletId,
  Value<int> deltaCentavos,
  Value<String> note,
  Value<DateTime> occurredAt,
});

class $$PiggyLedgerTableFilterComposer
    extends Composer<_$AppDatabase, $PiggyLedgerTable> {
  $$PiggyLedgerTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get piggyBankId => $composableBuilder(
      column: $table.piggyBankId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get walletId => $composableBuilder(
      column: $table.walletId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get deltaCentavos => $composableBuilder(
      column: $table.deltaCentavos, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
      column: $table.occurredAt, builder: (column) => ColumnFilters(column));
}

class $$PiggyLedgerTableOrderingComposer
    extends Composer<_$AppDatabase, $PiggyLedgerTable> {
  $$PiggyLedgerTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get piggyBankId => $composableBuilder(
      column: $table.piggyBankId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get walletId => $composableBuilder(
      column: $table.walletId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get deltaCentavos => $composableBuilder(
      column: $table.deltaCentavos,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
      column: $table.occurredAt, builder: (column) => ColumnOrderings(column));
}

class $$PiggyLedgerTableAnnotationComposer
    extends Composer<_$AppDatabase, $PiggyLedgerTable> {
  $$PiggyLedgerTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get piggyBankId => $composableBuilder(
      column: $table.piggyBankId, builder: (column) => column);

  GeneratedColumn<int> get walletId =>
      $composableBuilder(column: $table.walletId, builder: (column) => column);

  GeneratedColumn<int> get deltaCentavos => $composableBuilder(
      column: $table.deltaCentavos, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
      column: $table.occurredAt, builder: (column) => column);
}

class $$PiggyLedgerTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PiggyLedgerTable,
    PiggyLedgerData,
    $$PiggyLedgerTableFilterComposer,
    $$PiggyLedgerTableOrderingComposer,
    $$PiggyLedgerTableAnnotationComposer,
    $$PiggyLedgerTableCreateCompanionBuilder,
    $$PiggyLedgerTableUpdateCompanionBuilder,
    (
      PiggyLedgerData,
      BaseReferences<_$AppDatabase, $PiggyLedgerTable, PiggyLedgerData>
    ),
    PiggyLedgerData,
    PrefetchHooks Function()> {
  $$PiggyLedgerTableTableManager(_$AppDatabase db, $PiggyLedgerTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PiggyLedgerTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PiggyLedgerTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PiggyLedgerTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> piggyBankId = const Value.absent(),
            Value<int> walletId = const Value.absent(),
            Value<int> deltaCentavos = const Value.absent(),
            Value<String> note = const Value.absent(),
            Value<DateTime> occurredAt = const Value.absent(),
          }) =>
              PiggyLedgerCompanion(
            id: id,
            piggyBankId: piggyBankId,
            walletId: walletId,
            deltaCentavos: deltaCentavos,
            note: note,
            occurredAt: occurredAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int piggyBankId,
            required int walletId,
            required int deltaCentavos,
            Value<String> note = const Value.absent(),
            Value<DateTime> occurredAt = const Value.absent(),
          }) =>
              PiggyLedgerCompanion.insert(
            id: id,
            piggyBankId: piggyBankId,
            walletId: walletId,
            deltaCentavos: deltaCentavos,
            note: note,
            occurredAt: occurredAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PiggyLedgerTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PiggyLedgerTable,
    PiggyLedgerData,
    $$PiggyLedgerTableFilterComposer,
    $$PiggyLedgerTableOrderingComposer,
    $$PiggyLedgerTableAnnotationComposer,
    $$PiggyLedgerTableCreateCompanionBuilder,
    $$PiggyLedgerTableUpdateCompanionBuilder,
    (
      PiggyLedgerData,
      BaseReferences<_$AppDatabase, $PiggyLedgerTable, PiggyLedgerData>
    ),
    PiggyLedgerData,
    PrefetchHooks Function()>;
typedef $$DebtsTableCreateCompanionBuilder = DebtsCompanion Function({
  Value<int> id,
  required String personName,
  required String direction,
  required int principalCentavos,
  required int remainingCentavos,
  Value<DateTime?> dueDate,
  Value<String> note,
  Value<bool> isSettled,
  Value<DateTime> createdAt,
});
typedef $$DebtsTableUpdateCompanionBuilder = DebtsCompanion Function({
  Value<int> id,
  Value<String> personName,
  Value<String> direction,
  Value<int> principalCentavos,
  Value<int> remainingCentavos,
  Value<DateTime?> dueDate,
  Value<String> note,
  Value<bool> isSettled,
  Value<DateTime> createdAt,
});

class $$DebtsTableFilterComposer extends Composer<_$AppDatabase, $DebtsTable> {
  $$DebtsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get personName => $composableBuilder(
      column: $table.personName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get direction => $composableBuilder(
      column: $table.direction, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get principalCentavos => $composableBuilder(
      column: $table.principalCentavos,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get remainingCentavos => $composableBuilder(
      column: $table.remainingCentavos,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dueDate => $composableBuilder(
      column: $table.dueDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isSettled => $composableBuilder(
      column: $table.isSettled, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$DebtsTableOrderingComposer
    extends Composer<_$AppDatabase, $DebtsTable> {
  $$DebtsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get personName => $composableBuilder(
      column: $table.personName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get direction => $composableBuilder(
      column: $table.direction, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get principalCentavos => $composableBuilder(
      column: $table.principalCentavos,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get remainingCentavos => $composableBuilder(
      column: $table.remainingCentavos,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dueDate => $composableBuilder(
      column: $table.dueDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isSettled => $composableBuilder(
      column: $table.isSettled, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$DebtsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DebtsTable> {
  $$DebtsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get personName => $composableBuilder(
      column: $table.personName, builder: (column) => column);

  GeneratedColumn<String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => column);

  GeneratedColumn<int> get principalCentavos => $composableBuilder(
      column: $table.principalCentavos, builder: (column) => column);

  GeneratedColumn<int> get remainingCentavos => $composableBuilder(
      column: $table.remainingCentavos, builder: (column) => column);

  GeneratedColumn<DateTime> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get isSettled =>
      $composableBuilder(column: $table.isSettled, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$DebtsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DebtsTable,
    Debt,
    $$DebtsTableFilterComposer,
    $$DebtsTableOrderingComposer,
    $$DebtsTableAnnotationComposer,
    $$DebtsTableCreateCompanionBuilder,
    $$DebtsTableUpdateCompanionBuilder,
    (Debt, BaseReferences<_$AppDatabase, $DebtsTable, Debt>),
    Debt,
    PrefetchHooks Function()> {
  $$DebtsTableTableManager(_$AppDatabase db, $DebtsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DebtsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DebtsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DebtsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> personName = const Value.absent(),
            Value<String> direction = const Value.absent(),
            Value<int> principalCentavos = const Value.absent(),
            Value<int> remainingCentavos = const Value.absent(),
            Value<DateTime?> dueDate = const Value.absent(),
            Value<String> note = const Value.absent(),
            Value<bool> isSettled = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              DebtsCompanion(
            id: id,
            personName: personName,
            direction: direction,
            principalCentavos: principalCentavos,
            remainingCentavos: remainingCentavos,
            dueDate: dueDate,
            note: note,
            isSettled: isSettled,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String personName,
            required String direction,
            required int principalCentavos,
            required int remainingCentavos,
            Value<DateTime?> dueDate = const Value.absent(),
            Value<String> note = const Value.absent(),
            Value<bool> isSettled = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              DebtsCompanion.insert(
            id: id,
            personName: personName,
            direction: direction,
            principalCentavos: principalCentavos,
            remainingCentavos: remainingCentavos,
            dueDate: dueDate,
            note: note,
            isSettled: isSettled,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DebtsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DebtsTable,
    Debt,
    $$DebtsTableFilterComposer,
    $$DebtsTableOrderingComposer,
    $$DebtsTableAnnotationComposer,
    $$DebtsTableCreateCompanionBuilder,
    $$DebtsTableUpdateCompanionBuilder,
    (Debt, BaseReferences<_$AppDatabase, $DebtsTable, Debt>),
    Debt,
    PrefetchHooks Function()>;
typedef $$AppSettingsTableCreateCompanionBuilder = AppSettingsCompanion
    Function({
  Value<int> id,
  Value<String> currencyCode,
  Value<String> currencySymbol,
  Value<String> themeMode,
  Value<String> accentKey,
  Value<String> paydayMode,
  Value<int> paydayResetDay,
  Value<bool> privacyMaskDefault,
  Value<bool> pinEnabled,
  Value<bool> biometricEnabled,
  Value<bool> onboardingComplete,
});
typedef $$AppSettingsTableUpdateCompanionBuilder = AppSettingsCompanion
    Function({
  Value<int> id,
  Value<String> currencyCode,
  Value<String> currencySymbol,
  Value<String> themeMode,
  Value<String> accentKey,
  Value<String> paydayMode,
  Value<int> paydayResetDay,
  Value<bool> privacyMaskDefault,
  Value<bool> pinEnabled,
  Value<bool> biometricEnabled,
  Value<bool> onboardingComplete,
});

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currencyCode => $composableBuilder(
      column: $table.currencyCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get currencySymbol => $composableBuilder(
      column: $table.currencySymbol,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get themeMode => $composableBuilder(
      column: $table.themeMode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get accentKey => $composableBuilder(
      column: $table.accentKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get paydayMode => $composableBuilder(
      column: $table.paydayMode, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get paydayResetDay => $composableBuilder(
      column: $table.paydayResetDay,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get privacyMaskDefault => $composableBuilder(
      column: $table.privacyMaskDefault,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get pinEnabled => $composableBuilder(
      column: $table.pinEnabled, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get biometricEnabled => $composableBuilder(
      column: $table.biometricEnabled,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get onboardingComplete => $composableBuilder(
      column: $table.onboardingComplete,
      builder: (column) => ColumnFilters(column));
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currencyCode => $composableBuilder(
      column: $table.currencyCode,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get currencySymbol => $composableBuilder(
      column: $table.currencySymbol,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get themeMode => $composableBuilder(
      column: $table.themeMode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get accentKey => $composableBuilder(
      column: $table.accentKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get paydayMode => $composableBuilder(
      column: $table.paydayMode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get paydayResetDay => $composableBuilder(
      column: $table.paydayResetDay,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get privacyMaskDefault => $composableBuilder(
      column: $table.privacyMaskDefault,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get pinEnabled => $composableBuilder(
      column: $table.pinEnabled, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get biometricEnabled => $composableBuilder(
      column: $table.biometricEnabled,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get onboardingComplete => $composableBuilder(
      column: $table.onboardingComplete,
      builder: (column) => ColumnOrderings(column));
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get currencyCode => $composableBuilder(
      column: $table.currencyCode, builder: (column) => column);

  GeneratedColumn<String> get currencySymbol => $composableBuilder(
      column: $table.currencySymbol, builder: (column) => column);

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<String> get accentKey =>
      $composableBuilder(column: $table.accentKey, builder: (column) => column);

  GeneratedColumn<String> get paydayMode => $composableBuilder(
      column: $table.paydayMode, builder: (column) => column);

  GeneratedColumn<int> get paydayResetDay => $composableBuilder(
      column: $table.paydayResetDay, builder: (column) => column);

  GeneratedColumn<bool> get privacyMaskDefault => $composableBuilder(
      column: $table.privacyMaskDefault, builder: (column) => column);

  GeneratedColumn<bool> get pinEnabled => $composableBuilder(
      column: $table.pinEnabled, builder: (column) => column);

  GeneratedColumn<bool> get biometricEnabled => $composableBuilder(
      column: $table.biometricEnabled, builder: (column) => column);

  GeneratedColumn<bool> get onboardingComplete => $composableBuilder(
      column: $table.onboardingComplete, builder: (column) => column);
}

class $$AppSettingsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AppSettingsTable,
    AppSetting,
    $$AppSettingsTableFilterComposer,
    $$AppSettingsTableOrderingComposer,
    $$AppSettingsTableAnnotationComposer,
    $$AppSettingsTableCreateCompanionBuilder,
    $$AppSettingsTableUpdateCompanionBuilder,
    (AppSetting, BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>),
    AppSetting,
    PrefetchHooks Function()> {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> currencyCode = const Value.absent(),
            Value<String> currencySymbol = const Value.absent(),
            Value<String> themeMode = const Value.absent(),
            Value<String> accentKey = const Value.absent(),
            Value<String> paydayMode = const Value.absent(),
            Value<int> paydayResetDay = const Value.absent(),
            Value<bool> privacyMaskDefault = const Value.absent(),
            Value<bool> pinEnabled = const Value.absent(),
            Value<bool> biometricEnabled = const Value.absent(),
            Value<bool> onboardingComplete = const Value.absent(),
          }) =>
              AppSettingsCompanion(
            id: id,
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            themeMode: themeMode,
            accentKey: accentKey,
            paydayMode: paydayMode,
            paydayResetDay: paydayResetDay,
            privacyMaskDefault: privacyMaskDefault,
            pinEnabled: pinEnabled,
            biometricEnabled: biometricEnabled,
            onboardingComplete: onboardingComplete,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> currencyCode = const Value.absent(),
            Value<String> currencySymbol = const Value.absent(),
            Value<String> themeMode = const Value.absent(),
            Value<String> accentKey = const Value.absent(),
            Value<String> paydayMode = const Value.absent(),
            Value<int> paydayResetDay = const Value.absent(),
            Value<bool> privacyMaskDefault = const Value.absent(),
            Value<bool> pinEnabled = const Value.absent(),
            Value<bool> biometricEnabled = const Value.absent(),
            Value<bool> onboardingComplete = const Value.absent(),
          }) =>
              AppSettingsCompanion.insert(
            id: id,
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            themeMode: themeMode,
            accentKey: accentKey,
            paydayMode: paydayMode,
            paydayResetDay: paydayResetDay,
            privacyMaskDefault: privacyMaskDefault,
            pinEnabled: pinEnabled,
            biometricEnabled: biometricEnabled,
            onboardingComplete: onboardingComplete,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AppSettingsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AppSettingsTable,
    AppSetting,
    $$AppSettingsTableFilterComposer,
    $$AppSettingsTableOrderingComposer,
    $$AppSettingsTableAnnotationComposer,
    $$AppSettingsTableCreateCompanionBuilder,
    $$AppSettingsTableUpdateCompanionBuilder,
    (AppSetting, BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>),
    AppSetting,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$WalletsTableTableManager get wallets =>
      $$WalletsTableTableManager(_db, _db.wallets);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
  $$TemplatesTableTableManager get templates =>
      $$TemplatesTableTableManager(_db, _db.templates);
  $$BudgetsTableTableManager get budgets =>
      $$BudgetsTableTableManager(_db, _db.budgets);
  $$RecurringRulesTableTableManager get recurringRules =>
      $$RecurringRulesTableTableManager(_db, _db.recurringRules);
  $$PiggyBanksTableTableManager get piggyBanks =>
      $$PiggyBanksTableTableManager(_db, _db.piggyBanks);
  $$PiggyAllocationsTableTableManager get piggyAllocations =>
      $$PiggyAllocationsTableTableManager(_db, _db.piggyAllocations);
  $$PiggyLedgerTableTableManager get piggyLedger =>
      $$PiggyLedgerTableTableManager(_db, _db.piggyLedger);
  $$DebtsTableTableManager get debts =>
      $$DebtsTableTableManager(_db, _db.debts);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}
