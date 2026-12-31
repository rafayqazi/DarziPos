// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ShopSettingsTable extends ShopSettings
    with TableInfo<$ShopSettingsTable, ShopSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShopSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _shopNameMeta = const VerificationMeta(
    'shopName',
  );
  @override
  late final GeneratedColumn<String> shopName = GeneratedColumn<String>(
    'shop_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _ownerNameMeta = const VerificationMeta(
    'ownerName',
  );
  @override
  late final GeneratedColumn<String> ownerName = GeneratedColumn<String>(
    'owner_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _cityMeta = const VerificationMeta('city');
  @override
  late final GeneratedColumn<String> city = GeneratedColumn<String>(
    'city',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('roman_ur'),
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PKR'),
  );
  static const VerificationMeta _unitDefaultMeta = const VerificationMeta(
    'unitDefault',
  );
  @override
  late final GeneratedColumn<String> unitDefault = GeneratedColumn<String>(
    'unit_default',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('inch'),
  );
  static const VerificationMeta _dailySuitLimitMeta = const VerificationMeta(
    'dailySuitLimit',
  );
  @override
  late final GeneratedColumn<int> dailySuitLimit = GeneratedColumn<int>(
    'daily_suit_limit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(15),
  );
  static const VerificationMeta _profitPinHashMeta = const VerificationMeta(
    'profitPinHash',
  );
  @override
  late final GeneratedColumn<String> profitPinHash = GeneratedColumn<String>(
    'profit_pin_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _authPasswordHashMeta = const VerificationMeta(
    'authPasswordHash',
  );
  @override
  late final GeneratedColumn<String> authPasswordHash = GeneratedColumn<String>(
    'auth_password_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _appPinHashMeta = const VerificationMeta(
    'appPinHash',
  );
  @override
  late final GeneratedColumn<String> appPinHash = GeneratedColumn<String>(
    'app_pin_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinEnabledMeta = const VerificationMeta(
    'pinEnabled',
  );
  @override
  late final GeneratedColumn<bool> pinEnabled = GeneratedColumn<bool>(
    'pin_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pin_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _printerMacMeta = const VerificationMeta(
    'printerMac',
  );
  @override
  late final GeneratedColumn<String> printerMac = GeneratedColumn<String>(
    'printer_mac',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _printerPaperWidthMeta = const VerificationMeta(
    'printerPaperWidth',
  );
  @override
  late final GeneratedColumn<int> printerPaperWidth = GeneratedColumn<int>(
    'printer_paper_width',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(58),
  );
  static const VerificationMeta _slipTermsMeta = const VerificationMeta(
    'slipTerms',
  );
  @override
  late final GeneratedColumn<String> slipTerms = GeneratedColumn<String>(
    'slip_terms',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _nextOrderNumberMeta = const VerificationMeta(
    'nextOrderNumber',
  );
  @override
  late final GeneratedColumn<int> nextOrderNumber = GeneratedColumn<int>(
    'next_order_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(104),
  );
  static const VerificationMeta _nextCustomerNumberMeta =
      const VerificationMeta('nextCustomerNumber');
  @override
  late final GeneratedColumn<int> nextCustomerNumber = GeneratedColumn<int>(
    'next_customer_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(101),
  );
  static const VerificationMeta _onboardingDoneMeta = const VerificationMeta(
    'onboardingDone',
  );
  @override
  late final GeneratedColumn<bool> onboardingDone = GeneratedColumn<bool>(
    'onboarding_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _lastBackupAtMeta = const VerificationMeta(
    'lastBackupAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastBackupAt = GeneratedColumn<DateTime>(
    'last_backup_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    isDeleted,
    shopName,
    ownerName,
    phone,
    address,
    city,
    language,
    currency,
    unitDefault,
    dailySuitLimit,
    profitPinHash,
    authPasswordHash,
    appPinHash,
    pinEnabled,
    printerMac,
    printerPaperWidth,
    slipTerms,
    nextOrderNumber,
    nextCustomerNumber,
    onboardingDone,
    lastBackupAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shop_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShopSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('shop_name')) {
      context.handle(
        _shopNameMeta,
        shopName.isAcceptableOrUnknown(data['shop_name']!, _shopNameMeta),
      );
    }
    if (data.containsKey('owner_name')) {
      context.handle(
        _ownerNameMeta,
        ownerName.isAcceptableOrUnknown(data['owner_name']!, _ownerNameMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('city')) {
      context.handle(
        _cityMeta,
        city.isAcceptableOrUnknown(data['city']!, _cityMeta),
      );
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    }
    if (data.containsKey('unit_default')) {
      context.handle(
        _unitDefaultMeta,
        unitDefault.isAcceptableOrUnknown(
          data['unit_default']!,
          _unitDefaultMeta,
        ),
      );
    }
    if (data.containsKey('daily_suit_limit')) {
      context.handle(
        _dailySuitLimitMeta,
        dailySuitLimit.isAcceptableOrUnknown(
          data['daily_suit_limit']!,
          _dailySuitLimitMeta,
        ),
      );
    }
    if (data.containsKey('profit_pin_hash')) {
      context.handle(
        _profitPinHashMeta,
        profitPinHash.isAcceptableOrUnknown(
          data['profit_pin_hash']!,
          _profitPinHashMeta,
        ),
      );
    }
    if (data.containsKey('auth_password_hash')) {
      context.handle(
        _authPasswordHashMeta,
        authPasswordHash.isAcceptableOrUnknown(
          data['auth_password_hash']!,
          _authPasswordHashMeta,
        ),
      );
    }
    if (data.containsKey('app_pin_hash')) {
      context.handle(
        _appPinHashMeta,
        appPinHash.isAcceptableOrUnknown(
          data['app_pin_hash']!,
          _appPinHashMeta,
        ),
      );
    }
    if (data.containsKey('pin_enabled')) {
      context.handle(
        _pinEnabledMeta,
        pinEnabled.isAcceptableOrUnknown(data['pin_enabled']!, _pinEnabledMeta),
      );
    }
    if (data.containsKey('printer_mac')) {
      context.handle(
        _printerMacMeta,
        printerMac.isAcceptableOrUnknown(data['printer_mac']!, _printerMacMeta),
      );
    }
    if (data.containsKey('printer_paper_width')) {
      context.handle(
        _printerPaperWidthMeta,
        printerPaperWidth.isAcceptableOrUnknown(
          data['printer_paper_width']!,
          _printerPaperWidthMeta,
        ),
      );
    }
    if (data.containsKey('slip_terms')) {
      context.handle(
        _slipTermsMeta,
        slipTerms.isAcceptableOrUnknown(data['slip_terms']!, _slipTermsMeta),
      );
    }
    if (data.containsKey('next_order_number')) {
      context.handle(
        _nextOrderNumberMeta,
        nextOrderNumber.isAcceptableOrUnknown(
          data['next_order_number']!,
          _nextOrderNumberMeta,
        ),
      );
    }
    if (data.containsKey('next_customer_number')) {
      context.handle(
        _nextCustomerNumberMeta,
        nextCustomerNumber.isAcceptableOrUnknown(
          data['next_customer_number']!,
          _nextCustomerNumberMeta,
        ),
      );
    }
    if (data.containsKey('onboarding_done')) {
      context.handle(
        _onboardingDoneMeta,
        onboardingDone.isAcceptableOrUnknown(
          data['onboarding_done']!,
          _onboardingDoneMeta,
        ),
      );
    }
    if (data.containsKey('last_backup_at')) {
      context.handle(
        _lastBackupAtMeta,
        lastBackupAt.isAcceptableOrUnknown(
          data['last_backup_at']!,
          _lastBackupAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ShopSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShopSetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      shopName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shop_name'],
      )!,
      ownerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_name'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      city: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}city'],
      )!,
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      unitDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_default'],
      )!,
      dailySuitLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_suit_limit'],
      )!,
      profitPinHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profit_pin_hash'],
      ),
      authPasswordHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}auth_password_hash'],
      ),
      appPinHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}app_pin_hash'],
      ),
      pinEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pin_enabled'],
      )!,
      printerMac: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}printer_mac'],
      ),
      printerPaperWidth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}printer_paper_width'],
      )!,
      slipTerms: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slip_terms'],
      )!,
      nextOrderNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_order_number'],
      )!,
      nextCustomerNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_customer_number'],
      )!,
      onboardingDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_done'],
      )!,
      lastBackupAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_backup_at'],
      ),
    );
  }

  @override
  $ShopSettingsTable createAlias(String alias) {
    return $ShopSettingsTable(attachedDatabase, alias);
  }
}

