
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/common/ioc_module.dart';
import 'package:hello_mqtt/dataaccess/application_db.dart';
import 'package:hello_mqtt/dataaccess/unit_of_work.dart';

class DataAccessModule extends IocModule {

  @override
  Future<void> registerInContainer(GetIt container) async {
    var appDb = await openConnectionWeb('db.sqlite');
    container.registerSingleton<ApplicationDb>(appDb);
    container.registerFactory<IUnitOfWork>(() => new UnitOfWork(container.get<ApplicationDb>()));
  }
}