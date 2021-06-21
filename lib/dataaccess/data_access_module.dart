
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/common/ioc_module.dart';
import 'package:hello_mqtt/dataaccess/application_db.dart';
import 'package:hello_mqtt/dataaccess/repository/mqtt_repository.dart';
import 'package:hello_mqtt/dataaccess/seeding/mqtt_settings_seed.dart';
import 'package:hello_mqtt/dataaccess/seeding/mqtt_settings_seeder.dart';
import 'package:hello_mqtt/dataaccess/seeding/seed.interface.dart';
import 'package:hello_mqtt/dataaccess/seeding/seeder.interface.dart';
import 'package:hello_mqtt/dataaccess/unit_of_work.dart';


class DataAccessModule extends IocModule {

  @override
  Future<void> registerInContainer(GetIt rootContainer) async {
    // TODO #35: Rethink this 'await'
    var appDb = await openConnectionWeb('db.sqlite');
    rootContainer.registerSingleton<ApplicationDb>(appDb);
    
    // register lazy repository builder functions
    rootContainer.registerFactory<IMqttRepository Function(ApplicationDb db)>(() => 
      (ApplicationDb db) => MqttRepository(db)
    );

    rootContainer.registerFactory<IUnitOfWork>(() => UnitOfWork(
      rootContainer.get<ApplicationDb>(),
      rootContainer.get<IMqttRepository Function(ApplicationDb)>()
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