import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hello_mqtt/settings/app_settings_vm.dart';
import 'package:hello_mqtt/widgets/mqtt_log_viewer/mqtt_log_viewer.dart';
import 'mqtt_log_screen_bloc.dart';

class MqttLogScreen extends StatelessWidget {
  final MqttLogScreenBloc _logScreenBloc;
  
  MqttLogScreen(this._logScreenBloc);
    
    @override
    Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(),
      body: FutureBuilder(
        future: _logScreenBloc.fetchSettingsAsync(),
        builder: (c, s) => StreamBuilder(
          stream: _logScreenBloc.settings$,
          builder: (context, AsyncSnapshot<MqttSettingsVm> settings) =>
            settings.data != null 
              ? MqttLogViewer.fromContainer(settings.data!) 
              : CircularProgressIndicator()
        )
      )
    );
}