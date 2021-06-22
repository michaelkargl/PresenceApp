
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/common/ioc_module.dart';
import 'package:hello_mqtt/dataaccess/database/application_db.dart';
import 'package:hello_mqtt/dataaccess/database/builder/application_db_builder.dart';
import 'package:hello_mqtt/dataaccess/repository/mqtt_repository.dart';
import 'package:hello_mqtt/dataaccess/seeding/mqtt_settings_seed.dart';
import 'package:hello_mqtt/dataaccess/seeding/mqtt_settings_seeder.dart';
import 'package:hello_mqtt/dataaccess/seeding/seed.interface.dart';
import 'package:hello_mqtt/dataaccess/seeding/seeder.interface.dart';
import 'package:hello_mqtt/dataaccess/unit_of_work.dart';

class DataAccessModule extends IocModule {

  @override
  Future<void> registerInContainer(GetIt rootContainer) async {
    rootContainer.registerLazySingleton<ApplicationDb>(() => ApplicationDbBuilder().build());

    rootContainer.registerFactory<IUnitOfWork>(() => UnitOfWork(
      rootContainer.get<ApplicationDb>(),
      (ApplicationDb db) => MqttRepository(db)
    ));

    _configureSeeders(rootContainer);
  }
  
  void _configureSeeders(GetIt container) {
    container.registerFactory<ISeed<MqttSettingsEntityCompanion>>(() => MqttSettingsSeed());
    container.registerFactory<ISeeder<MqttSettingsEntityCompanion>>(() => MqttSettingsSeeder(
      container.get<IUnitOfWork>(), 
      container.get<ISeed<MqttSettingsEntityCompanion>>())
    );
  }
}