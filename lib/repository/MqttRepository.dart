import 'package:hello_mqtt/dataaccess/ApplicationDb.dart';

class MqttRepository {
  final ApplicationDb _database;

  MqttRepository(this._database);

  String get topic => 'mqtt_mobile';
  String get url => 'broker.hivemq.com';
  String get username => '';
  String get password => '';

  Stream<MqttSettings> getSetting(String key) {
    final query = _database
        .select(_database.mqttSettingsEntity)
        ..where((settings) => settings.key.equals(key));

    return query.watchSingle();
  }

  /// Returns the id of the inserted element
  Future<int> addSetting(MqttSettingsEntityCompanion setting) {
    return _database.into(_database.mqttSettingsEntity).insert(setting);
  }
}