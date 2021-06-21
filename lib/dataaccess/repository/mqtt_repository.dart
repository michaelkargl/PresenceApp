import 'package:hello_mqtt/dataaccess/application_db.dart';

abstract class IMqttRepository {
  // TODO #34: Once settings are persisted, remove these
  String get topic;
  String get url;
  String get username;
  String get password;
  int get port;

  Stream<MqttSettings> watch();

  Future<MqttSettings?> getSingle();
  Future<int> update(int id, MqttSettingsEntityCompanion deltaCompanion);
  Future<int> insert(MqttSettingsEntityCompanion deltaCompanion);
}


class MqttRepository implements IMqttRepository {
  //TODO #22: Use MoorDaos instead of god-object
  final ApplicationDb _database;

  MqttRepository(this._database);

  // TODO #34: As a first step, move these into configuration
  // One can use a public broker for testing
  // Use https://test.mosquitto.org/ as broker
  //     Broker: ws://test.mosquitto.org
  //     Path: /mqtt
  //     Port: 8080
  // and use the emqx dashboard to monitor the traffic
  // https://www.emqx.io/mqtt/public-mqtt5-broker
  @override String get topic => 'mqtt_mobile';
  @override String get url => 'ws://test.mosquitto.org';
  @override int get port => 8080;
  @override String get username => '';
  @override String get password => '';

  @override
  Stream<MqttSettings> watch() {
    final query = _database.select(_database.mqttSettingsEntity)..limit(1);
    return query.watchSingle();
  }

  /// Returns the id of the inserted element
  @override
  Future<int> update(int id, MqttSettingsEntityCompanion deltaCompanion) async {
    print("Updating mqtt_setting $id");

    final query = _database.update(_database.mqttSettingsEntity)
      ..where((settings) => settings.id.equals(id));

    return await query.write(deltaCompanion);
  }

  @override
  Future<int> insert(MqttSettingsEntityCompanion deltaCompanion) async {
    print("Inserting ${deltaCompanion.runtimeType} with id ${deltaCompanion.id.value}");
    return await _database.into(_database.mqttSettingsEntity).insert(deltaCompanion);
  }

  @override
  Future<MqttSettings?> getSingle() async {
    final query = _database.select(_database.mqttSettingsEntity)..limit(1);
    final settings = await query.getSingleOrNull();
    
    return settings;
  }
}
