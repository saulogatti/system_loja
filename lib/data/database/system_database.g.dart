// GENERATED CODE - DO NOT MODIFY BY HAND

// dart format width=100
// coverage:ignore-file
// ignore_for_file: cast_nullable_to_non_nullable, unnecessary_null_checks, unused_element, unnecessary_lambdas, inference_failure_on_collection_literal

part of 'system_database.dart';

// ignore_for_file: type=lint
class $UsersRecordsTable extends UsersRecords with TableInfo<$UsersRecordsTable, UserEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _lastUpdatedDateMeta = const VerificationMeta('lastUpdatedDate');
  @override
  late final GeneratedColumn<DateTime> lastUpdatedDate = GeneratedColumn<DateTime>(
    'last_updated_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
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
  static const VerificationMeta _passwordHashMeta = const VerificationMeta('passwordHash');
  @override
  late final GeneratedColumn<String> passwordHash = GeneratedColumn<String>(
    'password_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _permissionMeta = const VerificationMeta('permission');
  @override
  late final GeneratedColumn<int> permission = GeneratedColumn<int>(
    'permission',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _registrationDateMeta = const VerificationMeta('registrationDate');
  @override
  late final GeneratedColumn<DateTime> registrationDate = GeneratedColumn<DateTime>(
    'registration_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    email,
    id,
    lastUpdatedDate,
    name,
    passwordHash,
    permission,
    registrationDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('email')) {
      context.handle(_emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('last_updated_date')) {
      context.handle(
        _lastUpdatedDateMeta,
        lastUpdatedDate.isAcceptableOrUnknown(data['last_updated_date']!, _lastUpdatedDateMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('password_hash')) {
      context.handle(
        _passwordHashMeta,
        passwordHash.isAcceptableOrUnknown(data['password_hash']!, _passwordHashMeta),
      );
    } else if (isInserting) {
      context.missing(_passwordHashMeta);
    }
    if (data.containsKey('permission')) {
      context.handle(
        _permissionMeta,
        permission.isAcceptableOrUnknown(data['permission']!, _permissionMeta),
      );
    } else if (isInserting) {
      context.missing(_permissionMeta);
    }
    if (data.containsKey('registration_date')) {
      context.handle(
        _registrationDateMeta,
        registrationDate.isAcceptableOrUnknown(data['registration_date']!, _registrationDateMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserEntry(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      passwordHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password_hash'],
      )!,
      registrationDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}registration_date'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      permission: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}permission'],
      )!,
      lastUpdatedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_updated_date'],
      ),
    );
  }

  @override
  $UsersRecordsTable createAlias(String alias) {
    return $UsersRecordsTable(attachedDatabase, alias);
  }
}

class UsersRecordsCompanion extends UpdateCompanion<UserEntry> {
  final Value<String?> email;
  final Value<int> id;
  final Value<DateTime?> lastUpdatedDate;
  final Value<String> name;
  final Value<String> passwordHash;
  final Value<int> permission;
  final Value<DateTime> registrationDate;
  const UsersRecordsCompanion({
    this.email = const Value.absent(),
    this.id = const Value.absent(),
    this.lastUpdatedDate = const Value.absent(),
    this.name = const Value.absent(),
    this.passwordHash = const Value.absent(),
    this.permission = const Value.absent(),
    this.registrationDate = const Value.absent(),
  });
  UsersRecordsCompanion.insert({
    this.email = const Value.absent(),
    this.id = const Value.absent(),
    this.lastUpdatedDate = const Value.absent(),
    required String name,
    required String passwordHash,
    required int permission,
    this.registrationDate = const Value.absent(),
  }) : name = Value(name),
       passwordHash = Value(passwordHash),
       permission = Value(permission);
  static Insertable<UserEntry> custom({
    Expression<String>? email,
    Expression<int>? id,
    Expression<DateTime>? lastUpdatedDate,
    Expression<String>? name,
    Expression<String>? passwordHash,
    Expression<int>? permission,
    Expression<DateTime>? registrationDate,
  }) {
    return RawValuesInsertable({
      if (email != null) 'email': email,
      if (id != null) 'id': id,
      if (lastUpdatedDate != null) 'last_updated_date': lastUpdatedDate,
      if (name != null) 'name': name,
      if (passwordHash != null) 'password_hash': passwordHash,
      if (permission != null) 'permission': permission,
      if (registrationDate != null) 'registration_date': registrationDate,
    });
  }

  UsersRecordsCompanion copyWith({
    Value<String?>? email,
    Value<int>? id,
    Value<DateTime?>? lastUpdatedDate,
    Value<String>? name,
    Value<String>? passwordHash,
    Value<int>? permission,
    Value<DateTime>? registrationDate,
  }) {
    return UsersRecordsCompanion(
      email: email ?? this.email,
      id: id ?? this.id,
      lastUpdatedDate: lastUpdatedDate ?? this.lastUpdatedDate,
      name: name ?? this.name,
      passwordHash: passwordHash ?? this.passwordHash,
      permission: permission ?? this.permission,
      registrationDate: registrationDate ?? this.registrationDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (lastUpdatedDate.present) {
      map['last_updated_date'] = Variable<DateTime>(lastUpdatedDate.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (passwordHash.present) {
      map['password_hash'] = Variable<String>(passwordHash.value);
    }
    if (permission.present) {
      map['permission'] = Variable<int>(permission.value);
    }
    if (registrationDate.present) {
      map['registration_date'] = Variable<DateTime>(registrationDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersRecordsCompanion(')
          ..write('email: $email, ')
          ..write('id: $id, ')
          ..write('lastUpdatedDate: $lastUpdatedDate, ')
          ..write('name: $name, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('permission: $permission, ')
          ..write('registrationDate: $registrationDate')
          ..write(')'))
        .toString();
  }
}

class $LogsRecordsTable extends LogsRecords with TableInfo<$LogsRecordsTable, LogsRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LogsRecordsTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<ActionType, int> actionType = GeneratedColumn<int>(
    'action_type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  ).withConverter<ActionType>($LogsRecordsTable.$converteractionType);
  static const VerificationMeta _detailsMeta = const VerificationMeta('details');
  @override
  late final GeneratedColumn<String> details = GeneratedColumn<String>(
    'details',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _entityMeta = const VerificationMeta('entity');
  @override
  late final GeneratedColumn<String> entity = GeneratedColumn<String>(
    'entity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _lastUpdatedDateMeta = const VerificationMeta('lastUpdatedDate');
  @override
  late final GeneratedColumn<DateTime> lastUpdatedDate = GeneratedColumn<DateTime>(
    'last_updated_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _registrationDateMeta = const VerificationMeta('registrationDate');
  @override
  late final GeneratedColumn<DateTime> registrationDate = GeneratedColumn<DateTime>(
    'registration_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta('timestamp');
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userNameMeta = const VerificationMeta('userName');
  @override
  late final GeneratedColumn<String> userName = GeneratedColumn<String>(
    'user_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    actionType,
    details,
    entity,
    id,
    lastUpdatedDate,
    registrationDate,
    timestamp,
    userId,
    userName,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'logs_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<LogsRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('details')) {
      context.handle(_detailsMeta, details.isAcceptableOrUnknown(data['details']!, _detailsMeta));
    }
    if (data.containsKey('entity')) {
      context.handle(_entityMeta, entity.isAcceptableOrUnknown(data['entity']!, _entityMeta));
    } else if (isInserting) {
      context.missing(_entityMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('last_updated_date')) {
      context.handle(
        _lastUpdatedDateMeta,
        lastUpdatedDate.isAcceptableOrUnknown(data['last_updated_date']!, _lastUpdatedDateMeta),
      );
    }
    if (data.containsKey('registration_date')) {
      context.handle(
        _registrationDateMeta,
        registrationDate.isAcceptableOrUnknown(data['registration_date']!, _registrationDateMeta),
      );
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta, userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('user_name')) {
      context.handle(
        _userNameMeta,
        userName.isAcceptableOrUnknown(data['user_name']!, _userNameMeta),
      );
    } else if (isInserting) {
      context.missing(_userNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LogsRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LogsRecord(
      actionType: $LogsRecordsTable.$converteractionType.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}action_type'])!,
      ),
      details: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}details'],
      )!,
      entity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity'],
      )!,
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      lastUpdatedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_updated_date'],
      )!,
      registrationDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}registration_date'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      )!,
      userName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_name'],
      )!,
    );
  }

  @override
  $LogsRecordsTable createAlias(String alias) {
    return $LogsRecordsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ActionType, int, int> $converteractionType =
      const EnumIndexConverter<ActionType>(ActionType.values);
}

class LogsRecord extends DataClass implements Insertable<LogsRecord> {
  final ActionType actionType;
  final String details;
  final String entity;
  final int id;
  final DateTime lastUpdatedDate;
  final DateTime registrationDate;
  final DateTime timestamp;
  final int userId;
  final String userName;
  const LogsRecord({
    required this.actionType,
    required this.details,
    required this.entity,
    required this.id,
    required this.lastUpdatedDate,
    required this.registrationDate,
    required this.timestamp,
    required this.userId,
    required this.userName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['action_type'] = Variable<int>($LogsRecordsTable.$converteractionType.toSql(actionType));
    }
    map['details'] = Variable<String>(details);
    map['entity'] = Variable<String>(entity);
    map['id'] = Variable<int>(id);
    map['last_updated_date'] = Variable<DateTime>(lastUpdatedDate);
    map['registration_date'] = Variable<DateTime>(registrationDate);
    map['timestamp'] = Variable<DateTime>(timestamp);
    map['user_id'] = Variable<int>(userId);
    map['user_name'] = Variable<String>(userName);
    return map;
  }

  LogsRecordsCompanion toCompanion(bool nullToAbsent) {
    return LogsRecordsCompanion(
      actionType: Value(actionType),
      details: Value(details),
      entity: Value(entity),
      id: Value(id),
      lastUpdatedDate: Value(lastUpdatedDate),
      registrationDate: Value(registrationDate),
      timestamp: Value(timestamp),
      userId: Value(userId),
      userName: Value(userName),
    );
  }

  factory LogsRecord.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LogsRecord(
      actionType: $LogsRecordsTable.$converteractionType.fromJson(
        serializer.fromJson<int>(json['actionType']),
      ),
      details: serializer.fromJson<String>(json['details']),
      entity: serializer.fromJson<String>(json['entity']),
      id: serializer.fromJson<int>(json['id']),
      lastUpdatedDate: serializer.fromJson<DateTime>(json['lastUpdatedDate']),
      registrationDate: serializer.fromJson<DateTime>(json['registrationDate']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      userId: serializer.fromJson<int>(json['userId']),
      userName: serializer.fromJson<String>(json['userName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'actionType': serializer.toJson<int>(
        $LogsRecordsTable.$converteractionType.toJson(actionType),
      ),
      'details': serializer.toJson<String>(details),
      'entity': serializer.toJson<String>(entity),
      'id': serializer.toJson<int>(id),
      'lastUpdatedDate': serializer.toJson<DateTime>(lastUpdatedDate),
      'registrationDate': serializer.toJson<DateTime>(registrationDate),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'userId': serializer.toJson<int>(userId),
      'userName': serializer.toJson<String>(userName),
    };
  }

  LogsRecord copyWith({
    ActionType? actionType,
    String? details,
    String? entity,
    int? id,
    DateTime? lastUpdatedDate,
    DateTime? registrationDate,
    DateTime? timestamp,
    int? userId,
    String? userName,
  }) => LogsRecord(
    actionType: actionType ?? this.actionType,
    details: details ?? this.details,
    entity: entity ?? this.entity,
    id: id ?? this.id,
    lastUpdatedDate: lastUpdatedDate ?? this.lastUpdatedDate,
    registrationDate: registrationDate ?? this.registrationDate,
    timestamp: timestamp ?? this.timestamp,
    userId: userId ?? this.userId,
    userName: userName ?? this.userName,
  );
  LogsRecord copyWithCompanion(LogsRecordsCompanion data) {
    return LogsRecord(
      actionType: data.actionType.present ? data.actionType.value : this.actionType,
      details: data.details.present ? data.details.value : this.details,
      entity: data.entity.present ? data.entity.value : this.entity,
      id: data.id.present ? data.id.value : this.id,
      lastUpdatedDate: data.lastUpdatedDate.present
          ? data.lastUpdatedDate.value
          : this.lastUpdatedDate,
      registrationDate: data.registrationDate.present
          ? data.registrationDate.value
          : this.registrationDate,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      userId: data.userId.present ? data.userId.value : this.userId,
      userName: data.userName.present ? data.userName.value : this.userName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LogsRecord(')
          ..write('actionType: $actionType, ')
          ..write('details: $details, ')
          ..write('entity: $entity, ')
          ..write('id: $id, ')
          ..write('lastUpdatedDate: $lastUpdatedDate, ')
          ..write('registrationDate: $registrationDate, ')
          ..write('timestamp: $timestamp, ')
          ..write('userId: $userId, ')
          ..write('userName: $userName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    actionType,
    details,
    entity,
    id,
    lastUpdatedDate,
    registrationDate,
    timestamp,
    userId,
    userName,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LogsRecord &&
          other.actionType == this.actionType &&
          other.details == this.details &&
          other.entity == this.entity &&
          other.id == this.id &&
          other.lastUpdatedDate == this.lastUpdatedDate &&
          other.registrationDate == this.registrationDate &&
          other.timestamp == this.timestamp &&
          other.userId == this.userId &&
          other.userName == this.userName);
}

class LogsRecordsCompanion extends UpdateCompanion<LogsRecord> {
  final Value<ActionType> actionType;
  final Value<String> details;
  final Value<String> entity;
  final Value<int> id;
  final Value<DateTime> lastUpdatedDate;
  final Value<DateTime> registrationDate;
  final Value<DateTime> timestamp;
  final Value<int> userId;
  final Value<String> userName;
  const LogsRecordsCompanion({
    this.actionType = const Value.absent(),
    this.details = const Value.absent(),
    this.entity = const Value.absent(),
    this.id = const Value.absent(),
    this.lastUpdatedDate = const Value.absent(),
    this.registrationDate = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.userId = const Value.absent(),
    this.userName = const Value.absent(),
  });
  LogsRecordsCompanion.insert({
    required ActionType actionType,
    this.details = const Value.absent(),
    required String entity,
    this.id = const Value.absent(),
    this.lastUpdatedDate = const Value.absent(),
    this.registrationDate = const Value.absent(),
    this.timestamp = const Value.absent(),
    required int userId,
    required String userName,
  }) : actionType = Value(actionType),
       entity = Value(entity),
       userId = Value(userId),
       userName = Value(userName);
  static Insertable<LogsRecord> custom({
    Expression<int>? actionType,
    Expression<String>? details,
    Expression<String>? entity,
    Expression<int>? id,
    Expression<DateTime>? lastUpdatedDate,
    Expression<DateTime>? registrationDate,
    Expression<DateTime>? timestamp,
    Expression<int>? userId,
    Expression<String>? userName,
  }) {
    return RawValuesInsertable({
      if (actionType != null) 'action_type': actionType,
      if (details != null) 'details': details,
      if (entity != null) 'entity': entity,
      if (id != null) 'id': id,
      if (lastUpdatedDate != null) 'last_updated_date': lastUpdatedDate,
      if (registrationDate != null) 'registration_date': registrationDate,
      if (timestamp != null) 'timestamp': timestamp,
      if (userId != null) 'user_id': userId,
      if (userName != null) 'user_name': userName,
    });
  }

  LogsRecordsCompanion copyWith({
    Value<ActionType>? actionType,
    Value<String>? details,
    Value<String>? entity,
    Value<int>? id,
    Value<DateTime>? lastUpdatedDate,
    Value<DateTime>? registrationDate,
    Value<DateTime>? timestamp,
    Value<int>? userId,
    Value<String>? userName,
  }) {
    return LogsRecordsCompanion(
      actionType: actionType ?? this.actionType,
      details: details ?? this.details,
      entity: entity ?? this.entity,
      id: id ?? this.id,
      lastUpdatedDate: lastUpdatedDate ?? this.lastUpdatedDate,
      registrationDate: registrationDate ?? this.registrationDate,
      timestamp: timestamp ?? this.timestamp,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (actionType.present) {
      map['action_type'] = Variable<int>(
        $LogsRecordsTable.$converteractionType.toSql(actionType.value),
      );
    }
    if (details.present) {
      map['details'] = Variable<String>(details.value);
    }
    if (entity.present) {
      map['entity'] = Variable<String>(entity.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (lastUpdatedDate.present) {
      map['last_updated_date'] = Variable<DateTime>(lastUpdatedDate.value);
    }
    if (registrationDate.present) {
      map['registration_date'] = Variable<DateTime>(registrationDate.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (userName.present) {
      map['user_name'] = Variable<String>(userName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LogsRecordsCompanion(')
          ..write('actionType: $actionType, ')
          ..write('details: $details, ')
          ..write('entity: $entity, ')
          ..write('id: $id, ')
          ..write('lastUpdatedDate: $lastUpdatedDate, ')
          ..write('registrationDate: $registrationDate, ')
          ..write('timestamp: $timestamp, ')
          ..write('userId: $userId, ')
          ..write('userName: $userName')
          ..write(')'))
        .toString();
  }
}

class $SystemRecordsTable extends SystemRecords
    with TableInfo<$SystemRecordsTable, SystemConfigurationEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SystemRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _isAutoCleanEnabledMeta = const VerificationMeta(
    'isAutoCleanEnabled',
  );
  @override
  late final GeneratedColumn<bool> isAutoCleanEnabled = GeneratedColumn<bool>(
    'is_auto_clean_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_auto_clean_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isMultiUserEnabledMeta = const VerificationMeta(
    'isMultiUserEnabled',
  );
  @override
  late final GeneratedColumn<bool> isMultiUserEnabled = GeneratedColumn<bool>(
    'is_multi_user_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_multi_user_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isPasswordRequiredMeta = const VerificationMeta(
    'isPasswordRequired',
  );
  @override
  late final GeneratedColumn<bool> isPasswordRequired = GeneratedColumn<bool>(
    'is_password_required',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_password_required" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _lastUpdatedDateMeta = const VerificationMeta('lastUpdatedDate');
  @override
  late final GeneratedColumn<DateTime> lastUpdatedDate = GeneratedColumn<DateTime>(
    'last_updated_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lockTimeoutMinutesMeta = const VerificationMeta(
    'lockTimeoutMinutes',
  );
  @override
  late final GeneratedColumn<int> lockTimeoutMinutes = GeneratedColumn<int>(
    'lock_timeout_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(15),
  );
  static const VerificationMeta _logRetentionDaysMeta = const VerificationMeta('logRetentionDays');
  @override
  late final GeneratedColumn<int> logRetentionDays = GeneratedColumn<int>(
    'log_retention_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(90),
  );
  @override
  late final GeneratedColumnWithTypeConverter<PriceConfiguration, String> priceConfiguration =
      GeneratedColumn<String>(
        'price_configuration',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<PriceConfiguration>($SystemRecordsTable.$converterpriceConfiguration);
  static const VerificationMeta _registrationDateMeta = const VerificationMeta('registrationDate');
  @override
  late final GeneratedColumn<DateTime> registrationDate = GeneratedColumn<DateTime>(
    'registration_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SystemUserDataEntry, String> systemUserData =
      GeneratedColumn<String>(
        'system_user_data',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<SystemUserDataEntry>($SystemRecordsTable.$convertersystemUserData);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    isAutoCleanEnabled,
    isMultiUserEnabled,
    isPasswordRequired,
    lastUpdatedDate,
    lockTimeoutMinutes,
    logRetentionDays,
    priceConfiguration,
    registrationDate,
    systemUserData,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'system_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<SystemConfigurationEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('is_auto_clean_enabled')) {
      context.handle(
        _isAutoCleanEnabledMeta,
        isAutoCleanEnabled.isAcceptableOrUnknown(
          data['is_auto_clean_enabled']!,
          _isAutoCleanEnabledMeta,
        ),
      );
    }
    if (data.containsKey('is_multi_user_enabled')) {
      context.handle(
        _isMultiUserEnabledMeta,
        isMultiUserEnabled.isAcceptableOrUnknown(
          data['is_multi_user_enabled']!,
          _isMultiUserEnabledMeta,
        ),
      );
    }
    if (data.containsKey('is_password_required')) {
      context.handle(
        _isPasswordRequiredMeta,
        isPasswordRequired.isAcceptableOrUnknown(
          data['is_password_required']!,
          _isPasswordRequiredMeta,
        ),
      );
    }
    if (data.containsKey('last_updated_date')) {
      context.handle(
        _lastUpdatedDateMeta,
        lastUpdatedDate.isAcceptableOrUnknown(data['last_updated_date']!, _lastUpdatedDateMeta),
      );
    } else if (isInserting) {
      context.missing(_lastUpdatedDateMeta);
    }
    if (data.containsKey('lock_timeout_minutes')) {
      context.handle(
        _lockTimeoutMinutesMeta,
        lockTimeoutMinutes.isAcceptableOrUnknown(
          data['lock_timeout_minutes']!,
          _lockTimeoutMinutesMeta,
        ),
      );
    }
    if (data.containsKey('log_retention_days')) {
      context.handle(
        _logRetentionDaysMeta,
        logRetentionDays.isAcceptableOrUnknown(data['log_retention_days']!, _logRetentionDaysMeta),
      );
    }
    if (data.containsKey('registration_date')) {
      context.handle(
        _registrationDateMeta,
        registrationDate.isAcceptableOrUnknown(data['registration_date']!, _registrationDateMeta),
      );
    } else if (isInserting) {
      context.missing(_registrationDateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SystemConfigurationEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SystemConfigurationEntry(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      priceConfiguration: $SystemRecordsTable.$converterpriceConfiguration.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}price_configuration'],
        )!,
      ),
      systemUserData: $SystemRecordsTable.$convertersystemUserData.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}system_user_data'],
        )!,
      ),
      registrationDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}registration_date'],
      )!,
      lastUpdatedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_updated_date'],
      )!,
      isAutoCleanEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_auto_clean_enabled'],
      )!,
      logRetentionDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}log_retention_days'],
      )!,
      isPasswordRequired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_password_required'],
      )!,
      lockTimeoutMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lock_timeout_minutes'],
      )!,
      isMultiUserEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_multi_user_enabled'],
      )!,
    );
  }

  @override
  $SystemRecordsTable createAlias(String alias) {
    return $SystemRecordsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PriceConfiguration, String, Object?> $converterpriceConfiguration =
      PriceConfigurationCodec.driftConverter;
  static TypeConverter<SystemUserDataEntry, String> $convertersystemUserData =
      const SystemUserDataConverter();
}

class SystemRecordsCompanion extends UpdateCompanion<SystemConfigurationEntry> {
  final Value<int> id;
  final Value<bool> isAutoCleanEnabled;
  final Value<bool> isMultiUserEnabled;
  final Value<bool> isPasswordRequired;
  final Value<DateTime> lastUpdatedDate;
  final Value<int> lockTimeoutMinutes;
  final Value<int> logRetentionDays;
  final Value<PriceConfiguration> priceConfiguration;
  final Value<DateTime> registrationDate;
  final Value<SystemUserDataEntry> systemUserData;
  const SystemRecordsCompanion({
    this.id = const Value.absent(),
    this.isAutoCleanEnabled = const Value.absent(),
    this.isMultiUserEnabled = const Value.absent(),
    this.isPasswordRequired = const Value.absent(),
    this.lastUpdatedDate = const Value.absent(),
    this.lockTimeoutMinutes = const Value.absent(),
    this.logRetentionDays = const Value.absent(),
    this.priceConfiguration = const Value.absent(),
    this.registrationDate = const Value.absent(),
    this.systemUserData = const Value.absent(),
  });
  SystemRecordsCompanion.insert({
    this.id = const Value.absent(),
    this.isAutoCleanEnabled = const Value.absent(),
    this.isMultiUserEnabled = const Value.absent(),
    this.isPasswordRequired = const Value.absent(),
    required DateTime lastUpdatedDate,
    this.lockTimeoutMinutes = const Value.absent(),
    this.logRetentionDays = const Value.absent(),
    required PriceConfiguration priceConfiguration,
    required DateTime registrationDate,
    required SystemUserDataEntry systemUserData,
  }) : lastUpdatedDate = Value(lastUpdatedDate),
       priceConfiguration = Value(priceConfiguration),
       registrationDate = Value(registrationDate),
       systemUserData = Value(systemUserData);
  static Insertable<SystemConfigurationEntry> custom({
    Expression<int>? id,
    Expression<bool>? isAutoCleanEnabled,
    Expression<bool>? isMultiUserEnabled,
    Expression<bool>? isPasswordRequired,
    Expression<DateTime>? lastUpdatedDate,
    Expression<int>? lockTimeoutMinutes,
    Expression<int>? logRetentionDays,
    Expression<String>? priceConfiguration,
    Expression<DateTime>? registrationDate,
    Expression<String>? systemUserData,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (isAutoCleanEnabled != null) 'is_auto_clean_enabled': isAutoCleanEnabled,
      if (isMultiUserEnabled != null) 'is_multi_user_enabled': isMultiUserEnabled,
      if (isPasswordRequired != null) 'is_password_required': isPasswordRequired,
      if (lastUpdatedDate != null) 'last_updated_date': lastUpdatedDate,
      if (lockTimeoutMinutes != null) 'lock_timeout_minutes': lockTimeoutMinutes,
      if (logRetentionDays != null) 'log_retention_days': logRetentionDays,
      if (priceConfiguration != null) 'price_configuration': priceConfiguration,
      if (registrationDate != null) 'registration_date': registrationDate,
      if (systemUserData != null) 'system_user_data': systemUserData,
    });
  }

  SystemRecordsCompanion copyWith({
    Value<int>? id,
    Value<bool>? isAutoCleanEnabled,
    Value<bool>? isMultiUserEnabled,
    Value<bool>? isPasswordRequired,
    Value<DateTime>? lastUpdatedDate,
    Value<int>? lockTimeoutMinutes,
    Value<int>? logRetentionDays,
    Value<PriceConfiguration>? priceConfiguration,
    Value<DateTime>? registrationDate,
    Value<SystemUserDataEntry>? systemUserData,
  }) {
    return SystemRecordsCompanion(
      id: id ?? this.id,
      isAutoCleanEnabled: isAutoCleanEnabled ?? this.isAutoCleanEnabled,
      isMultiUserEnabled: isMultiUserEnabled ?? this.isMultiUserEnabled,
      isPasswordRequired: isPasswordRequired ?? this.isPasswordRequired,
      lastUpdatedDate: lastUpdatedDate ?? this.lastUpdatedDate,
      lockTimeoutMinutes: lockTimeoutMinutes ?? this.lockTimeoutMinutes,
      logRetentionDays: logRetentionDays ?? this.logRetentionDays,
      priceConfiguration: priceConfiguration ?? this.priceConfiguration,
      registrationDate: registrationDate ?? this.registrationDate,
      systemUserData: systemUserData ?? this.systemUserData,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (isAutoCleanEnabled.present) {
      map['is_auto_clean_enabled'] = Variable<bool>(isAutoCleanEnabled.value);
    }
    if (isMultiUserEnabled.present) {
      map['is_multi_user_enabled'] = Variable<bool>(isMultiUserEnabled.value);
    }
    if (isPasswordRequired.present) {
      map['is_password_required'] = Variable<bool>(isPasswordRequired.value);
    }
    if (lastUpdatedDate.present) {
      map['last_updated_date'] = Variable<DateTime>(lastUpdatedDate.value);
    }
    if (lockTimeoutMinutes.present) {
      map['lock_timeout_minutes'] = Variable<int>(lockTimeoutMinutes.value);
    }
    if (logRetentionDays.present) {
      map['log_retention_days'] = Variable<int>(logRetentionDays.value);
    }
    if (priceConfiguration.present) {
      map['price_configuration'] = Variable<String>(
        $SystemRecordsTable.$converterpriceConfiguration.toSql(priceConfiguration.value),
      );
    }
    if (registrationDate.present) {
      map['registration_date'] = Variable<DateTime>(registrationDate.value);
    }
    if (systemUserData.present) {
      map['system_user_data'] = Variable<String>(
        $SystemRecordsTable.$convertersystemUserData.toSql(systemUserData.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SystemRecordsCompanion(')
          ..write('id: $id, ')
          ..write('isAutoCleanEnabled: $isAutoCleanEnabled, ')
          ..write('isMultiUserEnabled: $isMultiUserEnabled, ')
          ..write('isPasswordRequired: $isPasswordRequired, ')
          ..write('lastUpdatedDate: $lastUpdatedDate, ')
          ..write('lockTimeoutMinutes: $lockTimeoutMinutes, ')
          ..write('logRetentionDays: $logRetentionDays, ')
          ..write('priceConfiguration: $priceConfiguration, ')
          ..write('registrationDate: $registrationDate, ')
          ..write('systemUserData: $systemUserData')
          ..write(')'))
        .toString();
  }
}

abstract class _$SystemDatabase extends GeneratedDatabase {
  _$SystemDatabase(QueryExecutor e) : super(e);
  $SystemDatabaseManager get managers => $SystemDatabaseManager(this);
  late final $UsersRecordsTable usersRecords = $UsersRecordsTable(this);
  late final $LogsRecordsTable logsRecords = $LogsRecordsTable(this);
  late final $SystemRecordsTable systemRecords = $SystemRecordsTable(this);
  late final UsersDao usersDao = UsersDao(this as SystemDatabase);
  late final LogDao logDao = LogDao(this as SystemDatabase);
  late final SystemDao systemDao = SystemDao(this as SystemDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [usersRecords, logsRecords, systemRecords];
}

typedef $$UsersRecordsTableCreateCompanionBuilder = UsersRecordsCompanion Function({
  Value<String?> email,
  Value<int> id,
  Value<DateTime?> lastUpdatedDate,
  required String name,
  required String passwordHash,
  required int permission,
  Value<DateTime> registrationDate,
});
typedef $$UsersRecordsTableUpdateCompanionBuilder = UsersRecordsCompanion Function({
  Value<String?> email,
  Value<int> id,
  Value<DateTime?> lastUpdatedDate,
  Value<String> name,
  Value<String> passwordHash,
  Value<int> permission,
  Value<DateTime> registrationDate,
});

class $$UsersRecordsTableFilterComposer extends Composer<_$SystemDatabase, $UsersRecordsTable> {
  $$UsersRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastUpdatedDate => $composableBuilder(
    column: $table.lastUpdatedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get passwordHash =>
      $composableBuilder(column: $table.passwordHash, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get permission =>
      $composableBuilder(column: $table.permission, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get registrationDate => $composableBuilder(
    column: $table.registrationDate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UsersRecordsTableOrderingComposer extends Composer<_$SystemDatabase, $UsersRecordsTable> {
  $$UsersRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastUpdatedDate => $composableBuilder(
    column: $table.lastUpdatedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get passwordHash =>
      $composableBuilder(column: $table.passwordHash, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get permission =>
      $composableBuilder(column: $table.permission, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get registrationDate => $composableBuilder(
    column: $table.registrationDate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsersRecordsTableAnnotationComposer extends Composer<_$SystemDatabase, $UsersRecordsTable> {
  $$UsersRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUpdatedDate =>
      $composableBuilder(column: $table.lastUpdatedDate, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get passwordHash =>
      $composableBuilder(column: $table.passwordHash, builder: (column) => column);

  GeneratedColumn<int> get permission =>
      $composableBuilder(column: $table.permission, builder: (column) => column);

  GeneratedColumn<DateTime> get registrationDate =>
      $composableBuilder(column: $table.registrationDate, builder: (column) => column);
}

class $$UsersRecordsTableTableManager
    extends
        RootTableManager<
          _$SystemDatabase,
          $UsersRecordsTable,
          UserEntry,
          $$UsersRecordsTableFilterComposer,
          $$UsersRecordsTableOrderingComposer,
          $$UsersRecordsTableAnnotationComposer,
          $$UsersRecordsTableCreateCompanionBuilder,
          $$UsersRecordsTableUpdateCompanionBuilder,
          (UserEntry, BaseReferences<_$SystemDatabase, $UsersRecordsTable, UserEntry>),
          UserEntry,
          PrefetchHooks Function()
        > {
  $$UsersRecordsTableTableManager(_$SystemDatabase db, $UsersRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$UsersRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$UsersRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsersRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> email = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<DateTime?> lastUpdatedDate = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> passwordHash = const Value.absent(),
                Value<int> permission = const Value.absent(),
                Value<DateTime> registrationDate = const Value.absent(),
              }) => UsersRecordsCompanion(
                email: email,
                id: id,
                lastUpdatedDate: lastUpdatedDate,
                name: name,
                passwordHash: passwordHash,
                permission: permission,
                registrationDate: registrationDate,
              ),
          createCompanionCallback:
              ({
                Value<String?> email = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<DateTime?> lastUpdatedDate = const Value.absent(),
                required String name,
                required String passwordHash,
                required int permission,
                Value<DateTime> registrationDate = const Value.absent(),
              }) => UsersRecordsCompanion.insert(
                email: email,
                id: id,
                lastUpdatedDate: lastUpdatedDate,
                name: name,
                passwordHash: passwordHash,
                permission: permission,
                registrationDate: registrationDate,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UsersRecordsTable, UserEntry>(table),
                  BaseReferences<_$SystemDatabase, $UsersRecordsTable, UserEntry>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UsersRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$SystemDatabase,
      $UsersRecordsTable,
      UserEntry,
      $$UsersRecordsTableFilterComposer,
      $$UsersRecordsTableOrderingComposer,
      $$UsersRecordsTableAnnotationComposer,
      $$UsersRecordsTableCreateCompanionBuilder,
      $$UsersRecordsTableUpdateCompanionBuilder,
      (UserEntry, BaseReferences<_$SystemDatabase, $UsersRecordsTable, UserEntry>),
      UserEntry,
      PrefetchHooks Function()
    >;
typedef $$LogsRecordsTableCreateCompanionBuilder = LogsRecordsCompanion Function({
  required ActionType actionType,
  Value<String> details,
  required String entity,
  Value<int> id,
  Value<DateTime> lastUpdatedDate,
  Value<DateTime> registrationDate,
  Value<DateTime> timestamp,
  required int userId,
  required String userName,
});
typedef $$LogsRecordsTableUpdateCompanionBuilder = LogsRecordsCompanion Function({
  Value<ActionType> actionType,
  Value<String> details,
  Value<String> entity,
  Value<int> id,
  Value<DateTime> lastUpdatedDate,
  Value<DateTime> registrationDate,
  Value<DateTime> timestamp,
  Value<int> userId,
  Value<String> userName,
});

class $$LogsRecordsTableFilterComposer extends Composer<_$SystemDatabase, $LogsRecordsTable> {
  $$LogsRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<ActionType, ActionType, int> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entity =>
      $composableBuilder(column: $table.entity, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastUpdatedDate => $composableBuilder(
    column: $table.lastUpdatedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get registrationDate => $composableBuilder(
    column: $table.registrationDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userName =>
      $composableBuilder(column: $table.userName, builder: (column) => ColumnFilters(column));
}

class $$LogsRecordsTableOrderingComposer extends Composer<_$SystemDatabase, $LogsRecordsTable> {
  $$LogsRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get actionType =>
      $composableBuilder(column: $table.actionType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entity =>
      $composableBuilder(column: $table.entity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastUpdatedDate => $composableBuilder(
    column: $table.lastUpdatedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get registrationDate => $composableBuilder(
    column: $table.registrationDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userName =>
      $composableBuilder(column: $table.userName, builder: (column) => ColumnOrderings(column));
}

class $$LogsRecordsTableAnnotationComposer extends Composer<_$SystemDatabase, $LogsRecordsTable> {
  $$LogsRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<ActionType, int> get actionType =>
      $composableBuilder(column: $table.actionType, builder: (column) => column);

  GeneratedColumn<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => column);

  GeneratedColumn<String> get entity =>
      $composableBuilder(column: $table.entity, builder: (column) => column);

  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUpdatedDate =>
      $composableBuilder(column: $table.lastUpdatedDate, builder: (column) => column);

  GeneratedColumn<DateTime> get registrationDate =>
      $composableBuilder(column: $table.registrationDate, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get userName =>
      $composableBuilder(column: $table.userName, builder: (column) => column);
}

class $$LogsRecordsTableTableManager
    extends
        RootTableManager<
          _$SystemDatabase,
          $LogsRecordsTable,
          LogsRecord,
          $$LogsRecordsTableFilterComposer,
          $$LogsRecordsTableOrderingComposer,
          $$LogsRecordsTableAnnotationComposer,
          $$LogsRecordsTableCreateCompanionBuilder,
          $$LogsRecordsTableUpdateCompanionBuilder,
          (LogsRecord, BaseReferences<_$SystemDatabase, $LogsRecordsTable, LogsRecord>),
          LogsRecord,
          PrefetchHooks Function()
        > {
  $$LogsRecordsTableTableManager(_$SystemDatabase db, $LogsRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$LogsRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$LogsRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LogsRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<ActionType> actionType = const Value.absent(),
                Value<String> details = const Value.absent(),
                Value<String> entity = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<DateTime> lastUpdatedDate = const Value.absent(),
                Value<DateTime> registrationDate = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<int> userId = const Value.absent(),
                Value<String> userName = const Value.absent(),
              }) => LogsRecordsCompanion(
                actionType: actionType,
                details: details,
                entity: entity,
                id: id,
                lastUpdatedDate: lastUpdatedDate,
                registrationDate: registrationDate,
                timestamp: timestamp,
                userId: userId,
                userName: userName,
              ),
          createCompanionCallback:
              ({
                required ActionType actionType,
                Value<String> details = const Value.absent(),
                required String entity,
                Value<int> id = const Value.absent(),
                Value<DateTime> lastUpdatedDate = const Value.absent(),
                Value<DateTime> registrationDate = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                required int userId,
                required String userName,
              }) => LogsRecordsCompanion.insert(
                actionType: actionType,
                details: details,
                entity: entity,
                id: id,
                lastUpdatedDate: lastUpdatedDate,
                registrationDate: registrationDate,
                timestamp: timestamp,
                userId: userId,
                userName: userName,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LogsRecordsTable, LogsRecord>(table),
                  BaseReferences<_$SystemDatabase, $LogsRecordsTable, LogsRecord>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LogsRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$SystemDatabase,
      $LogsRecordsTable,
      LogsRecord,
      $$LogsRecordsTableFilterComposer,
      $$LogsRecordsTableOrderingComposer,
      $$LogsRecordsTableAnnotationComposer,
      $$LogsRecordsTableCreateCompanionBuilder,
      $$LogsRecordsTableUpdateCompanionBuilder,
      (LogsRecord, BaseReferences<_$SystemDatabase, $LogsRecordsTable, LogsRecord>),
      LogsRecord,
      PrefetchHooks Function()
    >;
typedef $$SystemRecordsTableCreateCompanionBuilder = SystemRecordsCompanion Function({
  Value<int> id,
  Value<bool> isAutoCleanEnabled,
  Value<bool> isMultiUserEnabled,
  Value<bool> isPasswordRequired,
  required DateTime lastUpdatedDate,
  Value<int> lockTimeoutMinutes,
  Value<int> logRetentionDays,
  required PriceConfiguration priceConfiguration,
  required DateTime registrationDate,
  required SystemUserDataEntry systemUserData,
});
typedef $$SystemRecordsTableUpdateCompanionBuilder = SystemRecordsCompanion Function({
  Value<int> id,
  Value<bool> isAutoCleanEnabled,
  Value<bool> isMultiUserEnabled,
  Value<bool> isPasswordRequired,
  Value<DateTime> lastUpdatedDate,
  Value<int> lockTimeoutMinutes,
  Value<int> logRetentionDays,
  Value<PriceConfiguration> priceConfiguration,
  Value<DateTime> registrationDate,
  Value<SystemUserDataEntry> systemUserData,
});

class $$SystemRecordsTableFilterComposer extends Composer<_$SystemDatabase, $SystemRecordsTable> {
  $$SystemRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isAutoCleanEnabled => $composableBuilder(
    column: $table.isAutoCleanEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isMultiUserEnabled => $composableBuilder(
    column: $table.isMultiUserEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPasswordRequired => $composableBuilder(
    column: $table.isPasswordRequired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastUpdatedDate => $composableBuilder(
    column: $table.lastUpdatedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lockTimeoutMinutes => $composableBuilder(
    column: $table.lockTimeoutMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get logRetentionDays => $composableBuilder(
    column: $table.logRetentionDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PriceConfiguration, PriceConfiguration, String>
  get priceConfiguration => $composableBuilder(
    column: $table.priceConfiguration,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get registrationDate => $composableBuilder(
    column: $table.registrationDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SystemUserDataEntry, SystemUserDataEntry, String>
  get systemUserData => $composableBuilder(
    column: $table.systemUserData,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$SystemRecordsTableOrderingComposer extends Composer<_$SystemDatabase, $SystemRecordsTable> {
  $$SystemRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isAutoCleanEnabled => $composableBuilder(
    column: $table.isAutoCleanEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isMultiUserEnabled => $composableBuilder(
    column: $table.isMultiUserEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPasswordRequired => $composableBuilder(
    column: $table.isPasswordRequired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastUpdatedDate => $composableBuilder(
    column: $table.lastUpdatedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lockTimeoutMinutes => $composableBuilder(
    column: $table.lockTimeoutMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get logRetentionDays => $composableBuilder(
    column: $table.logRetentionDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priceConfiguration => $composableBuilder(
    column: $table.priceConfiguration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get registrationDate => $composableBuilder(
    column: $table.registrationDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get systemUserData => $composableBuilder(
    column: $table.systemUserData,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SystemRecordsTableAnnotationComposer
    extends Composer<_$SystemDatabase, $SystemRecordsTable> {
  $$SystemRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get isAutoCleanEnabled =>
      $composableBuilder(column: $table.isAutoCleanEnabled, builder: (column) => column);

  GeneratedColumn<bool> get isMultiUserEnabled =>
      $composableBuilder(column: $table.isMultiUserEnabled, builder: (column) => column);

  GeneratedColumn<bool> get isPasswordRequired =>
      $composableBuilder(column: $table.isPasswordRequired, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUpdatedDate =>
      $composableBuilder(column: $table.lastUpdatedDate, builder: (column) => column);

  GeneratedColumn<int> get lockTimeoutMinutes =>
      $composableBuilder(column: $table.lockTimeoutMinutes, builder: (column) => column);

  GeneratedColumn<int> get logRetentionDays =>
      $composableBuilder(column: $table.logRetentionDays, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PriceConfiguration, String> get priceConfiguration =>
      $composableBuilder(column: $table.priceConfiguration, builder: (column) => column);

  GeneratedColumn<DateTime> get registrationDate =>
      $composableBuilder(column: $table.registrationDate, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SystemUserDataEntry, String> get systemUserData =>
      $composableBuilder(column: $table.systemUserData, builder: (column) => column);
}

class $$SystemRecordsTableTableManager
    extends
        RootTableManager<
          _$SystemDatabase,
          $SystemRecordsTable,
          SystemConfigurationEntry,
          $$SystemRecordsTableFilterComposer,
          $$SystemRecordsTableOrderingComposer,
          $$SystemRecordsTableAnnotationComposer,
          $$SystemRecordsTableCreateCompanionBuilder,
          $$SystemRecordsTableUpdateCompanionBuilder,
          (
            SystemConfigurationEntry,
            BaseReferences<_$SystemDatabase, $SystemRecordsTable, SystemConfigurationEntry>,
          ),
          SystemConfigurationEntry,
          PrefetchHooks Function()
        > {
  $$SystemRecordsTableTableManager(_$SystemDatabase db, $SystemRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$SystemRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SystemRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SystemRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> isAutoCleanEnabled = const Value.absent(),
                Value<bool> isMultiUserEnabled = const Value.absent(),
                Value<bool> isPasswordRequired = const Value.absent(),
                Value<DateTime> lastUpdatedDate = const Value.absent(),
                Value<int> lockTimeoutMinutes = const Value.absent(),
                Value<int> logRetentionDays = const Value.absent(),
                Value<PriceConfiguration> priceConfiguration = const Value.absent(),
                Value<DateTime> registrationDate = const Value.absent(),
                Value<SystemUserDataEntry> systemUserData = const Value.absent(),
              }) => SystemRecordsCompanion(
                id: id,
                isAutoCleanEnabled: isAutoCleanEnabled,
                isMultiUserEnabled: isMultiUserEnabled,
                isPasswordRequired: isPasswordRequired,
                lastUpdatedDate: lastUpdatedDate,
                lockTimeoutMinutes: lockTimeoutMinutes,
                logRetentionDays: logRetentionDays,
                priceConfiguration: priceConfiguration,
                registrationDate: registrationDate,
                systemUserData: systemUserData,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> isAutoCleanEnabled = const Value.absent(),
                Value<bool> isMultiUserEnabled = const Value.absent(),
                Value<bool> isPasswordRequired = const Value.absent(),
                required DateTime lastUpdatedDate,
                Value<int> lockTimeoutMinutes = const Value.absent(),
                Value<int> logRetentionDays = const Value.absent(),
                required PriceConfiguration priceConfiguration,
                required DateTime registrationDate,
                required SystemUserDataEntry systemUserData,
              }) => SystemRecordsCompanion.insert(
                id: id,
                isAutoCleanEnabled: isAutoCleanEnabled,
                isMultiUserEnabled: isMultiUserEnabled,
                isPasswordRequired: isPasswordRequired,
                lastUpdatedDate: lastUpdatedDate,
                lockTimeoutMinutes: lockTimeoutMinutes,
                logRetentionDays: logRetentionDays,
                priceConfiguration: priceConfiguration,
                registrationDate: registrationDate,
                systemUserData: systemUserData,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SystemRecordsTable, SystemConfigurationEntry>(table),
                  BaseReferences<_$SystemDatabase, $SystemRecordsTable, SystemConfigurationEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SystemRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$SystemDatabase,
      $SystemRecordsTable,
      SystemConfigurationEntry,
      $$SystemRecordsTableFilterComposer,
      $$SystemRecordsTableOrderingComposer,
      $$SystemRecordsTableAnnotationComposer,
      $$SystemRecordsTableCreateCompanionBuilder,
      $$SystemRecordsTableUpdateCompanionBuilder,
      (
        SystemConfigurationEntry,
        BaseReferences<_$SystemDatabase, $SystemRecordsTable, SystemConfigurationEntry>,
      ),
      SystemConfigurationEntry,
      PrefetchHooks Function()
    >;

class $SystemDatabaseManager {
  final _$SystemDatabase _db;
  $SystemDatabaseManager(this._db);
  $$UsersRecordsTableTableManager get usersRecords =>
      $$UsersRecordsTableTableManager(_db, _db.usersRecords);
  $$LogsRecordsTableTableManager get logsRecords =>
      $$LogsRecordsTableTableManager(_db, _db.logsRecords);
  $$SystemRecordsTableTableManager get systemRecords =>
      $$SystemRecordsTableTableManager(_db, _db.systemRecords);
}
