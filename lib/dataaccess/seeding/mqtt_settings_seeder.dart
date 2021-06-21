import 'dart:developer' as developer;
import 'package:hello_mqtt/dataaccess/application_db.dart';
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
    if(!await testSeedAsync()) {
      final rowsInserted = await _mqttRepository.insert(_seed.value);
      developer.log("$runtimeType inserted $rowsInserted rows.");
    }
  }
  
  @override
  Future<bool> testSeedAsync() async {
    // TODO: Test all injected seeds if their versions are already seeded
    final settings = await _mqttRepository.getSingle();
    return settings != null;
  }
}
