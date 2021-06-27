import 'dart:async';
import 'dart:collection';

import 'package:flutter/cupertino.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/disposable.i.dart';
import 'package:hello_mqtt/mqtt/mqtt_client_cross_picker.dart';
import 'package:hello_mqtt/mqtt/mqtt_message_vm.dart';
import 'package:hello_mqtt/settings/app_settings_vm.dart';
import 'mqtt_log_viewer_bloc.dart';

class MqttLogViewer extends StatefulWidget {
  final MqttLogViewerBloc _logViewerBloc;
  final AppSettingsVm _settings;

  MqttLogViewer(this._settings, this._logViewerBloc);
  MqttLogViewer.fromContainer(AppSettingsVm settings) : this(
    settings,
    GetIt.instance.get<MqttLogViewerBloc>()
  );

  @override
  _MqttLogViewerState createState() => _MqttLogViewerState();
}

class _MqttLogViewerState extends State<MqttLogViewer> implements IDisposable {
  final List<StreamSubscription<dynamic>> _subscriptions = [];
  
  UnmodifiableListView<MqttMessageVm> _messages = UnmodifiableListView<MqttMessageVm>([]);

  @override
  void initState() {
    _subscribeAndListenAsync();
    super.initState();
  }

  _subscribeAndListenAsync() async {
    await widget._logViewerBloc.subscribeAsync(widget._settings);
    
    var messageSubscription = widget._logViewerBloc.messages$.listen((message) { 
      setState(() => _messages = UnmodifiableListView([..._messages, message ]));
    });

    _subscriptions.add(messageSubscription);
  }

  Widget _buildMessageEntry(MqttMessageVm message) => Container(
    child: Text("${message.topic} > ${message.payload}")
  );

  @override
  Widget build(BuildContext context) => ListView.builder(
    itemCount: _messages.length,
    itemBuilder: (context, index) => _buildMessageEntry(_messages[index])
  );

  @override
  void dispose() {
    for(int i = 0; i < _subscriptions.length; i++) {
      _subscriptions.removeAt(i).cancel();
    }

    super.dispose();
  }
}