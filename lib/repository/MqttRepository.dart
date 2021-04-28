import 'package:hello_mqtt/dataaccess/ApplicationDb.dart';
import 'package:moor/moor.dart';

abstract class IMqttRepository {
  String get topic;
  String get url;
  String get username;
  String get password;
  int get port;

  Stream<MqttSettings> getByKey(String key);
  Future<int> update({String key, String value});
  Future<List<MqttSettings>> getAll();
}

// TODO: Research Moor Daos
class MqttRepository implements IMqttRepository {
  final ApplicationDb _database;

  MqttRepository(this._database);

  // One can use a public broker for testing
  // Use https://test.mosquitto.org/ as broker
  //     Broker: ws://test.mosquitto.org
  //     Path: /mqtt
  //     Port: 8080
  // and use the emqx dashboard to monitor the traffic
  // https://www.emqx.io/mqtt/public-mqtt5-broker
  String get topic => 'mqtt_mobile';
  String get url => 'ws://test.mosquitto.org';
  int get port =>  8080;
  String get username => '';
  String get password => '';

  Stream<MqttSettings> getByKey(String key) {
    final query = _database
        .select(_database.mqttSettingsEntity)
        ..limit(1);
        //..where((settings) => settings.key.equals(key));

    return query.watchSingle();
  }

  /// Returns the id of the inserted element
  Future<int> update({String key, String value}) {
    print("Persisting setting $key:$value");

    final query =_database
       .update(_database.mqttSettingsEntity)
      ..where((settings) => settings.key.equals(key));

    final deltaCompanion = MqttSettingsEntityCompanion(value: Value(value));
    return query.write(deltaCompanion);
  }

  @override
  Future<List<MqttSettings>> getAll() {
    // TODO: implement getAll
  }
}