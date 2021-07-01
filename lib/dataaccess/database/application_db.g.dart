// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'application_db.dart';

// **************************************************************************
// MoorGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps, unnecessary_this
class MqttSettings extends DataClass implements Insertable<MqttSettings> {
  final int id;
  final String? brokerHost;
  final int brokerPort;
  final String? commandTopic;
  final String? brokerUsername;
  final String? brokerPassword;
  MqttSettings(
      {required this.id,
      this.brokerHost,
      required this.brokerPort,
      this.commandTopic,
      this.brokerUsername,
      this.brokerPassword});
  factory MqttSettings.fromData(Map<String, dynamic> data, GeneratedDatabase db,
      {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    final intType = db.typeSystem.forDartType<int>();
    final stringType = db.typeSystem.forDartType<String>();
    return MqttSettings(
      id: intType.mapFromDatabaseResponse(data['${effectivePrefix}id'])!,
      brokerHost: stringType
          .mapFromDatabaseResponse(data['${effectivePrefix}broker_host']),
      brokerPort: intType
          .mapFromDatabaseResponse(data['${effectivePrefix}broker_port'])!,
      commandTopic: stringType
          .mapFromDatabaseResponse(data['${effectivePrefix}command_topic']),
      brokerUsername: stringType
          .mapFromDatabaseResponse(data['${effectivePrefix}broker_username']),
      brokerPassword: stringType
          .mapFromDatabaseResponse(data['${effectivePrefix}broker_password']),
    );
  }
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || brokerHost != null) {
      map['broker_host'] = Variable<String?>(brokerHost);
    }
    map['broker_port'] = Variable<int>(brokerPort);
    if (!nullToAbsent || commandTopic != null) {
      map['command_topic'] = Variable<String?>(commandTopic);
    }
    if (!nullToAbsent || brokerUsername != null) {
      map['broker_username'] = Variable<String?>(brokerUsername);
    }
    if (!nullToAbsent || brokerPassword != null) {
      map['broker_password'] = Variable<String?>(brokerPassword);
    }
    return map;
  }

  MqttSettingsEntityCompanion toCompanion(bool nullToAbsent) {
    return MqttSettingsEntityCompanion(
      id: Value(id),
      brokerHost: brokerHost == null && nullToAbsent
          ? const Value.absent()
          : Value(brokerHost),
      brokerPort: Value(brokerPort),
      commandTopic: commandTopic == null && nullToAbsent
          ? const Value.absent()
          : Value(commandTopic),
      brokerUsername: brokerUsername == null && nullToAbsent
          ? const Value.absent()
          : Value(brokerUsername),
      brokerPassword: brokerPassword == null && nullToAbsent
          ? const Value.absent()
          : Value(brokerPassword),
    );
  }

  factory MqttSettings.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return MqttSettings(
      id: serializer.fromJson<int>(json['id']),
      brokerHost: serializer.fromJson<String?>(json['brokerHost']),
      brokerPort: serializer.fromJson<int>(json['brokerPort']),
      commandTopic: serializer.fromJson<String?>(json['commandTopic']),
      brokerUsername: serializer.fromJson<String?>(json['brokerUsername']),
      brokerPassword: serializer.fromJson<String?>(json['brokerPassword']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= moorRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'brokerHost': serializer.toJson<String?>(brokerHost),
      'brokerPort': serializer.toJson<int>(brokerPort),
      'commandTopic': serializer.toJson<String?>(commandTopic),
      'brokerUsername': serializer.toJson<String?>(brokerUsername),
      'brokerPassword': serializer.toJson<String?>(brokerPassword),
    };
  }

  MqttSettings copyWith(
          {int? id,
          String? brokerHost,
          int? brokerPort,
          String? commandTopic,
          String? brokerUsername,
          String? brokerPassword}) =>
      MqttSettings(
        id: id ?? this.id,
        brokerHost: brokerHost ?? this.brokerHost,
        brokerPort: brokerPort ?? this.brokerPort,
        commandTopic: commandTopic ?? this.commandTopic,
        brokerUsername: brokerUsername ?? this.brokerUsername,
        brokerPassword: brokerPassword ?? this.brokerPassword,
      );
  @override
  String toString() {
    return (StringBuffer('MqttSettings(')
          ..write('id: $id, ')
          ..write('brokerHost: $brokerHost, ')
          ..write('brokerPort: $brokerPort, ')
          ..write('commandTopic: $commandTopic, ')
          ..write('brokerUsername: $brokerUsername, ')
          ..write('brokerPassword: $brokerPassword')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => $mrjf($mrjc(
      id.hashCode,
      $mrjc(
          brokerHost.hashCode,
          $mrjc(
              brokerPort.hashCode,
              $mrjc(commandTopic.hashCode,
                  $mrjc(brokerUsername.hashCode, brokerPassword.hashCode))))));
  @override
  bool operator ==(dynamic other) =>
      identical(this, other) ||
      (other is MqttSettings &&
          other.id == this.id &&
          other.brokerHost == this.brokerHost &&
          other.brokerPort == this.brokerPort &&
          other.commandTopic == this.commandTopic &&
          other.brokerUsername == this.brokerUsername &&
          other.brokerPassword == this.brokerPassword);
}

class MqttSettingsEntityCompanion extends UpdateCompanion<MqttSettings> {
  final Value<int> id;
  final Value<String?> brokerHost;
  final Value<int> brokerPort;
  final Value<String?> commandTopic;
  final Value<String?> brokerUsername;
  final Value<String?> brokerPassword;
  const MqttSettingsEntityCompanion({
    this.id = const Value.absent(),
    this.brokerHost = const Value.absent(),
    this.brokerPort = const Value.absent(),
    this.commandTopic = const Value.absent(),
    this.brokerUsername = const Value.absent(),
    this.brokerPassword = const Value.absent(),
  });
  MqttSettingsEntityCompanion.insert({
    this.id = const Value.absent(),
    this.brokerHost = const Value.absent(),
    required int brokerPort,
    this.commandTopic = const Value.absent(),
    this.brokerUsername = const Value.absent(),
    this.brokerPassword = const Value.absent(),
  }) : brokerPort = Value(brokerPort);
  static Insertable<MqttSettings> custom({
    Expression<int>? id,
    Expression<String?>? brokerHost,
    Expression<int>? brokerPort,
    Expression<String?>? commandTopic,
    Expression<String?>? brokerUsername,
    Expression<String?>? brokerPassword,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (brokerHost != null) 'broker_host': brokerHost,
      if (brokerPort != null) 'broker_port': brokerPort,
      if (commandTopic != null) 'command_topic': commandTopic,
      if (brokerUsername != null) 'broker_username': brokerUsername,
      if (brokerPassword != null) 'broker_password': brokerPassword,
    });
  }

  MqttSettingsEntityCompanion copyWith(
      {Value<int>? id,
      Value<String?>? brokerHost,
      Value<int>? brokerPort,
      Value<String?>? commandTopic,
      Value<String?>? brokerUsername,
      Value<String?>? brokerPassword}) {
    return MqttSettingsEntityCompanion(
      id: id ?? this.id,
      brokerHost: brokerHost ?? this.brokerHost,
      brokerPort: brokerPort ?? this.brokerPort,
      commandTopic: commandTopic ?? this.commandTopic,
      brokerUsername: brokerUsername ?? this.brokerUsername,
      brokerPassword: brokerPassword ?? this.brokerPassword,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (brokerHost.present) {
      map['broker_host'] = Variable<String?>(brokerHost.value);
    }
    if (brokerPort.present) {
      map['broker_port'] = Variable<int>(brokerPort.value);
    }
    if (commandTopic.present) {
      map['command_topic'] = Variable<String?>(commandTopic.value);
    }
    if (brokerUsername.present) {
      map['broker_username'] = Variable<String?>(brokerUsername.value);
    }
    if (brokerPassword.present) {
      map['broker_password'] = Variable<String?>(brokerPassword.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MqttSettingsEntityCompanion(')
          ..write('id: $id, ')
          ..write('brokerHost: $brokerHost, ')
          ..write('brokerPort: $brokerPort, ')
          ..write('commandTopic: $commandTopic, ')
          ..write('brokerUsername: $brokerUsername, ')
          ..write('brokerPassword: $brokerPassword')
          ..write(')'))
        .toString();
  }
}

class $MqttSettingsEntityTable extends MqttSettingsEntity
    with TableInfo<$MqttSettingsEntityTable, MqttSettings> {
  final GeneratedDatabase _db;
  final String? _alias;
  $MqttSettingsEntityTable(this._db, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedIntColumn id = _constructId();
  GeneratedIntColumn _constructId() {
    return GeneratedIntColumn('id', $tableName, false,
        hasAutoIncrement: true, declaredAsPrimaryKey: true);
  }

  final VerificationMeta _brokerHostMeta = const VerificationMeta('brokerHost');
  @override
  late final GeneratedTextColumn brokerHost = _constructBrokerHost();
  GeneratedTextColumn _constructBrokerHost() {
    return GeneratedTextColumn('broker_host', $tableName, true,
        maxTextLength: 65536);
  }

  final VerificationMeta _brokerPortMeta = const VerificationMeta('brokerPort');
  @override
  late final GeneratedIntColumn brokerPort = _constructBrokerPort();
  GeneratedIntColumn _constructBrokerPort() {
    return GeneratedIntColumn(
      'broker_port',
      $tableName,
      false,
    );
  }

  final VerificationMeta _commandTopicMeta =
      const VerificationMeta('commandTopic');
  @override
  late final GeneratedTextColumn commandTopic = _constructCommandTopic();
  GeneratedTextColumn _constructCommandTopic() {
    return GeneratedTextColumn('command_topic', $tableName, true,
        maxTextLength: 16384);
  }

  final VerificationMeta _brokerUsernameMeta =
      const VerificationMeta('brokerUsername');
  @override
  late final GeneratedTextColumn brokerUsername = _constructBrokerUsername();
  GeneratedTextColumn _constructBrokerUsername() {
    return GeneratedTextColumn('broker_username', $tableName, true,
        maxTextLength: 16384);
  }

  final VerificationMeta _brokerPasswordMeta =
      const VerificationMeta('brokerPassword');
  @override
  late final GeneratedTextColumn brokerPassword = _constructBrokerPassword();
  GeneratedTextColumn _constructBrokerPassword() {
    return GeneratedTextColumn('broker_password', $tableName, true,
        maxTextLength: 16384);
  }

  @override
  List<GeneratedColumn> get $columns => [
        id,
        brokerHost,
        brokerPort,
        commandTopic,
        brokerUsername,
        brokerPassword
      ];
  @override
  $MqttSettingsEntityTable get asDslTable => this;
  @override
  String get $tableName => _alias ?? 'mqtt_settings_entity';
  @override
  final String actualTableName = 'mqtt_settings_entity';
  @override
  VerificationContext validateIntegrity(Insertable<MqttSettings> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('broker_host')) {
      context.handle(
          _brokerHostMeta,
          brokerHost.isAcceptableOrUnknown(
              data['broker_host']!, _brokerHostMeta));
    }
    if (data.containsKey('broker_port')) {
      context.handle(
          _brokerPortMeta,
          brokerPort.isAcceptableOrUnknown(
              data['broker_port']!, _brokerPortMeta));
    } else if (isInserting) {
      context.missing(_brokerPortMeta);
    }
    if (data.containsKey('command_topic')) {
      context.handle(
          _commandTopicMeta,
          commandTopic.isAcceptableOrUnknown(
              data['command_topic']!, _commandTopicMeta));
    }
    if (data.containsKey('broker_username')) {
      context.handle(
          _brokerUsernameMeta,
          brokerUsername.isAcceptableOrUnknown(
              data['broker_username']!, _brokerUsernameMeta));
    }
    if (data.containsKey('broker_password')) {
      context.handle(
          _brokerPasswordMeta,
          brokerPassword.isAcceptableOrUnknown(
              data['broker_password']!, _brokerPasswordMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MqttSettings map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : null;
    return MqttSettings.fromData(data, _db, prefix: effectivePrefix);
  }

  @override
  $MqttSettingsEntityTable createAlias(String alias) {
    return $MqttSettingsEntityTable(_db, alias);
  }
}

abstract class _$ApplicationDb extends GeneratedDatabase {
  _$ApplicationDb(QueryExecutor e) : super(SqlTypeSystem.defaultInstance, e);
  late final $MqttSettingsEntityTable mqttSettingsEntity =
      $MqttSettingsEntityTable(this);
  @override
  Iterable<TableInfo> get allTables => allSchemaEntities.whereType<TableInfo>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [mqttSettingsEntity];
}
