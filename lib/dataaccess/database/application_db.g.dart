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
  final String? cubeHttpAddress;
  MqttSettings(
      {required this.id,
      this.brokerHost,
      required this.brokerPort,
      this.commandTopic,
      this.brokerUsername,
      this.brokerPassword,
      this.cubeHttpAddress});
  factory MqttSettings.fromData(Map<String, dynamic> data, GeneratedDatabase db,
      {String? prefix}) {
    final effectivePrefix = prefix ?? '';
    return MqttSettings(
      id: const IntType()
          .mapFromDatabaseResponse(data['${effectivePrefix}id'])!,
      brokerHost: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}broker_host']),
      brokerPort: const IntType()
          .mapFromDatabaseResponse(data['${effectivePrefix}broker_port'])!,
      commandTopic: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}command_topic']),
      brokerUsername: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}broker_username']),
      brokerPassword: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}broker_password']),
      cubeHttpAddress: const StringType()
          .mapFromDatabaseResponse(data['${effectivePrefix}cube_http_address']),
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
    if (!nullToAbsent || cubeHttpAddress != null) {
      map['cube_http_address'] = Variable<String?>(cubeHttpAddress);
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
      cubeHttpAddress: cubeHttpAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(cubeHttpAddress),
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
      cubeHttpAddress: serializer.fromJson<String?>(json['cubeHttpAddress']),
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
      'cubeHttpAddress': serializer.toJson<String?>(cubeHttpAddress),
    };
  }

  MqttSettings copyWith(
          {int? id,
          String? brokerHost,
          int? brokerPort,
          String? commandTopic,
          String? brokerUsername,
          String? brokerPassword,
          String? cubeHttpAddress}) =>
      MqttSettings(
        id: id ?? this.id,
        brokerHost: brokerHost ?? this.brokerHost,
        brokerPort: brokerPort ?? this.brokerPort,
        commandTopic: commandTopic ?? this.commandTopic,
        brokerUsername: brokerUsername ?? this.brokerUsername,
        brokerPassword: brokerPassword ?? this.brokerPassword,
        cubeHttpAddress: cubeHttpAddress ?? this.cubeHttpAddress,
      );
  @override
  String toString() {
    return (StringBuffer('MqttSettings(')
          ..write('id: $id, ')
          ..write('brokerHost: $brokerHost, ')
          ..write('brokerPort: $brokerPort, ')
          ..write('commandTopic: $commandTopic, ')
          ..write('brokerUsername: $brokerUsername, ')
          ..write('brokerPassword: $brokerPassword, ')
          ..write('cubeHttpAddress: $cubeHttpAddress')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, brokerHost, brokerPort, commandTopic,
      brokerUsername, brokerPassword, cubeHttpAddress);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MqttSettings &&
          other.id == this.id &&
          other.brokerHost == this.brokerHost &&
          other.brokerPort == this.brokerPort &&
          other.commandTopic == this.commandTopic &&
          other.brokerUsername == this.brokerUsername &&
          other.brokerPassword == this.brokerPassword &&
          other.cubeHttpAddress == this.cubeHttpAddress);
}

class MqttSettingsEntityCompanion extends UpdateCompanion<MqttSettings> {
  final Value<int> id;
  final Value<String?> brokerHost;
  final Value<int> brokerPort;
  final Value<String?> commandTopic;
  final Value<String?> brokerUsername;
  final Value<String?> brokerPassword;
  final Value<String?> cubeHttpAddress;
  const MqttSettingsEntityCompanion({
    this.id = const Value.absent(),
    this.brokerHost = const Value.absent(),
    this.brokerPort = const Value.absent(),
    this.commandTopic = const Value.absent(),
    this.brokerUsername = const Value.absent(),
    this.brokerPassword = const Value.absent(),
    this.cubeHttpAddress = const Value.absent(),
  });
  MqttSettingsEntityCompanion.insert({
    this.id = const Value.absent(),
    this.brokerHost = const Value.absent(),
    required int brokerPort,
    this.commandTopic = const Value.absent(),
    this.brokerUsername = const Value.absent(),
    this.brokerPassword = const Value.absent(),
    this.cubeHttpAddress = const Value.absent(),
  }) : brokerPort = Value(brokerPort);
  static Insertable<MqttSettings> custom({
    Expression<int>? id,
    Expression<String?>? brokerHost,
    Expression<int>? brokerPort,
    Expression<String?>? commandTopic,
    Expression<String?>? brokerUsername,
    Expression<String?>? brokerPassword,
    Expression<String?>? cubeHttpAddress,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (brokerHost != null) 'broker_host': brokerHost,
      if (brokerPort != null) 'broker_port': brokerPort,
      if (commandTopic != null) 'command_topic': commandTopic,
      if (brokerUsername != null) 'broker_username': brokerUsername,
      if (brokerPassword != null) 'broker_password': brokerPassword,
      if (cubeHttpAddress != null) 'cube_http_address': cubeHttpAddress,
    });
  }

  MqttSettingsEntityCompanion copyWith(
      {Value<int>? id,
      Value<String?>? brokerHost,
      Value<int>? brokerPort,
      Value<String?>? commandTopic,
      Value<String?>? brokerUsername,
      Value<String?>? brokerPassword,
      Value<String?>? cubeHttpAddress}) {
    return MqttSettingsEntityCompanion(
      id: id ?? this.id,
      brokerHost: brokerHost ?? this.brokerHost,
      brokerPort: brokerPort ?? this.brokerPort,
      commandTopic: commandTopic ?? this.commandTopic,
      brokerUsername: brokerUsername ?? this.brokerUsername,
      brokerPassword: brokerPassword ?? this.brokerPassword,
      cubeHttpAddress: cubeHttpAddress ?? this.cubeHttpAddress,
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
    if (cubeHttpAddress.present) {
      map['cube_http_address'] = Variable<String?>(cubeHttpAddress.value);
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
          ..write('brokerPassword: $brokerPassword, ')
          ..write('cubeHttpAddress: $cubeHttpAddress')
          ..write(')'))
        .toString();
  }
}

