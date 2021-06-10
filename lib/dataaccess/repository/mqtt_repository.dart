import 'package:hello_mqtt/dataaccess/application_db.dart';

abstract class IMqttRepository {
  // TODO #34: Once settings are persisted, remove these
  String get topic;
  String get url;
  String get username;
  String get password;
  int get port;

  Stream<MqttSettings> watch();
  Future<int> update(int id, MqttSettingsEntityCompanion deltaCompanion);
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
  String get topic => 'mqtt_mobile';
  String get url => 'ws://test.mosquitto.org';
  int get port => 8080;
  String get username => '';
  String get password => '';

  Stream<MqttSettings> watch() {
    final query = _database.select(_database.mqttSettingsEntity)..limit(1);
    //..where((settings) => settings.id.equals(id));

    return query.watchSingle();
  }

  /// Returns the id of the inserted element
  Future<int> update(int id, MqttSettingsEntityCompanion deltaCompanion) async {
    print("Updating mqtt_setting $id");

    final query = _database.update(_database.mqttSettingsEntity)
      ..where((settings) => settings.id.equals(id));

    return await query.write(deltaCompanion);
  }
}
