import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/dataaccess/ApplicationDb.dart';
import 'package:hello_mqtt/settings/AppSettingsBloc.dart';
import 'package:hello_mqtt/settings/AppSettingsStates.dart' as blocStates;
import 'package:hello_mqtt/settings/AppSettingsEvents.dart' as blocEvents;



class AppSettings extends StatefulWidget {

  @override
  State<StatefulWidget> createState() => AppSettingsState.fromContainer();
}


class AppSettingsState extends State<AppSettings> {
  final AppSettingsBloc _appSettingsBloc;
  final TextEditingController _urlController = new TextEditingController(text: 'default');

  AppSettingsState(this._appSettingsBloc);
  AppSettingsState.fromContainer(): this(GetIt.instance.get<AppSettingsBloc>());

  @override
  void initState() {
    super.initState();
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
          _buildBlocDebugOutput()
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
        onChanged: _appSettingsBloc.topicSink.add,
        controller: _appSettingsBloc.topicTextEditingController);
  }

  Widget _buildDebugOutput() {
    return Column(children: [
      Text("Url input:"),
      StreamBuilder<String>(
          stream: _appSettingsBloc.urlInputStream,
          builder: (context, snapshot) => Text("${snapshot.data}")),
    ]);
  }

  Widget _buildBlocDebugOutput() {
    return BlocProvider(
        create: (_) => _appSettingsBloc,
        child: BlocBuilder<AppSettingsBloc, blocStates.AppSettingsState>(
            buildWhen: (previous, current) => current is blocStates.AppSettingsInitialized,
            builder: (context, state) {
              if(!(state is blocStates.AppSettingsInitialized)) {
                return Text("Loading...");
              }
              
              final settings = (state as blocStates.AppSettingsInitialized).settings;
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
