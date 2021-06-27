
import 'package:flutter/cupertino.dart';
import 'package:hello_mqtt/settings/app_settings_vm.dart';

class MqttLogViewer extends StatelessWidget {
  final AppSettingsVm _settings;

  MqttLogViewer(this._settings);

  @override
  Widget build(BuildContext context) => Text(_settings.brokerHost ?? '-');

}