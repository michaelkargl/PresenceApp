import 'dart:async';
import 'package:automap/automap.dart';
import 'package:hello_mqtt/dataaccess/database/application_db.dart';
import 'package:hello_mqtt/dataaccess/unit_of_work.dart';
import 'package:hello_mqtt/settings/app_settings_vm.dart';

class MqttLogScreenBloc {
  final IUnitOfWork _unitOfWork;
  final AutoMapper _mapper;

  final _mqttSettings = StreamController<MqttSettingsVm>.broadcast();
  
  MqttLogScreenBloc(this._unitOfWork, this._mapper);

  Stream<MqttSettingsVm> get settings$ => _mqttSettings.stream;

  Sink<MqttSettingsVm> get _settings => _mqttSettings.sink;

  Future<void> fetchSettingsAsync() async {
    final settings = await _unitOfWork.mqttRepository.watch().map(
      (settings) => _mapper.map<MqttSettings, MqttSettingsVm>(settings)
    ).first;

    _settings.add(settings);
  }
}