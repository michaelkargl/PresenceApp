import 'dart:developer' as developer;
import 'package:hello_mqtt/dataaccess/database/application_db.dart';
import 'package:hello_mqtt/dataaccess/repository/mqtt_repository.dart';
import 'package:hello_mqtt/dataaccess/seeding/seed.interface.dart';
import 'package:hello_mqtt/dataaccess/seeding/seeder.interface.dart';
import 'package:hello_mqtt/dataaccess/unit_of_work.dart';


class MqttSettingsSeeder extends ISeeder<MqttSettingsEntityCompanion> {
  final IUnitOfWork _unitOfWork;
  final ISeed<MqttSettingsEntityCompanion> _seed;
  
  IMqttRepository get _mqttRepository => _unitOfWork.mqttRepository;

  MqttSettingsSeeder(this._unitOfWork, this._seed);

  @override
  Future<void> seedAsync() async {
      developer.log("Seeding ${_seed.key} v${_seed.version}", name: '$runtimeType');

    if(!await testSeedAsync()) {
      final rowsInserted = await _mqttRepository.insert(_seed.value);
      developer.log("Seeded $rowsInserted rows.", name: "$runtimeType");
    } else {
      developer.log("No seeding necessary", name: "$runtimeType");
    }
  }
  
  @override
  Future<bool> testSeedAsync() async {
    final settings = await _mqttRepository.getSingle();
    return settings != null;
  }
}
