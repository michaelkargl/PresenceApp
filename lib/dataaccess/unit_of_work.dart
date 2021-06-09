
import 'package:hello_mqtt/dataaccess/application_db.dart';
import 'package:hello_mqtt/dataaccess/repository/mqtt_repository.dart';

abstract class IUnitOfWork {
  IMqttRepository get mqttRepository;
}

class UnitOfWork implements IUnitOfWork {
  final ApplicationDb _appDatabase;

  late final IMqttRepository Function(ApplicationDb db) _mqttRepositoryBuilder;

  late final IMqttRepository _mqttRepository = _mqttRepositoryBuilder(_appDatabase);

  UnitOfWork(
    this._appDatabase,
    this._mqttRepositoryBuilder
  );

  @override IMqttRepository get mqttRepository => _mqttRepository;
}