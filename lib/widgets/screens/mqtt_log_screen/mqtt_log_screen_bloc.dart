import 'dart:async';

import 'package:hello_mqtt/dataaccess/database/application_db.dart';
import 'package:hello_mqtt/dataaccess/unit_of_work.dart';
import 'package:hello_mqtt/settings/app_settings_vm.dart';
import 'package:hello_mqtt/widgets/screens/app_settings.dart';

class MqttLogScreenBloc {
  final IUnitOfWork _unitOfWork;

  final _mqttSettings = StreamController<AppSettingsVm>.broadcast();
  
  MqttLogScreenBloc(this._unitOfWork);

  Stream<AppSettingsVm> get settings$ => _mqttSettings.stream;

  Sink<AppSettingsVm> get _settings => _mqttSettings.sink;

  Future<void> fetchSettingsAsync() async {
    final settings = await _unitOfWork.mqttRepository.watch().map(
      _mapSettingsToViewModel
    ).first;

    _settings.add(settings);
  }

  // TODO #38: Move to mapping service
  AppSettingsVm _mapSettingsToViewModel(MqttSettings settings) => AppSettingsVm(
    brokerHost: settings.brokerHost,
    brokerPort: settings.brokerPort,
    brokerUsername: settings.brokerUsername,
    brokerPassword: settings.brokerPassword,
    commandTopic: settings.commandTopic
  );
}