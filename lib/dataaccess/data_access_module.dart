
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/common/ioc_module.dart';
import 'package:hello_mqtt/dataaccess/application_db.dart';
import 'package:hello_mqtt/dataaccess/repository/mqtt_repository.dart';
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

    rootContainer.registerFactory<IUnitOfWork>(() => new UnitOfWork(
      rootContainer.get<ApplicationDb>(),
      rootContainer.get<IMqttRepository Function(ApplicationDb)>()
    ));
  }
}