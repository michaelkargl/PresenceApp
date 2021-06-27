import 'package:flutter/cupertino.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/mqtt/mqtt_message_vm.dart';
import 'package:hello_mqtt/settings/app_settings_vm.dart';
import 'mqtt_log_viewer_bloc.dart';

class MqttLogViewer extends StatelessWidget {
  final MqttLogViewerBloc _logViewerBloc;
  final AppSettingsVm _settings;

  MqttLogViewer(this._settings, this._logViewerBloc);
  MqttLogViewer.fromContainer(AppSettingsVm settings) : this(
    settings,
    GetIt.instance.get<MqttLogViewerBloc>()
  );

  @override
  Widget build(BuildContext context) => FutureBuilder(
      future: _logViewerBloc.subscribeAsync(_settings),
      builder: (c, s) => StreamBuilder(
        stream: _logViewerBloc.messages$,
        builder: (context, AsyncSnapshot<MqttMessageVm> snapshot) => Text(snapshot.data?.payload ?? ''),
      )
    );
}