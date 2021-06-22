
import 'package:hello_mqtt/dataaccess/repository/mqtt_repository.dart';
import 'database/application_db.dart';

abstract class IUnitOfWork {
  IMqttRepository get mqttRepository;
}

class UnitOfWork implements IUnitOfWork {
  final ApplicationDb _appDatabase;

  late final IMqttRepository Function(ApplicationDb) _mqttRepositoryBuilder;

  late final IMqttRepository _mqttRepository = _mqttRepositoryBuilder(_appDatabase);

  UnitOfWork(
    this._appDatabase,
    this._mqttRepositoryBuilder
  );

  @override IMqttRepository get mqttRepository => _mqttRepository;
}