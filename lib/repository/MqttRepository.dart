import 'package:hello_mqtt/dataaccess/ApplicationDb.dart';
import 'package:moor/moor.dart';

abstract class IMqttRepository {
  // TODO: Once settings are persisted, remove these
  String get topic;
  String get url;
  String get username;
  String get password;
  int get port;

  Stream<MqttSettings> watchById(int id);
  Future<int> update(MqttSettingsEntityCompanion deltaCompanion);
}

// TODO: Research Moor Daos
class MqttRepository implements IMqttRepository {
  final ApplicationDb _database;

  MqttRepository(this._database);

  // TODO: Once settings are persisted, remove these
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

  Stream<MqttSettings> watchById(int id) {
    print("Watching entity with id $id");
    final query = _database.select(_database.mqttSettingsEntity)
      ..limit(1)
      ..where((settings) => settings.id.equals(id));

    return query.watchSingle();
  }

  /// Returns the id of the inserted element
  Future<int> update(MqttSettingsEntityCompanion deltaCompanion) async {
    final int id = deltaCompanion.id.value;
    print("Updating mqtt_setting $id");

    final query = _database.update(_database.mqttSettingsEntity)
      ..where((settings) => settings.id.equals(id));

    return await query.write(deltaCompanion);
  }
}