class ShopSetting extends DataClass implements Insertable<ShopSetting> {
  final String id;
  final DateTime updatedAt;
  final bool isDeleted;
  final String shopName;
  final String ownerName;
  final String phone;
  final String address;
  final String city;
  final String language;
  final String currency;
  final String unitDefault;
  final int dailySuitLimit;
  final String? profitPinHash;
  final String? authPasswordHash;
  final String? appPinHash;
  final bool pinEnabled;
  final String? printerMac;
  final int printerPaperWidth;
  final String slipTerms;
  final int nextOrderNumber;
  final int nextCustomerNumber;
  final bool onboardingDone;
  final DateTime? lastBackupAt;
  const ShopSetting({
    required this.id,
    required this.updatedAt,
    required this.isDeleted,
    required this.shopName,
    required this.ownerName,
    required this.phone,
    required this.address,
    required this.city,
    required this.language,
    required this.currency,
    required this.unitDefault,
    required this.dailySuitLimit,
    this.profitPinHash,
    this.authPasswordHash,
    this.appPinHash,
    required this.pinEnabled,
    this.printerMac,
    required this.printerPaperWidth,
    required this.slipTerms,
    required this.nextOrderNumber,
    required this.nextCustomerNumber,
    required this.onboardingDone,
    this.lastBackupAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['shop_name'] = Variable<String>(shopName);
    map['owner_name'] = Variable<String>(ownerName);
    map['phone'] = Variable<String>(phone);
    map['address'] = Variable<String>(address);
    map['city'] = Variable<String>(city);
    map['language'] = Variable<String>(language);
    map['currency'] = Variable<String>(currency);
    map['unit_default'] = Variable<String>(unitDefault);
    map['daily_suit_limit'] = Variable<int>(dailySuitLimit);
    if (!nullToAbsent || profitPinHash != null) {
      map['profit_pin_hash'] = Variable<String>(profitPinHash);
    }
    if (!nullToAbsent || authPasswordHash != null) {
      map['auth_password_hash'] = Variable<String>(authPasswordHash);
    }
    if (!nullToAbsent || appPinHash != null) {
      map['app_pin_hash'] = Variable<String>(appPinHash);
    }
    map['pin_enabled'] = Variable<bool>(pinEnabled);
    if (!nullToAbsent || printerMac != null) {
      map['printer_mac'] = Variable<String>(printerMac);
    }
    map['printer_paper_width'] = Variable<int>(printerPaperWidth);
    map['slip_terms'] = Variable<String>(slipTerms);
    map['next_order_number'] = Variable<int>(nextOrderNumber);
    map['next_customer_number'] = Variable<int>(nextCustomerNumber);
    map['onboarding_done'] = Variable<bool>(onboardingDone);
    if (!nullToAbsent || lastBackupAt != null) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt);
    }
    return map;
  }

  ShopSettingsCompanion toCompanion(bool nullToAbsent) {
    return ShopSettingsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      shopName: Value(shopName),
      ownerName: Value(ownerName),
      phone: Value(phone),
      address: Value(address),
      city: Value(city),
      language: Value(language),
      currency: Value(currency),
      unitDefault: Value(unitDefault),
      dailySuitLimit: Value(dailySuitLimit),
      profitPinHash: profitPinHash == null && nullToAbsent
          ? const Value.absent()
          : Value(profitPinHash),
      authPasswordHash: authPasswordHash == null && nullToAbsent
          ? const Value.absent()
          : Value(authPasswordHash),
      appPinHash: appPinHash == null && nullToAbsent
          ? const Value.absent()
          : Value(appPinHash),
      pinEnabled: Value(pinEnabled),
      printerMac: printerMac == null && nullToAbsent
          ? const Value.absent()
          : Value(printerMac),
      printerPaperWidth: Value(printerPaperWidth),
      slipTerms: Value(slipTerms),
      nextOrderNumber: Value(nextOrderNumber),
      nextCustomerNumber: Value(nextCustomerNumber),
      onboardingDone: Value(onboardingDone),
      lastBackupAt: lastBackupAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastBackupAt),
    );
  }

  factory ShopSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShopSetting(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      shopName: serializer.fromJson<String>(json['shopName']),
      ownerName: serializer.fromJson<String>(json['ownerName']),
      phone: serializer.fromJson<String>(json['phone']),
      address: serializer.fromJson<String>(json['address']),
      city: serializer.fromJson<String>(json['city']),
      language: serializer.fromJson<String>(json['language']),
      currency: serializer.fromJson<String>(json['currency']),
      unitDefault: serializer.fromJson<String>(json['unitDefault']),
      dailySuitLimit: serializer.fromJson<int>(json['dailySuitLimit']),
      profitPinHash: serializer.fromJson<String?>(json['profitPinHash']),
      authPasswordHash: serializer.fromJson<String?>(json['authPasswordHash']),
      appPinHash: serializer.fromJson<String?>(json['appPinHash']),
      pinEnabled: serializer.fromJson<bool>(json['pinEnabled']),
      printerMac: serializer.fromJson<String?>(json['printerMac']),
      printerPaperWidth: serializer.fromJson<int>(json['printerPaperWidth']),
      slipTerms: serializer.fromJson<String>(json['slipTerms']),
      nextOrderNumber: serializer.fromJson<int>(json['nextOrderNumber']),
      nextCustomerNumber: serializer.fromJson<int>(json['nextCustomerNumber']),
      onboardingDone: serializer.fromJson<bool>(json['onboardingDone']),
      lastBackupAt: serializer.fromJson<DateTime?>(json['lastBackupAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'shopName': serializer.toJson<String>(shopName),
      'ownerName': serializer.toJson<String>(ownerName),
      'phone': serializer.toJson<String>(phone),
      'address': serializer.toJson<String>(address),
      'city': serializer.toJson<String>(city),
      'language': serializer.toJson<String>(language),
      'currency': serializer.toJson<String>(currency),
      'unitDefault': serializer.toJson<String>(unitDefault),
      'dailySuitLimit': serializer.toJson<int>(dailySuitLimit),
      'profitPinHash': serializer.toJson<String?>(profitPinHash),
      'authPasswordHash': serializer.toJson<String?>(authPasswordHash),
      'appPinHash': serializer.toJson<String?>(appPinHash),
      'pinEnabled': serializer.toJson<bool>(pinEnabled),
      'printerMac': serializer.toJson<String?>(printerMac),
      'printerPaperWidth': serializer.toJson<int>(printerPaperWidth),
      'slipTerms': serializer.toJson<String>(slipTerms),
      'nextOrderNumber': serializer.toJson<int>(nextOrderNumber),
      'nextCustomerNumber': serializer.toJson<int>(nextCustomerNumber),
      'onboardingDone': serializer.toJson<bool>(onboardingDone),
      'lastBackupAt': serializer.toJson<DateTime?>(lastBackupAt),
    };
  }

  ShopSetting copyWith({
    String? id,
    DateTime? updatedAt,
    bool? isDeleted,
    String? shopName,
    String? ownerName,
    String? phone,
    String? address,
    String? city,
    String? language,
    String? currency,
    String? unitDefault,
    int? dailySuitLimit,
    Value<String?> profitPinHash = const Value.absent(),
    Value<String?> authPasswordHash = const Value.absent(),
    Value<String?> appPinHash = const Value.absent(),
    bool? pinEnabled,
    Value<String?> printerMac = const Value.absent(),
    int? printerPaperWidth,
    String? slipTerms,
    int? nextOrderNumber,
    int? nextCustomerNumber,
    bool? onboardingDone,
    Value<DateTime?> lastBackupAt = const Value.absent(),
  }) => ShopSetting(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    shopName: shopName ?? this.shopName,
    ownerName: ownerName ?? this.ownerName,
    phone: phone ?? this.phone,
    address: address ?? this.address,
    city: city ?? this.city,
    language: language ?? this.language,
    currency: currency ?? this.currency,
    unitDefault: unitDefault ?? this.unitDefault,
    dailySuitLimit: dailySuitLimit ?? this.dailySuitLimit,
    profitPinHash: profitPinHash.present
        ? profitPinHash.value
        : this.profitPinHash,
    authPasswordHash: authPasswordHash.present
        ? authPasswordHash.value
        : this.authPasswordHash,
    appPinHash: appPinHash.present ? appPinHash.value : this.appPinHash,
    pinEnabled: pinEnabled ?? this.pinEnabled,
    printerMac: printerMac.present ? printerMac.value : this.printerMac,
    printerPaperWidth: printerPaperWidth ?? this.printerPaperWidth,
    slipTerms: slipTerms ?? this.slipTerms,
    nextOrderNumber: nextOrderNumber ?? this.nextOrderNumber,
    nextCustomerNumber: nextCustomerNumber ?? this.nextCustomerNumber,
    onboardingDone: onboardingDone ?? this.onboardingDone,
    lastBackupAt: lastBackupAt.present ? lastBackupAt.value : this.lastBackupAt,
  );
  ShopSetting copyWithCompanion(ShopSettingsCompanion data) {
    return ShopSetting(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      shopName: data.shopName.present ? data.shopName.value : this.shopName,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      phone: data.phone.present ? data.phone.value : this.phone,
      address: data.address.present ? data.address.value : this.address,
      city: data.city.present ? data.city.value : this.city,
      language: data.language.present ? data.language.value : this.language,
      currency: data.currency.present ? data.currency.value : this.currency,
      unitDefault: data.unitDefault.present
          ? data.unitDefault.value
          : this.unitDefault,
      dailySuitLimit: data.dailySuitLimit.present
          ? data.dailySuitLimit.value
          : this.dailySuitLimit,
      profitPinHash: data.profitPinHash.present
          ? data.profitPinHash.value
          : this.profitPinHash,
      authPasswordHash: data.authPasswordHash.present
          ? data.authPasswordHash.value
          : this.authPasswordHash,
      appPinHash: data.appPinHash.present
          ? data.appPinHash.value
          : this.appPinHash,
      pinEnabled: data.pinEnabled.present
          ? data.pinEnabled.value
          : this.pinEnabled,
      printerMac: data.printerMac.present
          ? data.printerMac.value
          : this.printerMac,
      printerPaperWidth: data.printerPaperWidth.present
          ? data.printerPaperWidth.value
          : this.printerPaperWidth,
      slipTerms: data.slipTerms.present ? data.slipTerms.value : this.slipTerms,
      nextOrderNumber: data.nextOrderNumber.present
          ? data.nextOrderNumber.value
          : this.nextOrderNumber,
      nextCustomerNumber: data.nextCustomerNumber.present
          ? data.nextCustomerNumber.value
          : this.nextCustomerNumber,
      onboardingDone: data.onboardingDone.present
          ? data.onboardingDone.value
          : this.onboardingDone,
      lastBackupAt: data.lastBackupAt.present
          ? data.lastBackupAt.value
          : this.lastBackupAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShopSetting(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('shopName: $shopName, ')
          ..write('ownerName: $ownerName, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('city: $city, ')
          ..write('language: $language, ')
          ..write('currency: $currency, ')
          ..write('unitDefault: $unitDefault, ')
          ..write('dailySuitLimit: $dailySuitLimit, ')
          ..write('profitPinHash: $profitPinHash, ')
          ..write('authPasswordHash: $authPasswordHash, ')
          ..write('appPinHash: $appPinHash, ')
          ..write('pinEnabled: $pinEnabled, ')
          ..write('printerMac: $printerMac, ')
          ..write('printerPaperWidth: $printerPaperWidth, ')
          ..write('slipTerms: $slipTerms, ')
          ..write('nextOrderNumber: $nextOrderNumber, ')
          ..write('nextCustomerNumber: $nextCustomerNumber, ')
          ..write('onboardingDone: $onboardingDone, ')
          ..write('lastBackupAt: $lastBackupAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    updatedAt,
    isDeleted,
    shopName,
    ownerName,
    phone,
    address,
    city,
    language,
    currency,
    unitDefault,
    dailySuitLimit,
    profitPinHash,
    authPasswordHash,
    appPinHash,
    pinEnabled,
    printerMac,
    printerPaperWidth,
    slipTerms,
    nextOrderNumber,
    nextCustomerNumber,
    onboardingDone,
    lastBackupAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShopSetting &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.shopName == this.shopName &&
          other.ownerName == this.ownerName &&
          other.phone == this.phone &&
          other.address == this.address &&
          other.city == this.city &&
          other.language == this.language &&
          other.currency == this.currency &&
          other.unitDefault == this.unitDefault &&
          other.dailySuitLimit == this.dailySuitLimit &&
          other.profitPinHash == this.profitPinHash &&
          other.authPasswordHash == this.authPasswordHash &&
          other.appPinHash == this.appPinHash &&
          other.pinEnabled == this.pinEnabled &&
          other.printerMac == this.printerMac &&
          other.printerPaperWidth == this.printerPaperWidth &&
          other.slipTerms == this.slipTerms &&
          other.nextOrderNumber == this.nextOrderNumber &&
          other.nextCustomerNumber == this.nextCustomerNumber &&
          other.onboardingDone == this.onboardingDone &&
          other.lastBackupAt == this.lastBackupAt);
}

class ShopSettingsCompanion extends UpdateCompanion<ShopSetting> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> shopName;
  final Value<String> ownerName;
  final Value<String> phone;
  final Value<String> address;
  final Value<String> city;
  final Value<String> language;
  final Value<String> currency;
  final Value<String> unitDefault;
  final Value<int> dailySuitLimit;
  final Value<String?> profitPinHash;
  final Value<String?> authPasswordHash;
  final Value<String?> appPinHash;
  final Value<bool> pinEnabled;
  final Value<String?> printerMac;
  final Value<int> printerPaperWidth;
  final Value<String> slipTerms;
  final Value<int> nextOrderNumber;
  final Value<int> nextCustomerNumber;
  final Value<bool> onboardingDone;
  final Value<DateTime?> lastBackupAt;
  final Value<int> rowid;
  const ShopSettingsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.shopName = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.city = const Value.absent(),
    this.language = const Value.absent(),
    this.currency = const Value.absent(),
    this.unitDefault = const Value.absent(),
    this.dailySuitLimit = const Value.absent(),
    this.profitPinHash = const Value.absent(),
    this.authPasswordHash = const Value.absent(),
    this.appPinHash = const Value.absent(),
    this.pinEnabled = const Value.absent(),
    this.printerMac = const Value.absent(),
    this.printerPaperWidth = const Value.absent(),
    this.slipTerms = const Value.absent(),
    this.nextOrderNumber = const Value.absent(),
    this.nextCustomerNumber = const Value.absent(),
    this.onboardingDone = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShopSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.shopName = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.city = const Value.absent(),
    this.language = const Value.absent(),
    this.currency = const Value.absent(),
    this.unitDefault = const Value.absent(),
    this.dailySuitLimit = const Value.absent(),
    this.profitPinHash = const Value.absent(),
    this.authPasswordHash = const Value.absent(),
    this.appPinHash = const Value.absent(),
    this.pinEnabled = const Value.absent(),
    this.printerMac = const Value.absent(),
    this.printerPaperWidth = const Value.absent(),
    this.slipTerms = const Value.absent(),
    this.nextOrderNumber = const Value.absent(),
    this.nextCustomerNumber = const Value.absent(),
    this.onboardingDone = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<ShopSetting> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? shopName,
    Expression<String>? ownerName,
    Expression<String>? phone,
    Expression<String>? address,
    Expression<String>? city,
    Expression<String>? language,
    Expression<String>? currency,
    Expression<String>? unitDefault,
    Expression<int>? dailySuitLimit,
    Expression<String>? profitPinHash,
    Expression<String>? authPasswordHash,
    Expression<String>? appPinHash,
    Expression<bool>? pinEnabled,
    Expression<String>? printerMac,
    Expression<int>? printerPaperWidth,
    Expression<String>? slipTerms,
    Expression<int>? nextOrderNumber,
    Expression<int>? nextCustomerNumber,
    Expression<bool>? onboardingDone,
    Expression<DateTime>? lastBackupAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (shopName != null) 'shop_name': shopName,
      if (ownerName != null) 'owner_name': ownerName,
      if (phone != null) 'phone': phone,
      if (address != null) 'address': address,
      if (city != null) 'city': city,
      if (language != null) 'language': language,
      if (currency != null) 'currency': currency,
      if (unitDefault != null) 'unit_default': unitDefault,
      if (dailySuitLimit != null) 'daily_suit_limit': dailySuitLimit,
      if (profitPinHash != null) 'profit_pin_hash': profitPinHash,
      if (authPasswordHash != null) 'auth_password_hash': authPasswordHash,
      if (appPinHash != null) 'app_pin_hash': appPinHash,
      if (pinEnabled != null) 'pin_enabled': pinEnabled,
      if (printerMac != null) 'printer_mac': printerMac,
      if (printerPaperWidth != null) 'printer_paper_width': printerPaperWidth,
      if (slipTerms != null) 'slip_terms': slipTerms,
      if (nextOrderNumber != null) 'next_order_number': nextOrderNumber,
      if (nextCustomerNumber != null)
        'next_customer_number': nextCustomerNumber,
      if (onboardingDone != null) 'onboarding_done': onboardingDone,
      if (lastBackupAt != null) 'last_backup_at': lastBackupAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShopSettingsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? shopName,
    Value<String>? ownerName,
    Value<String>? phone,
    Value<String>? address,
    Value<String>? city,
    Value<String>? language,
    Value<String>? currency,
    Value<String>? unitDefault,
    Value<int>? dailySuitLimit,
    Value<String?>? profitPinHash,
    Value<String?>? authPasswordHash,
    Value<String?>? appPinHash,
    Value<bool>? pinEnabled,
    Value<String?>? printerMac,
    Value<int>? printerPaperWidth,
    Value<String>? slipTerms,
    Value<int>? nextOrderNumber,
    Value<int>? nextCustomerNumber,
    Value<bool>? onboardingDone,
    Value<DateTime?>? lastBackupAt,
    Value<int>? rowid,
  }) {
    return ShopSettingsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      shopName: shopName ?? this.shopName,
      ownerName: ownerName ?? this.ownerName,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      city: city ?? this.city,
      language: language ?? this.language,
      currency: currency ?? this.currency,
      unitDefault: unitDefault ?? this.unitDefault,
      dailySuitLimit: dailySuitLimit ?? this.dailySuitLimit,
      profitPinHash: profitPinHash ?? this.profitPinHash,
      authPasswordHash: authPasswordHash ?? this.authPasswordHash,
      appPinHash: appPinHash ?? this.appPinHash,
      pinEnabled: pinEnabled ?? this.pinEnabled,
      printerMac: printerMac ?? this.printerMac,
      printerPaperWidth: printerPaperWidth ?? this.printerPaperWidth,
      slipTerms: slipTerms ?? this.slipTerms,
      nextOrderNumber: nextOrderNumber ?? this.nextOrderNumber,
      nextCustomerNumber: nextCustomerNumber ?? this.nextCustomerNumber,
      onboardingDone: onboardingDone ?? this.onboardingDone,
      lastBackupAt: lastBackupAt ?? this.lastBackupAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (shopName.present) {
      map['shop_name'] = Variable<String>(shopName.value);
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (unitDefault.present) {
      map['unit_default'] = Variable<String>(unitDefault.value);
    }
    if (dailySuitLimit.present) {
      map['daily_suit_limit'] = Variable<int>(dailySuitLimit.value);
    }
    if (profitPinHash.present) {
      map['profit_pin_hash'] = Variable<String>(profitPinHash.value);
    }
    if (authPasswordHash.present) {
      map['auth_password_hash'] = Variable<String>(authPasswordHash.value);
    }
    if (appPinHash.present) {
      map['app_pin_hash'] = Variable<String>(appPinHash.value);
    }
    if (pinEnabled.present) {
      map['pin_enabled'] = Variable<bool>(pinEnabled.value);
    }
    if (printerMac.present) {
      map['printer_mac'] = Variable<String>(printerMac.value);
    }
    if (printerPaperWidth.present) {
      map['printer_paper_width'] = Variable<int>(printerPaperWidth.value);
    }
    if (slipTerms.present) {
      map['slip_terms'] = Variable<String>(slipTerms.value);
    }
    if (nextOrderNumber.present) {
      map['next_order_number'] = Variable<int>(nextOrderNumber.value);
    }
    if (nextCustomerNumber.present) {
      map['next_customer_number'] = Variable<int>(nextCustomerNumber.value);
    }
    if (onboardingDone.present) {
      map['onboarding_done'] = Variable<bool>(onboardingDone.value);
    }
    if (lastBackupAt.present) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShopSettingsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('shopName: $shopName, ')
          ..write('ownerName: $ownerName, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('city: $city, ')
          ..write('language: $language, ')
          ..write('currency: $currency, ')
          ..write('unitDefault: $unitDefault, ')
          ..write('dailySuitLimit: $dailySuitLimit, ')
          ..write('profitPinHash: $profitPinHash, ')
          ..write('authPasswordHash: $authPasswordHash, ')
          ..write('appPinHash: $appPinHash, ')
          ..write('pinEnabled: $pinEnabled, ')
          ..write('printerMac: $printerMac, ')
          ..write('printerPaperWidth: $printerPaperWidth, ')
          ..write('slipTerms: $slipTerms, ')
          ..write('nextOrderNumber: $nextOrderNumber, ')
          ..write('nextCustomerNumber: $nextCustomerNumber, ')
          ..write('onboardingDone: $onboardingDone, ')
          ..write('lastBackupAt: $lastBackupAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CustomersTable extends Customers
    with TableInfo<$CustomersTable, Customer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _customCodeMeta = const VerificationMeta(
    'customCode',
  );
  @override
  late final GeneratedColumn<String> customCode = GeneratedColumn<String>(
    'custom_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _familyGroupIdMeta = const VerificationMeta(
    'familyGroupId',
  );
  @override
  late final GeneratedColumn<String> familyGroupId = GeneratedColumn<String>(
    'family_group_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _homeVisitNotesMeta = const VerificationMeta(
    'homeVisitNotes',
  );
  @override
  late final GeneratedColumn<String> homeVisitNotes = GeneratedColumn<String>(
    'home_visit_notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _habitTagMeta = const VerificationMeta(
    'habitTag',
  );
  @override
  late final GeneratedColumn<String> habitTag = GeneratedColumn<String>(
    'habit_tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('normal'),
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('male'),
  );
  static const VerificationMeta _lastOrderDateMeta = const VerificationMeta(
    'lastOrderDate',
  );
  @override
  late final GeneratedColumn<DateTime> lastOrderDate =
      GeneratedColumn<DateTime>(
        'last_order_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    isDeleted,
    customCode,
    familyGroupId,
    fullName,
    phone,
    address,
    homeVisitNotes,
    habitTag,
    gender,
    lastOrderDate,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'customers';
  @override
  VerificationContext validateIntegrity(
    Insertable<Customer> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('custom_code')) {
      context.handle(
        _customCodeMeta,
        customCode.isAcceptableOrUnknown(data['custom_code']!, _customCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_customCodeMeta);
    }
    if (data.containsKey('family_group_id')) {
      context.handle(
        _familyGroupIdMeta,
        familyGroupId.isAcceptableOrUnknown(
          data['family_group_id']!,
          _familyGroupIdMeta,
        ),
      );
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('home_visit_notes')) {
      context.handle(
        _homeVisitNotesMeta,
        homeVisitNotes.isAcceptableOrUnknown(
          data['home_visit_notes']!,
          _homeVisitNotesMeta,
        ),
      );
    }
    if (data.containsKey('habit_tag')) {
      context.handle(
        _habitTagMeta,
        habitTag.isAcceptableOrUnknown(data['habit_tag']!, _habitTagMeta),
      );
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    }
    if (data.containsKey('last_order_date')) {
      context.handle(
        _lastOrderDateMeta,
        lastOrderDate.isAcceptableOrUnknown(
          data['last_order_date']!,
          _lastOrderDateMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Customer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Customer(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      customCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_code'],
      )!,
      familyGroupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}family_group_id'],
      ),
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      homeVisitNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}home_visit_notes'],
      ),
      habitTag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}habit_tag'],
      )!,
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      )!,
      lastOrderDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_order_date'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $CustomersTable createAlias(String alias) {
    return $CustomersTable(attachedDatabase, alias);
  }
}

class Customer extends DataClass implements Insertable<Customer> {
  final String id;
  final DateTime updatedAt;
  final bool isDeleted;
  final String customCode;
  final String? familyGroupId;
  final String fullName;
  final String phone;
  final String address;
  final String? homeVisitNotes;
  final String habitTag;
  final String gender;
  final DateTime? lastOrderDate;
  final String? notes;
  const Customer({
    required this.id,
    required this.updatedAt,
    required this.isDeleted,
    required this.customCode,
    this.familyGroupId,
    required this.fullName,
    required this.phone,
    required this.address,
    this.homeVisitNotes,
    required this.habitTag,
    required this.gender,
    this.lastOrderDate,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['custom_code'] = Variable<String>(customCode);
    if (!nullToAbsent || familyGroupId != null) {
      map['family_group_id'] = Variable<String>(familyGroupId);
    }
    map['full_name'] = Variable<String>(fullName);
    map['phone'] = Variable<String>(phone);
    map['address'] = Variable<String>(address);
    if (!nullToAbsent || homeVisitNotes != null) {
      map['home_visit_notes'] = Variable<String>(homeVisitNotes);
    }
    map['habit_tag'] = Variable<String>(habitTag);
    map['gender'] = Variable<String>(gender);
    if (!nullToAbsent || lastOrderDate != null) {
      map['last_order_date'] = Variable<DateTime>(lastOrderDate);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  CustomersCompanion toCompanion(bool nullToAbsent) {
    return CustomersCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      customCode: Value(customCode),
      familyGroupId: familyGroupId == null && nullToAbsent
          ? const Value.absent()
          : Value(familyGroupId),
      fullName: Value(fullName),
      phone: Value(phone),
      address: Value(address),
      homeVisitNotes: homeVisitNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(homeVisitNotes),
      habitTag: Value(habitTag),
      gender: Value(gender),
      lastOrderDate: lastOrderDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastOrderDate),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory Customer.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Customer(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      customCode: serializer.fromJson<String>(json['customCode']),
      familyGroupId: serializer.fromJson<String?>(json['familyGroupId']),
      fullName: serializer.fromJson<String>(json['fullName']),
      phone: serializer.fromJson<String>(json['phone']),
      address: serializer.fromJson<String>(json['address']),
      homeVisitNotes: serializer.fromJson<String?>(json['homeVisitNotes']),
      habitTag: serializer.fromJson<String>(json['habitTag']),
      gender: serializer.fromJson<String>(json['gender']),
      lastOrderDate: serializer.fromJson<DateTime?>(json['lastOrderDate']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'customCode': serializer.toJson<String>(customCode),
      'familyGroupId': serializer.toJson<String?>(familyGroupId),
      'fullName': serializer.toJson<String>(fullName),
      'phone': serializer.toJson<String>(phone),
      'address': serializer.toJson<String>(address),
      'homeVisitNotes': serializer.toJson<String?>(homeVisitNotes),
      'habitTag': serializer.toJson<String>(habitTag),
      'gender': serializer.toJson<String>(gender),
      'lastOrderDate': serializer.toJson<DateTime?>(lastOrderDate),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  Customer copyWith({
    String? id,
    DateTime? updatedAt,
    bool? isDeleted,
    String? customCode,
    Value<String?> familyGroupId = const Value.absent(),
    String? fullName,
    String? phone,
    String? address,
    Value<String?> homeVisitNotes = const Value.absent(),
    String? habitTag,
    String? gender,
    Value<DateTime?> lastOrderDate = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => Customer(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    customCode: customCode ?? this.customCode,
    familyGroupId: familyGroupId.present
        ? familyGroupId.value
        : this.familyGroupId,
    fullName: fullName ?? this.fullName,
    phone: phone ?? this.phone,
    address: address ?? this.address,
    homeVisitNotes: homeVisitNotes.present
        ? homeVisitNotes.value
        : this.homeVisitNotes,
    habitTag: habitTag ?? this.habitTag,
    gender: gender ?? this.gender,
    lastOrderDate: lastOrderDate.present
        ? lastOrderDate.value
        : this.lastOrderDate,
    notes: notes.present ? notes.value : this.notes,
  );
  Customer copyWithCompanion(CustomersCompanion data) {
    return Customer(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      customCode: data.customCode.present
          ? data.customCode.value
          : this.customCode,
      familyGroupId: data.familyGroupId.present
          ? data.familyGroupId.value
          : this.familyGroupId,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      phone: data.phone.present ? data.phone.value : this.phone,
      address: data.address.present ? data.address.value : this.address,
      homeVisitNotes: data.homeVisitNotes.present
          ? data.homeVisitNotes.value
          : this.homeVisitNotes,
      habitTag: data.habitTag.present ? data.habitTag.value : this.habitTag,
      gender: data.gender.present ? data.gender.value : this.gender,
      lastOrderDate: data.lastOrderDate.present
          ? data.lastOrderDate.value
          : this.lastOrderDate,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Customer(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('customCode: $customCode, ')
          ..write('familyGroupId: $familyGroupId, ')
          ..write('fullName: $fullName, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('homeVisitNotes: $homeVisitNotes, ')
          ..write('habitTag: $habitTag, ')
          ..write('gender: $gender, ')
          ..write('lastOrderDate: $lastOrderDate, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    isDeleted,
    customCode,
    familyGroupId,
    fullName,
    phone,
    address,
    homeVisitNotes,
    habitTag,
    gender,
    lastOrderDate,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Customer &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.customCode == this.customCode &&
          other.familyGroupId == this.familyGroupId &&
          other.fullName == this.fullName &&
          other.phone == this.phone &&
          other.address == this.address &&
          other.homeVisitNotes == this.homeVisitNotes &&
          other.habitTag == this.habitTag &&
          other.gender == this.gender &&
          other.lastOrderDate == this.lastOrderDate &&
          other.notes == this.notes);
}

class CustomersCompanion extends UpdateCompanion<Customer> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> customCode;
  final Value<String?> familyGroupId;
  final Value<String> fullName;
  final Value<String> phone;
  final Value<String> address;
  final Value<String?> homeVisitNotes;
  final Value<String> habitTag;
  final Value<String> gender;
  final Value<DateTime?> lastOrderDate;
  final Value<String?> notes;
  final Value<int> rowid;
  const CustomersCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.customCode = const Value.absent(),
    this.familyGroupId = const Value.absent(),
    this.fullName = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.homeVisitNotes = const Value.absent(),
    this.habitTag = const Value.absent(),
    this.gender = const Value.absent(),
    this.lastOrderDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomersCompanion.insert({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String customCode,
    this.familyGroupId = const Value.absent(),
    required String fullName,
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.homeVisitNotes = const Value.absent(),
    this.habitTag = const Value.absent(),
    this.gender = const Value.absent(),
    this.lastOrderDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : customCode = Value(customCode),
       fullName = Value(fullName);
  static Insertable<Customer> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? customCode,
    Expression<String>? familyGroupId,
    Expression<String>? fullName,
    Expression<String>? phone,
    Expression<String>? address,
    Expression<String>? homeVisitNotes,
    Expression<String>? habitTag,
    Expression<String>? gender,
    Expression<DateTime>? lastOrderDate,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (customCode != null) 'custom_code': customCode,
      if (familyGroupId != null) 'family_group_id': familyGroupId,
      if (fullName != null) 'full_name': fullName,
      if (phone != null) 'phone': phone,
      if (address != null) 'address': address,
      if (homeVisitNotes != null) 'home_visit_notes': homeVisitNotes,
      if (habitTag != null) 'habit_tag': habitTag,
      if (gender != null) 'gender': gender,
      if (lastOrderDate != null) 'last_order_date': lastOrderDate,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomersCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? customCode,
    Value<String?>? familyGroupId,
    Value<String>? fullName,
    Value<String>? phone,
    Value<String>? address,
    Value<String?>? homeVisitNotes,
    Value<String>? habitTag,
    Value<String>? gender,
    Value<DateTime?>? lastOrderDate,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return CustomersCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      customCode: customCode ?? this.customCode,
      familyGroupId: familyGroupId ?? this.familyGroupId,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      homeVisitNotes: homeVisitNotes ?? this.homeVisitNotes,
      habitTag: habitTag ?? this.habitTag,
      gender: gender ?? this.gender,
      lastOrderDate: lastOrderDate ?? this.lastOrderDate,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (customCode.present) {
      map['custom_code'] = Variable<String>(customCode.value);
    }
    if (familyGroupId.present) {
      map['family_group_id'] = Variable<String>(familyGroupId.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (homeVisitNotes.present) {
      map['home_visit_notes'] = Variable<String>(homeVisitNotes.value);
    }
    if (habitTag.present) {
      map['habit_tag'] = Variable<String>(habitTag.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (lastOrderDate.present) {
      map['last_order_date'] = Variable<DateTime>(lastOrderDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomersCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('customCode: $customCode, ')
          ..write('familyGroupId: $familyGroupId, ')
          ..write('fullName: $fullName, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('homeVisitNotes: $homeVisitNotes, ')
          ..write('habitTag: $habitTag, ')
          ..write('gender: $gender, ')
          ..write('lastOrderDate: $lastOrderDate, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MeasurementTemplatesTable extends MeasurementTemplates
    with TableInfo<$MeasurementTemplatesTable, MeasurementTemplate> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MeasurementTemplatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _garmentNameMeta = const VerificationMeta(
    'garmentName',
  );
  @override
  late final GeneratedColumn<String> garmentName = GeneratedColumn<String>(
    'garment_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fieldsJsonMeta = const VerificationMeta(
    'fieldsJson',
  );
  @override
  late final GeneratedColumn<String> fieldsJson = GeneratedColumn<String>(
    'fields_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _styleOptionsJsonMeta = const VerificationMeta(
    'styleOptionsJson',
  );
  @override
  late final GeneratedColumn<String> styleOptionsJson = GeneratedColumn<String>(
    'style_options_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _isBuiltInMeta = const VerificationMeta(
    'isBuiltIn',
  );
  @override
  late final GeneratedColumn<bool> isBuiltIn = GeneratedColumn<bool>(
    'is_built_in',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_built_in" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    isDeleted,
    garmentName,
    gender,
    fieldsJson,
    styleOptionsJson,
    isBuiltIn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'measurement_templates';
  @override
  VerificationContext validateIntegrity(
    Insertable<MeasurementTemplate> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('garment_name')) {
      context.handle(
        _garmentNameMeta,
        garmentName.isAcceptableOrUnknown(
          data['garment_name']!,
          _garmentNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_garmentNameMeta);
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    } else if (isInserting) {
      context.missing(_genderMeta);
    }
    if (data.containsKey('fields_json')) {
      context.handle(
        _fieldsJsonMeta,
        fieldsJson.isAcceptableOrUnknown(data['fields_json']!, _fieldsJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_fieldsJsonMeta);
    }
    if (data.containsKey('style_options_json')) {
      context.handle(
        _styleOptionsJsonMeta,
        styleOptionsJson.isAcceptableOrUnknown(
          data['style_options_json']!,
          _styleOptionsJsonMeta,
        ),
      );
    }
    if (data.containsKey('is_built_in')) {
      context.handle(
        _isBuiltInMeta,
        isBuiltIn.isAcceptableOrUnknown(data['is_built_in']!, _isBuiltInMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MeasurementTemplate map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MeasurementTemplate(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      garmentName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}garment_name'],
      )!,
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      )!,
      fieldsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fields_json'],
      )!,
      styleOptionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}style_options_json'],
      )!,
      isBuiltIn: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_built_in'],
      )!,
    );
  }

  @override
  $MeasurementTemplatesTable createAlias(String alias) {
    return $MeasurementTemplatesTable(attachedDatabase, alias);
  }
}

class MeasurementTemplate extends DataClass
    implements Insertable<MeasurementTemplate> {
  final String id;
  final DateTime updatedAt;
  final bool isDeleted;
  final String garmentName;
  final String gender;
  final String fieldsJson;
  final String styleOptionsJson;
  final bool isBuiltIn;
  const MeasurementTemplate({
    required this.id,
    required this.updatedAt,
    required this.isDeleted,
    required this.garmentName,
    required this.gender,
    required this.fieldsJson,
    required this.styleOptionsJson,
    required this.isBuiltIn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['garment_name'] = Variable<String>(garmentName);
    map['gender'] = Variable<String>(gender);
    map['fields_json'] = Variable<String>(fieldsJson);
    map['style_options_json'] = Variable<String>(styleOptionsJson);
    map['is_built_in'] = Variable<bool>(isBuiltIn);
    return map;
  }

  MeasurementTemplatesCompanion toCompanion(bool nullToAbsent) {
    return MeasurementTemplatesCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      garmentName: Value(garmentName),
      gender: Value(gender),
      fieldsJson: Value(fieldsJson),
      styleOptionsJson: Value(styleOptionsJson),
      isBuiltIn: Value(isBuiltIn),
    );
  }

  factory MeasurementTemplate.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MeasurementTemplate(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      garmentName: serializer.fromJson<String>(json['garmentName']),
      gender: serializer.fromJson<String>(json['gender']),
      fieldsJson: serializer.fromJson<String>(json['fieldsJson']),
      styleOptionsJson: serializer.fromJson<String>(json['styleOptionsJson']),
      isBuiltIn: serializer.fromJson<bool>(json['isBuiltIn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'garmentName': serializer.toJson<String>(garmentName),
      'gender': serializer.toJson<String>(gender),
      'fieldsJson': serializer.toJson<String>(fieldsJson),
      'styleOptionsJson': serializer.toJson<String>(styleOptionsJson),
      'isBuiltIn': serializer.toJson<bool>(isBuiltIn),
    };
  }

  MeasurementTemplate copyWith({
    String? id,
    DateTime? updatedAt,
    bool? isDeleted,
    String? garmentName,
    String? gender,
    String? fieldsJson,
    String? styleOptionsJson,
    bool? isBuiltIn,
  }) => MeasurementTemplate(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    garmentName: garmentName ?? this.garmentName,
    gender: gender ?? this.gender,
    fieldsJson: fieldsJson ?? this.fieldsJson,
    styleOptionsJson: styleOptionsJson ?? this.styleOptionsJson,
    isBuiltIn: isBuiltIn ?? this.isBuiltIn,
  );
  MeasurementTemplate copyWithCompanion(MeasurementTemplatesCompanion data) {
    return MeasurementTemplate(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      garmentName: data.garmentName.present
          ? data.garmentName.value
          : this.garmentName,
      gender: data.gender.present ? data.gender.value : this.gender,
      fieldsJson: data.fieldsJson.present
          ? data.fieldsJson.value
          : this.fieldsJson,
      styleOptionsJson: data.styleOptionsJson.present
          ? data.styleOptionsJson.value
          : this.styleOptionsJson,
      isBuiltIn: data.isBuiltIn.present ? data.isBuiltIn.value : this.isBuiltIn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MeasurementTemplate(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('garmentName: $garmentName, ')
          ..write('gender: $gender, ')
          ..write('fieldsJson: $fieldsJson, ')
          ..write('styleOptionsJson: $styleOptionsJson, ')
          ..write('isBuiltIn: $isBuiltIn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    isDeleted,
    garmentName,
    gender,
    fieldsJson,
    styleOptionsJson,
    isBuiltIn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MeasurementTemplate &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.garmentName == this.garmentName &&
          other.gender == this.gender &&
          other.fieldsJson == this.fieldsJson &&
          other.styleOptionsJson == this.styleOptionsJson &&
          other.isBuiltIn == this.isBuiltIn);
}

class MeasurementTemplatesCompanion
    extends UpdateCompanion<MeasurementTemplate> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> garmentName;
  final Value<String> gender;
  final Value<String> fieldsJson;
  final Value<String> styleOptionsJson;
  final Value<bool> isBuiltIn;
  final Value<int> rowid;
  const MeasurementTemplatesCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.garmentName = const Value.absent(),
    this.gender = const Value.absent(),
    this.fieldsJson = const Value.absent(),
    this.styleOptionsJson = const Value.absent(),
    this.isBuiltIn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MeasurementTemplatesCompanion.insert({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String garmentName,
    required String gender,
    required String fieldsJson,
    this.styleOptionsJson = const Value.absent(),
    this.isBuiltIn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : garmentName = Value(garmentName),
       gender = Value(gender),
       fieldsJson = Value(fieldsJson);
  static Insertable<MeasurementTemplate> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? garmentName,
    Expression<String>? gender,
    Expression<String>? fieldsJson,
    Expression<String>? styleOptionsJson,
    Expression<bool>? isBuiltIn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (garmentName != null) 'garment_name': garmentName,
      if (gender != null) 'gender': gender,
      if (fieldsJson != null) 'fields_json': fieldsJson,
      if (styleOptionsJson != null) 'style_options_json': styleOptionsJson,
      if (isBuiltIn != null) 'is_built_in': isBuiltIn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MeasurementTemplatesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? garmentName,
    Value<String>? gender,
    Value<String>? fieldsJson,
    Value<String>? styleOptionsJson,
    Value<bool>? isBuiltIn,
    Value<int>? rowid,
  }) {
    return MeasurementTemplatesCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      garmentName: garmentName ?? this.garmentName,
      gender: gender ?? this.gender,
      fieldsJson: fieldsJson ?? this.fieldsJson,
      styleOptionsJson: styleOptionsJson ?? this.styleOptionsJson,
      isBuiltIn: isBuiltIn ?? this.isBuiltIn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (garmentName.present) {
      map['garment_name'] = Variable<String>(garmentName.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (fieldsJson.present) {
      map['fields_json'] = Variable<String>(fieldsJson.value);
    }
    if (styleOptionsJson.present) {
      map['style_options_json'] = Variable<String>(styleOptionsJson.value);
    }
    if (isBuiltIn.present) {
      map['is_built_in'] = Variable<bool>(isBuiltIn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MeasurementTemplatesCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('garmentName: $garmentName, ')
          ..write('gender: $gender, ')
          ..write('fieldsJson: $fieldsJson, ')
          ..write('styleOptionsJson: $styleOptionsJson, ')
          ..write('isBuiltIn: $isBuiltIn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CustomerMeasurementsTable extends CustomerMeasurements
    with TableInfo<$CustomerMeasurementsTable, CustomerMeasurement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomerMeasurementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
    'customer_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES customers (id)',
    ),
  );
  static const VerificationMeta _templateIdMeta = const VerificationMeta(
    'templateId',
  );
  @override
  late final GeneratedColumn<String> templateId = GeneratedColumn<String>(
    'template_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES measurement_templates (id)',
    ),
  );
  static const VerificationMeta _profileLabelMeta = const VerificationMeta(
    'profileLabel',
  );
  @override
  late final GeneratedColumn<String> profileLabel = GeneratedColumn<String>(
    'profile_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('inch'),
  );
  static const VerificationMeta _valuesJsonMeta = const VerificationMeta(
    'valuesJson',
  );
  @override
  late final GeneratedColumn<String> valuesJson = GeneratedColumn<String>(
    'values_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _postureFlagsJsonMeta = const VerificationMeta(
    'postureFlagsJson',
  );
  @override
  late final GeneratedColumn<String> postureFlagsJson = GeneratedColumn<String>(
    'posture_flags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _designChoicesJsonMeta = const VerificationMeta(
    'designChoicesJson',
  );
  @override
  late final GeneratedColumn<String> designChoicesJson =
      GeneratedColumn<String>(
        'design_choices_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('{}'),
      );
  static const VerificationMeta _fabricGazEstimateMeta = const VerificationMeta(
    'fabricGazEstimate',
  );
  @override
  late final GeneratedColumn<double> fabricGazEstimate =
      GeneratedColumn<double>(
        'fabric_gaz_estimate',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isShrunkMeta = const VerificationMeta(
    'isShrunk',
  );
  @override
  late final GeneratedColumn<bool> isShrunk = GeneratedColumn<bool>(
    'is_shrunk',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_shrunk" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    isDeleted,
    customerId,
    templateId,
    profileLabel,
    unit,
    valuesJson,
    postureFlagsJson,
    designChoicesJson,
    fabricGazEstimate,
    isShrunk,
    notes,
    recordedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'customer_measurements';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomerMeasurement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('template_id')) {
      context.handle(
        _templateIdMeta,
        templateId.isAcceptableOrUnknown(data['template_id']!, _templateIdMeta),
      );
    } else if (isInserting) {
      context.missing(_templateIdMeta);
    }
    if (data.containsKey('profile_label')) {
      context.handle(
        _profileLabelMeta,
        profileLabel.isAcceptableOrUnknown(
          data['profile_label']!,
          _profileLabelMeta,
        ),
      );
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('values_json')) {
      context.handle(
        _valuesJsonMeta,
        valuesJson.isAcceptableOrUnknown(data['values_json']!, _valuesJsonMeta),
      );
    }
    if (data.containsKey('posture_flags_json')) {
      context.handle(
        _postureFlagsJsonMeta,
        postureFlagsJson.isAcceptableOrUnknown(
          data['posture_flags_json']!,
          _postureFlagsJsonMeta,
        ),
      );
    }
    if (data.containsKey('design_choices_json')) {
      context.handle(
        _designChoicesJsonMeta,
        designChoicesJson.isAcceptableOrUnknown(
          data['design_choices_json']!,
          _designChoicesJsonMeta,
        ),
      );
    }
    if (data.containsKey('fabric_gaz_estimate')) {
      context.handle(
        _fabricGazEstimateMeta,
        fabricGazEstimate.isAcceptableOrUnknown(
          data['fabric_gaz_estimate']!,
          _fabricGazEstimateMeta,
        ),
      );
    }
    if (data.containsKey('is_shrunk')) {
      context.handle(
        _isShrunkMeta,
        isShrunk.isAcceptableOrUnknown(data['is_shrunk']!, _isShrunkMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomerMeasurement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomerMeasurement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      customerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_id'],
      )!,
      templateId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_id'],
      )!,
      profileLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_label'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      valuesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}values_json'],
      )!,
      postureFlagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}posture_flags_json'],
      )!,
      designChoicesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}design_choices_json'],
      )!,
      fabricGazEstimate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fabric_gaz_estimate'],
      ),
      isShrunk: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_shrunk'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
    );
  }

  @override
  $CustomerMeasurementsTable createAlias(String alias) {
    return $CustomerMeasurementsTable(attachedDatabase, alias);
  }
}

class CustomerMeasurement extends DataClass
    implements Insertable<CustomerMeasurement> {
  final String id;
  final DateTime updatedAt;
  final bool isDeleted;
  final String customerId;
  final String templateId;
  final String profileLabel;
  final String unit;
  final String valuesJson;
  final String postureFlagsJson;
  final String designChoicesJson;
  final double? fabricGazEstimate;
  final bool isShrunk;
  final String? notes;
  final DateTime recordedAt;
  const CustomerMeasurement({
    required this.id,
    required this.updatedAt,
    required this.isDeleted,
    required this.customerId,
    required this.templateId,
    required this.profileLabel,
    required this.unit,
    required this.valuesJson,
    required this.postureFlagsJson,
    required this.designChoicesJson,
    this.fabricGazEstimate,
    required this.isShrunk,
    this.notes,
    required this.recordedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['customer_id'] = Variable<String>(customerId);
    map['template_id'] = Variable<String>(templateId);
    map['profile_label'] = Variable<String>(profileLabel);
    map['unit'] = Variable<String>(unit);
    map['values_json'] = Variable<String>(valuesJson);
    map['posture_flags_json'] = Variable<String>(postureFlagsJson);
    map['design_choices_json'] = Variable<String>(designChoicesJson);
    if (!nullToAbsent || fabricGazEstimate != null) {
      map['fabric_gaz_estimate'] = Variable<double>(fabricGazEstimate);
    }
    map['is_shrunk'] = Variable<bool>(isShrunk);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    return map;
  }

  CustomerMeasurementsCompanion toCompanion(bool nullToAbsent) {
    return CustomerMeasurementsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      customerId: Value(customerId),
      templateId: Value(templateId),
      profileLabel: Value(profileLabel),
      unit: Value(unit),
      valuesJson: Value(valuesJson),
      postureFlagsJson: Value(postureFlagsJson),
      designChoicesJson: Value(designChoicesJson),
      fabricGazEstimate: fabricGazEstimate == null && nullToAbsent
          ? const Value.absent()
          : Value(fabricGazEstimate),
      isShrunk: Value(isShrunk),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      recordedAt: Value(recordedAt),
    );
  }

  factory CustomerMeasurement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomerMeasurement(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      customerId: serializer.fromJson<String>(json['customerId']),
      templateId: serializer.fromJson<String>(json['templateId']),
      profileLabel: serializer.fromJson<String>(json['profileLabel']),
      unit: serializer.fromJson<String>(json['unit']),
      valuesJson: serializer.fromJson<String>(json['valuesJson']),
      postureFlagsJson: serializer.fromJson<String>(json['postureFlagsJson']),
      designChoicesJson: serializer.fromJson<String>(json['designChoicesJson']),
      fabricGazEstimate: serializer.fromJson<double?>(
        json['fabricGazEstimate'],
      ),
      isShrunk: serializer.fromJson<bool>(json['isShrunk']),
      notes: serializer.fromJson<String?>(json['notes']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'customerId': serializer.toJson<String>(customerId),
      'templateId': serializer.toJson<String>(templateId),
      'profileLabel': serializer.toJson<String>(profileLabel),
      'unit': serializer.toJson<String>(unit),
      'valuesJson': serializer.toJson<String>(valuesJson),
      'postureFlagsJson': serializer.toJson<String>(postureFlagsJson),
      'designChoicesJson': serializer.toJson<String>(designChoicesJson),
      'fabricGazEstimate': serializer.toJson<double?>(fabricGazEstimate),
      'isShrunk': serializer.toJson<bool>(isShrunk),
      'notes': serializer.toJson<String?>(notes),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
    };
  }

  CustomerMeasurement copyWith({
    String? id,
    DateTime? updatedAt,
    bool? isDeleted,
    String? customerId,
    String? templateId,
    String? profileLabel,
    String? unit,
    String? valuesJson,
    String? postureFlagsJson,
    String? designChoicesJson,
    Value<double?> fabricGazEstimate = const Value.absent(),
    bool? isShrunk,
    Value<String?> notes = const Value.absent(),
    DateTime? recordedAt,
  }) => CustomerMeasurement(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    customerId: customerId ?? this.customerId,
    templateId: templateId ?? this.templateId,
    profileLabel: profileLabel ?? this.profileLabel,
    unit: unit ?? this.unit,
    valuesJson: valuesJson ?? this.valuesJson,
    postureFlagsJson: postureFlagsJson ?? this.postureFlagsJson,
    designChoicesJson: designChoicesJson ?? this.designChoicesJson,
    fabricGazEstimate: fabricGazEstimate.present
        ? fabricGazEstimate.value
        : this.fabricGazEstimate,
    isShrunk: isShrunk ?? this.isShrunk,
    notes: notes.present ? notes.value : this.notes,
    recordedAt: recordedAt ?? this.recordedAt,
  );
  CustomerMeasurement copyWithCompanion(CustomerMeasurementsCompanion data) {
    return CustomerMeasurement(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      customerId: data.customerId.present
          ? data.customerId.value
          : this.customerId,
      templateId: data.templateId.present
          ? data.templateId.value
          : this.templateId,
      profileLabel: data.profileLabel.present
          ? data.profileLabel.value
          : this.profileLabel,
      unit: data.unit.present ? data.unit.value : this.unit,
      valuesJson: data.valuesJson.present
          ? data.valuesJson.value
          : this.valuesJson,
      postureFlagsJson: data.postureFlagsJson.present
          ? data.postureFlagsJson.value
          : this.postureFlagsJson,
      designChoicesJson: data.designChoicesJson.present
          ? data.designChoicesJson.value
          : this.designChoicesJson,
      fabricGazEstimate: data.fabricGazEstimate.present
          ? data.fabricGazEstimate.value
          : this.fabricGazEstimate,
      isShrunk: data.isShrunk.present ? data.isShrunk.value : this.isShrunk,
      notes: data.notes.present ? data.notes.value : this.notes,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomerMeasurement(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('customerId: $customerId, ')
          ..write('templateId: $templateId, ')
          ..write('profileLabel: $profileLabel, ')
          ..write('unit: $unit, ')
          ..write('valuesJson: $valuesJson, ')
          ..write('postureFlagsJson: $postureFlagsJson, ')
          ..write('designChoicesJson: $designChoicesJson, ')
          ..write('fabricGazEstimate: $fabricGazEstimate, ')
          ..write('isShrunk: $isShrunk, ')
          ..write('notes: $notes, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    isDeleted,
    customerId,
    templateId,
    profileLabel,
    unit,
    valuesJson,
    postureFlagsJson,
    designChoicesJson,
    fabricGazEstimate,
    isShrunk,
    notes,
    recordedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomerMeasurement &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.customerId == this.customerId &&
          other.templateId == this.templateId &&
          other.profileLabel == this.profileLabel &&
          other.unit == this.unit &&
          other.valuesJson == this.valuesJson &&
          other.postureFlagsJson == this.postureFlagsJson &&
          other.designChoicesJson == this.designChoicesJson &&
          other.fabricGazEstimate == this.fabricGazEstimate &&
          other.isShrunk == this.isShrunk &&
          other.notes == this.notes &&
          other.recordedAt == this.recordedAt);
}

class CustomerMeasurementsCompanion
    extends UpdateCompanion<CustomerMeasurement> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> customerId;
  final Value<String> templateId;
  final Value<String> profileLabel;
  final Value<String> unit;
  final Value<String> valuesJson;
  final Value<String> postureFlagsJson;
  final Value<String> designChoicesJson;
  final Value<double?> fabricGazEstimate;
  final Value<bool> isShrunk;
  final Value<String?> notes;
  final Value<DateTime> recordedAt;
  final Value<int> rowid;
  const CustomerMeasurementsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.customerId = const Value.absent(),
    this.templateId = const Value.absent(),
    this.profileLabel = const Value.absent(),
    this.unit = const Value.absent(),
    this.valuesJson = const Value.absent(),
    this.postureFlagsJson = const Value.absent(),
    this.designChoicesJson = const Value.absent(),
    this.fabricGazEstimate = const Value.absent(),
    this.isShrunk = const Value.absent(),
    this.notes = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomerMeasurementsCompanion.insert({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String customerId,
    required String templateId,
    this.profileLabel = const Value.absent(),
    this.unit = const Value.absent(),
    this.valuesJson = const Value.absent(),
    this.postureFlagsJson = const Value.absent(),
    this.designChoicesJson = const Value.absent(),
    this.fabricGazEstimate = const Value.absent(),
    this.isShrunk = const Value.absent(),
    this.notes = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : customerId = Value(customerId),
       templateId = Value(templateId);
  static Insertable<CustomerMeasurement> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? customerId,
    Expression<String>? templateId,
    Expression<String>? profileLabel,
    Expression<String>? unit,
    Expression<String>? valuesJson,
    Expression<String>? postureFlagsJson,
    Expression<String>? designChoicesJson,
    Expression<double>? fabricGazEstimate,
    Expression<bool>? isShrunk,
    Expression<String>? notes,
    Expression<DateTime>? recordedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (customerId != null) 'customer_id': customerId,
      if (templateId != null) 'template_id': templateId,
      if (profileLabel != null) 'profile_label': profileLabel,
      if (unit != null) 'unit': unit,
      if (valuesJson != null) 'values_json': valuesJson,
      if (postureFlagsJson != null) 'posture_flags_json': postureFlagsJson,
      if (designChoicesJson != null) 'design_choices_json': designChoicesJson,
      if (fabricGazEstimate != null) 'fabric_gaz_estimate': fabricGazEstimate,
      if (isShrunk != null) 'is_shrunk': isShrunk,
      if (notes != null) 'notes': notes,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomerMeasurementsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? customerId,
    Value<String>? templateId,
    Value<String>? profileLabel,
    Value<String>? unit,
    Value<String>? valuesJson,
    Value<String>? postureFlagsJson,
    Value<String>? designChoicesJson,
    Value<double?>? fabricGazEstimate,
    Value<bool>? isShrunk,
    Value<String?>? notes,
    Value<DateTime>? recordedAt,
    Value<int>? rowid,
  }) {
    return CustomerMeasurementsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      customerId: customerId ?? this.customerId,
      templateId: templateId ?? this.templateId,
      profileLabel: profileLabel ?? this.profileLabel,
      unit: unit ?? this.unit,
      valuesJson: valuesJson ?? this.valuesJson,
      postureFlagsJson: postureFlagsJson ?? this.postureFlagsJson,
      designChoicesJson: designChoicesJson ?? this.designChoicesJson,
      fabricGazEstimate: fabricGazEstimate ?? this.fabricGazEstimate,
      isShrunk: isShrunk ?? this.isShrunk,
      notes: notes ?? this.notes,
      recordedAt: recordedAt ?? this.recordedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (templateId.present) {
      map['template_id'] = Variable<String>(templateId.value);
    }
    if (profileLabel.present) {
      map['profile_label'] = Variable<String>(profileLabel.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (valuesJson.present) {
      map['values_json'] = Variable<String>(valuesJson.value);
    }
    if (postureFlagsJson.present) {
      map['posture_flags_json'] = Variable<String>(postureFlagsJson.value);
    }
    if (designChoicesJson.present) {
      map['design_choices_json'] = Variable<String>(designChoicesJson.value);
    }
    if (fabricGazEstimate.present) {
      map['fabric_gaz_estimate'] = Variable<double>(fabricGazEstimate.value);
    }
    if (isShrunk.present) {
      map['is_shrunk'] = Variable<bool>(isShrunk.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomerMeasurementsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('customerId: $customerId, ')
          ..write('templateId: $templateId, ')
          ..write('profileLabel: $profileLabel, ')
          ..write('unit: $unit, ')
          ..write('valuesJson: $valuesJson, ')
          ..write('postureFlagsJson: $postureFlagsJson, ')
          ..write('designChoicesJson: $designChoicesJson, ')
          ..write('fabricGazEstimate: $fabricGazEstimate, ')
          ..write('isShrunk: $isShrunk, ')
          ..write('notes: $notes, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OrdersTable extends Orders with TableInfo<$OrdersTable, Order> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _orderNumberMeta = const VerificationMeta(
    'orderNumber',
  );
  @override
  late final GeneratedColumn<String> orderNumber = GeneratedColumn<String>(
    'order_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
    'customer_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES customers (id)',
    ),
  );
  static const VerificationMeta _orderTypeMeta = const VerificationMeta(
    'orderType',
  );
  @override
  late final GeneratedColumn<String> orderType = GeneratedColumn<String>(
    'order_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('single'),
  );
  static const VerificationMeta _bookingDateMeta = const VerificationMeta(
    'bookingDate',
  );
  @override
  late final GeneratedColumn<DateTime> bookingDate = GeneratedColumn<DateTime>(
    'booking_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trialDateMeta = const VerificationMeta(
    'trialDate',
  );
  @override
  late final GeneratedColumn<DateTime> trialDate = GeneratedColumn<DateTime>(
    'trial_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  @override
  late final GeneratedColumn<DateTime> dueDate = GeneratedColumn<DateTime>(
    'due_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isUrgentMeta = const VerificationMeta(
    'isUrgent',
  );
  @override
  late final GeneratedColumn<bool> isUrgent = GeneratedColumn<bool>(
    'is_urgent',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_urgent" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isHomePickupMeta = const VerificationMeta(
    'isHomePickup',
  );
  @override
  late final GeneratedColumn<bool> isHomePickup = GeneratedColumn<bool>(
    'is_home_pickup',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_home_pickup" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _subtotalMeta = const VerificationMeta(
    'subtotal',
  );
  @override
  late final GeneratedColumn<double> subtotal = GeneratedColumn<double>(
    'subtotal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _discountMeta = const VerificationMeta(
    'discount',
  );
  @override
  late final GeneratedColumn<double> discount = GeneratedColumn<double>(
    'discount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalAmountMeta = const VerificationMeta(
    'totalAmount',
  );
  @override
  late final GeneratedColumn<double> totalAmount = GeneratedColumn<double>(
    'total_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _paidAmountMeta = const VerificationMeta(
    'paidAmount',
  );
  @override
  late final GeneratedColumn<double> paidAmount = GeneratedColumn<double>(
    'paid_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _balanceDueMeta = const VerificationMeta(
    'balanceDue',
  );
  @override
  late final GeneratedColumn<double> balanceDue = GeneratedColumn<double>(
    'balance_due',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    isDeleted,
    orderNumber,
    customerId,
    orderType,
    bookingDate,
    trialDate,
    dueDate,
    isUrgent,
    isHomePickup,
    status,
    subtotal,
    discount,
    totalAmount,
    paidAmount,
    balanceDue,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'orders';
  @override
  VerificationContext validateIntegrity(
    Insertable<Order> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('order_number')) {
      context.handle(
        _orderNumberMeta,
        orderNumber.isAcceptableOrUnknown(
          data['order_number']!,
          _orderNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_orderNumberMeta);
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('order_type')) {
      context.handle(
        _orderTypeMeta,
        orderType.isAcceptableOrUnknown(data['order_type']!, _orderTypeMeta),
      );
    }
    if (data.containsKey('booking_date')) {
      context.handle(
        _bookingDateMeta,
        bookingDate.isAcceptableOrUnknown(
          data['booking_date']!,
          _bookingDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bookingDateMeta);
    }
    if (data.containsKey('trial_date')) {
      context.handle(
        _trialDateMeta,
        trialDate.isAcceptableOrUnknown(data['trial_date']!, _trialDateMeta),
      );
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    } else if (isInserting) {
      context.missing(_dueDateMeta);
    }
    if (data.containsKey('is_urgent')) {
      context.handle(
        _isUrgentMeta,
        isUrgent.isAcceptableOrUnknown(data['is_urgent']!, _isUrgentMeta),
      );
    }
    if (data.containsKey('is_home_pickup')) {
      context.handle(
        _isHomePickupMeta,
        isHomePickup.isAcceptableOrUnknown(
          data['is_home_pickup']!,
          _isHomePickupMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('subtotal')) {
      context.handle(
        _subtotalMeta,
        subtotal.isAcceptableOrUnknown(data['subtotal']!, _subtotalMeta),
      );
    }
    if (data.containsKey('discount')) {
      context.handle(
        _discountMeta,
        discount.isAcceptableOrUnknown(data['discount']!, _discountMeta),
      );
    }
    if (data.containsKey('total_amount')) {
      context.handle(
        _totalAmountMeta,
        totalAmount.isAcceptableOrUnknown(
          data['total_amount']!,
          _totalAmountMeta,
        ),
      );
    }
    if (data.containsKey('paid_amount')) {
      context.handle(
        _paidAmountMeta,
        paidAmount.isAcceptableOrUnknown(data['paid_amount']!, _paidAmountMeta),
      );
    }
    if (data.containsKey('balance_due')) {
      context.handle(
        _balanceDueMeta,
        balanceDue.isAcceptableOrUnknown(data['balance_due']!, _balanceDueMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Order map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Order(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      orderNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_number'],
      )!,
      customerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_id'],
      )!,
      orderType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_type'],
      )!,
      bookingDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}booking_date'],
      )!,
      trialDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}trial_date'],
      ),
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_date'],
      )!,
      isUrgent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_urgent'],
      )!,
      isHomePickup: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_home_pickup'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      subtotal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}subtotal'],
      )!,
      discount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}discount'],
      )!,
      totalAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_amount'],
      )!,
      paidAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}paid_amount'],
      )!,
      balanceDue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}balance_due'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $OrdersTable createAlias(String alias) {
    return $OrdersTable(attachedDatabase, alias);
  }
}

class Order extends DataClass implements Insertable<Order> {
  final String id;
  final DateTime updatedAt;
  final bool isDeleted;
  final String orderNumber;
  final String customerId;
  final String orderType;
  final DateTime bookingDate;
  final DateTime? trialDate;
  final DateTime dueDate;
  final bool isUrgent;
  final bool isHomePickup;
  final String status;
  final double subtotal;
  final double discount;
  final double totalAmount;
  final double paidAmount;
  final double balanceDue;
  final String? notes;
  const Order({
    required this.id,
    required this.updatedAt,
    required this.isDeleted,
    required this.orderNumber,
    required this.customerId,
    required this.orderType,
    required this.bookingDate,
    this.trialDate,
    required this.dueDate,
    required this.isUrgent,
    required this.isHomePickup,
    required this.status,
    required this.subtotal,
    required this.discount,
    required this.totalAmount,
    required this.paidAmount,
    required this.balanceDue,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['order_number'] = Variable<String>(orderNumber);
    map['customer_id'] = Variable<String>(customerId);
    map['order_type'] = Variable<String>(orderType);
    map['booking_date'] = Variable<DateTime>(bookingDate);
    if (!nullToAbsent || trialDate != null) {
      map['trial_date'] = Variable<DateTime>(trialDate);
    }
    map['due_date'] = Variable<DateTime>(dueDate);
    map['is_urgent'] = Variable<bool>(isUrgent);
    map['is_home_pickup'] = Variable<bool>(isHomePickup);
    map['status'] = Variable<String>(status);
    map['subtotal'] = Variable<double>(subtotal);
    map['discount'] = Variable<double>(discount);
    map['total_amount'] = Variable<double>(totalAmount);
    map['paid_amount'] = Variable<double>(paidAmount);
    map['balance_due'] = Variable<double>(balanceDue);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  OrdersCompanion toCompanion(bool nullToAbsent) {
    return OrdersCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      orderNumber: Value(orderNumber),
      customerId: Value(customerId),
      orderType: Value(orderType),
      bookingDate: Value(bookingDate),
      trialDate: trialDate == null && nullToAbsent
          ? const Value.absent()
          : Value(trialDate),
      dueDate: Value(dueDate),
      isUrgent: Value(isUrgent),
      isHomePickup: Value(isHomePickup),
      status: Value(status),
      subtotal: Value(subtotal),
      discount: Value(discount),
      totalAmount: Value(totalAmount),
      paidAmount: Value(paidAmount),
      balanceDue: Value(balanceDue),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory Order.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Order(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      orderNumber: serializer.fromJson<String>(json['orderNumber']),
      customerId: serializer.fromJson<String>(json['customerId']),
      orderType: serializer.fromJson<String>(json['orderType']),
      bookingDate: serializer.fromJson<DateTime>(json['bookingDate']),
      trialDate: serializer.fromJson<DateTime?>(json['trialDate']),
      dueDate: serializer.fromJson<DateTime>(json['dueDate']),
      isUrgent: serializer.fromJson<bool>(json['isUrgent']),
      isHomePickup: serializer.fromJson<bool>(json['isHomePickup']),
      status: serializer.fromJson<String>(json['status']),
      subtotal: serializer.fromJson<double>(json['subtotal']),
      discount: serializer.fromJson<double>(json['discount']),
      totalAmount: serializer.fromJson<double>(json['totalAmount']),
      paidAmount: serializer.fromJson<double>(json['paidAmount']),
      balanceDue: serializer.fromJson<double>(json['balanceDue']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'orderNumber': serializer.toJson<String>(orderNumber),
      'customerId': serializer.toJson<String>(customerId),
      'orderType': serializer.toJson<String>(orderType),
      'bookingDate': serializer.toJson<DateTime>(bookingDate),
      'trialDate': serializer.toJson<DateTime?>(trialDate),
      'dueDate': serializer.toJson<DateTime>(dueDate),
      'isUrgent': serializer.toJson<bool>(isUrgent),
      'isHomePickup': serializer.toJson<bool>(isHomePickup),
      'status': serializer.toJson<String>(status),
      'subtotal': serializer.toJson<double>(subtotal),
      'discount': serializer.toJson<double>(discount),
      'totalAmount': serializer.toJson<double>(totalAmount),
      'paidAmount': serializer.toJson<double>(paidAmount),
      'balanceDue': serializer.toJson<double>(balanceDue),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  Order copyWith({
    String? id,
    DateTime? updatedAt,
    bool? isDeleted,
    String? orderNumber,
    String? customerId,
    String? orderType,
    DateTime? bookingDate,
    Value<DateTime?> trialDate = const Value.absent(),
    DateTime? dueDate,
    bool? isUrgent,
    bool? isHomePickup,
    String? status,
    double? subtotal,
    double? discount,
    double? totalAmount,
    double? paidAmount,
    double? balanceDue,
    Value<String?> notes = const Value.absent(),
  }) => Order(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    orderNumber: orderNumber ?? this.orderNumber,
    customerId: customerId ?? this.customerId,
    orderType: orderType ?? this.orderType,
    bookingDate: bookingDate ?? this.bookingDate,
    trialDate: trialDate.present ? trialDate.value : this.trialDate,
    dueDate: dueDate ?? this.dueDate,
    isUrgent: isUrgent ?? this.isUrgent,
    isHomePickup: isHomePickup ?? this.isHomePickup,
    status: status ?? this.status,
    subtotal: subtotal ?? this.subtotal,
    discount: discount ?? this.discount,
    totalAmount: totalAmount ?? this.totalAmount,
    paidAmount: paidAmount ?? this.paidAmount,
    balanceDue: balanceDue ?? this.balanceDue,
    notes: notes.present ? notes.value : this.notes,
  );
  Order copyWithCompanion(OrdersCompanion data) {
    return Order(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      orderNumber: data.orderNumber.present
          ? data.orderNumber.value
          : this.orderNumber,
      customerId: data.customerId.present
          ? data.customerId.value
          : this.customerId,
      orderType: data.orderType.present ? data.orderType.value : this.orderType,
      bookingDate: data.bookingDate.present
          ? data.bookingDate.value
          : this.bookingDate,
      trialDate: data.trialDate.present ? data.trialDate.value : this.trialDate,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      isUrgent: data.isUrgent.present ? data.isUrgent.value : this.isUrgent,
      isHomePickup: data.isHomePickup.present
          ? data.isHomePickup.value
          : this.isHomePickup,
      status: data.status.present ? data.status.value : this.status,
      subtotal: data.subtotal.present ? data.subtotal.value : this.subtotal,
      discount: data.discount.present ? data.discount.value : this.discount,
      totalAmount: data.totalAmount.present
          ? data.totalAmount.value
          : this.totalAmount,
      paidAmount: data.paidAmount.present
          ? data.paidAmount.value
          : this.paidAmount,
      balanceDue: data.balanceDue.present
          ? data.balanceDue.value
          : this.balanceDue,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Order(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('orderNumber: $orderNumber, ')
          ..write('customerId: $customerId, ')
          ..write('orderType: $orderType, ')
          ..write('bookingDate: $bookingDate, ')
          ..write('trialDate: $trialDate, ')
          ..write('dueDate: $dueDate, ')
          ..write('isUrgent: $isUrgent, ')
          ..write('isHomePickup: $isHomePickup, ')
          ..write('status: $status, ')
          ..write('subtotal: $subtotal, ')
          ..write('discount: $discount, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('paidAmount: $paidAmount, ')
          ..write('balanceDue: $balanceDue, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    isDeleted,
    orderNumber,
    customerId,
    orderType,
    bookingDate,
    trialDate,
    dueDate,
    isUrgent,
    isHomePickup,
    status,
    subtotal,
    discount,
    totalAmount,
    paidAmount,
    balanceDue,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Order &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.orderNumber == this.orderNumber &&
          other.customerId == this.customerId &&
          other.orderType == this.orderType &&
          other.bookingDate == this.bookingDate &&
          other.trialDate == this.trialDate &&
          other.dueDate == this.dueDate &&
          other.isUrgent == this.isUrgent &&
          other.isHomePickup == this.isHomePickup &&
          other.status == this.status &&
          other.subtotal == this.subtotal &&
          other.discount == this.discount &&
          other.totalAmount == this.totalAmount &&
          other.paidAmount == this.paidAmount &&
          other.balanceDue == this.balanceDue &&
          other.notes == this.notes);
}

class OrdersCompanion extends UpdateCompanion<Order> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> orderNumber;
  final Value<String> customerId;
  final Value<String> orderType;
  final Value<DateTime> bookingDate;
  final Value<DateTime?> trialDate;
  final Value<DateTime> dueDate;
  final Value<bool> isUrgent;
  final Value<bool> isHomePickup;
  final Value<String> status;
  final Value<double> subtotal;
  final Value<double> discount;
  final Value<double> totalAmount;
  final Value<double> paidAmount;
  final Value<double> balanceDue;
  final Value<String?> notes;
  final Value<int> rowid;
  const OrdersCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.orderNumber = const Value.absent(),
    this.customerId = const Value.absent(),
    this.orderType = const Value.absent(),
    this.bookingDate = const Value.absent(),
    this.trialDate = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.isUrgent = const Value.absent(),
    this.isHomePickup = const Value.absent(),
    this.status = const Value.absent(),
    this.subtotal = const Value.absent(),
    this.discount = const Value.absent(),
    this.totalAmount = const Value.absent(),
    this.paidAmount = const Value.absent(),
    this.balanceDue = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OrdersCompanion.insert({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String orderNumber,
    required String customerId,
    this.orderType = const Value.absent(),
    required DateTime bookingDate,
    this.trialDate = const Value.absent(),
    required DateTime dueDate,
    this.isUrgent = const Value.absent(),
    this.isHomePickup = const Value.absent(),
    this.status = const Value.absent(),
    this.subtotal = const Value.absent(),
    this.discount = const Value.absent(),
    this.totalAmount = const Value.absent(),
    this.paidAmount = const Value.absent(),
    this.balanceDue = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : orderNumber = Value(orderNumber),
       customerId = Value(customerId),
       bookingDate = Value(bookingDate),
       dueDate = Value(dueDate);
  static Insertable<Order> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? orderNumber,
    Expression<String>? customerId,
    Expression<String>? orderType,
    Expression<DateTime>? bookingDate,
    Expression<DateTime>? trialDate,
    Expression<DateTime>? dueDate,
    Expression<bool>? isUrgent,
    Expression<bool>? isHomePickup,
    Expression<String>? status,
    Expression<double>? subtotal,
    Expression<double>? discount,
    Expression<double>? totalAmount,
    Expression<double>? paidAmount,
    Expression<double>? balanceDue,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (orderNumber != null) 'order_number': orderNumber,
      if (customerId != null) 'customer_id': customerId,
      if (orderType != null) 'order_type': orderType,
      if (bookingDate != null) 'booking_date': bookingDate,
      if (trialDate != null) 'trial_date': trialDate,
      if (dueDate != null) 'due_date': dueDate,
      if (isUrgent != null) 'is_urgent': isUrgent,
      if (isHomePickup != null) 'is_home_pickup': isHomePickup,
      if (status != null) 'status': status,
      if (subtotal != null) 'subtotal': subtotal,
      if (discount != null) 'discount': discount,
      if (totalAmount != null) 'total_amount': totalAmount,
      if (paidAmount != null) 'paid_amount': paidAmount,
      if (balanceDue != null) 'balance_due': balanceDue,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OrdersCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? orderNumber,
    Value<String>? customerId,
    Value<String>? orderType,
    Value<DateTime>? bookingDate,
    Value<DateTime?>? trialDate,
    Value<DateTime>? dueDate,
    Value<bool>? isUrgent,
    Value<bool>? isHomePickup,
    Value<String>? status,
    Value<double>? subtotal,
    Value<double>? discount,
    Value<double>? totalAmount,
    Value<double>? paidAmount,
    Value<double>? balanceDue,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return OrdersCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      orderNumber: orderNumber ?? this.orderNumber,
      customerId: customerId ?? this.customerId,
      orderType: orderType ?? this.orderType,
      bookingDate: bookingDate ?? this.bookingDate,
      trialDate: trialDate ?? this.trialDate,
      dueDate: dueDate ?? this.dueDate,
      isUrgent: isUrgent ?? this.isUrgent,
      isHomePickup: isHomePickup ?? this.isHomePickup,
      status: status ?? this.status,
      subtotal: subtotal ?? this.subtotal,
      discount: discount ?? this.discount,
      totalAmount: totalAmount ?? this.totalAmount,
      paidAmount: paidAmount ?? this.paidAmount,
      balanceDue: balanceDue ?? this.balanceDue,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (orderNumber.present) {
      map['order_number'] = Variable<String>(orderNumber.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (orderType.present) {
      map['order_type'] = Variable<String>(orderType.value);
    }
    if (bookingDate.present) {
      map['booking_date'] = Variable<DateTime>(bookingDate.value);
    }
    if (trialDate.present) {
      map['trial_date'] = Variable<DateTime>(trialDate.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    if (isUrgent.present) {
      map['is_urgent'] = Variable<bool>(isUrgent.value);
    }
    if (isHomePickup.present) {
      map['is_home_pickup'] = Variable<bool>(isHomePickup.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (subtotal.present) {
      map['subtotal'] = Variable<double>(subtotal.value);
    }
    if (discount.present) {
      map['discount'] = Variable<double>(discount.value);
    }
    if (totalAmount.present) {
      map['total_amount'] = Variable<double>(totalAmount.value);
    }
    if (paidAmount.present) {
      map['paid_amount'] = Variable<double>(paidAmount.value);
    }
    if (balanceDue.present) {
      map['balance_due'] = Variable<double>(balanceDue.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrdersCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('orderNumber: $orderNumber, ')
          ..write('customerId: $customerId, ')
          ..write('orderType: $orderType, ')
          ..write('bookingDate: $bookingDate, ')
          ..write('trialDate: $trialDate, ')
          ..write('dueDate: $dueDate, ')
          ..write('isUrgent: $isUrgent, ')
          ..write('isHomePickup: $isHomePickup, ')
          ..write('status: $status, ')
          ..write('subtotal: $subtotal, ')
          ..write('discount: $discount, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('paidAmount: $paidAmount, ')
          ..write('balanceDue: $balanceDue, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OrderItemsTable extends OrderItems
    with TableInfo<$OrderItemsTable, OrderItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrderItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _orderIdMeta = const VerificationMeta(
    'orderId',
  );
  @override
  late final GeneratedColumn<String> orderId = GeneratedColumn<String>(
    'order_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES orders (id)',
    ),
  );
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
    'customer_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES customers (id)',
    ),
  );
  static const VerificationMeta _measurementIdMeta = const VerificationMeta(
    'measurementId',
  );
  @override
  late final GeneratedColumn<String> measurementId = GeneratedColumn<String>(
    'measurement_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES customer_measurements (id)',
    ),
  );
  static const VerificationMeta _garmentNameMeta = const VerificationMeta(
    'garmentName',
  );
  @override
  late final GeneratedColumn<String> garmentName = GeneratedColumn<String>(
    'garment_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _unitPriceMeta = const VerificationMeta(
    'unitPrice',
  );
  @override
  late final GeneratedColumn<double> unitPrice = GeneratedColumn<double>(
    'unit_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _fabricTagCodeMeta = const VerificationMeta(
    'fabricTagCode',
  );
  @override
  late final GeneratedColumn<String> fabricTagCode = GeneratedColumn<String>(
    'fabric_tag_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _cutPieceStatusMeta = const VerificationMeta(
    'cutPieceStatus',
  );
  @override
  late final GeneratedColumn<String> cutPieceStatus = GeneratedColumn<String>(
    'cut_piece_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _rackNumberMeta = const VerificationMeta(
    'rackNumber',
  );
  @override
  late final GeneratedColumn<String> rackNumber = GeneratedColumn<String>(
    'rack_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _itemStatusMeta = const VerificationMeta(
    'itemStatus',
  );
  @override
  late final GeneratedColumn<String> itemStatus = GeneratedColumn<String>(
    'item_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _alterationNoteMeta = const VerificationMeta(
    'alterationNote',
  );
  @override
  late final GeneratedColumn<String> alterationNote = GeneratedColumn<String>(
    'alteration_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _readyAtMeta = const VerificationMeta(
    'readyAt',
  );
  @override
  late final GeneratedColumn<DateTime> readyAt = GeneratedColumn<DateTime>(
    'ready_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deliveredAtMeta = const VerificationMeta(
    'deliveredAt',
  );
  @override
  late final GeneratedColumn<DateTime> deliveredAt = GeneratedColumn<DateTime>(
    'delivered_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _specialNotesMeta = const VerificationMeta(
    'specialNotes',
  );
  @override
  late final GeneratedColumn<String> specialNotes = GeneratedColumn<String>(
    'special_notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    isDeleted,
    orderId,
    customerId,
    measurementId,
    garmentName,
    quantity,
    unitPrice,
    fabricTagCode,
    cutPieceStatus,
    rackNumber,
    itemStatus,
    alterationNote,
    readyAt,
    deliveredAt,
    specialNotes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'order_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<OrderItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('order_id')) {
      context.handle(
        _orderIdMeta,
        orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIdMeta);
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('measurement_id')) {
      context.handle(
        _measurementIdMeta,
        measurementId.isAcceptableOrUnknown(
          data['measurement_id']!,
          _measurementIdMeta,
        ),
      );
    }
    if (data.containsKey('garment_name')) {
      context.handle(
        _garmentNameMeta,
        garmentName.isAcceptableOrUnknown(
          data['garment_name']!,
          _garmentNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_garmentNameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    }
    if (data.containsKey('unit_price')) {
      context.handle(
        _unitPriceMeta,
        unitPrice.isAcceptableOrUnknown(data['unit_price']!, _unitPriceMeta),
      );
    }
    if (data.containsKey('fabric_tag_code')) {
      context.handle(
        _fabricTagCodeMeta,
        fabricTagCode.isAcceptableOrUnknown(
          data['fabric_tag_code']!,
          _fabricTagCodeMeta,
        ),
      );
    }
    if (data.containsKey('cut_piece_status')) {
      context.handle(
        _cutPieceStatusMeta,
        cutPieceStatus.isAcceptableOrUnknown(
          data['cut_piece_status']!,
          _cutPieceStatusMeta,
        ),
      );
    }
    if (data.containsKey('rack_number')) {
      context.handle(
        _rackNumberMeta,
        rackNumber.isAcceptableOrUnknown(data['rack_number']!, _rackNumberMeta),
      );
    }
    if (data.containsKey('item_status')) {
      context.handle(
        _itemStatusMeta,
        itemStatus.isAcceptableOrUnknown(data['item_status']!, _itemStatusMeta),
      );
    }
    if (data.containsKey('alteration_note')) {
      context.handle(
        _alterationNoteMeta,
        alterationNote.isAcceptableOrUnknown(
          data['alteration_note']!,
          _alterationNoteMeta,
        ),
      );
    }
    if (data.containsKey('ready_at')) {
      context.handle(
        _readyAtMeta,
        readyAt.isAcceptableOrUnknown(data['ready_at']!, _readyAtMeta),
      );
    }
    if (data.containsKey('delivered_at')) {
      context.handle(
        _deliveredAtMeta,
        deliveredAt.isAcceptableOrUnknown(
          data['delivered_at']!,
          _deliveredAtMeta,
        ),
      );
    }
    if (data.containsKey('special_notes')) {
      context.handle(
        _specialNotesMeta,
        specialNotes.isAcceptableOrUnknown(
          data['special_notes']!,
          _specialNotesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OrderItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OrderItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      orderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_id'],
      )!,
      customerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_id'],
      )!,
      measurementId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}measurement_id'],
      ),
      garmentName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}garment_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      unitPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}unit_price'],
      )!,
      fabricTagCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fabric_tag_code'],
      )!,
      cutPieceStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cut_piece_status'],
      )!,
      rackNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rack_number'],
      ),
      itemStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_status'],
      )!,
      alterationNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alteration_note'],
      ),
      readyAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ready_at'],
      ),
      deliveredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}delivered_at'],
      ),
      specialNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}special_notes'],
      ),
    );
  }

  @override
  $OrderItemsTable createAlias(String alias) {
    return $OrderItemsTable(attachedDatabase, alias);
  }
}

class OrderItem extends DataClass implements Insertable<OrderItem> {
  final String id;
  final DateTime updatedAt;
  final bool isDeleted;
  final String orderId;
  final String customerId;
  final String? measurementId;
  final String garmentName;
  final int quantity;
  final double unitPrice;
  final String fabricTagCode;
  final String cutPieceStatus;
  final String? rackNumber;
  final String itemStatus;
  final String? alterationNote;
  final DateTime? readyAt;
  final DateTime? deliveredAt;
  final String? specialNotes;
  const OrderItem({
    required this.id,
    required this.updatedAt,
    required this.isDeleted,
    required this.orderId,
    required this.customerId,
    this.measurementId,
    required this.garmentName,
    required this.quantity,
    required this.unitPrice,
    required this.fabricTagCode,
    required this.cutPieceStatus,
    this.rackNumber,
    required this.itemStatus,
    this.alterationNote,
    this.readyAt,
    this.deliveredAt,
    this.specialNotes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['order_id'] = Variable<String>(orderId);
    map['customer_id'] = Variable<String>(customerId);
    if (!nullToAbsent || measurementId != null) {
      map['measurement_id'] = Variable<String>(measurementId);
    }
    map['garment_name'] = Variable<String>(garmentName);
    map['quantity'] = Variable<int>(quantity);
    map['unit_price'] = Variable<double>(unitPrice);
    map['fabric_tag_code'] = Variable<String>(fabricTagCode);
    map['cut_piece_status'] = Variable<String>(cutPieceStatus);
    if (!nullToAbsent || rackNumber != null) {
      map['rack_number'] = Variable<String>(rackNumber);
    }
    map['item_status'] = Variable<String>(itemStatus);
    if (!nullToAbsent || alterationNote != null) {
      map['alteration_note'] = Variable<String>(alterationNote);
    }
    if (!nullToAbsent || readyAt != null) {
      map['ready_at'] = Variable<DateTime>(readyAt);
    }
    if (!nullToAbsent || deliveredAt != null) {
      map['delivered_at'] = Variable<DateTime>(deliveredAt);
    }
    if (!nullToAbsent || specialNotes != null) {
      map['special_notes'] = Variable<String>(specialNotes);
    }
    return map;
  }

  OrderItemsCompanion toCompanion(bool nullToAbsent) {
    return OrderItemsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      orderId: Value(orderId),
      customerId: Value(customerId),
      measurementId: measurementId == null && nullToAbsent
          ? const Value.absent()
          : Value(measurementId),
      garmentName: Value(garmentName),
      quantity: Value(quantity),
      unitPrice: Value(unitPrice),
      fabricTagCode: Value(fabricTagCode),
      cutPieceStatus: Value(cutPieceStatus),
      rackNumber: rackNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(rackNumber),
      itemStatus: Value(itemStatus),
      alterationNote: alterationNote == null && nullToAbsent
          ? const Value.absent()
          : Value(alterationNote),
      readyAt: readyAt == null && nullToAbsent
          ? const Value.absent()
          : Value(readyAt),
      deliveredAt: deliveredAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deliveredAt),
      specialNotes: specialNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(specialNotes),
    );
  }

  factory OrderItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OrderItem(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      orderId: serializer.fromJson<String>(json['orderId']),
      customerId: serializer.fromJson<String>(json['customerId']),
      measurementId: serializer.fromJson<String?>(json['measurementId']),
      garmentName: serializer.fromJson<String>(json['garmentName']),
      quantity: serializer.fromJson<int>(json['quantity']),
      unitPrice: serializer.fromJson<double>(json['unitPrice']),
      fabricTagCode: serializer.fromJson<String>(json['fabricTagCode']),
      cutPieceStatus: serializer.fromJson<String>(json['cutPieceStatus']),
      rackNumber: serializer.fromJson<String?>(json['rackNumber']),
      itemStatus: serializer.fromJson<String>(json['itemStatus']),
      alterationNote: serializer.fromJson<String?>(json['alterationNote']),
      readyAt: serializer.fromJson<DateTime?>(json['readyAt']),
      deliveredAt: serializer.fromJson<DateTime?>(json['deliveredAt']),
      specialNotes: serializer.fromJson<String?>(json['specialNotes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'orderId': serializer.toJson<String>(orderId),
      'customerId': serializer.toJson<String>(customerId),
      'measurementId': serializer.toJson<String?>(measurementId),
      'garmentName': serializer.toJson<String>(garmentName),
      'quantity': serializer.toJson<int>(quantity),
      'unitPrice': serializer.toJson<double>(unitPrice),
      'fabricTagCode': serializer.toJson<String>(fabricTagCode),
      'cutPieceStatus': serializer.toJson<String>(cutPieceStatus),
      'rackNumber': serializer.toJson<String?>(rackNumber),
      'itemStatus': serializer.toJson<String>(itemStatus),
      'alterationNote': serializer.toJson<String?>(alterationNote),
      'readyAt': serializer.toJson<DateTime?>(readyAt),
      'deliveredAt': serializer.toJson<DateTime?>(deliveredAt),
      'specialNotes': serializer.toJson<String?>(specialNotes),
    };
  }

  OrderItem copyWith({
    String? id,
    DateTime? updatedAt,
    bool? isDeleted,
    String? orderId,
    String? customerId,
    Value<String?> measurementId = const Value.absent(),
    String? garmentName,
    int? quantity,
    double? unitPrice,
    String? fabricTagCode,
    String? cutPieceStatus,
    Value<String?> rackNumber = const Value.absent(),
    String? itemStatus,
    Value<String?> alterationNote = const Value.absent(),
    Value<DateTime?> readyAt = const Value.absent(),
    Value<DateTime?> deliveredAt = const Value.absent(),
    Value<String?> specialNotes = const Value.absent(),
  }) => OrderItem(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    orderId: orderId ?? this.orderId,
    customerId: customerId ?? this.customerId,
    measurementId: measurementId.present
        ? measurementId.value
        : this.measurementId,
    garmentName: garmentName ?? this.garmentName,
    quantity: quantity ?? this.quantity,
    unitPrice: unitPrice ?? this.unitPrice,
    fabricTagCode: fabricTagCode ?? this.fabricTagCode,
    cutPieceStatus: cutPieceStatus ?? this.cutPieceStatus,
    rackNumber: rackNumber.present ? rackNumber.value : this.rackNumber,
    itemStatus: itemStatus ?? this.itemStatus,
    alterationNote: alterationNote.present
        ? alterationNote.value
        : this.alterationNote,
    readyAt: readyAt.present ? readyAt.value : this.readyAt,
    deliveredAt: deliveredAt.present ? deliveredAt.value : this.deliveredAt,
    specialNotes: specialNotes.present ? specialNotes.value : this.specialNotes,
  );
  OrderItem copyWithCompanion(OrderItemsCompanion data) {
    return OrderItem(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      customerId: data.customerId.present
          ? data.customerId.value
          : this.customerId,
      measurementId: data.measurementId.present
          ? data.measurementId.value
          : this.measurementId,
      garmentName: data.garmentName.present
          ? data.garmentName.value
          : this.garmentName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      unitPrice: data.unitPrice.present ? data.unitPrice.value : this.unitPrice,
      fabricTagCode: data.fabricTagCode.present
          ? data.fabricTagCode.value
          : this.fabricTagCode,
      cutPieceStatus: data.cutPieceStatus.present
          ? data.cutPieceStatus.value
          : this.cutPieceStatus,
      rackNumber: data.rackNumber.present
          ? data.rackNumber.value
          : this.rackNumber,
      itemStatus: data.itemStatus.present
          ? data.itemStatus.value
          : this.itemStatus,
      alterationNote: data.alterationNote.present
          ? data.alterationNote.value
          : this.alterationNote,
      readyAt: data.readyAt.present ? data.readyAt.value : this.readyAt,
      deliveredAt: data.deliveredAt.present
          ? data.deliveredAt.value
          : this.deliveredAt,
      specialNotes: data.specialNotes.present
          ? data.specialNotes.value
          : this.specialNotes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OrderItem(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('orderId: $orderId, ')
          ..write('customerId: $customerId, ')
          ..write('measurementId: $measurementId, ')
          ..write('garmentName: $garmentName, ')
          ..write('quantity: $quantity, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('fabricTagCode: $fabricTagCode, ')
          ..write('cutPieceStatus: $cutPieceStatus, ')
          ..write('rackNumber: $rackNumber, ')
          ..write('itemStatus: $itemStatus, ')
          ..write('alterationNote: $alterationNote, ')
          ..write('readyAt: $readyAt, ')
          ..write('deliveredAt: $deliveredAt, ')
          ..write('specialNotes: $specialNotes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    isDeleted,
    orderId,
    customerId,
    measurementId,
    garmentName,
    quantity,
    unitPrice,
    fabricTagCode,
    cutPieceStatus,
    rackNumber,
    itemStatus,
    alterationNote,
    readyAt,
    deliveredAt,
    specialNotes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrderItem &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.orderId == this.orderId &&
          other.customerId == this.customerId &&
          other.measurementId == this.measurementId &&
          other.garmentName == this.garmentName &&
          other.quantity == this.quantity &&
          other.unitPrice == this.unitPrice &&
          other.fabricTagCode == this.fabricTagCode &&
          other.cutPieceStatus == this.cutPieceStatus &&
          other.rackNumber == this.rackNumber &&
          other.itemStatus == this.itemStatus &&
          other.alterationNote == this.alterationNote &&
          other.readyAt == this.readyAt &&
          other.deliveredAt == this.deliveredAt &&
          other.specialNotes == this.specialNotes);
}

class OrderItemsCompanion extends UpdateCompanion<OrderItem> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> orderId;
  final Value<String> customerId;
  final Value<String?> measurementId;
  final Value<String> garmentName;
  final Value<int> quantity;
  final Value<double> unitPrice;
  final Value<String> fabricTagCode;
  final Value<String> cutPieceStatus;
  final Value<String?> rackNumber;
  final Value<String> itemStatus;
  final Value<String?> alterationNote;
  final Value<DateTime?> readyAt;
  final Value<DateTime?> deliveredAt;
  final Value<String?> specialNotes;
  final Value<int> rowid;
  const OrderItemsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.orderId = const Value.absent(),
    this.customerId = const Value.absent(),
    this.measurementId = const Value.absent(),
    this.garmentName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unitPrice = const Value.absent(),
    this.fabricTagCode = const Value.absent(),
    this.cutPieceStatus = const Value.absent(),
    this.rackNumber = const Value.absent(),
    this.itemStatus = const Value.absent(),
    this.alterationNote = const Value.absent(),
    this.readyAt = const Value.absent(),
    this.deliveredAt = const Value.absent(),
    this.specialNotes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OrderItemsCompanion.insert({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String orderId,
    required String customerId,
    this.measurementId = const Value.absent(),
    required String garmentName,
    this.quantity = const Value.absent(),
    this.unitPrice = const Value.absent(),
    this.fabricTagCode = const Value.absent(),
    this.cutPieceStatus = const Value.absent(),
    this.rackNumber = const Value.absent(),
    this.itemStatus = const Value.absent(),
    this.alterationNote = const Value.absent(),
    this.readyAt = const Value.absent(),
    this.deliveredAt = const Value.absent(),
    this.specialNotes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : orderId = Value(orderId),
       customerId = Value(customerId),
       garmentName = Value(garmentName);
  static Insertable<OrderItem> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? orderId,
    Expression<String>? customerId,
    Expression<String>? measurementId,
    Expression<String>? garmentName,
    Expression<int>? quantity,
    Expression<double>? unitPrice,
    Expression<String>? fabricTagCode,
    Expression<String>? cutPieceStatus,
    Expression<String>? rackNumber,
    Expression<String>? itemStatus,
    Expression<String>? alterationNote,
    Expression<DateTime>? readyAt,
    Expression<DateTime>? deliveredAt,
    Expression<String>? specialNotes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (orderId != null) 'order_id': orderId,
      if (customerId != null) 'customer_id': customerId,
      if (measurementId != null) 'measurement_id': measurementId,
      if (garmentName != null) 'garment_name': garmentName,
      if (quantity != null) 'quantity': quantity,
      if (unitPrice != null) 'unit_price': unitPrice,
      if (fabricTagCode != null) 'fabric_tag_code': fabricTagCode,
      if (cutPieceStatus != null) 'cut_piece_status': cutPieceStatus,
      if (rackNumber != null) 'rack_number': rackNumber,
      if (itemStatus != null) 'item_status': itemStatus,
      if (alterationNote != null) 'alteration_note': alterationNote,
      if (readyAt != null) 'ready_at': readyAt,
      if (deliveredAt != null) 'delivered_at': deliveredAt,
      if (specialNotes != null) 'special_notes': specialNotes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OrderItemsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? orderId,
    Value<String>? customerId,
    Value<String?>? measurementId,
    Value<String>? garmentName,
    Value<int>? quantity,
    Value<double>? unitPrice,
    Value<String>? fabricTagCode,
    Value<String>? cutPieceStatus,
    Value<String?>? rackNumber,
    Value<String>? itemStatus,
    Value<String?>? alterationNote,
    Value<DateTime?>? readyAt,
    Value<DateTime?>? deliveredAt,
    Value<String?>? specialNotes,
    Value<int>? rowid,
  }) {
    return OrderItemsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      orderId: orderId ?? this.orderId,
      customerId: customerId ?? this.customerId,
      measurementId: measurementId ?? this.measurementId,
      garmentName: garmentName ?? this.garmentName,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      fabricTagCode: fabricTagCode ?? this.fabricTagCode,
      cutPieceStatus: cutPieceStatus ?? this.cutPieceStatus,
      rackNumber: rackNumber ?? this.rackNumber,
      itemStatus: itemStatus ?? this.itemStatus,
      alterationNote: alterationNote ?? this.alterationNote,
      readyAt: readyAt ?? this.readyAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
      specialNotes: specialNotes ?? this.specialNotes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (orderId.present) {
      map['order_id'] = Variable<String>(orderId.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (measurementId.present) {
      map['measurement_id'] = Variable<String>(measurementId.value);
    }
    if (garmentName.present) {
      map['garment_name'] = Variable<String>(garmentName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (unitPrice.present) {
      map['unit_price'] = Variable<double>(unitPrice.value);
    }
    if (fabricTagCode.present) {
      map['fabric_tag_code'] = Variable<String>(fabricTagCode.value);
    }
    if (cutPieceStatus.present) {
      map['cut_piece_status'] = Variable<String>(cutPieceStatus.value);
    }
    if (rackNumber.present) {
      map['rack_number'] = Variable<String>(rackNumber.value);
    }
    if (itemStatus.present) {
      map['item_status'] = Variable<String>(itemStatus.value);
    }
    if (alterationNote.present) {
      map['alteration_note'] = Variable<String>(alterationNote.value);
    }
    if (readyAt.present) {
      map['ready_at'] = Variable<DateTime>(readyAt.value);
    }
    if (deliveredAt.present) {
      map['delivered_at'] = Variable<DateTime>(deliveredAt.value);
    }
    if (specialNotes.present) {
      map['special_notes'] = Variable<String>(specialNotes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrderItemsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('orderId: $orderId, ')
          ..write('customerId: $customerId, ')
          ..write('measurementId: $measurementId, ')
          ..write('garmentName: $garmentName, ')
          ..write('quantity: $quantity, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('fabricTagCode: $fabricTagCode, ')
          ..write('cutPieceStatus: $cutPieceStatus, ')
          ..write('rackNumber: $rackNumber, ')
          ..write('itemStatus: $itemStatus, ')
          ..write('alterationNote: $alterationNote, ')
          ..write('readyAt: $readyAt, ')
          ..write('deliveredAt: $deliveredAt, ')
          ..write('specialNotes: $specialNotes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PaymentsTable extends Payments with TableInfo<$PaymentsTable, Payment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _orderIdMeta = const VerificationMeta(
    'orderId',
  );
  @override
  late final GeneratedColumn<String> orderId = GeneratedColumn<String>(
    'order_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES orders (id)',
    ),
  );
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
    'customer_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES customers (id)',
    ),
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _methodMeta = const VerificationMeta('method');
  @override
  late final GeneratedColumn<String> method = GeneratedColumn<String>(
    'method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('cash'),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('advance'),
  );
  static const VerificationMeta _screenshotPathMeta = const VerificationMeta(
    'screenshotPath',
  );
  @override
  late final GeneratedColumn<String> screenshotPath = GeneratedColumn<String>(
    'screenshot_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paidAtMeta = const VerificationMeta('paidAt');
  @override
  late final GeneratedColumn<DateTime> paidAt = GeneratedColumn<DateTime>(
    'paid_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    isDeleted,
    orderId,
    customerId,
    amount,
    method,
    type,
    screenshotPath,
    note,
    paidAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Payment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('order_id')) {
      context.handle(
        _orderIdMeta,
        orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIdMeta);
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('method')) {
      context.handle(
        _methodMeta,
        method.isAcceptableOrUnknown(data['method']!, _methodMeta),
      );
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    }
    if (data.containsKey('screenshot_path')) {
      context.handle(
        _screenshotPathMeta,
        screenshotPath.isAcceptableOrUnknown(
          data['screenshot_path']!,
          _screenshotPathMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('paid_at')) {
      context.handle(
        _paidAtMeta,
        paidAt.isAcceptableOrUnknown(data['paid_at']!, _paidAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Payment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Payment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      orderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_id'],
      )!,
      customerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_id'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      method: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}method'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      screenshotPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}screenshot_path'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      paidAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paid_at'],
      )!,
    );
  }

  @override
  $PaymentsTable createAlias(String alias) {
    return $PaymentsTable(attachedDatabase, alias);
  }
}

class Payment extends DataClass implements Insertable<Payment> {
  final String id;
  final DateTime updatedAt;
  final bool isDeleted;
  final String orderId;
  final String customerId;
  final double amount;
  final String method;
  final String type;
  final String? screenshotPath;
  final String? note;
  final DateTime paidAt;
  const Payment({
    required this.id,
    required this.updatedAt,
    required this.isDeleted,
    required this.orderId,
    required this.customerId,
    required this.amount,
    required this.method,
    required this.type,
    this.screenshotPath,
    this.note,
    required this.paidAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['order_id'] = Variable<String>(orderId);
    map['customer_id'] = Variable<String>(customerId);
    map['amount'] = Variable<double>(amount);
    map['method'] = Variable<String>(method);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || screenshotPath != null) {
      map['screenshot_path'] = Variable<String>(screenshotPath);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['paid_at'] = Variable<DateTime>(paidAt);
    return map;
  }

  PaymentsCompanion toCompanion(bool nullToAbsent) {
    return PaymentsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      orderId: Value(orderId),
      customerId: Value(customerId),
      amount: Value(amount),
      method: Value(method),
      type: Value(type),
      screenshotPath: screenshotPath == null && nullToAbsent
          ? const Value.absent()
          : Value(screenshotPath),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      paidAt: Value(paidAt),
    );
  }

  factory Payment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Payment(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      orderId: serializer.fromJson<String>(json['orderId']),
      customerId: serializer.fromJson<String>(json['customerId']),
      amount: serializer.fromJson<double>(json['amount']),
      method: serializer.fromJson<String>(json['method']),
      type: serializer.fromJson<String>(json['type']),
      screenshotPath: serializer.fromJson<String?>(json['screenshotPath']),
      note: serializer.fromJson<String?>(json['note']),
      paidAt: serializer.fromJson<DateTime>(json['paidAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'orderId': serializer.toJson<String>(orderId),
      'customerId': serializer.toJson<String>(customerId),
      'amount': serializer.toJson<double>(amount),
      'method': serializer.toJson<String>(method),
      'type': serializer.toJson<String>(type),
      'screenshotPath': serializer.toJson<String?>(screenshotPath),
      'note': serializer.toJson<String?>(note),
      'paidAt': serializer.toJson<DateTime>(paidAt),
    };
  }

  Payment copyWith({
    String? id,
    DateTime? updatedAt,
    bool? isDeleted,
    String? orderId,
    String? customerId,
    double? amount,
    String? method,
    String? type,
    Value<String?> screenshotPath = const Value.absent(),
    Value<String?> note = const Value.absent(),
    DateTime? paidAt,
  }) => Payment(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    orderId: orderId ?? this.orderId,
    customerId: customerId ?? this.customerId,
    amount: amount ?? this.amount,
    method: method ?? this.method,
    type: type ?? this.type,
    screenshotPath: screenshotPath.present
        ? screenshotPath.value
        : this.screenshotPath,
    note: note.present ? note.value : this.note,
    paidAt: paidAt ?? this.paidAt,
  );
  Payment copyWithCompanion(PaymentsCompanion data) {
    return Payment(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      customerId: data.customerId.present
          ? data.customerId.value
          : this.customerId,
      amount: data.amount.present ? data.amount.value : this.amount,
      method: data.method.present ? data.method.value : this.method,
      type: data.type.present ? data.type.value : this.type,
      screenshotPath: data.screenshotPath.present
          ? data.screenshotPath.value
          : this.screenshotPath,
      note: data.note.present ? data.note.value : this.note,
      paidAt: data.paidAt.present ? data.paidAt.value : this.paidAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Payment(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('orderId: $orderId, ')
          ..write('customerId: $customerId, ')
          ..write('amount: $amount, ')
          ..write('method: $method, ')
          ..write('type: $type, ')
          ..write('screenshotPath: $screenshotPath, ')
          ..write('note: $note, ')
          ..write('paidAt: $paidAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    isDeleted,
    orderId,
    customerId,
    amount,
    method,
    type,
    screenshotPath,
    note,
    paidAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Payment &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.orderId == this.orderId &&
          other.customerId == this.customerId &&
          other.amount == this.amount &&
          other.method == this.method &&
          other.type == this.type &&
          other.screenshotPath == this.screenshotPath &&
          other.note == this.note &&
          other.paidAt == this.paidAt);
}

class PaymentsCompanion extends UpdateCompanion<Payment> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> orderId;
  final Value<String> customerId;
  final Value<double> amount;
  final Value<String> method;
  final Value<String> type;
  final Value<String?> screenshotPath;
  final Value<String?> note;
  final Value<DateTime> paidAt;
  final Value<int> rowid;
  const PaymentsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.orderId = const Value.absent(),
    this.customerId = const Value.absent(),
    this.amount = const Value.absent(),
    this.method = const Value.absent(),
    this.type = const Value.absent(),
    this.screenshotPath = const Value.absent(),
    this.note = const Value.absent(),
    this.paidAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PaymentsCompanion.insert({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String orderId,
    required String customerId,
    required double amount,
    this.method = const Value.absent(),
    this.type = const Value.absent(),
    this.screenshotPath = const Value.absent(),
    this.note = const Value.absent(),
    this.paidAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : orderId = Value(orderId),
       customerId = Value(customerId),
       amount = Value(amount);
  static Insertable<Payment> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? orderId,
    Expression<String>? customerId,
    Expression<double>? amount,
    Expression<String>? method,
    Expression<String>? type,
    Expression<String>? screenshotPath,
    Expression<String>? note,
    Expression<DateTime>? paidAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (orderId != null) 'order_id': orderId,
      if (customerId != null) 'customer_id': customerId,
      if (amount != null) 'amount': amount,
      if (method != null) 'method': method,
      if (type != null) 'type': type,
      if (screenshotPath != null) 'screenshot_path': screenshotPath,
      if (note != null) 'note': note,
      if (paidAt != null) 'paid_at': paidAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PaymentsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? orderId,
    Value<String>? customerId,
    Value<double>? amount,
    Value<String>? method,
    Value<String>? type,
    Value<String?>? screenshotPath,
    Value<String?>? note,
    Value<DateTime>? paidAt,
    Value<int>? rowid,
  }) {
    return PaymentsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      orderId: orderId ?? this.orderId,
      customerId: customerId ?? this.customerId,
      amount: amount ?? this.amount,
      method: method ?? this.method,
      type: type ?? this.type,
      screenshotPath: screenshotPath ?? this.screenshotPath,
      note: note ?? this.note,
      paidAt: paidAt ?? this.paidAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (orderId.present) {
      map['order_id'] = Variable<String>(orderId.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (method.present) {
      map['method'] = Variable<String>(method.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (screenshotPath.present) {
      map['screenshot_path'] = Variable<String>(screenshotPath.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (paidAt.present) {
      map['paid_at'] = Variable<DateTime>(paidAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('orderId: $orderId, ')
          ..write('customerId: $customerId, ')
          ..write('amount: $amount, ')
          ..write('method: $method, ')
          ..write('type: $type, ')
          ..write('screenshotPath: $screenshotPath, ')
          ..write('note: $note, ')
          ..write('paidAt: $paidAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MediaAttachmentsTable extends MediaAttachments
    with TableInfo<$MediaAttachmentsTable, MediaAttachment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MediaAttachmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _measurementIdMeta = const VerificationMeta(
    'measurementId',
  );
  @override
  late final GeneratedColumn<String> measurementId = GeneratedColumn<String>(
    'measurement_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES customer_measurements (id)',
    ),
  );
  static const VerificationMeta _orderItemIdMeta = const VerificationMeta(
    'orderItemId',
  );
  @override
  late final GeneratedColumn<String> orderItemId = GeneratedColumn<String>(
    'order_item_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES order_items (id)',
    ),
  );
  static const VerificationMeta _paymentIdMeta = const VerificationMeta(
    'paymentId',
  );
  @override
  late final GeneratedColumn<String> paymentId = GeneratedColumn<String>(
    'payment_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES payments (id)',
    ),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _relativePathMeta = const VerificationMeta(
    'relativePath',
  );
  @override
  late final GeneratedColumn<String> relativePath = GeneratedColumn<String>(
    'relative_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationSecMeta = const VerificationMeta(
    'durationSec',
  );
  @override
  late final GeneratedColumn<int> durationSec = GeneratedColumn<int>(
    'duration_sec',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    isDeleted,
    measurementId,
    orderItemId,
    paymentId,
    type,
    relativePath,
    durationSec,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'media_attachments';
  @override
  VerificationContext validateIntegrity(
    Insertable<MediaAttachment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('measurement_id')) {
      context.handle(
        _measurementIdMeta,
        measurementId.isAcceptableOrUnknown(
          data['measurement_id']!,
          _measurementIdMeta,
        ),
      );
    }
    if (data.containsKey('order_item_id')) {
      context.handle(
        _orderItemIdMeta,
        orderItemId.isAcceptableOrUnknown(
          data['order_item_id']!,
          _orderItemIdMeta,
        ),
      );
    }
    if (data.containsKey('payment_id')) {
      context.handle(
        _paymentIdMeta,
        paymentId.isAcceptableOrUnknown(data['payment_id']!, _paymentIdMeta),
      );
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('relative_path')) {
      context.handle(
        _relativePathMeta,
        relativePath.isAcceptableOrUnknown(
          data['relative_path']!,
          _relativePathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_relativePathMeta);
    }
    if (data.containsKey('duration_sec')) {
      context.handle(
        _durationSecMeta,
        durationSec.isAcceptableOrUnknown(
          data['duration_sec']!,
          _durationSecMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MediaAttachment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MediaAttachment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      measurementId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}measurement_id'],
      ),
      orderItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_item_id'],
      ),
      paymentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_id'],
      ),
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      relativePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}relative_path'],
      )!,
      durationSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_sec'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MediaAttachmentsTable createAlias(String alias) {
    return $MediaAttachmentsTable(attachedDatabase, alias);
  }
}

class MediaAttachment extends DataClass implements Insertable<MediaAttachment> {
  final String id;
  final DateTime updatedAt;
  final bool isDeleted;
  final String? measurementId;
  final String? orderItemId;
  final String? paymentId;
  final String type;
  final String relativePath;
  final int? durationSec;
  final DateTime createdAt;
  const MediaAttachment({
    required this.id,
    required this.updatedAt,
    required this.isDeleted,
    this.measurementId,
    this.orderItemId,
    this.paymentId,
    required this.type,
    required this.relativePath,
    this.durationSec,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || measurementId != null) {
      map['measurement_id'] = Variable<String>(measurementId);
    }
    if (!nullToAbsent || orderItemId != null) {
      map['order_item_id'] = Variable<String>(orderItemId);
    }
    if (!nullToAbsent || paymentId != null) {
      map['payment_id'] = Variable<String>(paymentId);
    }
    map['type'] = Variable<String>(type);
    map['relative_path'] = Variable<String>(relativePath);
    if (!nullToAbsent || durationSec != null) {
      map['duration_sec'] = Variable<int>(durationSec);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  MediaAttachmentsCompanion toCompanion(bool nullToAbsent) {
    return MediaAttachmentsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      measurementId: measurementId == null && nullToAbsent
          ? const Value.absent()
          : Value(measurementId),
      orderItemId: orderItemId == null && nullToAbsent
          ? const Value.absent()
          : Value(orderItemId),
      paymentId: paymentId == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentId),
      type: Value(type),
      relativePath: Value(relativePath),
      durationSec: durationSec == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSec),
      createdAt: Value(createdAt),
    );
  }

  factory MediaAttachment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MediaAttachment(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      measurementId: serializer.fromJson<String?>(json['measurementId']),
      orderItemId: serializer.fromJson<String?>(json['orderItemId']),
      paymentId: serializer.fromJson<String?>(json['paymentId']),
      type: serializer.fromJson<String>(json['type']),
      relativePath: serializer.fromJson<String>(json['relativePath']),
      durationSec: serializer.fromJson<int?>(json['durationSec']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'measurementId': serializer.toJson<String?>(measurementId),
      'orderItemId': serializer.toJson<String?>(orderItemId),
      'paymentId': serializer.toJson<String?>(paymentId),
      'type': serializer.toJson<String>(type),
      'relativePath': serializer.toJson<String>(relativePath),
      'durationSec': serializer.toJson<int?>(durationSec),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  MediaAttachment copyWith({
    String? id,
    DateTime? updatedAt,
    bool? isDeleted,
    Value<String?> measurementId = const Value.absent(),
    Value<String?> orderItemId = const Value.absent(),
    Value<String?> paymentId = const Value.absent(),
    String? type,
    String? relativePath,
    Value<int?> durationSec = const Value.absent(),
    DateTime? createdAt,
  }) => MediaAttachment(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    measurementId: measurementId.present
        ? measurementId.value
        : this.measurementId,
    orderItemId: orderItemId.present ? orderItemId.value : this.orderItemId,
    paymentId: paymentId.present ? paymentId.value : this.paymentId,
    type: type ?? this.type,
    relativePath: relativePath ?? this.relativePath,
    durationSec: durationSec.present ? durationSec.value : this.durationSec,
    createdAt: createdAt ?? this.createdAt,
  );
  MediaAttachment copyWithCompanion(MediaAttachmentsCompanion data) {
    return MediaAttachment(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      measurementId: data.measurementId.present
          ? data.measurementId.value
          : this.measurementId,
      orderItemId: data.orderItemId.present
          ? data.orderItemId.value
          : this.orderItemId,
      paymentId: data.paymentId.present ? data.paymentId.value : this.paymentId,
      type: data.type.present ? data.type.value : this.type,
      relativePath: data.relativePath.present
          ? data.relativePath.value
          : this.relativePath,
      durationSec: data.durationSec.present
          ? data.durationSec.value
          : this.durationSec,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MediaAttachment(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('measurementId: $measurementId, ')
          ..write('orderItemId: $orderItemId, ')
          ..write('paymentId: $paymentId, ')
          ..write('type: $type, ')
          ..write('relativePath: $relativePath, ')
          ..write('durationSec: $durationSec, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    isDeleted,
    measurementId,
    orderItemId,
    paymentId,
    type,
    relativePath,
    durationSec,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MediaAttachment &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.measurementId == this.measurementId &&
          other.orderItemId == this.orderItemId &&
          other.paymentId == this.paymentId &&
          other.type == this.type &&
          other.relativePath == this.relativePath &&
          other.durationSec == this.durationSec &&
          other.createdAt == this.createdAt);
}

class MediaAttachmentsCompanion extends UpdateCompanion<MediaAttachment> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String?> measurementId;
  final Value<String?> orderItemId;
  final Value<String?> paymentId;
  final Value<String> type;
  final Value<String> relativePath;
  final Value<int?> durationSec;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const MediaAttachmentsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.measurementId = const Value.absent(),
    this.orderItemId = const Value.absent(),
    this.paymentId = const Value.absent(),
    this.type = const Value.absent(),
    this.relativePath = const Value.absent(),
    this.durationSec = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MediaAttachmentsCompanion.insert({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.measurementId = const Value.absent(),
    this.orderItemId = const Value.absent(),
    this.paymentId = const Value.absent(),
    required String type,
    required String relativePath,
    this.durationSec = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : type = Value(type),
       relativePath = Value(relativePath);
  static Insertable<MediaAttachment> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? measurementId,
    Expression<String>? orderItemId,
    Expression<String>? paymentId,
    Expression<String>? type,
    Expression<String>? relativePath,
    Expression<int>? durationSec,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (measurementId != null) 'measurement_id': measurementId,
      if (orderItemId != null) 'order_item_id': orderItemId,
      if (paymentId != null) 'payment_id': paymentId,
      if (type != null) 'type': type,
      if (relativePath != null) 'relative_path': relativePath,
      if (durationSec != null) 'duration_sec': durationSec,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MediaAttachmentsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String?>? measurementId,
    Value<String?>? orderItemId,
    Value<String?>? paymentId,
    Value<String>? type,
    Value<String>? relativePath,
    Value<int?>? durationSec,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return MediaAttachmentsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      measurementId: measurementId ?? this.measurementId,
      orderItemId: orderItemId ?? this.orderItemId,
      paymentId: paymentId ?? this.paymentId,
      type: type ?? this.type,
      relativePath: relativePath ?? this.relativePath,
      durationSec: durationSec ?? this.durationSec,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (measurementId.present) {
      map['measurement_id'] = Variable<String>(measurementId.value);
    }
    if (orderItemId.present) {
      map['order_item_id'] = Variable<String>(orderItemId.value);
    }
    if (paymentId.present) {
      map['payment_id'] = Variable<String>(paymentId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (relativePath.present) {
      map['relative_path'] = Variable<String>(relativePath.value);
    }
    if (durationSec.present) {
      map['duration_sec'] = Variable<int>(durationSec.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MediaAttachmentsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('measurementId: $measurementId, ')
          ..write('orderItemId: $orderItemId, ')
          ..write('paymentId: $paymentId, ')
          ..write('type: $type, ')
          ..write('relativePath: $relativePath, ')
          ..write('durationSec: $durationSec, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InventoryItemsTable extends InventoryItems
    with TableInfo<$InventoryItemsTable, InventoryItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InventoryItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stockQtyMeta = const VerificationMeta(
    'stockQty',
  );
  @override
  late final GeneratedColumn<double> stockQty = GeneratedColumn<double>(
    'stock_qty',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('piece'),
  );
  static const VerificationMeta _costPriceMeta = const VerificationMeta(
    'costPrice',
  );
  @override
  late final GeneratedColumn<double> costPrice = GeneratedColumn<double>(
    'cost_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _salePriceMeta = const VerificationMeta(
    'salePrice',
  );
  @override
  late final GeneratedColumn<double> salePrice = GeneratedColumn<double>(
    'sale_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lowStockThresholdMeta = const VerificationMeta(
    'lowStockThreshold',
  );
  @override
  late final GeneratedColumn<double> lowStockThreshold =
      GeneratedColumn<double>(
        'low_stock_threshold',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    isDeleted,
    name,
    category,
    stockQty,
    unit,
    costPrice,
    salePrice,
    lowStockThreshold,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inventory_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<InventoryItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('stock_qty')) {
      context.handle(
        _stockQtyMeta,
        stockQty.isAcceptableOrUnknown(data['stock_qty']!, _stockQtyMeta),
      );
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('cost_price')) {
      context.handle(
        _costPriceMeta,
        costPrice.isAcceptableOrUnknown(data['cost_price']!, _costPriceMeta),
      );
    }
    if (data.containsKey('sale_price')) {
      context.handle(
        _salePriceMeta,
        salePrice.isAcceptableOrUnknown(data['sale_price']!, _salePriceMeta),
      );
    }
    if (data.containsKey('low_stock_threshold')) {
      context.handle(
        _lowStockThresholdMeta,
        lowStockThreshold.isAcceptableOrUnknown(
          data['low_stock_threshold']!,
          _lowStockThresholdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InventoryItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InventoryItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      stockQty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stock_qty'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      costPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cost_price'],
      )!,
      salePrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sale_price'],
      )!,
      lowStockThreshold: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}low_stock_threshold'],
      )!,
    );
  }

  @override
  $InventoryItemsTable createAlias(String alias) {
    return $InventoryItemsTable(attachedDatabase, alias);
  }
}

class InventoryItem extends DataClass implements Insertable<InventoryItem> {
  final String id;
  final DateTime updatedAt;
  final bool isDeleted;
  final String name;
  final String category;
  final double stockQty;
  final String unit;
  final double costPrice;
  final double salePrice;
  final double lowStockThreshold;
  const InventoryItem({
    required this.id,
    required this.updatedAt,
    required this.isDeleted,
    required this.name,
    required this.category,
    required this.stockQty,
    required this.unit,
    required this.costPrice,
    required this.salePrice,
    required this.lowStockThreshold,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    map['stock_qty'] = Variable<double>(stockQty);
    map['unit'] = Variable<String>(unit);
    map['cost_price'] = Variable<double>(costPrice);
    map['sale_price'] = Variable<double>(salePrice);
    map['low_stock_threshold'] = Variable<double>(lowStockThreshold);
    return map;
  }

  InventoryItemsCompanion toCompanion(bool nullToAbsent) {
    return InventoryItemsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      name: Value(name),
      category: Value(category),
      stockQty: Value(stockQty),
      unit: Value(unit),
      costPrice: Value(costPrice),
      salePrice: Value(salePrice),
      lowStockThreshold: Value(lowStockThreshold),
    );
  }

  factory InventoryItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InventoryItem(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      stockQty: serializer.fromJson<double>(json['stockQty']),
      unit: serializer.fromJson<String>(json['unit']),
      costPrice: serializer.fromJson<double>(json['costPrice']),
      salePrice: serializer.fromJson<double>(json['salePrice']),
      lowStockThreshold: serializer.fromJson<double>(json['lowStockThreshold']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'stockQty': serializer.toJson<double>(stockQty),
      'unit': serializer.toJson<String>(unit),
      'costPrice': serializer.toJson<double>(costPrice),
      'salePrice': serializer.toJson<double>(salePrice),
      'lowStockThreshold': serializer.toJson<double>(lowStockThreshold),
    };
  }

  InventoryItem copyWith({
    String? id,
    DateTime? updatedAt,
    bool? isDeleted,
    String? name,
    String? category,
    double? stockQty,
    String? unit,
    double? costPrice,
    double? salePrice,
    double? lowStockThreshold,
  }) => InventoryItem(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    name: name ?? this.name,
    category: category ?? this.category,
    stockQty: stockQty ?? this.stockQty,
    unit: unit ?? this.unit,
    costPrice: costPrice ?? this.costPrice,
    salePrice: salePrice ?? this.salePrice,
    lowStockThreshold: lowStockThreshold ?? this.lowStockThreshold,
  );
  InventoryItem copyWithCompanion(InventoryItemsCompanion data) {
    return InventoryItem(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      stockQty: data.stockQty.present ? data.stockQty.value : this.stockQty,
      unit: data.unit.present ? data.unit.value : this.unit,
      costPrice: data.costPrice.present ? data.costPrice.value : this.costPrice,
      salePrice: data.salePrice.present ? data.salePrice.value : this.salePrice,
      lowStockThreshold: data.lowStockThreshold.present
          ? data.lowStockThreshold.value
          : this.lowStockThreshold,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InventoryItem(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('stockQty: $stockQty, ')
          ..write('unit: $unit, ')
          ..write('costPrice: $costPrice, ')
          ..write('salePrice: $salePrice, ')
          ..write('lowStockThreshold: $lowStockThreshold')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    isDeleted,
    name,
    category,
    stockQty,
    unit,
    costPrice,
    salePrice,
    lowStockThreshold,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InventoryItem &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.name == this.name &&
          other.category == this.category &&
          other.stockQty == this.stockQty &&
          other.unit == this.unit &&
          other.costPrice == this.costPrice &&
          other.salePrice == this.salePrice &&
          other.lowStockThreshold == this.lowStockThreshold);
}

class InventoryItemsCompanion extends UpdateCompanion<InventoryItem> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> name;
  final Value<String> category;
  final Value<double> stockQty;
  final Value<String> unit;
  final Value<double> costPrice;
  final Value<double> salePrice;
  final Value<double> lowStockThreshold;
  final Value<int> rowid;
  const InventoryItemsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.stockQty = const Value.absent(),
    this.unit = const Value.absent(),
    this.costPrice = const Value.absent(),
    this.salePrice = const Value.absent(),
    this.lowStockThreshold = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InventoryItemsCompanion.insert({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String name,
    required String category,
    this.stockQty = const Value.absent(),
    this.unit = const Value.absent(),
    this.costPrice = const Value.absent(),
    this.salePrice = const Value.absent(),
    this.lowStockThreshold = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : name = Value(name),
       category = Value(category);
  static Insertable<InventoryItem> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? name,
    Expression<String>? category,
    Expression<double>? stockQty,
    Expression<String>? unit,
    Expression<double>? costPrice,
    Expression<double>? salePrice,
    Expression<double>? lowStockThreshold,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (stockQty != null) 'stock_qty': stockQty,
      if (unit != null) 'unit': unit,
      if (costPrice != null) 'cost_price': costPrice,
      if (salePrice != null) 'sale_price': salePrice,
      if (lowStockThreshold != null) 'low_stock_threshold': lowStockThreshold,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InventoryItemsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? name,
    Value<String>? category,
    Value<double>? stockQty,
    Value<String>? unit,
    Value<double>? costPrice,
    Value<double>? salePrice,
    Value<double>? lowStockThreshold,
    Value<int>? rowid,
  }) {
    return InventoryItemsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      name: name ?? this.name,
      category: category ?? this.category,
      stockQty: stockQty ?? this.stockQty,
      unit: unit ?? this.unit,
      costPrice: costPrice ?? this.costPrice,
      salePrice: salePrice ?? this.salePrice,
      lowStockThreshold: lowStockThreshold ?? this.lowStockThreshold,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (stockQty.present) {
      map['stock_qty'] = Variable<double>(stockQty.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (costPrice.present) {
      map['cost_price'] = Variable<double>(costPrice.value);
    }
    if (salePrice.present) {
      map['sale_price'] = Variable<double>(salePrice.value);
    }
    if (lowStockThreshold.present) {
      map['low_stock_threshold'] = Variable<double>(lowStockThreshold.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InventoryItemsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('stockQty: $stockQty, ')
          ..write('unit: $unit, ')
          ..write('costPrice: $costPrice, ')
          ..write('salePrice: $salePrice, ')
          ..write('lowStockThreshold: $lowStockThreshold, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OrderItemAddonsTable extends OrderItemAddons
    with TableInfo<$OrderItemAddonsTable, OrderItemAddon> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrderItemAddonsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _orderItemIdMeta = const VerificationMeta(
    'orderItemId',
  );
  @override
  late final GeneratedColumn<String> orderItemId = GeneratedColumn<String>(
    'order_item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES order_items (id)',
    ),
  );
  static const VerificationMeta _inventoryItemIdMeta = const VerificationMeta(
    'inventoryItemId',
  );
  @override
  late final GeneratedColumn<String> inventoryItemId = GeneratedColumn<String>(
    'inventory_item_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES inventory_items (id)',
    ),
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<double> qty = GeneratedColumn<double>(
    'qty',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _unitPriceMeta = const VerificationMeta(
    'unitPrice',
  );
  @override
  late final GeneratedColumn<double> unitPrice = GeneratedColumn<double>(
    'unit_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalPriceMeta = const VerificationMeta(
    'totalPrice',
  );
  @override
  late final GeneratedColumn<double> totalPrice = GeneratedColumn<double>(
    'total_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    isDeleted,
    orderItemId,
    inventoryItemId,
    label,
    qty,
    unitPrice,
    totalPrice,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'order_item_addons';
  @override
  VerificationContext validateIntegrity(
    Insertable<OrderItemAddon> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('order_item_id')) {
      context.handle(
        _orderItemIdMeta,
        orderItemId.isAcceptableOrUnknown(
          data['order_item_id']!,
          _orderItemIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_orderItemIdMeta);
    }
    if (data.containsKey('inventory_item_id')) {
      context.handle(
        _inventoryItemIdMeta,
        inventoryItemId.isAcceptableOrUnknown(
          data['inventory_item_id']!,
          _inventoryItemIdMeta,
        ),
      );
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    }
    if (data.containsKey('unit_price')) {
      context.handle(
        _unitPriceMeta,
        unitPrice.isAcceptableOrUnknown(data['unit_price']!, _unitPriceMeta),
      );
    }
    if (data.containsKey('total_price')) {
      context.handle(
        _totalPriceMeta,
        totalPrice.isAcceptableOrUnknown(data['total_price']!, _totalPriceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OrderItemAddon map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OrderItemAddon(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      orderItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_item_id'],
      )!,
      inventoryItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inventory_item_id'],
      ),
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      qty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}qty'],
      )!,
      unitPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}unit_price'],
      )!,
      totalPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_price'],
      )!,
    );
  }

  @override
  $OrderItemAddonsTable createAlias(String alias) {
    return $OrderItemAddonsTable(attachedDatabase, alias);
  }
}

class OrderItemAddon extends DataClass implements Insertable<OrderItemAddon> {
  final String id;
  final DateTime updatedAt;
  final bool isDeleted;
  final String orderItemId;
  final String? inventoryItemId;
  final String label;
  final double qty;
  final double unitPrice;
  final double totalPrice;
  const OrderItemAddon({
    required this.id,
    required this.updatedAt,
    required this.isDeleted,
    required this.orderItemId,
    this.inventoryItemId,
    required this.label,
    required this.qty,
    required this.unitPrice,
    required this.totalPrice,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['order_item_id'] = Variable<String>(orderItemId);
    if (!nullToAbsent || inventoryItemId != null) {
      map['inventory_item_id'] = Variable<String>(inventoryItemId);
    }
    map['label'] = Variable<String>(label);
    map['qty'] = Variable<double>(qty);
    map['unit_price'] = Variable<double>(unitPrice);
    map['total_price'] = Variable<double>(totalPrice);
    return map;
  }

  OrderItemAddonsCompanion toCompanion(bool nullToAbsent) {
    return OrderItemAddonsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      orderItemId: Value(orderItemId),
      inventoryItemId: inventoryItemId == null && nullToAbsent
          ? const Value.absent()
          : Value(inventoryItemId),
      label: Value(label),
      qty: Value(qty),
      unitPrice: Value(unitPrice),
      totalPrice: Value(totalPrice),
    );
  }

  factory OrderItemAddon.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OrderItemAddon(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      orderItemId: serializer.fromJson<String>(json['orderItemId']),
      inventoryItemId: serializer.fromJson<String?>(json['inventoryItemId']),
      label: serializer.fromJson<String>(json['label']),
      qty: serializer.fromJson<double>(json['qty']),
      unitPrice: serializer.fromJson<double>(json['unitPrice']),
      totalPrice: serializer.fromJson<double>(json['totalPrice']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'orderItemId': serializer.toJson<String>(orderItemId),
      'inventoryItemId': serializer.toJson<String?>(inventoryItemId),
      'label': serializer.toJson<String>(label),
      'qty': serializer.toJson<double>(qty),
      'unitPrice': serializer.toJson<double>(unitPrice),
      'totalPrice': serializer.toJson<double>(totalPrice),
    };
  }

  OrderItemAddon copyWith({
    String? id,
    DateTime? updatedAt,
    bool? isDeleted,
    String? orderItemId,
    Value<String?> inventoryItemId = const Value.absent(),
    String? label,
    double? qty,
    double? unitPrice,
    double? totalPrice,
  }) => OrderItemAddon(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    orderItemId: orderItemId ?? this.orderItemId,
    inventoryItemId: inventoryItemId.present
        ? inventoryItemId.value
        : this.inventoryItemId,
    label: label ?? this.label,
    qty: qty ?? this.qty,
    unitPrice: unitPrice ?? this.unitPrice,
    totalPrice: totalPrice ?? this.totalPrice,
  );
  OrderItemAddon copyWithCompanion(OrderItemAddonsCompanion data) {
    return OrderItemAddon(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      orderItemId: data.orderItemId.present
          ? data.orderItemId.value
          : this.orderItemId,
      inventoryItemId: data.inventoryItemId.present
          ? data.inventoryItemId.value
          : this.inventoryItemId,
      label: data.label.present ? data.label.value : this.label,
      qty: data.qty.present ? data.qty.value : this.qty,
      unitPrice: data.unitPrice.present ? data.unitPrice.value : this.unitPrice,
      totalPrice: data.totalPrice.present
          ? data.totalPrice.value
          : this.totalPrice,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OrderItemAddon(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('orderItemId: $orderItemId, ')
          ..write('inventoryItemId: $inventoryItemId, ')
          ..write('label: $label, ')
          ..write('qty: $qty, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('totalPrice: $totalPrice')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    isDeleted,
    orderItemId,
    inventoryItemId,
    label,
    qty,
    unitPrice,
    totalPrice,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrderItemAddon &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.orderItemId == this.orderItemId &&
          other.inventoryItemId == this.inventoryItemId &&
          other.label == this.label &&
          other.qty == this.qty &&
          other.unitPrice == this.unitPrice &&
          other.totalPrice == this.totalPrice);
}

class OrderItemAddonsCompanion extends UpdateCompanion<OrderItemAddon> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> orderItemId;
  final Value<String?> inventoryItemId;
  final Value<String> label;
  final Value<double> qty;
  final Value<double> unitPrice;
  final Value<double> totalPrice;
  final Value<int> rowid;
  const OrderItemAddonsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.orderItemId = const Value.absent(),
    this.inventoryItemId = const Value.absent(),
    this.label = const Value.absent(),
    this.qty = const Value.absent(),
    this.unitPrice = const Value.absent(),
    this.totalPrice = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OrderItemAddonsCompanion.insert({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String orderItemId,
    this.inventoryItemId = const Value.absent(),
    required String label,
    this.qty = const Value.absent(),
    this.unitPrice = const Value.absent(),
    this.totalPrice = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : orderItemId = Value(orderItemId),
       label = Value(label);
  static Insertable<OrderItemAddon> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? orderItemId,
    Expression<String>? inventoryItemId,
    Expression<String>? label,
    Expression<double>? qty,
    Expression<double>? unitPrice,
    Expression<double>? totalPrice,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (orderItemId != null) 'order_item_id': orderItemId,
      if (inventoryItemId != null) 'inventory_item_id': inventoryItemId,
      if (label != null) 'label': label,
      if (qty != null) 'qty': qty,
      if (unitPrice != null) 'unit_price': unitPrice,
      if (totalPrice != null) 'total_price': totalPrice,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OrderItemAddonsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? orderItemId,
    Value<String?>? inventoryItemId,
    Value<String>? label,
    Value<double>? qty,
    Value<double>? unitPrice,
    Value<double>? totalPrice,
    Value<int>? rowid,
  }) {
    return OrderItemAddonsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      orderItemId: orderItemId ?? this.orderItemId,
      inventoryItemId: inventoryItemId ?? this.inventoryItemId,
      label: label ?? this.label,
      qty: qty ?? this.qty,
      unitPrice: unitPrice ?? this.unitPrice,
      totalPrice: totalPrice ?? this.totalPrice,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (orderItemId.present) {
      map['order_item_id'] = Variable<String>(orderItemId.value);
    }
    if (inventoryItemId.present) {
      map['inventory_item_id'] = Variable<String>(inventoryItemId.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (qty.present) {
      map['qty'] = Variable<double>(qty.value);
    }
    if (unitPrice.present) {
      map['unit_price'] = Variable<double>(unitPrice.value);
    }
    if (totalPrice.present) {
      map['total_price'] = Variable<double>(totalPrice.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrderItemAddonsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('orderItemId: $orderItemId, ')
          ..write('inventoryItemId: $inventoryItemId, ')
          ..write('label: $label, ')
          ..write('qty: $qty, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('totalPrice: $totalPrice, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KarigarsTable extends Karigars with TableInfo<$KarigarsTable, Karigar> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KarigarsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('all'),
  );
  static const VerificationMeta _defaultRatePerSuitMeta =
      const VerificationMeta('defaultRatePerSuit');
  @override
  late final GeneratedColumn<double> defaultRatePerSuit =
      GeneratedColumn<double>(
        'default_rate_per_suit',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    isDeleted,
    name,
    phone,
    role,
    defaultRatePerSuit,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'karigars';
  @override
  VerificationContext validateIntegrity(
    Insertable<Karigar> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    }
    if (data.containsKey('default_rate_per_suit')) {
      context.handle(
        _defaultRatePerSuitMeta,
        defaultRatePerSuit.isAcceptableOrUnknown(
          data['default_rate_per_suit']!,
          _defaultRatePerSuitMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Karigar map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Karigar(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      defaultRatePerSuit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}default_rate_per_suit'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $KarigarsTable createAlias(String alias) {
    return $KarigarsTable(attachedDatabase, alias);
  }
}

class Karigar extends DataClass implements Insertable<Karigar> {
  final String id;
  final DateTime updatedAt;
  final bool isDeleted;
  final String name;
  final String phone;
  final String role;
  final double defaultRatePerSuit;
  final bool isActive;
  const Karigar({
    required this.id,
    required this.updatedAt,
    required this.isDeleted,
    required this.name,
    required this.phone,
    required this.role,
    required this.defaultRatePerSuit,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['name'] = Variable<String>(name);
    map['phone'] = Variable<String>(phone);
    map['role'] = Variable<String>(role);
    map['default_rate_per_suit'] = Variable<double>(defaultRatePerSuit);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  KarigarsCompanion toCompanion(bool nullToAbsent) {
    return KarigarsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      name: Value(name),
      phone: Value(phone),
      role: Value(role),
      defaultRatePerSuit: Value(defaultRatePerSuit),
      isActive: Value(isActive),
    );
  }

  factory Karigar.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Karigar(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      name: serializer.fromJson<String>(json['name']),
      phone: serializer.fromJson<String>(json['phone']),
      role: serializer.fromJson<String>(json['role']),
      defaultRatePerSuit: serializer.fromJson<double>(
        json['defaultRatePerSuit'],
      ),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'name': serializer.toJson<String>(name),
      'phone': serializer.toJson<String>(phone),
      'role': serializer.toJson<String>(role),
      'defaultRatePerSuit': serializer.toJson<double>(defaultRatePerSuit),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  Karigar copyWith({
    String? id,
    DateTime? updatedAt,
    bool? isDeleted,
    String? name,
    String? phone,
    String? role,
    double? defaultRatePerSuit,
    bool? isActive,
  }) => Karigar(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    name: name ?? this.name,
    phone: phone ?? this.phone,
    role: role ?? this.role,
    defaultRatePerSuit: defaultRatePerSuit ?? this.defaultRatePerSuit,
    isActive: isActive ?? this.isActive,
  );
  Karigar copyWithCompanion(KarigarsCompanion data) {
    return Karigar(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      name: data.name.present ? data.name.value : this.name,
      phone: data.phone.present ? data.phone.value : this.phone,
      role: data.role.present ? data.role.value : this.role,
      defaultRatePerSuit: data.defaultRatePerSuit.present
          ? data.defaultRatePerSuit.value
          : this.defaultRatePerSuit,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Karigar(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('role: $role, ')
          ..write('defaultRatePerSuit: $defaultRatePerSuit, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    isDeleted,
    name,
    phone,
    role,
    defaultRatePerSuit,
    isActive,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Karigar &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.name == this.name &&
          other.phone == this.phone &&
          other.role == this.role &&
          other.defaultRatePerSuit == this.defaultRatePerSuit &&
          other.isActive == this.isActive);
}

class KarigarsCompanion extends UpdateCompanion<Karigar> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> name;
  final Value<String> phone;
  final Value<String> role;
  final Value<double> defaultRatePerSuit;
  final Value<bool> isActive;
  final Value<int> rowid;
  const KarigarsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.name = const Value.absent(),
    this.phone = const Value.absent(),
    this.role = const Value.absent(),
    this.defaultRatePerSuit = const Value.absent(),
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KarigarsCompanion.insert({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String name,
    this.phone = const Value.absent(),
    this.role = const Value.absent(),
    this.defaultRatePerSuit = const Value.absent(),
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Karigar> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? name,
    Expression<String>? phone,
    Expression<String>? role,
    Expression<double>? defaultRatePerSuit,
    Expression<bool>? isActive,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (name != null) 'name': name,
      if (phone != null) 'phone': phone,
      if (role != null) 'role': role,
      if (defaultRatePerSuit != null)
        'default_rate_per_suit': defaultRatePerSuit,
      if (isActive != null) 'is_active': isActive,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KarigarsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? name,
    Value<String>? phone,
    Value<String>? role,
    Value<double>? defaultRatePerSuit,
    Value<bool>? isActive,
    Value<int>? rowid,
  }) {
    return KarigarsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      defaultRatePerSuit: defaultRatePerSuit ?? this.defaultRatePerSuit,
      isActive: isActive ?? this.isActive,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (defaultRatePerSuit.present) {
      map['default_rate_per_suit'] = Variable<double>(defaultRatePerSuit.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KarigarsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('role: $role, ')
          ..write('defaultRatePerSuit: $defaultRatePerSuit, ')
          ..write('isActive: $isActive, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KarigarPayoutsTable extends KarigarPayouts
    with TableInfo<$KarigarPayoutsTable, KarigarPayout> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KarigarPayoutsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _karigarIdMeta = const VerificationMeta(
    'karigarId',
  );
  @override
  late final GeneratedColumn<String> karigarId = GeneratedColumn<String>(
    'karigar_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES karigars (id)',
    ),
  );
  static const VerificationMeta _suitsCountMeta = const VerificationMeta(
    'suitsCount',
  );
  @override
  late final GeneratedColumn<int> suitsCount = GeneratedColumn<int>(
    'suits_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _grossAmountMeta = const VerificationMeta(
    'grossAmount',
  );
  @override
  late final GeneratedColumn<double> grossAmount = GeneratedColumn<double>(
    'gross_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _advanceDeductedMeta = const VerificationMeta(
    'advanceDeducted',
  );
  @override
  late final GeneratedColumn<double> advanceDeducted = GeneratedColumn<double>(
    'advance_deducted',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _netPaidMeta = const VerificationMeta(
    'netPaid',
  );
  @override
  late final GeneratedColumn<double> netPaid = GeneratedColumn<double>(
    'net_paid',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paidAtMeta = const VerificationMeta('paidAt');
  @override
  late final GeneratedColumn<DateTime> paidAt = GeneratedColumn<DateTime>(
    'paid_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    isDeleted,
    karigarId,
    suitsCount,
    grossAmount,
    advanceDeducted,
    netPaid,
    note,
    paidAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'karigar_payouts';
  @override
  VerificationContext validateIntegrity(
    Insertable<KarigarPayout> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('karigar_id')) {
      context.handle(
        _karigarIdMeta,
        karigarId.isAcceptableOrUnknown(data['karigar_id']!, _karigarIdMeta),
      );
    } else if (isInserting) {
      context.missing(_karigarIdMeta);
    }
    if (data.containsKey('suits_count')) {
      context.handle(
        _suitsCountMeta,
        suitsCount.isAcceptableOrUnknown(data['suits_count']!, _suitsCountMeta),
      );
    }
    if (data.containsKey('gross_amount')) {
      context.handle(
        _grossAmountMeta,
        grossAmount.isAcceptableOrUnknown(
          data['gross_amount']!,
          _grossAmountMeta,
        ),
      );
    }
    if (data.containsKey('advance_deducted')) {
      context.handle(
        _advanceDeductedMeta,
        advanceDeducted.isAcceptableOrUnknown(
          data['advance_deducted']!,
          _advanceDeductedMeta,
        ),
      );
    }
    if (data.containsKey('net_paid')) {
      context.handle(
        _netPaidMeta,
        netPaid.isAcceptableOrUnknown(data['net_paid']!, _netPaidMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('paid_at')) {
      context.handle(
        _paidAtMeta,
        paidAt.isAcceptableOrUnknown(data['paid_at']!, _paidAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  KarigarPayout map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KarigarPayout(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      karigarId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}karigar_id'],
      )!,
      suitsCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}suits_count'],
      )!,
      grossAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gross_amount'],
      )!,
      advanceDeducted: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}advance_deducted'],
      )!,
      netPaid: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}net_paid'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      paidAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paid_at'],
      )!,
    );
  }

  @override
  $KarigarPayoutsTable createAlias(String alias) {
    return $KarigarPayoutsTable(attachedDatabase, alias);
  }
}

class KarigarPayout extends DataClass implements Insertable<KarigarPayout> {
  final String id;
  final DateTime updatedAt;
  final bool isDeleted;
  final String karigarId;
  final int suitsCount;
  final double grossAmount;
  final double advanceDeducted;
  final double netPaid;
  final String? note;
  final DateTime paidAt;
  const KarigarPayout({
    required this.id,
    required this.updatedAt,
    required this.isDeleted,
    required this.karigarId,
    required this.suitsCount,
    required this.grossAmount,
    required this.advanceDeducted,
    required this.netPaid,
    this.note,
    required this.paidAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['karigar_id'] = Variable<String>(karigarId);
    map['suits_count'] = Variable<int>(suitsCount);
    map['gross_amount'] = Variable<double>(grossAmount);
    map['advance_deducted'] = Variable<double>(advanceDeducted);
    map['net_paid'] = Variable<double>(netPaid);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['paid_at'] = Variable<DateTime>(paidAt);
    return map;
  }

  KarigarPayoutsCompanion toCompanion(bool nullToAbsent) {
    return KarigarPayoutsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      karigarId: Value(karigarId),
      suitsCount: Value(suitsCount),
      grossAmount: Value(grossAmount),
      advanceDeducted: Value(advanceDeducted),
      netPaid: Value(netPaid),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      paidAt: Value(paidAt),
    );
  }

  factory KarigarPayout.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KarigarPayout(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      karigarId: serializer.fromJson<String>(json['karigarId']),
      suitsCount: serializer.fromJson<int>(json['suitsCount']),
      grossAmount: serializer.fromJson<double>(json['grossAmount']),
      advanceDeducted: serializer.fromJson<double>(json['advanceDeducted']),
      netPaid: serializer.fromJson<double>(json['netPaid']),
      note: serializer.fromJson<String?>(json['note']),
      paidAt: serializer.fromJson<DateTime>(json['paidAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'karigarId': serializer.toJson<String>(karigarId),
      'suitsCount': serializer.toJson<int>(suitsCount),
      'grossAmount': serializer.toJson<double>(grossAmount),
      'advanceDeducted': serializer.toJson<double>(advanceDeducted),
      'netPaid': serializer.toJson<double>(netPaid),
      'note': serializer.toJson<String?>(note),
      'paidAt': serializer.toJson<DateTime>(paidAt),
    };
  }

  KarigarPayout copyWith({
    String? id,
    DateTime? updatedAt,
    bool? isDeleted,
    String? karigarId,
    int? suitsCount,
    double? grossAmount,
    double? advanceDeducted,
    double? netPaid,
    Value<String?> note = const Value.absent(),
    DateTime? paidAt,
  }) => KarigarPayout(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    karigarId: karigarId ?? this.karigarId,
    suitsCount: suitsCount ?? this.suitsCount,
    grossAmount: grossAmount ?? this.grossAmount,
    advanceDeducted: advanceDeducted ?? this.advanceDeducted,
    netPaid: netPaid ?? this.netPaid,
    note: note.present ? note.value : this.note,
    paidAt: paidAt ?? this.paidAt,
  );
  KarigarPayout copyWithCompanion(KarigarPayoutsCompanion data) {
    return KarigarPayout(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      karigarId: data.karigarId.present ? data.karigarId.value : this.karigarId,
      suitsCount: data.suitsCount.present
          ? data.suitsCount.value
          : this.suitsCount,
      grossAmount: data.grossAmount.present
          ? data.grossAmount.value
          : this.grossAmount,
      advanceDeducted: data.advanceDeducted.present
          ? data.advanceDeducted.value
          : this.advanceDeducted,
      netPaid: data.netPaid.present ? data.netPaid.value : this.netPaid,
      note: data.note.present ? data.note.value : this.note,
      paidAt: data.paidAt.present ? data.paidAt.value : this.paidAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KarigarPayout(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('karigarId: $karigarId, ')
          ..write('suitsCount: $suitsCount, ')
          ..write('grossAmount: $grossAmount, ')
          ..write('advanceDeducted: $advanceDeducted, ')
          ..write('netPaid: $netPaid, ')
          ..write('note: $note, ')
          ..write('paidAt: $paidAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    isDeleted,
    karigarId,
    suitsCount,
    grossAmount,
    advanceDeducted,
    netPaid,
    note,
    paidAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KarigarPayout &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.karigarId == this.karigarId &&
          other.suitsCount == this.suitsCount &&
          other.grossAmount == this.grossAmount &&
          other.advanceDeducted == this.advanceDeducted &&
          other.netPaid == this.netPaid &&
          other.note == this.note &&
          other.paidAt == this.paidAt);
}

class KarigarPayoutsCompanion extends UpdateCompanion<KarigarPayout> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> karigarId;
  final Value<int> suitsCount;
  final Value<double> grossAmount;
  final Value<double> advanceDeducted;
  final Value<double> netPaid;
  final Value<String?> note;
  final Value<DateTime> paidAt;
  final Value<int> rowid;
  const KarigarPayoutsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.karigarId = const Value.absent(),
    this.suitsCount = const Value.absent(),
    this.grossAmount = const Value.absent(),
    this.advanceDeducted = const Value.absent(),
    this.netPaid = const Value.absent(),
    this.note = const Value.absent(),
    this.paidAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KarigarPayoutsCompanion.insert({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String karigarId,
    this.suitsCount = const Value.absent(),
    this.grossAmount = const Value.absent(),
    this.advanceDeducted = const Value.absent(),
    this.netPaid = const Value.absent(),
    this.note = const Value.absent(),
    this.paidAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : karigarId = Value(karigarId);
  static Insertable<KarigarPayout> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? karigarId,
    Expression<int>? suitsCount,
    Expression<double>? grossAmount,
    Expression<double>? advanceDeducted,
    Expression<double>? netPaid,
    Expression<String>? note,
    Expression<DateTime>? paidAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (karigarId != null) 'karigar_id': karigarId,
      if (suitsCount != null) 'suits_count': suitsCount,
      if (grossAmount != null) 'gross_amount': grossAmount,
      if (advanceDeducted != null) 'advance_deducted': advanceDeducted,
      if (netPaid != null) 'net_paid': netPaid,
      if (note != null) 'note': note,
      if (paidAt != null) 'paid_at': paidAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KarigarPayoutsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? karigarId,
    Value<int>? suitsCount,
    Value<double>? grossAmount,
    Value<double>? advanceDeducted,
    Value<double>? netPaid,
    Value<String?>? note,
    Value<DateTime>? paidAt,
    Value<int>? rowid,
  }) {
    return KarigarPayoutsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      karigarId: karigarId ?? this.karigarId,
      suitsCount: suitsCount ?? this.suitsCount,
      grossAmount: grossAmount ?? this.grossAmount,
      advanceDeducted: advanceDeducted ?? this.advanceDeducted,
      netPaid: netPaid ?? this.netPaid,
      note: note ?? this.note,
      paidAt: paidAt ?? this.paidAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (karigarId.present) {
      map['karigar_id'] = Variable<String>(karigarId.value);
    }
    if (suitsCount.present) {
      map['suits_count'] = Variable<int>(suitsCount.value);
    }
    if (grossAmount.present) {
      map['gross_amount'] = Variable<double>(grossAmount.value);
    }
    if (advanceDeducted.present) {
      map['advance_deducted'] = Variable<double>(advanceDeducted.value);
    }
    if (netPaid.present) {
      map['net_paid'] = Variable<double>(netPaid.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (paidAt.present) {
      map['paid_at'] = Variable<DateTime>(paidAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KarigarPayoutsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('karigarId: $karigarId, ')
          ..write('suitsCount: $suitsCount, ')
          ..write('grossAmount: $grossAmount, ')
          ..write('advanceDeducted: $advanceDeducted, ')
          ..write('netPaid: $netPaid, ')
          ..write('note: $note, ')
          ..write('paidAt: $paidAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KarigarAssignmentsTable extends KarigarAssignments
    with TableInfo<$KarigarAssignmentsTable, KarigarAssignment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KarigarAssignmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _karigarIdMeta = const VerificationMeta(
    'karigarId',
  );
  @override
  late final GeneratedColumn<String> karigarId = GeneratedColumn<String>(
    'karigar_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES karigars (id)',
    ),
  );
  static const VerificationMeta _orderItemIdMeta = const VerificationMeta(
    'orderItemId',
  );
  @override
  late final GeneratedColumn<String> orderItemId = GeneratedColumn<String>(
    'order_item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES order_items (id)',
    ),
  );
  static const VerificationMeta _workTypeMeta = const VerificationMeta(
    'workType',
  );
  @override
  late final GeneratedColumn<String> workType = GeneratedColumn<String>(
    'work_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _agreedRateMeta = const VerificationMeta(
    'agreedRate',
  );
  @override
  late final GeneratedColumn<double> agreedRate = GeneratedColumn<double>(
    'agreed_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('assigned'),
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _payoutIdMeta = const VerificationMeta(
    'payoutId',
  );
  @override
  late final GeneratedColumn<String> payoutId = GeneratedColumn<String>(
    'payout_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES karigar_payouts (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    isDeleted,
    karigarId,
    orderItemId,
    workType,
    agreedRate,
    status,
    completedAt,
    payoutId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'karigar_assignments';
  @override
  VerificationContext validateIntegrity(
    Insertable<KarigarAssignment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('karigar_id')) {
      context.handle(
        _karigarIdMeta,
        karigarId.isAcceptableOrUnknown(data['karigar_id']!, _karigarIdMeta),
      );
    } else if (isInserting) {
      context.missing(_karigarIdMeta);
    }
    if (data.containsKey('order_item_id')) {
      context.handle(
        _orderItemIdMeta,
        orderItemId.isAcceptableOrUnknown(
          data['order_item_id']!,
          _orderItemIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_orderItemIdMeta);
    }
    if (data.containsKey('work_type')) {
      context.handle(
        _workTypeMeta,
        workType.isAcceptableOrUnknown(data['work_type']!, _workTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_workTypeMeta);
    }
    if (data.containsKey('agreed_rate')) {
      context.handle(
        _agreedRateMeta,
        agreedRate.isAcceptableOrUnknown(data['agreed_rate']!, _agreedRateMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('payout_id')) {
      context.handle(
        _payoutIdMeta,
        payoutId.isAcceptableOrUnknown(data['payout_id']!, _payoutIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  KarigarAssignment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KarigarAssignment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      karigarId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}karigar_id'],
      )!,
      orderItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_item_id'],
      )!,
      workType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}work_type'],
      )!,
      agreedRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}agreed_rate'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      payoutId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payout_id'],
      ),
    );
  }

  @override
  $KarigarAssignmentsTable createAlias(String alias) {
    return $KarigarAssignmentsTable(attachedDatabase, alias);
  }
}

class KarigarAssignment extends DataClass
    implements Insertable<KarigarAssignment> {
  final String id;
  final DateTime updatedAt;
  final bool isDeleted;
  final String karigarId;
  final String orderItemId;
  final String workType;
  final double agreedRate;
  final String status;
  final DateTime? completedAt;
  final String? payoutId;
  const KarigarAssignment({
    required this.id,
    required this.updatedAt,
    required this.isDeleted,
    required this.karigarId,
    required this.orderItemId,
    required this.workType,
    required this.agreedRate,
    required this.status,
    this.completedAt,
    this.payoutId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['karigar_id'] = Variable<String>(karigarId);
    map['order_item_id'] = Variable<String>(orderItemId);
    map['work_type'] = Variable<String>(workType);
    map['agreed_rate'] = Variable<double>(agreedRate);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    if (!nullToAbsent || payoutId != null) {
      map['payout_id'] = Variable<String>(payoutId);
    }
    return map;
  }

  KarigarAssignmentsCompanion toCompanion(bool nullToAbsent) {
    return KarigarAssignmentsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      karigarId: Value(karigarId),
      orderItemId: Value(orderItemId),
      workType: Value(workType),
      agreedRate: Value(agreedRate),
      status: Value(status),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      payoutId: payoutId == null && nullToAbsent
          ? const Value.absent()
          : Value(payoutId),
    );
  }

  factory KarigarAssignment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KarigarAssignment(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      karigarId: serializer.fromJson<String>(json['karigarId']),
      orderItemId: serializer.fromJson<String>(json['orderItemId']),
      workType: serializer.fromJson<String>(json['workType']),
      agreedRate: serializer.fromJson<double>(json['agreedRate']),
      status: serializer.fromJson<String>(json['status']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      payoutId: serializer.fromJson<String?>(json['payoutId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'karigarId': serializer.toJson<String>(karigarId),
      'orderItemId': serializer.toJson<String>(orderItemId),
      'workType': serializer.toJson<String>(workType),
      'agreedRate': serializer.toJson<double>(agreedRate),
      'status': serializer.toJson<String>(status),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'payoutId': serializer.toJson<String?>(payoutId),
    };
  }

  KarigarAssignment copyWith({
    String? id,
    DateTime? updatedAt,
    bool? isDeleted,
    String? karigarId,
    String? orderItemId,
    String? workType,
    double? agreedRate,
    String? status,
    Value<DateTime?> completedAt = const Value.absent(),
    Value<String?> payoutId = const Value.absent(),
  }) => KarigarAssignment(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    karigarId: karigarId ?? this.karigarId,
    orderItemId: orderItemId ?? this.orderItemId,
    workType: workType ?? this.workType,
    agreedRate: agreedRate ?? this.agreedRate,
    status: status ?? this.status,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    payoutId: payoutId.present ? payoutId.value : this.payoutId,
  );
  KarigarAssignment copyWithCompanion(KarigarAssignmentsCompanion data) {
    return KarigarAssignment(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      karigarId: data.karigarId.present ? data.karigarId.value : this.karigarId,
      orderItemId: data.orderItemId.present
          ? data.orderItemId.value
          : this.orderItemId,
      workType: data.workType.present ? data.workType.value : this.workType,
      agreedRate: data.agreedRate.present
          ? data.agreedRate.value
          : this.agreedRate,
      status: data.status.present ? data.status.value : this.status,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      payoutId: data.payoutId.present ? data.payoutId.value : this.payoutId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KarigarAssignment(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('karigarId: $karigarId, ')
          ..write('orderItemId: $orderItemId, ')
          ..write('workType: $workType, ')
          ..write('agreedRate: $agreedRate, ')
          ..write('status: $status, ')
          ..write('completedAt: $completedAt, ')
          ..write('payoutId: $payoutId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    isDeleted,
    karigarId,
    orderItemId,
    workType,
    agreedRate,
    status,
    completedAt,
    payoutId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KarigarAssignment &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.karigarId == this.karigarId &&
          other.orderItemId == this.orderItemId &&
          other.workType == this.workType &&
          other.agreedRate == this.agreedRate &&
          other.status == this.status &&
          other.completedAt == this.completedAt &&
          other.payoutId == this.payoutId);
}

class KarigarAssignmentsCompanion extends UpdateCompanion<KarigarAssignment> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> karigarId;
  final Value<String> orderItemId;
  final Value<String> workType;
  final Value<double> agreedRate;
  final Value<String> status;
  final Value<DateTime?> completedAt;
  final Value<String?> payoutId;
  final Value<int> rowid;
  const KarigarAssignmentsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.karigarId = const Value.absent(),
    this.orderItemId = const Value.absent(),
    this.workType = const Value.absent(),
    this.agreedRate = const Value.absent(),
    this.status = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.payoutId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KarigarAssignmentsCompanion.insert({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String karigarId,
    required String orderItemId,
    required String workType,
    this.agreedRate = const Value.absent(),
    this.status = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.payoutId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : karigarId = Value(karigarId),
       orderItemId = Value(orderItemId),
       workType = Value(workType);
  static Insertable<KarigarAssignment> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? karigarId,
    Expression<String>? orderItemId,
    Expression<String>? workType,
    Expression<double>? agreedRate,
    Expression<String>? status,
    Expression<DateTime>? completedAt,
    Expression<String>? payoutId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (karigarId != null) 'karigar_id': karigarId,
      if (orderItemId != null) 'order_item_id': orderItemId,
      if (workType != null) 'work_type': workType,
      if (agreedRate != null) 'agreed_rate': agreedRate,
      if (status != null) 'status': status,
      if (completedAt != null) 'completed_at': completedAt,
      if (payoutId != null) 'payout_id': payoutId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KarigarAssignmentsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? karigarId,
    Value<String>? orderItemId,
    Value<String>? workType,
    Value<double>? agreedRate,
    Value<String>? status,
    Value<DateTime?>? completedAt,
    Value<String?>? payoutId,
    Value<int>? rowid,
  }) {
    return KarigarAssignmentsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      karigarId: karigarId ?? this.karigarId,
      orderItemId: orderItemId ?? this.orderItemId,
      workType: workType ?? this.workType,
      agreedRate: agreedRate ?? this.agreedRate,
      status: status ?? this.status,
      completedAt: completedAt ?? this.completedAt,
      payoutId: payoutId ?? this.payoutId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (karigarId.present) {
      map['karigar_id'] = Variable<String>(karigarId.value);
    }
    if (orderItemId.present) {
      map['order_item_id'] = Variable<String>(orderItemId.value);
    }
    if (workType.present) {
      map['work_type'] = Variable<String>(workType.value);
    }
    if (agreedRate.present) {
      map['agreed_rate'] = Variable<double>(agreedRate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (payoutId.present) {
      map['payout_id'] = Variable<String>(payoutId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KarigarAssignmentsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('karigarId: $karigarId, ')
          ..write('orderItemId: $orderItemId, ')
          ..write('workType: $workType, ')
          ..write('agreedRate: $agreedRate, ')
          ..write('status: $status, ')
          ..write('completedAt: $completedAt, ')
          ..write('payoutId: $payoutId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LedgerEntriesTable extends LedgerEntries
    with TableInfo<$LedgerEntriesTable, LedgerEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LedgerEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _entryTypeMeta = const VerificationMeta(
    'entryType',
  );
  @override
  late final GeneratedColumn<String> entryType = GeneratedColumn<String>(
    'entry_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _entryDateMeta = const VerificationMeta(
    'entryDate',
  );
  @override
  late final GeneratedColumn<DateTime> entryDate = GeneratedColumn<DateTime>(
    'entry_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  static const VerificationMeta _refIdMeta = const VerificationMeta('refId');
  @override
  late final GeneratedColumn<String> refId = GeneratedColumn<String>(
    'ref_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    isDeleted,
    entryType,
    category,
    amount,
    note,
    entryDate,
    refId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ledger_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<LedgerEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('entry_type')) {
      context.handle(
        _entryTypeMeta,
        entryType.isAcceptableOrUnknown(data['entry_type']!, _entryTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entryTypeMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('entry_date')) {
      context.handle(
        _entryDateMeta,
        entryDate.isAcceptableOrUnknown(data['entry_date']!, _entryDateMeta),
      );
    }
    if (data.containsKey('ref_id')) {
      context.handle(
        _refIdMeta,
        refId.isAcceptableOrUnknown(data['ref_id']!, _refIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LedgerEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LedgerEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      entryType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_type'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      entryDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}entry_date'],
      )!,
      refId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref_id'],
      ),
    );
  }

  @override
  $LedgerEntriesTable createAlias(String alias) {
    return $LedgerEntriesTable(attachedDatabase, alias);
  }
}

class LedgerEntry extends DataClass implements Insertable<LedgerEntry> {
  final String id;
  final DateTime updatedAt;
  final bool isDeleted;
  final String entryType;
  final String category;
  final double amount;
  final String? note;
  final DateTime entryDate;
  final String? refId;
  const LedgerEntry({
    required this.id,
    required this.updatedAt,
    required this.isDeleted,
    required this.entryType,
    required this.category,
    required this.amount,
    this.note,
    required this.entryDate,
    this.refId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['entry_type'] = Variable<String>(entryType);
    map['category'] = Variable<String>(category);
    map['amount'] = Variable<double>(amount);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['entry_date'] = Variable<DateTime>(entryDate);
    if (!nullToAbsent || refId != null) {
      map['ref_id'] = Variable<String>(refId);
    }
    return map;
  }

  LedgerEntriesCompanion toCompanion(bool nullToAbsent) {
    return LedgerEntriesCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      isDeleted: Value(isDeleted),
      entryType: Value(entryType),
      category: Value(category),
      amount: Value(amount),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      entryDate: Value(entryDate),
      refId: refId == null && nullToAbsent
          ? const Value.absent()
          : Value(refId),
    );
  }

  factory LedgerEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LedgerEntry(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      entryType: serializer.fromJson<String>(json['entryType']),
      category: serializer.fromJson<String>(json['category']),
      amount: serializer.fromJson<double>(json['amount']),
      note: serializer.fromJson<String?>(json['note']),
      entryDate: serializer.fromJson<DateTime>(json['entryDate']),
      refId: serializer.fromJson<String?>(json['refId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'entryType': serializer.toJson<String>(entryType),
      'category': serializer.toJson<String>(category),
      'amount': serializer.toJson<double>(amount),
      'note': serializer.toJson<String?>(note),
      'entryDate': serializer.toJson<DateTime>(entryDate),
      'refId': serializer.toJson<String?>(refId),
    };
  }

  LedgerEntry copyWith({
    String? id,
    DateTime? updatedAt,
    bool? isDeleted,
    String? entryType,
    String? category,
    double? amount,
    Value<String?> note = const Value.absent(),
    DateTime? entryDate,
    Value<String?> refId = const Value.absent(),
  }) => LedgerEntry(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    isDeleted: isDeleted ?? this.isDeleted,
    entryType: entryType ?? this.entryType,
    category: category ?? this.category,
    amount: amount ?? this.amount,
    note: note.present ? note.value : this.note,
    entryDate: entryDate ?? this.entryDate,
    refId: refId.present ? refId.value : this.refId,
  );
  LedgerEntry copyWithCompanion(LedgerEntriesCompanion data) {
    return LedgerEntry(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      entryType: data.entryType.present ? data.entryType.value : this.entryType,
      category: data.category.present ? data.category.value : this.category,
      amount: data.amount.present ? data.amount.value : this.amount,
      note: data.note.present ? data.note.value : this.note,
      entryDate: data.entryDate.present ? data.entryDate.value : this.entryDate,
      refId: data.refId.present ? data.refId.value : this.refId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LedgerEntry(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('entryType: $entryType, ')
          ..write('category: $category, ')
          ..write('amount: $amount, ')
          ..write('note: $note, ')
          ..write('entryDate: $entryDate, ')
          ..write('refId: $refId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    isDeleted,
    entryType,
    category,
    amount,
    note,
    entryDate,
    refId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LedgerEntry &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.isDeleted == this.isDeleted &&
          other.entryType == this.entryType &&
          other.category == this.category &&
          other.amount == this.amount &&
          other.note == this.note &&
          other.entryDate == this.entryDate &&
          other.refId == this.refId);
}

class LedgerEntriesCompanion extends UpdateCompanion<LedgerEntry> {
  final Value<String> id;
  final Value<DateTime> updatedAt;
  final Value<bool> isDeleted;
  final Value<String> entryType;
  final Value<String> category;
  final Value<double> amount;
  final Value<String?> note;
  final Value<DateTime> entryDate;
  final Value<String?> refId;
  final Value<int> rowid;
  const LedgerEntriesCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.entryType = const Value.absent(),
    this.category = const Value.absent(),
    this.amount = const Value.absent(),
    this.note = const Value.absent(),
    this.entryDate = const Value.absent(),
    this.refId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LedgerEntriesCompanion.insert({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required String entryType,
    required String category,
    required double amount,
    this.note = const Value.absent(),
    this.entryDate = const Value.absent(),
    this.refId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : entryType = Value(entryType),
       category = Value(category),
       amount = Value(amount);
  static Insertable<LedgerEntry> custom({
    Expression<String>? id,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isDeleted,
    Expression<String>? entryType,
    Expression<String>? category,
    Expression<double>? amount,
    Expression<String>? note,
    Expression<DateTime>? entryDate,
    Expression<String>? refId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (entryType != null) 'entry_type': entryType,
      if (category != null) 'category': category,
      if (amount != null) 'amount': amount,
      if (note != null) 'note': note,
      if (entryDate != null) 'entry_date': entryDate,
      if (refId != null) 'ref_id': refId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LedgerEntriesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? updatedAt,
    Value<bool>? isDeleted,
    Value<String>? entryType,
    Value<String>? category,
    Value<double>? amount,
    Value<String?>? note,
    Value<DateTime>? entryDate,
    Value<String?>? refId,
    Value<int>? rowid,
  }) {
    return LedgerEntriesCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      entryType: entryType ?? this.entryType,
      category: category ?? this.category,
      amount: amount ?? this.amount,
      note: note ?? this.note,
      entryDate: entryDate ?? this.entryDate,
      refId: refId ?? this.refId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (entryType.present) {
      map['entry_type'] = Variable<String>(entryType.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (entryDate.present) {
      map['entry_date'] = Variable<DateTime>(entryDate.value);
    }
    if (refId.present) {
      map['ref_id'] = Variable<String>(refId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LedgerEntriesCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('entryType: $entryType, ')
          ..write('category: $category, ')
          ..write('amount: $amount, ')
          ..write('note: $note, ')
          ..write('entryDate: $entryDate, ')
          ..write('refId: $refId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ShopSettingsTable shopSettings = $ShopSettingsTable(this);
  late final $CustomersTable customers = $CustomersTable(this);
  late final $MeasurementTemplatesTable measurementTemplates =
      $MeasurementTemplatesTable(this);
  late final $CustomerMeasurementsTable customerMeasurements =
      $CustomerMeasurementsTable(this);
  late final $OrdersTable orders = $OrdersTable(this);
  late final $OrderItemsTable orderItems = $OrderItemsTable(this);
  late final $PaymentsTable payments = $PaymentsTable(this);
  late final $MediaAttachmentsTable mediaAttachments = $MediaAttachmentsTable(
    this,
  );
  late final $InventoryItemsTable inventoryItems = $InventoryItemsTable(this);
  late final $OrderItemAddonsTable orderItemAddons = $OrderItemAddonsTable(
    this,
  );
  late final $KarigarsTable karigars = $KarigarsTable(this);
  late final $KarigarPayoutsTable karigarPayouts = $KarigarPayoutsTable(this);
  late final $KarigarAssignmentsTable karigarAssignments =
      $KarigarAssignmentsTable(this);
  late final $LedgerEntriesTable ledgerEntries = $LedgerEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    shopSettings,
    customers,
    measurementTemplates,
    customerMeasurements,
    orders,
    orderItems,
    payments,
    mediaAttachments,
    inventoryItems,
    orderItemAddons,
    karigars,
    karigarPayouts,
    karigarAssignments,
    ledgerEntries,
  ];
}

typedef $$ShopSettingsTableCreateCompanionBuilder =
    ShopSettingsCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> shopName,
      Value<String> ownerName,
      Value<String> phone,
      Value<String> address,
      Value<String> city,
      Value<String> language,
      Value<String> currency,
      Value<String> unitDefault,
      Value<int> dailySuitLimit,
      Value<String?> profitPinHash,
      Value<String?> authPasswordHash,
      Value<String?> appPinHash,
      Value<bool> pinEnabled,
      Value<String?> printerMac,
      Value<int> printerPaperWidth,
      Value<String> slipTerms,
      Value<int> nextOrderNumber,
      Value<int> nextCustomerNumber,
      Value<bool> onboardingDone,
      Value<DateTime?> lastBackupAt,
      Value<int> rowid,
    });
typedef $$ShopSettingsTableUpdateCompanionBuilder =
    ShopSettingsCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> shopName,
      Value<String> ownerName,
      Value<String> phone,
      Value<String> address,
      Value<String> city,
      Value<String> language,
      Value<String> currency,
      Value<String> unitDefault,
      Value<int> dailySuitLimit,
      Value<String?> profitPinHash,
      Value<String?> authPasswordHash,
      Value<String?> appPinHash,
      Value<bool> pinEnabled,
      Value<String?> printerMac,
      Value<int> printerPaperWidth,
      Value<String> slipTerms,
      Value<int> nextOrderNumber,
      Value<int> nextCustomerNumber,
      Value<bool> onboardingDone,
      Value<DateTime?> lastBackupAt,
      Value<int> rowid,
    });

class $$ShopSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $ShopSettingsTable> {
  $$ShopSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shopName => $composableBuilder(
    column: $table.shopName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitDefault => $composableBuilder(
    column: $table.unitDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailySuitLimit => $composableBuilder(
    column: $table.dailySuitLimit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profitPinHash => $composableBuilder(
    column: $table.profitPinHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authPasswordHash => $composableBuilder(
    column: $table.authPasswordHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get appPinHash => $composableBuilder(
    column: $table.appPinHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pinEnabled => $composableBuilder(
    column: $table.pinEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get printerMac => $composableBuilder(
    column: $table.printerMac,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get printerPaperWidth => $composableBuilder(
    column: $table.printerPaperWidth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slipTerms => $composableBuilder(
    column: $table.slipTerms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextOrderNumber => $composableBuilder(
    column: $table.nextOrderNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextCustomerNumber => $composableBuilder(
    column: $table.nextCustomerNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboardingDone => $composableBuilder(
    column: $table.onboardingDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ShopSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $ShopSettingsTable> {
  $$ShopSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shopName => $composableBuilder(
    column: $table.shopName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitDefault => $composableBuilder(
    column: $table.unitDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailySuitLimit => $composableBuilder(
    column: $table.dailySuitLimit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profitPinHash => $composableBuilder(
    column: $table.profitPinHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authPasswordHash => $composableBuilder(
    column: $table.authPasswordHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get appPinHash => $composableBuilder(
    column: $table.appPinHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pinEnabled => $composableBuilder(
    column: $table.pinEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get printerMac => $composableBuilder(
    column: $table.printerMac,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get printerPaperWidth => $composableBuilder(
    column: $table.printerPaperWidth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slipTerms => $composableBuilder(
    column: $table.slipTerms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextOrderNumber => $composableBuilder(
    column: $table.nextOrderNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextCustomerNumber => $composableBuilder(
    column: $table.nextCustomerNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboardingDone => $composableBuilder(
    column: $table.onboardingDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ShopSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShopSettingsTable> {
  $$ShopSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get shopName =>
      $composableBuilder(column: $table.shopName, builder: (column) => column);

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<String> get unitDefault => $composableBuilder(
    column: $table.unitDefault,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailySuitLimit => $composableBuilder(
    column: $table.dailySuitLimit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get profitPinHash => $composableBuilder(
    column: $table.profitPinHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get authPasswordHash => $composableBuilder(
    column: $table.authPasswordHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get appPinHash => $composableBuilder(
    column: $table.appPinHash,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pinEnabled => $composableBuilder(
    column: $table.pinEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get printerMac => $composableBuilder(
    column: $table.printerMac,
    builder: (column) => column,
  );

  GeneratedColumn<int> get printerPaperWidth => $composableBuilder(
    column: $table.printerPaperWidth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get slipTerms =>
      $composableBuilder(column: $table.slipTerms, builder: (column) => column);

  GeneratedColumn<int> get nextOrderNumber => $composableBuilder(
    column: $table.nextOrderNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get nextCustomerNumber => $composableBuilder(
    column: $table.nextCustomerNumber,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get onboardingDone => $composableBuilder(
    column: $table.onboardingDone,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => column,
  );
}

class $$ShopSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShopSettingsTable,
          ShopSetting,
          $$ShopSettingsTableFilterComposer,
          $$ShopSettingsTableOrderingComposer,
          $$ShopSettingsTableAnnotationComposer,
          $$ShopSettingsTableCreateCompanionBuilder,
          $$ShopSettingsTableUpdateCompanionBuilder,
          (
            ShopSetting,
            BaseReferences<_$AppDatabase, $ShopSettingsTable, ShopSetting>,
          ),
          ShopSetting,
          PrefetchHooks Function()
        > {
  $$ShopSettingsTableTableManager(_$AppDatabase db, $ShopSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShopSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShopSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShopSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> shopName = const Value.absent(),
                Value<String> ownerName = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> city = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<String> unitDefault = const Value.absent(),
                Value<int> dailySuitLimit = const Value.absent(),
                Value<String?> profitPinHash = const Value.absent(),
                Value<String?> authPasswordHash = const Value.absent(),
                Value<String?> appPinHash = const Value.absent(),
                Value<bool> pinEnabled = const Value.absent(),
                Value<String?> printerMac = const Value.absent(),
                Value<int> printerPaperWidth = const Value.absent(),
                Value<String> slipTerms = const Value.absent(),
                Value<int> nextOrderNumber = const Value.absent(),
                Value<int> nextCustomerNumber = const Value.absent(),
                Value<bool> onboardingDone = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShopSettingsCompanion(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                shopName: shopName,
                ownerName: ownerName,
                phone: phone,
                address: address,
                city: city,
                language: language,
                currency: currency,
                unitDefault: unitDefault,
                dailySuitLimit: dailySuitLimit,
                profitPinHash: profitPinHash,
                authPasswordHash: authPasswordHash,
                appPinHash: appPinHash,
                pinEnabled: pinEnabled,
                printerMac: printerMac,
                printerPaperWidth: printerPaperWidth,
                slipTerms: slipTerms,
                nextOrderNumber: nextOrderNumber,
                nextCustomerNumber: nextCustomerNumber,
                onboardingDone: onboardingDone,
                lastBackupAt: lastBackupAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> shopName = const Value.absent(),
                Value<String> ownerName = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> city = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<String> unitDefault = const Value.absent(),
                Value<int> dailySuitLimit = const Value.absent(),
                Value<String?> profitPinHash = const Value.absent(),
                Value<String?> authPasswordHash = const Value.absent(),
                Value<String?> appPinHash = const Value.absent(),
                Value<bool> pinEnabled = const Value.absent(),
                Value<String?> printerMac = const Value.absent(),
                Value<int> printerPaperWidth = const Value.absent(),
                Value<String> slipTerms = const Value.absent(),
                Value<int> nextOrderNumber = const Value.absent(),
                Value<int> nextCustomerNumber = const Value.absent(),
                Value<bool> onboardingDone = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShopSettingsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                shopName: shopName,
                ownerName: ownerName,
                phone: phone,
                address: address,
                city: city,
                language: language,
                currency: currency,
                unitDefault: unitDefault,
                dailySuitLimit: dailySuitLimit,
                profitPinHash: profitPinHash,
                authPasswordHash: authPasswordHash,
                appPinHash: appPinHash,
                pinEnabled: pinEnabled,
                printerMac: printerMac,
                printerPaperWidth: printerPaperWidth,
                slipTerms: slipTerms,
                nextOrderNumber: nextOrderNumber,
                nextCustomerNumber: nextCustomerNumber,
                onboardingDone: onboardingDone,
                lastBackupAt: lastBackupAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ShopSettingsTable, ShopSetting>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ShopSettingsTable,
                    ShopSetting
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ShopSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShopSettingsTable,
      ShopSetting,
      $$ShopSettingsTableFilterComposer,
      $$ShopSettingsTableOrderingComposer,
      $$ShopSettingsTableAnnotationComposer,
      $$ShopSettingsTableCreateCompanionBuilder,
      $$ShopSettingsTableUpdateCompanionBuilder,
      (
        ShopSetting,
        BaseReferences<_$AppDatabase, $ShopSettingsTable, ShopSetting>,
      ),
      ShopSetting,
      PrefetchHooks Function()
    >;
typedef $$CustomersTableCreateCompanionBuilder = CustomersCompanion Function({
  Value<String> id,
  Value<DateTime> updatedAt,
  Value<bool> isDeleted,
  required String customCode,
  Value<String?> familyGroupId,
  required String fullName,
  Value<String> phone,
  Value<String> address,
  Value<String?> homeVisitNotes,
  Value<String> habitTag,
  Value<String> gender,
  Value<DateTime?> lastOrderDate,
  Value<String?> notes,
  Value<int> rowid,
});
typedef $$CustomersTableUpdateCompanionBuilder = CustomersCompanion Function({
  Value<String> id,
  Value<DateTime> updatedAt,
  Value<bool> isDeleted,
  Value<String> customCode,
  Value<String?> familyGroupId,
  Value<String> fullName,
  Value<String> phone,
  Value<String> address,
  Value<String?> homeVisitNotes,
  Value<String> habitTag,
  Value<String> gender,
  Value<DateTime?> lastOrderDate,
  Value<String?> notes,
  Value<int> rowid,
});

final class $$CustomersTableReferences
    extends BaseReferences<_$AppDatabase, $CustomersTable, Customer> {
  $$CustomersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $CustomerMeasurementsTable,
    List<CustomerMeasurement>
  >
  _customerMeasurementsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.customerMeasurements,
        aliasName: 'customers__id__customer_measurements__customer_id',
      );

  $$CustomerMeasurementsTableProcessedTableManager
  get customerMeasurementsRefs {
    final manager = $$CustomerMeasurementsTableTableManager(
      $_db,
      $_db.customerMeasurements,
    ).filter((f) => f.customerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _customerMeasurementsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$OrdersTable, List<Order>> _ordersRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.orders,
    aliasName: 'customers__id__orders__customer_id',
  );

  $$OrdersTableProcessedTableManager get ordersRefs {
    final manager = $$OrdersTableTableManager(
      $_db,
      $_db.orders,
    ).filter((f) => f.customerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_ordersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$OrderItemsTable, List<OrderItem>>
  _orderItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.orderItems,
    aliasName: 'customers__id__order_items__customer_id',
  );

  $$OrderItemsTableProcessedTableManager get orderItemsRefs {
    final manager = $$OrderItemsTableTableManager(
      $_db,
      $_db.orderItems,
    ).filter((f) => f.customerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_orderItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PaymentsTable, List<Payment>> _paymentsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.payments,
    aliasName: 'customers__id__payments__customer_id',
  );

  $$PaymentsTableProcessedTableManager get paymentsRefs {
    final manager = $$PaymentsTableTableManager(
      $_db,
      $_db.payments,
    ).filter((f) => f.customerId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_paymentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CustomersTableFilterComposer
    extends Composer<_$AppDatabase, $CustomersTable> {
  $$CustomersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customCode => $composableBuilder(
    column: $table.customCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get familyGroupId => $composableBuilder(
    column: $table.familyGroupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get homeVisitNotes => $composableBuilder(
    column: $table.homeVisitNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get habitTag => $composableBuilder(
    column: $table.habitTag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastOrderDate => $composableBuilder(
    column: $table.lastOrderDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> customerMeasurementsRefs(
    Expression<bool> Function($$CustomerMeasurementsTableFilterComposer f) f,
  ) {
    final $$CustomerMeasurementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customerMeasurements,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomerMeasurementsTableFilterComposer(
            $db: $db,
            $table: $db.customerMeasurements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> ordersRefs(
    Expression<bool> Function($$OrdersTableFilterComposer f) f,
  ) {
    final $$OrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableFilterComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> orderItemsRefs(
    Expression<bool> Function($$OrderItemsTableFilterComposer f) f,
  ) {
    final $$OrderItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableFilterComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> paymentsRefs(
    Expression<bool> Function($$PaymentsTableFilterComposer f) f,
  ) {
    final $$PaymentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentsTableFilterComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CustomersTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomersTable> {
  $$CustomersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customCode => $composableBuilder(
    column: $table.customCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get familyGroupId => $composableBuilder(
    column: $table.familyGroupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get homeVisitNotes => $composableBuilder(
    column: $table.homeVisitNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get habitTag => $composableBuilder(
    column: $table.habitTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastOrderDate => $composableBuilder(
    column: $table.lastOrderDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CustomersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomersTable> {
  $$CustomersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get customCode => $composableBuilder(
    column: $table.customCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get familyGroupId => $composableBuilder(
    column: $table.familyGroupId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get homeVisitNotes => $composableBuilder(
    column: $table.homeVisitNotes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get habitTag =>
      $composableBuilder(column: $table.habitTag, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<DateTime> get lastOrderDate => $composableBuilder(
    column: $table.lastOrderDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  Expression<T> customerMeasurementsRefs<T extends Object>(
    Expression<T> Function($$CustomerMeasurementsTableAnnotationComposer a) f,
  ) {
    final $$CustomerMeasurementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.customerMeasurements,
          getReferencedColumn: (t) => t.customerId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CustomerMeasurementsTableAnnotationComposer(
                $db: $db,
                $table: $db.customerMeasurements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> ordersRefs<T extends Object>(
    Expression<T> Function($$OrdersTableAnnotationComposer a) f,
  ) {
    final $$OrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> orderItemsRefs<T extends Object>(
    Expression<T> Function($$OrderItemsTableAnnotationComposer a) f,
  ) {
    final $$OrderItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> paymentsRefs<T extends Object>(
    Expression<T> Function($$PaymentsTableAnnotationComposer a) f,
  ) {
    final $$PaymentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentsTableAnnotationComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CustomersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomersTable,
          Customer,
          $$CustomersTableFilterComposer,
          $$CustomersTableOrderingComposer,
          $$CustomersTableAnnotationComposer,
          $$CustomersTableCreateCompanionBuilder,
          $$CustomersTableUpdateCompanionBuilder,
          (Customer, $$CustomersTableReferences),
          Customer,
          PrefetchHooks Function({
            bool customerMeasurementsRefs,
            bool ordersRefs,
            bool orderItemsRefs,
            bool paymentsRefs,
          })
        > {
  $$CustomersTableTableManager(_$AppDatabase db, $CustomersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> customCode = const Value.absent(),
                Value<String?> familyGroupId = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String?> homeVisitNotes = const Value.absent(),
                Value<String> habitTag = const Value.absent(),
                Value<String> gender = const Value.absent(),
                Value<DateTime?> lastOrderDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomersCompanion(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                customCode: customCode,
                familyGroupId: familyGroupId,
                fullName: fullName,
                phone: phone,
                address: address,
                homeVisitNotes: homeVisitNotes,
                habitTag: habitTag,
                gender: gender,
                lastOrderDate: lastOrderDate,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String customCode,
                Value<String?> familyGroupId = const Value.absent(),
                required String fullName,
                Value<String> phone = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String?> homeVisitNotes = const Value.absent(),
                Value<String> habitTag = const Value.absent(),
                Value<String> gender = const Value.absent(),
                Value<DateTime?> lastOrderDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomersCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                customCode: customCode,
                familyGroupId: familyGroupId,
                fullName: fullName,
                phone: phone,
                address: address,
                homeVisitNotes: homeVisitNotes,
                habitTag: habitTag,
                gender: gender,
                lastOrderDate: lastOrderDate,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CustomersTable, Customer>(table),
                  $$CustomersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                customerMeasurementsRefs = false,
                ordersRefs = false,
                orderItemsRefs = false,
                paymentsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (customerMeasurementsRefs) db.customerMeasurements,
                    if (ordersRefs) db.orders,
                    if (orderItemsRefs) db.orderItems,
                    if (paymentsRefs) db.payments,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (customerMeasurementsRefs)
                        await $_getPrefetchedDataByColumns<
                          Customer,
                          $CustomersTable,
                          CustomerMeasurement,
                          $CustomerMeasurementsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CustomersTableReferences
                              ._customerMeasurementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CustomersTableReferences(
                                db,
                                table,
                                p0,
                              ).customerMeasurementsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'customer_id',
                          typedResults: items,
                        ),
                      if (ordersRefs)
                        await $_getPrefetchedDataByColumns<
                          Customer,
                          $CustomersTable,
                          Order,
                          $OrdersTable
                        >(
                          currentTable: table,
                          referencedTable: $$CustomersTableReferences
                              ._ordersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CustomersTableReferences(
                                db,
                                table,
                                p0,
                              ).ordersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'customer_id',
                          typedResults: items,
                        ),
                      if (orderItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Customer,
                          $CustomersTable,
                          OrderItem,
                          $OrderItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CustomersTableReferences
                              ._orderItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CustomersTableReferences(
                                db,
                                table,
                                p0,
                              ).orderItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'customer_id',
                          typedResults: items,
                        ),
                      if (paymentsRefs)
                        await $_getPrefetchedDataByColumns<
                          Customer,
                          $CustomersTable,
                          Payment,
                          $PaymentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CustomersTableReferences
                              ._paymentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CustomersTableReferences(
                                db,
                                table,
                                p0,
                              ).paymentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'customer_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CustomersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomersTable,
      Customer,
      $$CustomersTableFilterComposer,
      $$CustomersTableOrderingComposer,
      $$CustomersTableAnnotationComposer,
      $$CustomersTableCreateCompanionBuilder,
      $$CustomersTableUpdateCompanionBuilder,
      (Customer, $$CustomersTableReferences),
      Customer,
      PrefetchHooks Function({
        bool customerMeasurementsRefs,
        bool ordersRefs,
        bool orderItemsRefs,
        bool paymentsRefs,
      })
    >;
typedef $$MeasurementTemplatesTableCreateCompanionBuilder =
    MeasurementTemplatesCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      required String garmentName,
      required String gender,
      required String fieldsJson,
      Value<String> styleOptionsJson,
      Value<bool> isBuiltIn,
      Value<int> rowid,
    });
typedef $$MeasurementTemplatesTableUpdateCompanionBuilder =
    MeasurementTemplatesCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> garmentName,
      Value<String> gender,
      Value<String> fieldsJson,
      Value<String> styleOptionsJson,
      Value<bool> isBuiltIn,
      Value<int> rowid,
    });

final class $$MeasurementTemplatesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MeasurementTemplatesTable,
          MeasurementTemplate
        > {
  $$MeasurementTemplatesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $CustomerMeasurementsTable,
    List<CustomerMeasurement>
  >
  _customerMeasurementsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.customerMeasurements,
        aliasName:
            'measurement_templates__id__customer_measurements__template_id',
      );

  $$CustomerMeasurementsTableProcessedTableManager
  get customerMeasurementsRefs {
    final manager = $$CustomerMeasurementsTableTableManager(
      $_db,
      $_db.customerMeasurements,
    ).filter((f) => f.templateId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _customerMeasurementsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MeasurementTemplatesTableFilterComposer
    extends Composer<_$AppDatabase, $MeasurementTemplatesTable> {
  $$MeasurementTemplatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get garmentName => $composableBuilder(
    column: $table.garmentName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fieldsJson => $composableBuilder(
    column: $table.fieldsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get styleOptionsJson => $composableBuilder(
    column: $table.styleOptionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isBuiltIn => $composableBuilder(
    column: $table.isBuiltIn,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> customerMeasurementsRefs(
    Expression<bool> Function($$CustomerMeasurementsTableFilterComposer f) f,
  ) {
    final $$CustomerMeasurementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customerMeasurements,
      getReferencedColumn: (t) => t.templateId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomerMeasurementsTableFilterComposer(
            $db: $db,
            $table: $db.customerMeasurements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MeasurementTemplatesTableOrderingComposer
    extends Composer<_$AppDatabase, $MeasurementTemplatesTable> {
  $$MeasurementTemplatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get garmentName => $composableBuilder(
    column: $table.garmentName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fieldsJson => $composableBuilder(
    column: $table.fieldsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get styleOptionsJson => $composableBuilder(
    column: $table.styleOptionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isBuiltIn => $composableBuilder(
    column: $table.isBuiltIn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MeasurementTemplatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MeasurementTemplatesTable> {
  $$MeasurementTemplatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get garmentName => $composableBuilder(
    column: $table.garmentName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get fieldsJson => $composableBuilder(
    column: $table.fieldsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get styleOptionsJson => $composableBuilder(
    column: $table.styleOptionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isBuiltIn =>
      $composableBuilder(column: $table.isBuiltIn, builder: (column) => column);

  Expression<T> customerMeasurementsRefs<T extends Object>(
    Expression<T> Function($$CustomerMeasurementsTableAnnotationComposer a) f,
  ) {
    final $$CustomerMeasurementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.customerMeasurements,
          getReferencedColumn: (t) => t.templateId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CustomerMeasurementsTableAnnotationComposer(
                $db: $db,
                $table: $db.customerMeasurements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MeasurementTemplatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MeasurementTemplatesTable,
          MeasurementTemplate,
          $$MeasurementTemplatesTableFilterComposer,
          $$MeasurementTemplatesTableOrderingComposer,
          $$MeasurementTemplatesTableAnnotationComposer,
          $$MeasurementTemplatesTableCreateCompanionBuilder,
          $$MeasurementTemplatesTableUpdateCompanionBuilder,
          (MeasurementTemplate, $$MeasurementTemplatesTableReferences),
          MeasurementTemplate,
          PrefetchHooks Function({bool customerMeasurementsRefs})
        > {
  $$MeasurementTemplatesTableTableManager(
    _$AppDatabase db,
    $MeasurementTemplatesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MeasurementTemplatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MeasurementTemplatesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MeasurementTemplatesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> garmentName = const Value.absent(),
                Value<String> gender = const Value.absent(),
                Value<String> fieldsJson = const Value.absent(),
                Value<String> styleOptionsJson = const Value.absent(),
                Value<bool> isBuiltIn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeasurementTemplatesCompanion(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                garmentName: garmentName,
                gender: gender,
                fieldsJson: fieldsJson,
                styleOptionsJson: styleOptionsJson,
                isBuiltIn: isBuiltIn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String garmentName,
                required String gender,
                required String fieldsJson,
                Value<String> styleOptionsJson = const Value.absent(),
                Value<bool> isBuiltIn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeasurementTemplatesCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                garmentName: garmentName,
                gender: gender,
                fieldsJson: fieldsJson,
                styleOptionsJson: styleOptionsJson,
                isBuiltIn: isBuiltIn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MeasurementTemplatesTable, MeasurementTemplate>(
                    table,
                  ),
                  $$MeasurementTemplatesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({customerMeasurementsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (customerMeasurementsRefs) db.customerMeasurements,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (customerMeasurementsRefs)
                    await $_getPrefetchedDataByColumns<
                      MeasurementTemplate,
                      $MeasurementTemplatesTable,
                      CustomerMeasurement,
                      $CustomerMeasurementsTable
                    >(
                      currentTable: table,
                      referencedTable: $$MeasurementTemplatesTableReferences
                          ._customerMeasurementsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MeasurementTemplatesTableReferences(
                            db,
                            table,
                            p0,
                          ).customerMeasurementsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'template_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MeasurementTemplatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MeasurementTemplatesTable,
      MeasurementTemplate,
      $$MeasurementTemplatesTableFilterComposer,
      $$MeasurementTemplatesTableOrderingComposer,
      $$MeasurementTemplatesTableAnnotationComposer,
      $$MeasurementTemplatesTableCreateCompanionBuilder,
      $$MeasurementTemplatesTableUpdateCompanionBuilder,
      (MeasurementTemplate, $$MeasurementTemplatesTableReferences),
      MeasurementTemplate,
      PrefetchHooks Function({bool customerMeasurementsRefs})
    >;
typedef $$CustomerMeasurementsTableCreateCompanionBuilder =
    CustomerMeasurementsCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      required String customerId,
      required String templateId,
      Value<String> profileLabel,
      Value<String> unit,
      Value<String> valuesJson,
      Value<String> postureFlagsJson,
      Value<String> designChoicesJson,
      Value<double?> fabricGazEstimate,
      Value<bool> isShrunk,
      Value<String?> notes,
      Value<DateTime> recordedAt,
      Value<int> rowid,
    });
typedef $$CustomerMeasurementsTableUpdateCompanionBuilder =
    CustomerMeasurementsCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> customerId,
      Value<String> templateId,
      Value<String> profileLabel,
      Value<String> unit,
      Value<String> valuesJson,
      Value<String> postureFlagsJson,
      Value<String> designChoicesJson,
      Value<double?> fabricGazEstimate,
      Value<bool> isShrunk,
      Value<String?> notes,
      Value<DateTime> recordedAt,
      Value<int> rowid,
    });

final class $$CustomerMeasurementsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CustomerMeasurementsTable,
          CustomerMeasurement
        > {
  $$CustomerMeasurementsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CustomersTable _customerIdTable(_$AppDatabase db) => db.customers
      .createAlias('customer_measurements__customer_id__customers__id');

  $$CustomersTableProcessedTableManager get customerId {
    final $_column = $_itemColumn<String>('customer_id')!;

    final manager = $$CustomersTableTableManager(
      $_db,
      $_db.customers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_customerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MeasurementTemplatesTable _templateIdTable(_$AppDatabase db) =>
      db.measurementTemplates.createAlias(
        'customer_measurements__template_id__measurement_templates__id',
      );

  $$MeasurementTemplatesTableProcessedTableManager get templateId {
    final $_column = $_itemColumn<String>('template_id')!;

    final manager = $$MeasurementTemplatesTableTableManager(
      $_db,
      $_db.measurementTemplates,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_templateIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$OrderItemsTable, List<OrderItem>>
  _orderItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.orderItems,
    aliasName: 'customer_measurements__id__order_items__measurement_id',
  );

  $$OrderItemsTableProcessedTableManager get orderItemsRefs {
    final manager = $$OrderItemsTableTableManager(
      $_db,
      $_db.orderItems,
    ).filter((f) => f.measurementId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_orderItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MediaAttachmentsTable, List<MediaAttachment>>
  _mediaAttachmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mediaAttachments,
    aliasName: 'customer_measurements__id__media_attachments__measurement_id',
  );

  $$MediaAttachmentsTableProcessedTableManager get mediaAttachmentsRefs {
    final manager = $$MediaAttachmentsTableTableManager(
      $_db,
      $_db.mediaAttachments,
    ).filter((f) => f.measurementId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _mediaAttachmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CustomerMeasurementsTableFilterComposer
    extends Composer<_$AppDatabase, $CustomerMeasurementsTable> {
  $$CustomerMeasurementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profileLabel => $composableBuilder(
    column: $table.profileLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valuesJson => $composableBuilder(
    column: $table.valuesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get postureFlagsJson => $composableBuilder(
    column: $table.postureFlagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get designChoicesJson => $composableBuilder(
    column: $table.designChoicesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fabricGazEstimate => $composableBuilder(
    column: $table.fabricGazEstimate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isShrunk => $composableBuilder(
    column: $table.isShrunk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CustomersTableFilterComposer get customerId {
    final $$CustomersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableFilterComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MeasurementTemplatesTableFilterComposer get templateId {
    final $$MeasurementTemplatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateId,
      referencedTable: $db.measurementTemplates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MeasurementTemplatesTableFilterComposer(
            $db: $db,
            $table: $db.measurementTemplates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> orderItemsRefs(
    Expression<bool> Function($$OrderItemsTableFilterComposer f) f,
  ) {
    final $$OrderItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.measurementId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableFilterComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> mediaAttachmentsRefs(
    Expression<bool> Function($$MediaAttachmentsTableFilterComposer f) f,
  ) {
    final $$MediaAttachmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAttachments,
      getReferencedColumn: (t) => t.measurementId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAttachmentsTableFilterComposer(
            $db: $db,
            $table: $db.mediaAttachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CustomerMeasurementsTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomerMeasurementsTable> {
  $$CustomerMeasurementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profileLabel => $composableBuilder(
    column: $table.profileLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valuesJson => $composableBuilder(
    column: $table.valuesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get postureFlagsJson => $composableBuilder(
    column: $table.postureFlagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get designChoicesJson => $composableBuilder(
    column: $table.designChoicesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fabricGazEstimate => $composableBuilder(
    column: $table.fabricGazEstimate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isShrunk => $composableBuilder(
    column: $table.isShrunk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CustomersTableOrderingComposer get customerId {
    final $$CustomersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableOrderingComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MeasurementTemplatesTableOrderingComposer get templateId {
    final $$MeasurementTemplatesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.templateId,
          referencedTable: $db.measurementTemplates,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MeasurementTemplatesTableOrderingComposer(
                $db: $db,
                $table: $db.measurementTemplates,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$CustomerMeasurementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomerMeasurementsTable> {
  $$CustomerMeasurementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get profileLabel => $composableBuilder(
    column: $table.profileLabel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get valuesJson => $composableBuilder(
    column: $table.valuesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get postureFlagsJson => $composableBuilder(
    column: $table.postureFlagsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get designChoicesJson => $composableBuilder(
    column: $table.designChoicesJson,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fabricGazEstimate => $composableBuilder(
    column: $table.fabricGazEstimate,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isShrunk =>
      $composableBuilder(column: $table.isShrunk, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  $$CustomersTableAnnotationComposer get customerId {
    final $$CustomersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableAnnotationComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MeasurementTemplatesTableAnnotationComposer get templateId {
    final $$MeasurementTemplatesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.templateId,
          referencedTable: $db.measurementTemplates,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MeasurementTemplatesTableAnnotationComposer(
                $db: $db,
                $table: $db.measurementTemplates,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> orderItemsRefs<T extends Object>(
    Expression<T> Function($$OrderItemsTableAnnotationComposer a) f,
  ) {
    final $$OrderItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.measurementId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> mediaAttachmentsRefs<T extends Object>(
    Expression<T> Function($$MediaAttachmentsTableAnnotationComposer a) f,
  ) {
    final $$MediaAttachmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAttachments,
      getReferencedColumn: (t) => t.measurementId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAttachmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.mediaAttachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CustomerMeasurementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomerMeasurementsTable,
          CustomerMeasurement,
          $$CustomerMeasurementsTableFilterComposer,
          $$CustomerMeasurementsTableOrderingComposer,
          $$CustomerMeasurementsTableAnnotationComposer,
          $$CustomerMeasurementsTableCreateCompanionBuilder,
          $$CustomerMeasurementsTableUpdateCompanionBuilder,
          (CustomerMeasurement, $$CustomerMeasurementsTableReferences),
          CustomerMeasurement,
          PrefetchHooks Function({
            bool customerId,
            bool templateId,
            bool orderItemsRefs,
            bool mediaAttachmentsRefs,
          })
        > {
  $$CustomerMeasurementsTableTableManager(
    _$AppDatabase db,
    $CustomerMeasurementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomerMeasurementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomerMeasurementsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CustomerMeasurementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> customerId = const Value.absent(),
                Value<String> templateId = const Value.absent(),
                Value<String> profileLabel = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<String> valuesJson = const Value.absent(),
                Value<String> postureFlagsJson = const Value.absent(),
                Value<String> designChoicesJson = const Value.absent(),
                Value<double?> fabricGazEstimate = const Value.absent(),
                Value<bool> isShrunk = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomerMeasurementsCompanion(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                customerId: customerId,
                templateId: templateId,
                profileLabel: profileLabel,
                unit: unit,
                valuesJson: valuesJson,
                postureFlagsJson: postureFlagsJson,
                designChoicesJson: designChoicesJson,
                fabricGazEstimate: fabricGazEstimate,
                isShrunk: isShrunk,
                notes: notes,
                recordedAt: recordedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String customerId,
                required String templateId,
                Value<String> profileLabel = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<String> valuesJson = const Value.absent(),
                Value<String> postureFlagsJson = const Value.absent(),
                Value<String> designChoicesJson = const Value.absent(),
                Value<double?> fabricGazEstimate = const Value.absent(),
                Value<bool> isShrunk = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomerMeasurementsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                customerId: customerId,
                templateId: templateId,
                profileLabel: profileLabel,
                unit: unit,
                valuesJson: valuesJson,
                postureFlagsJson: postureFlagsJson,
                designChoicesJson: designChoicesJson,
                fabricGazEstimate: fabricGazEstimate,
                isShrunk: isShrunk,
                notes: notes,
                recordedAt: recordedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CustomerMeasurementsTable, CustomerMeasurement>(
                    table,
                  ),
                  $$CustomerMeasurementsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                customerId = false,
                templateId = false,
                orderItemsRefs = false,
                mediaAttachmentsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (orderItemsRefs) db.orderItems,
                    if (mediaAttachmentsRefs) db.mediaAttachments,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (customerId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.customerId,
                            referencedTable:
                                $$CustomerMeasurementsTableReferences
                                    ._customerIdTable(db),
                            referencedColumn:
                                $$CustomerMeasurementsTableReferences
                                    ._customerIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (templateId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.templateId,
                            referencedTable:
                                $$CustomerMeasurementsTableReferences
                                    ._templateIdTable(db),
                            referencedColumn:
                                $$CustomerMeasurementsTableReferences
                                    ._templateIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (orderItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          CustomerMeasurement,
                          $CustomerMeasurementsTable,
                          OrderItem,
                          $OrderItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CustomerMeasurementsTableReferences
                              ._orderItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CustomerMeasurementsTableReferences(
                                db,
                                table,
                                p0,
                              ).orderItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'measurement_id',
                          typedResults: items,
                        ),
                      if (mediaAttachmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          CustomerMeasurement,
                          $CustomerMeasurementsTable,
                          MediaAttachment,
                          $MediaAttachmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CustomerMeasurementsTableReferences
                              ._mediaAttachmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CustomerMeasurementsTableReferences(
                                db,
                                table,
                                p0,
                              ).mediaAttachmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'measurement_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CustomerMeasurementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomerMeasurementsTable,
      CustomerMeasurement,
      $$CustomerMeasurementsTableFilterComposer,
      $$CustomerMeasurementsTableOrderingComposer,
      $$CustomerMeasurementsTableAnnotationComposer,
      $$CustomerMeasurementsTableCreateCompanionBuilder,
      $$CustomerMeasurementsTableUpdateCompanionBuilder,
      (CustomerMeasurement, $$CustomerMeasurementsTableReferences),
      CustomerMeasurement,
      PrefetchHooks Function({
        bool customerId,
        bool templateId,
        bool orderItemsRefs,
        bool mediaAttachmentsRefs,
      })
    >;
typedef $$OrdersTableCreateCompanionBuilder = OrdersCompanion Function({
  Value<String> id,
  Value<DateTime> updatedAt,
  Value<bool> isDeleted,
  required String orderNumber,
  required String customerId,
  Value<String> orderType,
  required DateTime bookingDate,
  Value<DateTime?> trialDate,
  required DateTime dueDate,
  Value<bool> isUrgent,
  Value<bool> isHomePickup,
  Value<String> status,
  Value<double> subtotal,
  Value<double> discount,
  Value<double> totalAmount,
  Value<double> paidAmount,
  Value<double> balanceDue,
  Value<String?> notes,
  Value<int> rowid,
});
typedef $$OrdersTableUpdateCompanionBuilder = OrdersCompanion Function({
  Value<String> id,
  Value<DateTime> updatedAt,
  Value<bool> isDeleted,
  Value<String> orderNumber,
  Value<String> customerId,
  Value<String> orderType,
  Value<DateTime> bookingDate,
  Value<DateTime?> trialDate,
  Value<DateTime> dueDate,
  Value<bool> isUrgent,
  Value<bool> isHomePickup,
  Value<String> status,
  Value<double> subtotal,
  Value<double> discount,
  Value<double> totalAmount,
  Value<double> paidAmount,
  Value<double> balanceDue,
  Value<String?> notes,
  Value<int> rowid,
});

final class $$OrdersTableReferences
    extends BaseReferences<_$AppDatabase, $OrdersTable, Order> {
  $$OrdersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CustomersTable _customerIdTable(_$AppDatabase db) =>
      db.customers.createAlias('orders__customer_id__customers__id');

  $$CustomersTableProcessedTableManager get customerId {
    final $_column = $_itemColumn<String>('customer_id')!;

    final manager = $$CustomersTableTableManager(
      $_db,
      $_db.customers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_customerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$OrderItemsTable, List<OrderItem>>
  _orderItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.orderItems,
    aliasName: 'orders__id__order_items__order_id',
  );

  $$OrderItemsTableProcessedTableManager get orderItemsRefs {
    final manager = $$OrderItemsTableTableManager(
      $_db,
      $_db.orderItems,
    ).filter((f) => f.orderId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_orderItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PaymentsTable, List<Payment>> _paymentsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.payments,
    aliasName: 'orders__id__payments__order_id',
  );

  $$PaymentsTableProcessedTableManager get paymentsRefs {
    final manager = $$PaymentsTableTableManager(
      $_db,
      $_db.payments,
    ).filter((f) => f.orderId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_paymentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$OrdersTableFilterComposer
    extends Composer<_$AppDatabase, $OrdersTable> {
  $$OrdersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orderNumber => $composableBuilder(
    column: $table.orderNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orderType => $composableBuilder(
    column: $table.orderType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get bookingDate => $composableBuilder(
    column: $table.bookingDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get trialDate => $composableBuilder(
    column: $table.trialDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUrgent => $composableBuilder(
    column: $table.isUrgent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isHomePickup => $composableBuilder(
    column: $table.isHomePickup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get discount => $composableBuilder(
    column: $table.discount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get balanceDue => $composableBuilder(
    column: $table.balanceDue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$CustomersTableFilterComposer get customerId {
    final $$CustomersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableFilterComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> orderItemsRefs(
    Expression<bool> Function($$OrderItemsTableFilterComposer f) f,
  ) {
    final $$OrderItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.orderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableFilterComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> paymentsRefs(
    Expression<bool> Function($$PaymentsTableFilterComposer f) f,
  ) {
    final $$PaymentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.orderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentsTableFilterComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OrdersTableOrderingComposer
    extends Composer<_$AppDatabase, $OrdersTable> {
  $$OrdersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orderNumber => $composableBuilder(
    column: $table.orderNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orderType => $composableBuilder(
    column: $table.orderType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get bookingDate => $composableBuilder(
    column: $table.bookingDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get trialDate => $composableBuilder(
    column: $table.trialDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUrgent => $composableBuilder(
    column: $table.isUrgent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isHomePickup => $composableBuilder(
    column: $table.isHomePickup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get discount => $composableBuilder(
    column: $table.discount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get balanceDue => $composableBuilder(
    column: $table.balanceDue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$CustomersTableOrderingComposer get customerId {
    final $$CustomersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableOrderingComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrdersTableAnnotationComposer
    extends Composer<_$AppDatabase, $OrdersTable> {
  $$OrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get orderNumber => $composableBuilder(
    column: $table.orderNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get orderType =>
      $composableBuilder(column: $table.orderType, builder: (column) => column);

  GeneratedColumn<DateTime> get bookingDate => $composableBuilder(
    column: $table.bookingDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get trialDate =>
      $composableBuilder(column: $table.trialDate, builder: (column) => column);

  GeneratedColumn<DateTime> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<bool> get isUrgent =>
      $composableBuilder(column: $table.isUrgent, builder: (column) => column);

  GeneratedColumn<bool> get isHomePickup => $composableBuilder(
    column: $table.isHomePickup,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get subtotal =>
      $composableBuilder(column: $table.subtotal, builder: (column) => column);

  GeneratedColumn<double> get discount =>
      $composableBuilder(column: $table.discount, builder: (column) => column);

  GeneratedColumn<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get paidAmount => $composableBuilder(
    column: $table.paidAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get balanceDue => $composableBuilder(
    column: $table.balanceDue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$CustomersTableAnnotationComposer get customerId {
    final $$CustomersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableAnnotationComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> orderItemsRefs<T extends Object>(
    Expression<T> Function($$OrderItemsTableAnnotationComposer a) f,
  ) {
    final $$OrderItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.orderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> paymentsRefs<T extends Object>(
    Expression<T> Function($$PaymentsTableAnnotationComposer a) f,
  ) {
    final $$PaymentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.orderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentsTableAnnotationComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OrdersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OrdersTable,
          Order,
          $$OrdersTableFilterComposer,
          $$OrdersTableOrderingComposer,
          $$OrdersTableAnnotationComposer,
          $$OrdersTableCreateCompanionBuilder,
          $$OrdersTableUpdateCompanionBuilder,
          (Order, $$OrdersTableReferences),
          Order,
          PrefetchHooks Function({
            bool customerId,
            bool orderItemsRefs,
            bool paymentsRefs,
          })
        > {
  $$OrdersTableTableManager(_$AppDatabase db, $OrdersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> orderNumber = const Value.absent(),
                Value<String> customerId = const Value.absent(),
                Value<String> orderType = const Value.absent(),
                Value<DateTime> bookingDate = const Value.absent(),
                Value<DateTime?> trialDate = const Value.absent(),
                Value<DateTime> dueDate = const Value.absent(),
                Value<bool> isUrgent = const Value.absent(),
                Value<bool> isHomePickup = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<double> subtotal = const Value.absent(),
                Value<double> discount = const Value.absent(),
                Value<double> totalAmount = const Value.absent(),
                Value<double> paidAmount = const Value.absent(),
                Value<double> balanceDue = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrdersCompanion(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                orderNumber: orderNumber,
                customerId: customerId,
                orderType: orderType,
                bookingDate: bookingDate,
                trialDate: trialDate,
                dueDate: dueDate,
                isUrgent: isUrgent,
                isHomePickup: isHomePickup,
                status: status,
                subtotal: subtotal,
                discount: discount,
                totalAmount: totalAmount,
                paidAmount: paidAmount,
                balanceDue: balanceDue,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String orderNumber,
                required String customerId,
                Value<String> orderType = const Value.absent(),
                required DateTime bookingDate,
                Value<DateTime?> trialDate = const Value.absent(),
                required DateTime dueDate,
                Value<bool> isUrgent = const Value.absent(),
                Value<bool> isHomePickup = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<double> subtotal = const Value.absent(),
                Value<double> discount = const Value.absent(),
                Value<double> totalAmount = const Value.absent(),
                Value<double> paidAmount = const Value.absent(),
                Value<double> balanceDue = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrdersCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                orderNumber: orderNumber,
                customerId: customerId,
                orderType: orderType,
                bookingDate: bookingDate,
                trialDate: trialDate,
                dueDate: dueDate,
                isUrgent: isUrgent,
                isHomePickup: isHomePickup,
                status: status,
                subtotal: subtotal,
                discount: discount,
                totalAmount: totalAmount,
                paidAmount: paidAmount,
                balanceDue: balanceDue,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OrdersTable, Order>(table),
                  $$OrdersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                customerId = false,
                orderItemsRefs = false,
                paymentsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (orderItemsRefs) db.orderItems,
                    if (paymentsRefs) db.payments,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (customerId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.customerId,
                            referencedTable: $$OrdersTableReferences
                                ._customerIdTable(db),
                            referencedColumn: $$OrdersTableReferences
                                ._customerIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (orderItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Order,
                          $OrdersTable,
                          OrderItem,
                          $OrderItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$OrdersTableReferences
                              ._orderItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OrdersTableReferences(
                                db,
                                table,
                                p0,
                              ).orderItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'order_id',
                          typedResults: items,
                        ),
                      if (paymentsRefs)
                        await $_getPrefetchedDataByColumns<
                          Order,
                          $OrdersTable,
                          Payment,
                          $PaymentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$OrdersTableReferences
                              ._paymentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OrdersTableReferences(
                                db,
                                table,
                                p0,
                              ).paymentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'order_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$OrdersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OrdersTable,
      Order,
      $$OrdersTableFilterComposer,
      $$OrdersTableOrderingComposer,
      $$OrdersTableAnnotationComposer,
      $$OrdersTableCreateCompanionBuilder,
      $$OrdersTableUpdateCompanionBuilder,
      (Order, $$OrdersTableReferences),
      Order,
      PrefetchHooks Function({
        bool customerId,
        bool orderItemsRefs,
        bool paymentsRefs,
      })
    >;
typedef $$OrderItemsTableCreateCompanionBuilder = OrderItemsCompanion Function({
  Value<String> id,
  Value<DateTime> updatedAt,
  Value<bool> isDeleted,
  required String orderId,
  required String customerId,
  Value<String?> measurementId,
  required String garmentName,
  Value<int> quantity,
  Value<double> unitPrice,
  Value<String> fabricTagCode,
  Value<String> cutPieceStatus,
  Value<String?> rackNumber,
  Value<String> itemStatus,
  Value<String?> alterationNote,
  Value<DateTime?> readyAt,
  Value<DateTime?> deliveredAt,
  Value<String?> specialNotes,
  Value<int> rowid,
});
typedef $$OrderItemsTableUpdateCompanionBuilder = OrderItemsCompanion Function({
  Value<String> id,
  Value<DateTime> updatedAt,
  Value<bool> isDeleted,
  Value<String> orderId,
  Value<String> customerId,
  Value<String?> measurementId,
  Value<String> garmentName,
  Value<int> quantity,
  Value<double> unitPrice,
  Value<String> fabricTagCode,
  Value<String> cutPieceStatus,
  Value<String?> rackNumber,
  Value<String> itemStatus,
  Value<String?> alterationNote,
  Value<DateTime?> readyAt,
  Value<DateTime?> deliveredAt,
  Value<String?> specialNotes,
  Value<int> rowid,
});

final class $$OrderItemsTableReferences
    extends BaseReferences<_$AppDatabase, $OrderItemsTable, OrderItem> {
  $$OrderItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OrdersTable _orderIdTable(_$AppDatabase db) =>
      db.orders.createAlias('order_items__order_id__orders__id');

  $$OrdersTableProcessedTableManager get orderId {
    final $_column = $_itemColumn<String>('order_id')!;

    final manager = $$OrdersTableTableManager(
      $_db,
      $_db.orders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CustomersTable _customerIdTable(_$AppDatabase db) =>
      db.customers.createAlias('order_items__customer_id__customers__id');

  $$CustomersTableProcessedTableManager get customerId {
    final $_column = $_itemColumn<String>('customer_id')!;

    final manager = $$CustomersTableTableManager(
      $_db,
      $_db.customers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_customerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CustomerMeasurementsTable _measurementIdTable(_$AppDatabase db) => db
      .customerMeasurements
      .createAlias('order_items__measurement_id__customer_measurements__id');

  $$CustomerMeasurementsTableProcessedTableManager? get measurementId {
    final $_column = $_itemColumn<String>('measurement_id');
    if ($_column == null) return null;
    final manager = $$CustomerMeasurementsTableTableManager(
      $_db,
      $_db.customerMeasurements,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_measurementIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MediaAttachmentsTable, List<MediaAttachment>>
  _mediaAttachmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mediaAttachments,
    aliasName: 'order_items__id__media_attachments__order_item_id',
  );

  $$MediaAttachmentsTableProcessedTableManager get mediaAttachmentsRefs {
    final manager = $$MediaAttachmentsTableTableManager(
      $_db,
      $_db.mediaAttachments,
    ).filter((f) => f.orderItemId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _mediaAttachmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$OrderItemAddonsTable, List<OrderItemAddon>>
  _orderItemAddonsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.orderItemAddons,
    aliasName: 'order_items__id__order_item_addons__order_item_id',
  );

  $$OrderItemAddonsTableProcessedTableManager get orderItemAddonsRefs {
    final manager = $$OrderItemAddonsTableTableManager(
      $_db,
      $_db.orderItemAddons,
    ).filter((f) => f.orderItemId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _orderItemAddonsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$KarigarAssignmentsTable, List<KarigarAssignment>>
  _karigarAssignmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.karigarAssignments,
        aliasName: 'order_items__id__karigar_assignments__order_item_id',
      );

  $$KarigarAssignmentsTableProcessedTableManager get karigarAssignmentsRefs {
    final manager = $$KarigarAssignmentsTableTableManager(
      $_db,
      $_db.karigarAssignments,
    ).filter((f) => f.orderItemId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _karigarAssignmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$OrderItemsTableFilterComposer
    extends Composer<_$AppDatabase, $OrderItemsTable> {
  $$OrderItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get garmentName => $composableBuilder(
    column: $table.garmentName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get unitPrice => $composableBuilder(
    column: $table.unitPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fabricTagCode => $composableBuilder(
    column: $table.fabricTagCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cutPieceStatus => $composableBuilder(
    column: $table.cutPieceStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rackNumber => $composableBuilder(
    column: $table.rackNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemStatus => $composableBuilder(
    column: $table.itemStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alterationNote => $composableBuilder(
    column: $table.alterationNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get readyAt => $composableBuilder(
    column: $table.readyAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deliveredAt => $composableBuilder(
    column: $table.deliveredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get specialNotes => $composableBuilder(
    column: $table.specialNotes,
    builder: (column) => ColumnFilters(column),
  );

  $$OrdersTableFilterComposer get orderId {
    final $$OrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableFilterComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomersTableFilterComposer get customerId {
    final $$CustomersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableFilterComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomerMeasurementsTableFilterComposer get measurementId {
    final $$CustomerMeasurementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.measurementId,
      referencedTable: $db.customerMeasurements,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomerMeasurementsTableFilterComposer(
            $db: $db,
            $table: $db.customerMeasurements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> mediaAttachmentsRefs(
    Expression<bool> Function($$MediaAttachmentsTableFilterComposer f) f,
  ) {
    final $$MediaAttachmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAttachments,
      getReferencedColumn: (t) => t.orderItemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAttachmentsTableFilterComposer(
            $db: $db,
            $table: $db.mediaAttachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> orderItemAddonsRefs(
    Expression<bool> Function($$OrderItemAddonsTableFilterComposer f) f,
  ) {
    final $$OrderItemAddonsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderItemAddons,
      getReferencedColumn: (t) => t.orderItemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemAddonsTableFilterComposer(
            $db: $db,
            $table: $db.orderItemAddons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> karigarAssignmentsRefs(
    Expression<bool> Function($$KarigarAssignmentsTableFilterComposer f) f,
  ) {
    final $$KarigarAssignmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.karigarAssignments,
      getReferencedColumn: (t) => t.orderItemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KarigarAssignmentsTableFilterComposer(
            $db: $db,
            $table: $db.karigarAssignments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OrderItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $OrderItemsTable> {
  $$OrderItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get garmentName => $composableBuilder(
    column: $table.garmentName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get unitPrice => $composableBuilder(
    column: $table.unitPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fabricTagCode => $composableBuilder(
    column: $table.fabricTagCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cutPieceStatus => $composableBuilder(
    column: $table.cutPieceStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rackNumber => $composableBuilder(
    column: $table.rackNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemStatus => $composableBuilder(
    column: $table.itemStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alterationNote => $composableBuilder(
    column: $table.alterationNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get readyAt => $composableBuilder(
    column: $table.readyAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deliveredAt => $composableBuilder(
    column: $table.deliveredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get specialNotes => $composableBuilder(
    column: $table.specialNotes,
    builder: (column) => ColumnOrderings(column),
  );

  $$OrdersTableOrderingComposer get orderId {
    final $$OrdersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableOrderingComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomersTableOrderingComposer get customerId {
    final $$CustomersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableOrderingComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomerMeasurementsTableOrderingComposer get measurementId {
    final $$CustomerMeasurementsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.measurementId,
          referencedTable: $db.customerMeasurements,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CustomerMeasurementsTableOrderingComposer(
                $db: $db,
                $table: $db.customerMeasurements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$OrderItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OrderItemsTable> {
  $$OrderItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get garmentName => $composableBuilder(
    column: $table.garmentName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<double> get unitPrice =>
      $composableBuilder(column: $table.unitPrice, builder: (column) => column);

  GeneratedColumn<String> get fabricTagCode => $composableBuilder(
    column: $table.fabricTagCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cutPieceStatus => $composableBuilder(
    column: $table.cutPieceStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rackNumber => $composableBuilder(
    column: $table.rackNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemStatus => $composableBuilder(
    column: $table.itemStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get alterationNote => $composableBuilder(
    column: $table.alterationNote,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get readyAt =>
      $composableBuilder(column: $table.readyAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deliveredAt => $composableBuilder(
    column: $table.deliveredAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get specialNotes => $composableBuilder(
    column: $table.specialNotes,
    builder: (column) => column,
  );

  $$OrdersTableAnnotationComposer get orderId {
    final $$OrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomersTableAnnotationComposer get customerId {
    final $$CustomersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableAnnotationComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomerMeasurementsTableAnnotationComposer get measurementId {
    final $$CustomerMeasurementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.measurementId,
          referencedTable: $db.customerMeasurements,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CustomerMeasurementsTableAnnotationComposer(
                $db: $db,
                $table: $db.customerMeasurements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> mediaAttachmentsRefs<T extends Object>(
    Expression<T> Function($$MediaAttachmentsTableAnnotationComposer a) f,
  ) {
    final $$MediaAttachmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAttachments,
      getReferencedColumn: (t) => t.orderItemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAttachmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.mediaAttachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> orderItemAddonsRefs<T extends Object>(
    Expression<T> Function($$OrderItemAddonsTableAnnotationComposer a) f,
  ) {
    final $$OrderItemAddonsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderItemAddons,
      getReferencedColumn: (t) => t.orderItemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemAddonsTableAnnotationComposer(
            $db: $db,
            $table: $db.orderItemAddons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> karigarAssignmentsRefs<T extends Object>(
    Expression<T> Function($$KarigarAssignmentsTableAnnotationComposer a) f,
  ) {
    final $$KarigarAssignmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.karigarAssignments,
          getReferencedColumn: (t) => t.orderItemId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$KarigarAssignmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.karigarAssignments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$OrderItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OrderItemsTable,
          OrderItem,
          $$OrderItemsTableFilterComposer,
          $$OrderItemsTableOrderingComposer,
          $$OrderItemsTableAnnotationComposer,
          $$OrderItemsTableCreateCompanionBuilder,
          $$OrderItemsTableUpdateCompanionBuilder,
          (OrderItem, $$OrderItemsTableReferences),
          OrderItem,
          PrefetchHooks Function({
            bool orderId,
            bool customerId,
            bool measurementId,
            bool mediaAttachmentsRefs,
            bool orderItemAddonsRefs,
            bool karigarAssignmentsRefs,
          })
        > {
  $$OrderItemsTableTableManager(_$AppDatabase db, $OrderItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrderItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrderItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrderItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> orderId = const Value.absent(),
                Value<String> customerId = const Value.absent(),
                Value<String?> measurementId = const Value.absent(),
                Value<String> garmentName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<double> unitPrice = const Value.absent(),
                Value<String> fabricTagCode = const Value.absent(),
                Value<String> cutPieceStatus = const Value.absent(),
                Value<String?> rackNumber = const Value.absent(),
                Value<String> itemStatus = const Value.absent(),
                Value<String?> alterationNote = const Value.absent(),
                Value<DateTime?> readyAt = const Value.absent(),
                Value<DateTime?> deliveredAt = const Value.absent(),
                Value<String?> specialNotes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrderItemsCompanion(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                orderId: orderId,
                customerId: customerId,
                measurementId: measurementId,
                garmentName: garmentName,
                quantity: quantity,
                unitPrice: unitPrice,
                fabricTagCode: fabricTagCode,
                cutPieceStatus: cutPieceStatus,
                rackNumber: rackNumber,
                itemStatus: itemStatus,
                alterationNote: alterationNote,
                readyAt: readyAt,
                deliveredAt: deliveredAt,
                specialNotes: specialNotes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String orderId,
                required String customerId,
                Value<String?> measurementId = const Value.absent(),
                required String garmentName,
                Value<int> quantity = const Value.absent(),
                Value<double> unitPrice = const Value.absent(),
                Value<String> fabricTagCode = const Value.absent(),
                Value<String> cutPieceStatus = const Value.absent(),
                Value<String?> rackNumber = const Value.absent(),
                Value<String> itemStatus = const Value.absent(),
                Value<String?> alterationNote = const Value.absent(),
                Value<DateTime?> readyAt = const Value.absent(),
                Value<DateTime?> deliveredAt = const Value.absent(),
                Value<String?> specialNotes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrderItemsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                orderId: orderId,
                customerId: customerId,
                measurementId: measurementId,
                garmentName: garmentName,
                quantity: quantity,
                unitPrice: unitPrice,
                fabricTagCode: fabricTagCode,
                cutPieceStatus: cutPieceStatus,
                rackNumber: rackNumber,
                itemStatus: itemStatus,
                alterationNote: alterationNote,
                readyAt: readyAt,
                deliveredAt: deliveredAt,
                specialNotes: specialNotes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OrderItemsTable, OrderItem>(table),
                  $$OrderItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                orderId = false,
                customerId = false,
                measurementId = false,
                mediaAttachmentsRefs = false,
                orderItemAddonsRefs = false,
                karigarAssignmentsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (mediaAttachmentsRefs) db.mediaAttachments,
                    if (orderItemAddonsRefs) db.orderItemAddons,
                    if (karigarAssignmentsRefs) db.karigarAssignments,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (orderId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.orderId,
                            referencedTable: $$OrderItemsTableReferences
                                ._orderIdTable(db),
                            referencedColumn: $$OrderItemsTableReferences
                                ._orderIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (customerId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.customerId,
                            referencedTable: $$OrderItemsTableReferences
                                ._customerIdTable(db),
                            referencedColumn: $$OrderItemsTableReferences
                                ._customerIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (measurementId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.measurementId,
                            referencedTable: $$OrderItemsTableReferences
                                ._measurementIdTable(db),
                            referencedColumn: $$OrderItemsTableReferences
                                ._measurementIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (mediaAttachmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          OrderItem,
                          $OrderItemsTable,
                          MediaAttachment,
                          $MediaAttachmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$OrderItemsTableReferences
                              ._mediaAttachmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OrderItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).mediaAttachmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'order_item_id',
                          typedResults: items,
                        ),
                      if (orderItemAddonsRefs)
                        await $_getPrefetchedDataByColumns<
                          OrderItem,
                          $OrderItemsTable,
                          OrderItemAddon,
                          $OrderItemAddonsTable
                        >(
                          currentTable: table,
                          referencedTable: $$OrderItemsTableReferences
                              ._orderItemAddonsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OrderItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).orderItemAddonsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'order_item_id',
                          typedResults: items,
                        ),
                      if (karigarAssignmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          OrderItem,
                          $OrderItemsTable,
                          KarigarAssignment,
                          $KarigarAssignmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$OrderItemsTableReferences
                              ._karigarAssignmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$OrderItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).karigarAssignmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'order_item_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$OrderItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OrderItemsTable,
      OrderItem,
      $$OrderItemsTableFilterComposer,
      $$OrderItemsTableOrderingComposer,
      $$OrderItemsTableAnnotationComposer,
      $$OrderItemsTableCreateCompanionBuilder,
      $$OrderItemsTableUpdateCompanionBuilder,
      (OrderItem, $$OrderItemsTableReferences),
      OrderItem,
      PrefetchHooks Function({
        bool orderId,
        bool customerId,
        bool measurementId,
        bool mediaAttachmentsRefs,
        bool orderItemAddonsRefs,
        bool karigarAssignmentsRefs,
      })
    >;
typedef $$PaymentsTableCreateCompanionBuilder = PaymentsCompanion Function({
  Value<String> id,
  Value<DateTime> updatedAt,
  Value<bool> isDeleted,
  required String orderId,
  required String customerId,
  required double amount,
  Value<String> method,
  Value<String> type,
  Value<String?> screenshotPath,
  Value<String?> note,
  Value<DateTime> paidAt,
  Value<int> rowid,
});
typedef $$PaymentsTableUpdateCompanionBuilder = PaymentsCompanion Function({
  Value<String> id,
  Value<DateTime> updatedAt,
  Value<bool> isDeleted,
  Value<String> orderId,
  Value<String> customerId,
  Value<double> amount,
  Value<String> method,
  Value<String> type,
  Value<String?> screenshotPath,
  Value<String?> note,
  Value<DateTime> paidAt,
  Value<int> rowid,
});

final class $$PaymentsTableReferences
    extends BaseReferences<_$AppDatabase, $PaymentsTable, Payment> {
  $$PaymentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OrdersTable _orderIdTable(_$AppDatabase db) =>
      db.orders.createAlias('payments__order_id__orders__id');

  $$OrdersTableProcessedTableManager get orderId {
    final $_column = $_itemColumn<String>('order_id')!;

    final manager = $$OrdersTableTableManager(
      $_db,
      $_db.orders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CustomersTable _customerIdTable(_$AppDatabase db) =>
      db.customers.createAlias('payments__customer_id__customers__id');

  $$CustomersTableProcessedTableManager get customerId {
    final $_column = $_itemColumn<String>('customer_id')!;

    final manager = $$CustomersTableTableManager(
      $_db,
      $_db.customers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_customerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MediaAttachmentsTable, List<MediaAttachment>>
  _mediaAttachmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mediaAttachments,
    aliasName: 'payments__id__media_attachments__payment_id',
  );

  $$MediaAttachmentsTableProcessedTableManager get mediaAttachmentsRefs {
    final manager = $$MediaAttachmentsTableTableManager(
      $_db,
      $_db.mediaAttachments,
    ).filter((f) => f.paymentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _mediaAttachmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PaymentsTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get screenshotPath => $composableBuilder(
    column: $table.screenshotPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnFilters(column),
  );

  $$OrdersTableFilterComposer get orderId {
    final $$OrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableFilterComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomersTableFilterComposer get customerId {
    final $$CustomersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableFilterComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> mediaAttachmentsRefs(
    Expression<bool> Function($$MediaAttachmentsTableFilterComposer f) f,
  ) {
    final $$MediaAttachmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAttachments,
      getReferencedColumn: (t) => t.paymentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAttachmentsTableFilterComposer(
            $db: $db,
            $table: $db.mediaAttachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PaymentsTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get screenshotPath => $composableBuilder(
    column: $table.screenshotPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$OrdersTableOrderingComposer get orderId {
    final $$OrdersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableOrderingComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomersTableOrderingComposer get customerId {
    final $$CustomersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableOrderingComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PaymentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get method =>
      $composableBuilder(column: $table.method, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get screenshotPath => $composableBuilder(
    column: $table.screenshotPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get paidAt =>
      $composableBuilder(column: $table.paidAt, builder: (column) => column);

  $$OrdersTableAnnotationComposer get orderId {
    final $$OrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CustomersTableAnnotationComposer get customerId {
    final $$CustomersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableAnnotationComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> mediaAttachmentsRefs<T extends Object>(
    Expression<T> Function($$MediaAttachmentsTableAnnotationComposer a) f,
  ) {
    final $$MediaAttachmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mediaAttachments,
      getReferencedColumn: (t) => t.paymentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MediaAttachmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.mediaAttachments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PaymentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaymentsTable,
          Payment,
          $$PaymentsTableFilterComposer,
          $$PaymentsTableOrderingComposer,
          $$PaymentsTableAnnotationComposer,
          $$PaymentsTableCreateCompanionBuilder,
          $$PaymentsTableUpdateCompanionBuilder,
          (Payment, $$PaymentsTableReferences),
          Payment,
          PrefetchHooks Function({
            bool orderId,
            bool customerId,
            bool mediaAttachmentsRefs,
          })
        > {
  $$PaymentsTableTableManager(_$AppDatabase db, $PaymentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaymentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaymentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaymentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> orderId = const Value.absent(),
                Value<String> customerId = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> method = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> screenshotPath = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> paidAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PaymentsCompanion(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                orderId: orderId,
                customerId: customerId,
                amount: amount,
                method: method,
                type: type,
                screenshotPath: screenshotPath,
                note: note,
                paidAt: paidAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String orderId,
                required String customerId,
                required double amount,
                Value<String> method = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> screenshotPath = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> paidAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PaymentsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                orderId: orderId,
                customerId: customerId,
                amount: amount,
                method: method,
                type: type,
                screenshotPath: screenshotPath,
                note: note,
                paidAt: paidAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PaymentsTable, Payment>(table),
                  $$PaymentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                orderId = false,
                customerId = false,
                mediaAttachmentsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (mediaAttachmentsRefs) db.mediaAttachments,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (orderId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.orderId,
                            referencedTable: $$PaymentsTableReferences
                                ._orderIdTable(db),
                            referencedColumn: $$PaymentsTableReferences
                                ._orderIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (customerId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.customerId,
                            referencedTable: $$PaymentsTableReferences
                                ._customerIdTable(db),
                            referencedColumn: $$PaymentsTableReferences
                                ._customerIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (mediaAttachmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          Payment,
                          $PaymentsTable,
                          MediaAttachment,
                          $MediaAttachmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PaymentsTableReferences
                              ._mediaAttachmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PaymentsTableReferences(
                                db,
                                table,
                                p0,
                              ).mediaAttachmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'payment_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PaymentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaymentsTable,
      Payment,
      $$PaymentsTableFilterComposer,
      $$PaymentsTableOrderingComposer,
      $$PaymentsTableAnnotationComposer,
      $$PaymentsTableCreateCompanionBuilder,
      $$PaymentsTableUpdateCompanionBuilder,
      (Payment, $$PaymentsTableReferences),
      Payment,
      PrefetchHooks Function({
        bool orderId,
        bool customerId,
        bool mediaAttachmentsRefs,
      })
    >;
typedef $$MediaAttachmentsTableCreateCompanionBuilder =
    MediaAttachmentsCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String?> measurementId,
      Value<String?> orderItemId,
      Value<String?> paymentId,
      required String type,
      required String relativePath,
      Value<int?> durationSec,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$MediaAttachmentsTableUpdateCompanionBuilder =
    MediaAttachmentsCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String?> measurementId,
      Value<String?> orderItemId,
      Value<String?> paymentId,
      Value<String> type,
      Value<String> relativePath,
      Value<int?> durationSec,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$MediaAttachmentsTableReferences
    extends
        BaseReferences<_$AppDatabase, $MediaAttachmentsTable, MediaAttachment> {
  $$MediaAttachmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CustomerMeasurementsTable _measurementIdTable(_$AppDatabase db) =>
      db.customerMeasurements.createAlias(
        'media_attachments__measurement_id__customer_measurements__id',
      );

  $$CustomerMeasurementsTableProcessedTableManager? get measurementId {
    final $_column = $_itemColumn<String>('measurement_id');
    if ($_column == null) return null;
    final manager = $$CustomerMeasurementsTableTableManager(
      $_db,
      $_db.customerMeasurements,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_measurementIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $OrderItemsTable _orderItemIdTable(_$AppDatabase db) => db.orderItems
      .createAlias('media_attachments__order_item_id__order_items__id');

  $$OrderItemsTableProcessedTableManager? get orderItemId {
    final $_column = $_itemColumn<String>('order_item_id');
    if ($_column == null) return null;
    final manager = $$OrderItemsTableTableManager(
      $_db,
      $_db.orderItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orderItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PaymentsTable _paymentIdTable(_$AppDatabase db) =>
      db.payments.createAlias('media_attachments__payment_id__payments__id');

  $$PaymentsTableProcessedTableManager? get paymentId {
    final $_column = $_itemColumn<String>('payment_id');
    if ($_column == null) return null;
    final manager = $$PaymentsTableTableManager(
      $_db,
      $_db.payments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_paymentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MediaAttachmentsTableFilterComposer
    extends Composer<_$AppDatabase, $MediaAttachmentsTable> {
  $$MediaAttachmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CustomerMeasurementsTableFilterComposer get measurementId {
    final $$CustomerMeasurementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.measurementId,
      referencedTable: $db.customerMeasurements,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomerMeasurementsTableFilterComposer(
            $db: $db,
            $table: $db.customerMeasurements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrderItemsTableFilterComposer get orderItemId {
    final $$OrderItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderItemId,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableFilterComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PaymentsTableFilterComposer get paymentId {
    final $$PaymentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.paymentId,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentsTableFilterComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MediaAttachmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $MediaAttachmentsTable> {
  $$MediaAttachmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CustomerMeasurementsTableOrderingComposer get measurementId {
    final $$CustomerMeasurementsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.measurementId,
          referencedTable: $db.customerMeasurements,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CustomerMeasurementsTableOrderingComposer(
                $db: $db,
                $table: $db.customerMeasurements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$OrderItemsTableOrderingComposer get orderItemId {
    final $$OrderItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderItemId,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableOrderingComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PaymentsTableOrderingComposer get paymentId {
    final $$PaymentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.paymentId,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentsTableOrderingComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MediaAttachmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MediaAttachmentsTable> {
  $$MediaAttachmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get relativePath => $composableBuilder(
    column: $table.relativePath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CustomerMeasurementsTableAnnotationComposer get measurementId {
    final $$CustomerMeasurementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.measurementId,
          referencedTable: $db.customerMeasurements,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CustomerMeasurementsTableAnnotationComposer(
                $db: $db,
                $table: $db.customerMeasurements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$OrderItemsTableAnnotationComposer get orderItemId {
    final $$OrderItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderItemId,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PaymentsTableAnnotationComposer get paymentId {
    final $$PaymentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.paymentId,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentsTableAnnotationComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MediaAttachmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MediaAttachmentsTable,
          MediaAttachment,
          $$MediaAttachmentsTableFilterComposer,
          $$MediaAttachmentsTableOrderingComposer,
          $$MediaAttachmentsTableAnnotationComposer,
          $$MediaAttachmentsTableCreateCompanionBuilder,
          $$MediaAttachmentsTableUpdateCompanionBuilder,
          (MediaAttachment, $$MediaAttachmentsTableReferences),
          MediaAttachment,
          PrefetchHooks Function({
            bool measurementId,
            bool orderItemId,
            bool paymentId,
          })
        > {
  $$MediaAttachmentsTableTableManager(
    _$AppDatabase db,
    $MediaAttachmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MediaAttachmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MediaAttachmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MediaAttachmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> measurementId = const Value.absent(),
                Value<String?> orderItemId = const Value.absent(),
                Value<String?> paymentId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> relativePath = const Value.absent(),
                Value<int?> durationSec = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MediaAttachmentsCompanion(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                measurementId: measurementId,
                orderItemId: orderItemId,
                paymentId: paymentId,
                type: type,
                relativePath: relativePath,
                durationSec: durationSec,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> measurementId = const Value.absent(),
                Value<String?> orderItemId = const Value.absent(),
                Value<String?> paymentId = const Value.absent(),
                required String type,
                required String relativePath,
                Value<int?> durationSec = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MediaAttachmentsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                measurementId: measurementId,
                orderItemId: orderItemId,
                paymentId: paymentId,
                type: type,
                relativePath: relativePath,
                durationSec: durationSec,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MediaAttachmentsTable, MediaAttachment>(table),
                  $$MediaAttachmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                measurementId = false,
                orderItemId = false,
                paymentId = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (measurementId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.measurementId,
                            referencedTable: $$MediaAttachmentsTableReferences
                                ._measurementIdTable(db),
                            referencedColumn: $$MediaAttachmentsTableReferences
                                ._measurementIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (orderItemId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.orderItemId,
                            referencedTable: $$MediaAttachmentsTableReferences
                                ._orderItemIdTable(db),
                            referencedColumn: $$MediaAttachmentsTableReferences
                                ._orderItemIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (paymentId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.paymentId,
                            referencedTable: $$MediaAttachmentsTableReferences
                                ._paymentIdTable(db),
                            referencedColumn: $$MediaAttachmentsTableReferences
                                ._paymentIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$MediaAttachmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MediaAttachmentsTable,
      MediaAttachment,
      $$MediaAttachmentsTableFilterComposer,
      $$MediaAttachmentsTableOrderingComposer,
      $$MediaAttachmentsTableAnnotationComposer,
      $$MediaAttachmentsTableCreateCompanionBuilder,
      $$MediaAttachmentsTableUpdateCompanionBuilder,
      (MediaAttachment, $$MediaAttachmentsTableReferences),
      MediaAttachment,
      PrefetchHooks Function({
        bool measurementId,
        bool orderItemId,
        bool paymentId,
      })
    >;
typedef $$InventoryItemsTableCreateCompanionBuilder =
    InventoryItemsCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      required String name,
      required String category,
      Value<double> stockQty,
      Value<String> unit,
      Value<double> costPrice,
      Value<double> salePrice,
      Value<double> lowStockThreshold,
      Value<int> rowid,
    });
typedef $$InventoryItemsTableUpdateCompanionBuilder =
    InventoryItemsCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> name,
      Value<String> category,
      Value<double> stockQty,
      Value<String> unit,
      Value<double> costPrice,
      Value<double> salePrice,
      Value<double> lowStockThreshold,
      Value<int> rowid,
    });

final class $$InventoryItemsTableReferences
    extends BaseReferences<_$AppDatabase, $InventoryItemsTable, InventoryItem> {
  $$InventoryItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$OrderItemAddonsTable, List<OrderItemAddon>>
  _orderItemAddonsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.orderItemAddons,
    aliasName: 'inventory_items__id__order_item_addons__inventory_item_id',
  );

  $$OrderItemAddonsTableProcessedTableManager get orderItemAddonsRefs {
    final manager =
        $$OrderItemAddonsTableTableManager($_db, $_db.orderItemAddons).filter(
          (f) => f.inventoryItemId.id.sqlEquals($_itemColumn<String>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _orderItemAddonsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$InventoryItemsTableFilterComposer
    extends Composer<_$AppDatabase, $InventoryItemsTable> {
  $$InventoryItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get stockQty => $composableBuilder(
    column: $table.stockQty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get costPrice => $composableBuilder(
    column: $table.costPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get salePrice => $composableBuilder(
    column: $table.salePrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lowStockThreshold => $composableBuilder(
    column: $table.lowStockThreshold,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> orderItemAddonsRefs(
    Expression<bool> Function($$OrderItemAddonsTableFilterComposer f) f,
  ) {
    final $$OrderItemAddonsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderItemAddons,
      getReferencedColumn: (t) => t.inventoryItemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemAddonsTableFilterComposer(
            $db: $db,
            $table: $db.orderItemAddons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$InventoryItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $InventoryItemsTable> {
  $$InventoryItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get stockQty => $composableBuilder(
    column: $table.stockQty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get costPrice => $composableBuilder(
    column: $table.costPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get salePrice => $composableBuilder(
    column: $table.salePrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lowStockThreshold => $composableBuilder(
    column: $table.lowStockThreshold,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InventoryItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InventoryItemsTable> {
  $$InventoryItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<double> get stockQty =>
      $composableBuilder(column: $table.stockQty, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<double> get costPrice =>
      $composableBuilder(column: $table.costPrice, builder: (column) => column);

  GeneratedColumn<double> get salePrice =>
      $composableBuilder(column: $table.salePrice, builder: (column) => column);

  GeneratedColumn<double> get lowStockThreshold => $composableBuilder(
    column: $table.lowStockThreshold,
    builder: (column) => column,
  );

  Expression<T> orderItemAddonsRefs<T extends Object>(
    Expression<T> Function($$OrderItemAddonsTableAnnotationComposer a) f,
  ) {
    final $$OrderItemAddonsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderItemAddons,
      getReferencedColumn: (t) => t.inventoryItemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemAddonsTableAnnotationComposer(
            $db: $db,
            $table: $db.orderItemAddons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$InventoryItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InventoryItemsTable,
          InventoryItem,
          $$InventoryItemsTableFilterComposer,
          $$InventoryItemsTableOrderingComposer,
          $$InventoryItemsTableAnnotationComposer,
          $$InventoryItemsTableCreateCompanionBuilder,
          $$InventoryItemsTableUpdateCompanionBuilder,
          (InventoryItem, $$InventoryItemsTableReferences),
          InventoryItem,
          PrefetchHooks Function({bool orderItemAddonsRefs})
        > {
  $$InventoryItemsTableTableManager(
    _$AppDatabase db,
    $InventoryItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InventoryItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InventoryItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InventoryItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<double> stockQty = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<double> costPrice = const Value.absent(),
                Value<double> salePrice = const Value.absent(),
                Value<double> lowStockThreshold = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InventoryItemsCompanion(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                name: name,
                category: category,
                stockQty: stockQty,
                unit: unit,
                costPrice: costPrice,
                salePrice: salePrice,
                lowStockThreshold: lowStockThreshold,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String name,
                required String category,
                Value<double> stockQty = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<double> costPrice = const Value.absent(),
                Value<double> salePrice = const Value.absent(),
                Value<double> lowStockThreshold = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InventoryItemsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                name: name,
                category: category,
                stockQty: stockQty,
                unit: unit,
                costPrice: costPrice,
                salePrice: salePrice,
                lowStockThreshold: lowStockThreshold,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InventoryItemsTable, InventoryItem>(table),
                  $$InventoryItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({orderItemAddonsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (orderItemAddonsRefs) db.orderItemAddons,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (orderItemAddonsRefs)
                    await $_getPrefetchedDataByColumns<
                      InventoryItem,
                      $InventoryItemsTable,
                      OrderItemAddon,
                      $OrderItemAddonsTable
                    >(
                      currentTable: table,
                      referencedTable: $$InventoryItemsTableReferences
                          ._orderItemAddonsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$InventoryItemsTableReferences(
                            db,
                            table,
                            p0,
                          ).orderItemAddonsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'inventory_item_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$InventoryItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InventoryItemsTable,
      InventoryItem,
      $$InventoryItemsTableFilterComposer,
      $$InventoryItemsTableOrderingComposer,
      $$InventoryItemsTableAnnotationComposer,
      $$InventoryItemsTableCreateCompanionBuilder,
      $$InventoryItemsTableUpdateCompanionBuilder,
      (InventoryItem, $$InventoryItemsTableReferences),
      InventoryItem,
      PrefetchHooks Function({bool orderItemAddonsRefs})
    >;
typedef $$OrderItemAddonsTableCreateCompanionBuilder =
    OrderItemAddonsCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      required String orderItemId,
      Value<String?> inventoryItemId,
      required String label,
      Value<double> qty,
      Value<double> unitPrice,
      Value<double> totalPrice,
      Value<int> rowid,
    });
typedef $$OrderItemAddonsTableUpdateCompanionBuilder =
    OrderItemAddonsCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> orderItemId,
      Value<String?> inventoryItemId,
      Value<String> label,
      Value<double> qty,
      Value<double> unitPrice,
      Value<double> totalPrice,
      Value<int> rowid,
    });

final class $$OrderItemAddonsTableReferences
    extends
        BaseReferences<_$AppDatabase, $OrderItemAddonsTable, OrderItemAddon> {
  $$OrderItemAddonsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $OrderItemsTable _orderItemIdTable(_$AppDatabase db) => db.orderItems
      .createAlias('order_item_addons__order_item_id__order_items__id');

  $$OrderItemsTableProcessedTableManager get orderItemId {
    final $_column = $_itemColumn<String>('order_item_id')!;

    final manager = $$OrderItemsTableTableManager(
      $_db,
      $_db.orderItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orderItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $InventoryItemsTable _inventoryItemIdTable(_$AppDatabase db) => db
      .inventoryItems
      .createAlias('order_item_addons__inventory_item_id__inventory_items__id');

  $$InventoryItemsTableProcessedTableManager? get inventoryItemId {
    final $_column = $_itemColumn<String>('inventory_item_id');
    if ($_column == null) return null;
    final manager = $$InventoryItemsTableTableManager(
      $_db,
      $_db.inventoryItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_inventoryItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$OrderItemAddonsTableFilterComposer
    extends Composer<_$AppDatabase, $OrderItemAddonsTable> {
  $$OrderItemAddonsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get unitPrice => $composableBuilder(
    column: $table.unitPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalPrice => $composableBuilder(
    column: $table.totalPrice,
    builder: (column) => ColumnFilters(column),
  );

  $$OrderItemsTableFilterComposer get orderItemId {
    final $$OrderItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderItemId,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableFilterComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InventoryItemsTableFilterComposer get inventoryItemId {
    final $$InventoryItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inventoryItemId,
      referencedTable: $db.inventoryItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InventoryItemsTableFilterComposer(
            $db: $db,
            $table: $db.inventoryItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrderItemAddonsTableOrderingComposer
    extends Composer<_$AppDatabase, $OrderItemAddonsTable> {
  $$OrderItemAddonsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get unitPrice => $composableBuilder(
    column: $table.unitPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalPrice => $composableBuilder(
    column: $table.totalPrice,
    builder: (column) => ColumnOrderings(column),
  );

  $$OrderItemsTableOrderingComposer get orderItemId {
    final $$OrderItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderItemId,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableOrderingComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InventoryItemsTableOrderingComposer get inventoryItemId {
    final $$InventoryItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inventoryItemId,
      referencedTable: $db.inventoryItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InventoryItemsTableOrderingComposer(
            $db: $db,
            $table: $db.inventoryItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrderItemAddonsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OrderItemAddonsTable> {
  $$OrderItemAddonsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<double> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<double> get unitPrice =>
      $composableBuilder(column: $table.unitPrice, builder: (column) => column);

  GeneratedColumn<double> get totalPrice => $composableBuilder(
    column: $table.totalPrice,
    builder: (column) => column,
  );

  $$OrderItemsTableAnnotationComposer get orderItemId {
    final $$OrderItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderItemId,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InventoryItemsTableAnnotationComposer get inventoryItemId {
    final $$InventoryItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.inventoryItemId,
      referencedTable: $db.inventoryItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InventoryItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.inventoryItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrderItemAddonsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OrderItemAddonsTable,
          OrderItemAddon,
          $$OrderItemAddonsTableFilterComposer,
          $$OrderItemAddonsTableOrderingComposer,
          $$OrderItemAddonsTableAnnotationComposer,
          $$OrderItemAddonsTableCreateCompanionBuilder,
          $$OrderItemAddonsTableUpdateCompanionBuilder,
          (OrderItemAddon, $$OrderItemAddonsTableReferences),
          OrderItemAddon,
          PrefetchHooks Function({bool orderItemId, bool inventoryItemId})
        > {
  $$OrderItemAddonsTableTableManager(
    _$AppDatabase db,
    $OrderItemAddonsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrderItemAddonsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrderItemAddonsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrderItemAddonsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> orderItemId = const Value.absent(),
                Value<String?> inventoryItemId = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<double> qty = const Value.absent(),
                Value<double> unitPrice = const Value.absent(),
                Value<double> totalPrice = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrderItemAddonsCompanion(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                orderItemId: orderItemId,
                inventoryItemId: inventoryItemId,
                label: label,
                qty: qty,
                unitPrice: unitPrice,
                totalPrice: totalPrice,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String orderItemId,
                Value<String?> inventoryItemId = const Value.absent(),
                required String label,
                Value<double> qty = const Value.absent(),
                Value<double> unitPrice = const Value.absent(),
                Value<double> totalPrice = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OrderItemAddonsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                orderItemId: orderItemId,
                inventoryItemId: inventoryItemId,
                label: label,
                qty: qty,
                unitPrice: unitPrice,
                totalPrice: totalPrice,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OrderItemAddonsTable, OrderItemAddon>(table),
                  $$OrderItemAddonsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({orderItemId = false, inventoryItemId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (orderItemId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.orderItemId,
                            referencedTable: $$OrderItemAddonsTableReferences
                                ._orderItemIdTable(db),
                            referencedColumn: $$OrderItemAddonsTableReferences
                                ._orderItemIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (inventoryItemId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.inventoryItemId,
                            referencedTable: $$OrderItemAddonsTableReferences
                                ._inventoryItemIdTable(db),
                            referencedColumn: $$OrderItemAddonsTableReferences
                                ._inventoryItemIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$OrderItemAddonsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OrderItemAddonsTable,
      OrderItemAddon,
      $$OrderItemAddonsTableFilterComposer,
      $$OrderItemAddonsTableOrderingComposer,
      $$OrderItemAddonsTableAnnotationComposer,
      $$OrderItemAddonsTableCreateCompanionBuilder,
      $$OrderItemAddonsTableUpdateCompanionBuilder,
      (OrderItemAddon, $$OrderItemAddonsTableReferences),
      OrderItemAddon,
      PrefetchHooks Function({bool orderItemId, bool inventoryItemId})
    >;
typedef $$KarigarsTableCreateCompanionBuilder = KarigarsCompanion Function({
  Value<String> id,
  Value<DateTime> updatedAt,
  Value<bool> isDeleted,
  required String name,
  Value<String> phone,
  Value<String> role,
  Value<double> defaultRatePerSuit,
  Value<bool> isActive,
  Value<int> rowid,
});
typedef $$KarigarsTableUpdateCompanionBuilder = KarigarsCompanion Function({
  Value<String> id,
  Value<DateTime> updatedAt,
  Value<bool> isDeleted,
  Value<String> name,
  Value<String> phone,
  Value<String> role,
  Value<double> defaultRatePerSuit,
  Value<bool> isActive,
  Value<int> rowid,
});

final class $$KarigarsTableReferences
    extends BaseReferences<_$AppDatabase, $KarigarsTable, Karigar> {
  $$KarigarsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$KarigarPayoutsTable, List<KarigarPayout>>
  _karigarPayoutsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.karigarPayouts,
    aliasName: 'karigars__id__karigar_payouts__karigar_id',
  );

  $$KarigarPayoutsTableProcessedTableManager get karigarPayoutsRefs {
    final manager = $$KarigarPayoutsTableTableManager(
      $_db,
      $_db.karigarPayouts,
    ).filter((f) => f.karigarId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_karigarPayoutsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$KarigarAssignmentsTable, List<KarigarAssignment>>
  _karigarAssignmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.karigarAssignments,
        aliasName: 'karigars__id__karigar_assignments__karigar_id',
      );

  $$KarigarAssignmentsTableProcessedTableManager get karigarAssignmentsRefs {
    final manager = $$KarigarAssignmentsTableTableManager(
      $_db,
      $_db.karigarAssignments,
    ).filter((f) => f.karigarId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _karigarAssignmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$KarigarsTableFilterComposer
    extends Composer<_$AppDatabase, $KarigarsTable> {
  $$KarigarsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get defaultRatePerSuit => $composableBuilder(
    column: $table.defaultRatePerSuit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> karigarPayoutsRefs(
    Expression<bool> Function($$KarigarPayoutsTableFilterComposer f) f,
  ) {
    final $$KarigarPayoutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.karigarPayouts,
      getReferencedColumn: (t) => t.karigarId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KarigarPayoutsTableFilterComposer(
            $db: $db,
            $table: $db.karigarPayouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> karigarAssignmentsRefs(
    Expression<bool> Function($$KarigarAssignmentsTableFilterComposer f) f,
  ) {
    final $$KarigarAssignmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.karigarAssignments,
      getReferencedColumn: (t) => t.karigarId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KarigarAssignmentsTableFilterComposer(
            $db: $db,
            $table: $db.karigarAssignments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$KarigarsTableOrderingComposer
    extends Composer<_$AppDatabase, $KarigarsTable> {
  $$KarigarsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get defaultRatePerSuit => $composableBuilder(
    column: $table.defaultRatePerSuit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KarigarsTableAnnotationComposer
    extends Composer<_$AppDatabase, $KarigarsTable> {
  $$KarigarsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<double> get defaultRatePerSuit => $composableBuilder(
    column: $table.defaultRatePerSuit,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  Expression<T> karigarPayoutsRefs<T extends Object>(
    Expression<T> Function($$KarigarPayoutsTableAnnotationComposer a) f,
  ) {
    final $$KarigarPayoutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.karigarPayouts,
      getReferencedColumn: (t) => t.karigarId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KarigarPayoutsTableAnnotationComposer(
            $db: $db,
            $table: $db.karigarPayouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> karigarAssignmentsRefs<T extends Object>(
    Expression<T> Function($$KarigarAssignmentsTableAnnotationComposer a) f,
  ) {
    final $$KarigarAssignmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.karigarAssignments,
          getReferencedColumn: (t) => t.karigarId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$KarigarAssignmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.karigarAssignments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$KarigarsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KarigarsTable,
          Karigar,
          $$KarigarsTableFilterComposer,
          $$KarigarsTableOrderingComposer,
          $$KarigarsTableAnnotationComposer,
          $$KarigarsTableCreateCompanionBuilder,
          $$KarigarsTableUpdateCompanionBuilder,
          (Karigar, $$KarigarsTableReferences),
          Karigar,
          PrefetchHooks Function({
            bool karigarPayoutsRefs,
            bool karigarAssignmentsRefs,
          })
        > {
  $$KarigarsTableTableManager(_$AppDatabase db, $KarigarsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KarigarsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KarigarsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KarigarsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<double> defaultRatePerSuit = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KarigarsCompanion(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                name: name,
                phone: phone,
                role: role,
                defaultRatePerSuit: defaultRatePerSuit,
                isActive: isActive,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String name,
                Value<String> phone = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<double> defaultRatePerSuit = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KarigarsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                name: name,
                phone: phone,
                role: role,
                defaultRatePerSuit: defaultRatePerSuit,
                isActive: isActive,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KarigarsTable, Karigar>(table),
                  $$KarigarsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({karigarPayoutsRefs = false, karigarAssignmentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (karigarPayoutsRefs) db.karigarPayouts,
                    if (karigarAssignmentsRefs) db.karigarAssignments,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (karigarPayoutsRefs)
                        await $_getPrefetchedDataByColumns<
                          Karigar,
                          $KarigarsTable,
                          KarigarPayout,
                          $KarigarPayoutsTable
                        >(
                          currentTable: table,
                          referencedTable: $$KarigarsTableReferences
                              ._karigarPayoutsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KarigarsTableReferences(
                                db,
                                table,
                                p0,
                              ).karigarPayoutsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'karigar_id',
                          typedResults: items,
                        ),
                      if (karigarAssignmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          Karigar,
                          $KarigarsTable,
                          KarigarAssignment,
                          $KarigarAssignmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$KarigarsTableReferences
                              ._karigarAssignmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KarigarsTableReferences(
                                db,
                                table,
                                p0,
                              ).karigarAssignmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'karigar_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$KarigarsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KarigarsTable,
      Karigar,
      $$KarigarsTableFilterComposer,
      $$KarigarsTableOrderingComposer,
      $$KarigarsTableAnnotationComposer,
      $$KarigarsTableCreateCompanionBuilder,
      $$KarigarsTableUpdateCompanionBuilder,
      (Karigar, $$KarigarsTableReferences),
      Karigar,
      PrefetchHooks Function({
        bool karigarPayoutsRefs,
        bool karigarAssignmentsRefs,
      })
    >;
typedef $$KarigarPayoutsTableCreateCompanionBuilder =
    KarigarPayoutsCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      required String karigarId,
      Value<int> suitsCount,
      Value<double> grossAmount,
      Value<double> advanceDeducted,
      Value<double> netPaid,
      Value<String?> note,
      Value<DateTime> paidAt,
      Value<int> rowid,
    });
typedef $$KarigarPayoutsTableUpdateCompanionBuilder =
    KarigarPayoutsCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> karigarId,
      Value<int> suitsCount,
      Value<double> grossAmount,
      Value<double> advanceDeducted,
      Value<double> netPaid,
      Value<String?> note,
      Value<DateTime> paidAt,
      Value<int> rowid,
    });

final class $$KarigarPayoutsTableReferences
    extends BaseReferences<_$AppDatabase, $KarigarPayoutsTable, KarigarPayout> {
  $$KarigarPayoutsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $KarigarsTable _karigarIdTable(_$AppDatabase db) =>
      db.karigars.createAlias('karigar_payouts__karigar_id__karigars__id');

  $$KarigarsTableProcessedTableManager get karigarId {
    final $_column = $_itemColumn<String>('karigar_id')!;

    final manager = $$KarigarsTableTableManager(
      $_db,
      $_db.karigars,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_karigarIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$KarigarAssignmentsTable, List<KarigarAssignment>>
  _karigarAssignmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.karigarAssignments,
        aliasName: 'karigar_payouts__id__karigar_assignments__payout_id',
      );

  $$KarigarAssignmentsTableProcessedTableManager get karigarAssignmentsRefs {
    final manager = $$KarigarAssignmentsTableTableManager(
      $_db,
      $_db.karigarAssignments,
    ).filter((f) => f.payoutId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _karigarAssignmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$KarigarPayoutsTableFilterComposer
    extends Composer<_$AppDatabase, $KarigarPayoutsTable> {
  $$KarigarPayoutsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get suitsCount => $composableBuilder(
    column: $table.suitsCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get grossAmount => $composableBuilder(
    column: $table.grossAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get advanceDeducted => $composableBuilder(
    column: $table.advanceDeducted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get netPaid => $composableBuilder(
    column: $table.netPaid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnFilters(column),
  );

  $$KarigarsTableFilterComposer get karigarId {
    final $$KarigarsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.karigarId,
      referencedTable: $db.karigars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KarigarsTableFilterComposer(
            $db: $db,
            $table: $db.karigars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> karigarAssignmentsRefs(
    Expression<bool> Function($$KarigarAssignmentsTableFilterComposer f) f,
  ) {
    final $$KarigarAssignmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.karigarAssignments,
      getReferencedColumn: (t) => t.payoutId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KarigarAssignmentsTableFilterComposer(
            $db: $db,
            $table: $db.karigarAssignments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$KarigarPayoutsTableOrderingComposer
    extends Composer<_$AppDatabase, $KarigarPayoutsTable> {
  $$KarigarPayoutsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get suitsCount => $composableBuilder(
    column: $table.suitsCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get grossAmount => $composableBuilder(
    column: $table.grossAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get advanceDeducted => $composableBuilder(
    column: $table.advanceDeducted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get netPaid => $composableBuilder(
    column: $table.netPaid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$KarigarsTableOrderingComposer get karigarId {
    final $$KarigarsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.karigarId,
      referencedTable: $db.karigars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KarigarsTableOrderingComposer(
            $db: $db,
            $table: $db.karigars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$KarigarPayoutsTableAnnotationComposer
    extends Composer<_$AppDatabase, $KarigarPayoutsTable> {
  $$KarigarPayoutsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<int> get suitsCount => $composableBuilder(
    column: $table.suitsCount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get grossAmount => $composableBuilder(
    column: $table.grossAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get advanceDeducted => $composableBuilder(
    column: $table.advanceDeducted,
    builder: (column) => column,
  );

  GeneratedColumn<double> get netPaid =>
      $composableBuilder(column: $table.netPaid, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get paidAt =>
      $composableBuilder(column: $table.paidAt, builder: (column) => column);

  $$KarigarsTableAnnotationComposer get karigarId {
    final $$KarigarsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.karigarId,
      referencedTable: $db.karigars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KarigarsTableAnnotationComposer(
            $db: $db,
            $table: $db.karigars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> karigarAssignmentsRefs<T extends Object>(
    Expression<T> Function($$KarigarAssignmentsTableAnnotationComposer a) f,
  ) {
    final $$KarigarAssignmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.karigarAssignments,
          getReferencedColumn: (t) => t.payoutId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$KarigarAssignmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.karigarAssignments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$KarigarPayoutsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KarigarPayoutsTable,
          KarigarPayout,
          $$KarigarPayoutsTableFilterComposer,
          $$KarigarPayoutsTableOrderingComposer,
          $$KarigarPayoutsTableAnnotationComposer,
          $$KarigarPayoutsTableCreateCompanionBuilder,
          $$KarigarPayoutsTableUpdateCompanionBuilder,
          (KarigarPayout, $$KarigarPayoutsTableReferences),
          KarigarPayout,
          PrefetchHooks Function({bool karigarId, bool karigarAssignmentsRefs})
        > {
  $$KarigarPayoutsTableTableManager(
    _$AppDatabase db,
    $KarigarPayoutsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KarigarPayoutsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KarigarPayoutsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KarigarPayoutsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> karigarId = const Value.absent(),
                Value<int> suitsCount = const Value.absent(),
                Value<double> grossAmount = const Value.absent(),
                Value<double> advanceDeducted = const Value.absent(),
                Value<double> netPaid = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> paidAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KarigarPayoutsCompanion(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                karigarId: karigarId,
                suitsCount: suitsCount,
                grossAmount: grossAmount,
                advanceDeducted: advanceDeducted,
                netPaid: netPaid,
                note: note,
                paidAt: paidAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String karigarId,
                Value<int> suitsCount = const Value.absent(),
                Value<double> grossAmount = const Value.absent(),
                Value<double> advanceDeducted = const Value.absent(),
                Value<double> netPaid = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> paidAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KarigarPayoutsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                karigarId: karigarId,
                suitsCount: suitsCount,
                grossAmount: grossAmount,
                advanceDeducted: advanceDeducted,
                netPaid: netPaid,
                note: note,
                paidAt: paidAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KarigarPayoutsTable, KarigarPayout>(table),
                  $$KarigarPayoutsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({karigarId = false, karigarAssignmentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (karigarAssignmentsRefs) db.karigarAssignments,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (karigarId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.karigarId,
                            referencedTable: $$KarigarPayoutsTableReferences
                                ._karigarIdTable(db),
                            referencedColumn: $$KarigarPayoutsTableReferences
                                ._karigarIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (karigarAssignmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          KarigarPayout,
                          $KarigarPayoutsTable,
                          KarigarAssignment,
                          $KarigarAssignmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$KarigarPayoutsTableReferences
                              ._karigarAssignmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KarigarPayoutsTableReferences(
                                db,
                                table,
                                p0,
                              ).karigarAssignmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'payout_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$KarigarPayoutsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KarigarPayoutsTable,
      KarigarPayout,
      $$KarigarPayoutsTableFilterComposer,
      $$KarigarPayoutsTableOrderingComposer,
      $$KarigarPayoutsTableAnnotationComposer,
      $$KarigarPayoutsTableCreateCompanionBuilder,
      $$KarigarPayoutsTableUpdateCompanionBuilder,
      (KarigarPayout, $$KarigarPayoutsTableReferences),
      KarigarPayout,
      PrefetchHooks Function({bool karigarId, bool karigarAssignmentsRefs})
    >;
typedef $$KarigarAssignmentsTableCreateCompanionBuilder =
    KarigarAssignmentsCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      required String karigarId,
      required String orderItemId,
      required String workType,
      Value<double> agreedRate,
      Value<String> status,
      Value<DateTime?> completedAt,
      Value<String?> payoutId,
      Value<int> rowid,
    });
typedef $$KarigarAssignmentsTableUpdateCompanionBuilder =
    KarigarAssignmentsCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> karigarId,
      Value<String> orderItemId,
      Value<String> workType,
      Value<double> agreedRate,
      Value<String> status,
      Value<DateTime?> completedAt,
      Value<String?> payoutId,
      Value<int> rowid,
    });

final class $$KarigarAssignmentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $KarigarAssignmentsTable,
          KarigarAssignment
        > {
  $$KarigarAssignmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $KarigarsTable _karigarIdTable(_$AppDatabase db) =>
      db.karigars.createAlias('karigar_assignments__karigar_id__karigars__id');

  $$KarigarsTableProcessedTableManager get karigarId {
    final $_column = $_itemColumn<String>('karigar_id')!;

    final manager = $$KarigarsTableTableManager(
      $_db,
      $_db.karigars,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_karigarIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $OrderItemsTable _orderItemIdTable(_$AppDatabase db) => db.orderItems
      .createAlias('karigar_assignments__order_item_id__order_items__id');

  $$OrderItemsTableProcessedTableManager get orderItemId {
    final $_column = $_itemColumn<String>('order_item_id')!;

    final manager = $$OrderItemsTableTableManager(
      $_db,
      $_db.orderItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orderItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $KarigarPayoutsTable _payoutIdTable(_$AppDatabase db) => db
      .karigarPayouts
      .createAlias('karigar_assignments__payout_id__karigar_payouts__id');

  $$KarigarPayoutsTableProcessedTableManager? get payoutId {
    final $_column = $_itemColumn<String>('payout_id');
    if ($_column == null) return null;
    final manager = $$KarigarPayoutsTableTableManager(
      $_db,
      $_db.karigarPayouts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_payoutIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$KarigarAssignmentsTableFilterComposer
    extends Composer<_$AppDatabase, $KarigarAssignmentsTable> {
  $$KarigarAssignmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get workType => $composableBuilder(
    column: $table.workType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get agreedRate => $composableBuilder(
    column: $table.agreedRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$KarigarsTableFilterComposer get karigarId {
    final $$KarigarsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.karigarId,
      referencedTable: $db.karigars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KarigarsTableFilterComposer(
            $db: $db,
            $table: $db.karigars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrderItemsTableFilterComposer get orderItemId {
    final $$OrderItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderItemId,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableFilterComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KarigarPayoutsTableFilterComposer get payoutId {
    final $$KarigarPayoutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.payoutId,
      referencedTable: $db.karigarPayouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KarigarPayoutsTableFilterComposer(
            $db: $db,
            $table: $db.karigarPayouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$KarigarAssignmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $KarigarAssignmentsTable> {
  $$KarigarAssignmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get workType => $composableBuilder(
    column: $table.workType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get agreedRate => $composableBuilder(
    column: $table.agreedRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$KarigarsTableOrderingComposer get karigarId {
    final $$KarigarsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.karigarId,
      referencedTable: $db.karigars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KarigarsTableOrderingComposer(
            $db: $db,
            $table: $db.karigars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrderItemsTableOrderingComposer get orderItemId {
    final $$OrderItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderItemId,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableOrderingComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KarigarPayoutsTableOrderingComposer get payoutId {
    final $$KarigarPayoutsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.payoutId,
      referencedTable: $db.karigarPayouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KarigarPayoutsTableOrderingComposer(
            $db: $db,
            $table: $db.karigarPayouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$KarigarAssignmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $KarigarAssignmentsTable> {
  $$KarigarAssignmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get workType =>
      $composableBuilder(column: $table.workType, builder: (column) => column);

  GeneratedColumn<double> get agreedRate => $composableBuilder(
    column: $table.agreedRate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  $$KarigarsTableAnnotationComposer get karigarId {
    final $$KarigarsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.karigarId,
      referencedTable: $db.karigars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KarigarsTableAnnotationComposer(
            $db: $db,
            $table: $db.karigars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$OrderItemsTableAnnotationComposer get orderItemId {
    final $$OrderItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderItemId,
      referencedTable: $db.orderItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OrderItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.orderItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KarigarPayoutsTableAnnotationComposer get payoutId {
    final $$KarigarPayoutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.payoutId,
      referencedTable: $db.karigarPayouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KarigarPayoutsTableAnnotationComposer(
            $db: $db,
            $table: $db.karigarPayouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$KarigarAssignmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KarigarAssignmentsTable,
          KarigarAssignment,
          $$KarigarAssignmentsTableFilterComposer,
          $$KarigarAssignmentsTableOrderingComposer,
          $$KarigarAssignmentsTableAnnotationComposer,
          $$KarigarAssignmentsTableCreateCompanionBuilder,
          $$KarigarAssignmentsTableUpdateCompanionBuilder,
          (KarigarAssignment, $$KarigarAssignmentsTableReferences),
          KarigarAssignment,
          PrefetchHooks Function({
            bool karigarId,
            bool orderItemId,
            bool payoutId,
          })
        > {
  $$KarigarAssignmentsTableTableManager(
    _$AppDatabase db,
    $KarigarAssignmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KarigarAssignmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KarigarAssignmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KarigarAssignmentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> karigarId = const Value.absent(),
                Value<String> orderItemId = const Value.absent(),
                Value<String> workType = const Value.absent(),
                Value<double> agreedRate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String?> payoutId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KarigarAssignmentsCompanion(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                karigarId: karigarId,
                orderItemId: orderItemId,
                workType: workType,
                agreedRate: agreedRate,
                status: status,
                completedAt: completedAt,
                payoutId: payoutId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String karigarId,
                required String orderItemId,
                required String workType,
                Value<double> agreedRate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String?> payoutId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KarigarAssignmentsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                karigarId: karigarId,
                orderItemId: orderItemId,
                workType: workType,
                agreedRate: agreedRate,
                status: status,
                completedAt: completedAt,
                payoutId: payoutId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KarigarAssignmentsTable, KarigarAssignment>(
                    table,
                  ),
                  $$KarigarAssignmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({karigarId = false, orderItemId = false, payoutId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (karigarId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.karigarId,
                            referencedTable: $$KarigarAssignmentsTableReferences
                                ._karigarIdTable(db),
                            referencedColumn:
                                $$KarigarAssignmentsTableReferences
                                    ._karigarIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (orderItemId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.orderItemId,
                            referencedTable: $$KarigarAssignmentsTableReferences
                                ._orderItemIdTable(db),
                            referencedColumn:
                                $$KarigarAssignmentsTableReferences
                                    ._orderItemIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (payoutId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.payoutId,
                            referencedTable: $$KarigarAssignmentsTableReferences
                                ._payoutIdTable(db),
                            referencedColumn:
                                $$KarigarAssignmentsTableReferences
                                    ._payoutIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$KarigarAssignmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KarigarAssignmentsTable,
      KarigarAssignment,
      $$KarigarAssignmentsTableFilterComposer,
      $$KarigarAssignmentsTableOrderingComposer,
      $$KarigarAssignmentsTableAnnotationComposer,
      $$KarigarAssignmentsTableCreateCompanionBuilder,
      $$KarigarAssignmentsTableUpdateCompanionBuilder,
      (KarigarAssignment, $$KarigarAssignmentsTableReferences),
      KarigarAssignment,
      PrefetchHooks Function({bool karigarId, bool orderItemId, bool payoutId})
    >;
typedef $$LedgerEntriesTableCreateCompanionBuilder =
    LedgerEntriesCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      required String entryType,
      required String category,
      required double amount,
      Value<String?> note,
      Value<DateTime> entryDate,
      Value<String?> refId,
      Value<int> rowid,
    });
typedef $$LedgerEntriesTableUpdateCompanionBuilder =
    LedgerEntriesCompanion Function({
      Value<String> id,
      Value<DateTime> updatedAt,
      Value<bool> isDeleted,
      Value<String> entryType,
      Value<String> category,
      Value<double> amount,
      Value<String?> note,
      Value<DateTime> entryDate,
      Value<String?> refId,
      Value<int> rowid,
    });

class $$LedgerEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $LedgerEntriesTable> {
  $$LedgerEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entryType => $composableBuilder(
    column: $table.entryType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get entryDate => $composableBuilder(
    column: $table.entryDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LedgerEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $LedgerEntriesTable> {
  $$LedgerEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entryType => $composableBuilder(
    column: $table.entryType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get entryDate => $composableBuilder(
    column: $table.entryDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LedgerEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LedgerEntriesTable> {
  $$LedgerEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get entryType =>
      $composableBuilder(column: $table.entryType, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get entryDate =>
      $composableBuilder(column: $table.entryDate, builder: (column) => column);

  GeneratedColumn<String> get refId =>
      $composableBuilder(column: $table.refId, builder: (column) => column);
}

class $$LedgerEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LedgerEntriesTable,
          LedgerEntry,
          $$LedgerEntriesTableFilterComposer,
          $$LedgerEntriesTableOrderingComposer,
          $$LedgerEntriesTableAnnotationComposer,
          $$LedgerEntriesTableCreateCompanionBuilder,
          $$LedgerEntriesTableUpdateCompanionBuilder,
          (
            LedgerEntry,
            BaseReferences<_$AppDatabase, $LedgerEntriesTable, LedgerEntry>,
          ),
          LedgerEntry,
          PrefetchHooks Function()
        > {
  $$LedgerEntriesTableTableManager(_$AppDatabase db, $LedgerEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LedgerEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LedgerEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LedgerEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> entryType = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> entryDate = const Value.absent(),
                Value<String?> refId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LedgerEntriesCompanion(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                entryType: entryType,
                category: category,
                amount: amount,
                note: note,
                entryDate: entryDate,
                refId: refId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required String entryType,
                required String category,
                required double amount,
                Value<String?> note = const Value.absent(),
                Value<DateTime> entryDate = const Value.absent(),
                Value<String?> refId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LedgerEntriesCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                isDeleted: isDeleted,
                entryType: entryType,
                category: category,
                amount: amount,
                note: note,
                entryDate: entryDate,
                refId: refId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LedgerEntriesTable, LedgerEntry>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LedgerEntriesTable,
                    LedgerEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LedgerEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LedgerEntriesTable,
      LedgerEntry,
      $$LedgerEntriesTableFilterComposer,
      $$LedgerEntriesTableOrderingComposer,
      $$LedgerEntriesTableAnnotationComposer,
      $$LedgerEntriesTableCreateCompanionBuilder,
      $$LedgerEntriesTableUpdateCompanionBuilder,
      (
        LedgerEntry,
        BaseReferences<_$AppDatabase, $LedgerEntriesTable, LedgerEntry>,
      ),
      LedgerEntry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ShopSettingsTableTableManager get shopSettings =>
      $$ShopSettingsTableTableManager(_db, _db.shopSettings);
  $$CustomersTableTableManager get customers =>
      $$CustomersTableTableManager(_db, _db.customers);
  $$MeasurementTemplatesTableTableManager get measurementTemplates =>
      $$MeasurementTemplatesTableTableManager(_db, _db.measurementTemplates);
  $$CustomerMeasurementsTableTableManager get customerMeasurements =>
      $$CustomerMeasurementsTableTableManager(_db, _db.customerMeasurements);
  $$OrdersTableTableManager get orders =>
      $$OrdersTableTableManager(_db, _db.orders);
  $$OrderItemsTableTableManager get orderItems =>
      $$OrderItemsTableTableManager(_db, _db.orderItems);
  $$PaymentsTableTableManager get payments =>
      $$PaymentsTableTableManager(_db, _db.payments);
  $$MediaAttachmentsTableTableManager get mediaAttachments =>
      $$MediaAttachmentsTableTableManager(_db, _db.mediaAttachments);
  $$InventoryItemsTableTableManager get inventoryItems =>
      $$InventoryItemsTableTableManager(_db, _db.inventoryItems);
  $$OrderItemAddonsTableTableManager get orderItemAddons =>
      $$OrderItemAddonsTableTableManager(_db, _db.orderItemAddons);
  $$KarigarsTableTableManager get karigars =>
      $$KarigarsTableTableManager(_db, _db.karigars);
  $$KarigarPayoutsTableTableManager get karigarPayouts =>
      $$KarigarPayoutsTableTableManager(_db, _db.karigarPayouts);
  $$KarigarAssignmentsTableTableManager get karigarAssignments =>
      $$KarigarAssignmentsTableTableManager(_db, _db.karigarAssignments);
  $$LedgerEntriesTableTableManager get ledgerEntries =>
      $$LedgerEntriesTableTableManager(_db, _db.ledgerEntries);
}
