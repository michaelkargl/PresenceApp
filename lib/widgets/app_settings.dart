import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/dataaccess/ApplicationDb.dart';
import 'package:hello_mqtt/settings/AppSettingsBloc.dart';


class AppSettings extends StatefulWidget {

  @override
  State<StatefulWidget> createState() => AppSettingsState.fromContainer();
}

// see: https://medium.com/filledstacks/how-to-call-a-function-on-start-in-flutter-stateless-widgets-28d90ab3bf49
class AppSettingsState extends State<AppSettings> {
  final AppSettingsBloc _appSettingsBloc;
  final TextEditingController _urlController = new TextEditingController(text: 'default');

  AppSettingsState(this._appSettingsBloc);
  AppSettingsState.fromContainer(): this(GetIt.instance.get<AppSettingsBloc>());

  @override
  void initState() {
    super.initState();

    _appSettingsBloc.fetchSettingsAsync();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(),
    body: Center(
      child: Column(
        children: [
          _buildTopicInput(),
          _buildUrlInput(),
          _buildDebugOutput(),
          _buildCubitDebugOutput()
        ],
      )
    )
  );

  Widget _buildUrlInput() {
    return TextField(
      decoration: InputDecoration(
          icon: Icon(Icons.auto_awesome), 
          hintText: 'https://', 
          labelText: 'Broker Url'),
      onChanged: _appSettingsBloc.urlSink.add,
      controller: _urlController,
    );
  }

  Widget _buildTopicInput() {
    return TextField(
        decoration: InputDecoration(
            icon: Icon(Icons.auto_awesome), hintText: 'Mqtt Topic', labelText: 'Topic'),
        onChanged: _appSettingsBloc.topicSink.add);
  }

  Widget _buildDebugOutput() {
    return Column(children: [
      Text("Url input:"),
      StreamBuilder<String>(
          stream: _appSettingsBloc.urlInputStream,
          builder: (context, snapshot) => Text("${snapshot.data}")),
    ]);
  }

  Widget _buildCubitDebugOutput() {
    return BlocProvider(
        create: (_) => _appSettingsBloc,
        child: BlocBuilder<AppSettingsBloc, MqttSettings>(
            buildWhen: (previous, current) => current != null,
            builder: (context, settings) {
              print("---------------------------------------------");
              return Column(children: [
                Text("Url persisted"),
                Text("${settings.brokerHost}"),
                Text("Topic persisted"),
                Text("${settings.commandTopic}"),
              ]);
            }));
  }
}
