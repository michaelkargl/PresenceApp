import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hello_mqtt/settings/app_settings_vm.dart';

import 'mqtt_log_screen_bloc.dart';


class MqttLogScreen extends StatefulWidget {
  MqttLogScreenBloc _logScreenBloc;
  
  MqttLogScreen(this._logScreenBloc);

  @override
  _MqttLogScreenState createState() => _MqttLogScreenState();
}

class _MqttLogScreenState extends State<MqttLogScreen> {
    
    @override
    initState() {
      widget._logScreenBloc.fetchSettingsAsync();
      super.initState();
    }

    Stream<AppSettingsVm> get _settings$ => widget._logScreenBloc.settings$;
  
    @override
    Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(),
      body: StreamBuilder(
        stream: _settings$,
        builder: (context, AsyncSnapshot<AppSettingsVm> settings) => 
          Text(settings.data?.brokerHost ?? '-')
      )
    );
  }