class $MqttSettingsEntityTable extends MqttSettingsEntity
    with TableInfo<$MqttSettingsEntityTable, MqttSettings> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MqttSettingsEntityTable(this.attachedDatabase, [this._alias]);
  final VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int?> id = GeneratedColumn<int?>(
      'id', aliasedName, false,
      type: const IntType(),
      requiredDuringInsert: false,
      defaultConstraints: 'PRIMARY KEY AUTOINCREMENT');
  final VerificationMeta _brokerHostMeta = const VerificationMeta('brokerHost');
  @override
  late final GeneratedColumn<String?> brokerHost = GeneratedColumn<String?>(
      'broker_host', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 65536),
      type: const StringType(),
      requiredDuringInsert: false);
  final VerificationMeta _brokerPortMeta = const VerificationMeta('brokerPort');
  @override
  late final GeneratedColumn<int?> brokerPort = GeneratedColumn<int?>(
      'broker_port', aliasedName, false,
      type: const IntType(), requiredDuringInsert: true);
  final VerificationMeta _commandTopicMeta =
      const VerificationMeta('commandTopic');
  @override
  late final GeneratedColumn<String?> commandTopic = GeneratedColumn<String?>(
      'command_topic', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 16384),
      type: const StringType(),
      requiredDuringInsert: false);
  final VerificationMeta _brokerUsernameMeta =
      const VerificationMeta('brokerUsername');
  @override
  late final GeneratedColumn<String?> brokerUsername = GeneratedColumn<String?>(
      'broker_username', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 16384),
      type: const StringType(),
      requiredDuringInsert: false);
  final VerificationMeta _brokerPasswordMeta =
      const VerificationMeta('brokerPassword');
  @override
  late final GeneratedColumn<String?> brokerPassword = GeneratedColumn<String?>(
      'broker_password', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 16384),
      type: const StringType(),
      requiredDuringInsert: false);
  final VerificationMeta _cubeHttpAddressMeta =
      const VerificationMeta('cubeHttpAddress');
  @override
  late final GeneratedColumn<String?> cubeHttpAddress =
      GeneratedColumn<String?>('cube_http_address', aliasedName, true,
          additionalChecks:
              GeneratedColumn.checkTextLength(maxTextLength: 65536),
          type: const StringType(),
          requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        brokerHost,
        brokerPort,
        commandTopic,
        brokerUsername,
        brokerPassword,
        cubeHttpAddress
      ];
  @override
  String get aliasedName => _alias ?? 'mqtt_settings_entity';
  @override
  String get actualTableName => 'mqtt_settings_entity';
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
    if (data.containsKey('cube_http_address')) {
      context.handle(
          _cubeHttpAddressMeta,
          cubeHttpAddress.isAcceptableOrUnknown(
              data['cube_http_address']!, _cubeHttpAddressMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MqttSettings map(Map<String, dynamic> data, {String? tablePrefix}) {
    return MqttSettings.fromData(data, attachedDatabase,
        prefix: tablePrefix != null ? '$tablePrefix.' : null);
  }

  @override
  $MqttSettingsEntityTable createAlias(String alias) {
    return $MqttSettingsEntityTable(attachedDatabase, alias);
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
