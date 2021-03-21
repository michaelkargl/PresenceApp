import 'package:hello_mqtt/dataaccess/ApplicationDb.dart';
import 'package:moor/moor.dart';

abstract class IMqttRepository {
  String get topic => 'mqtt_mobile';
  String get url => 'broker.hivemq.com';
  String get username => '';
  String get password => '';

  Stream<MqttSettings> getByKey(String key);
  Future<int> update({String key, String value});
  Future<List<MqttSettings>> getAll();
}

// TODO: Research Moor Daos
class MqttRepository implements IMqttRepository {
  final ApplicationDb _database;

  MqttRepository(this._database);

  String get topic => 'mqtt_mobile';
  String get url => 'broker.hivemq.com';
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