
import 'package:hello_mqtt/dataaccess/ApplicationDb.dart';
import 'package:hello_mqtt/repository/MqttRepository.dart';

abstract class IUnitOfWork {
  IMqttRepository get mqttRepository;
}

class UnitOfWork implements IUnitOfWork {
  final ApplicationDb _appDatabase;
  MqttRepository _mqttRepository;

  UnitOfWork(this._appDatabase);

  @override IMqttRepository get mqttRepository => _mqttRepository ??= new MqttRepository(_appDatabase);
}