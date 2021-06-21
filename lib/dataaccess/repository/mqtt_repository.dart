import 'package:hello_mqtt/dataaccess/database/application_db.dart';

abstract class IMqttRepository {
  Stream<MqttSettings> watch();
  Future<MqttSettings?> getSingle();
  
  Future<int> update(int id, MqttSettingsEntityCompanion deltaCompanion);
  Future<int> insert(MqttSettingsEntityCompanion deltaCompanion);
}


class MqttRepository implements IMqttRepository {
  //TODO #22: Use MoorDaos instead of god-object
  final ApplicationDb _database;

  MqttRepository(this._database);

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
