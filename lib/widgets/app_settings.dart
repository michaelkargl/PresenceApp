import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hello_mqtt/settings/AppSettingsBloc.dart';


// TODO: Fetch settings onInit()
// see: https://medium.com/filledstacks/how-to-call-a-function-on-start-in-flutter-stateless-widgets-28d90ab3bf49
class AppSettings extends StatelessWidget {
  final IAppSettingsBloc _appSettingsBloc;
  final TextEditingController _urlController = new TextEditingController(text: 'default');

  AppSettings(this._appSettingsBloc);  

  @override
  Widget build(BuildContext context) {
    //TODO: Doing this here is a bad idea, move to onInit()
    _appSettingsBloc.fetchSettings();

    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            _buildTopicInput(),
            _buildUrlInput(),
            _buildDebugOutput()
          ],
        )
      )
    );
  }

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
          icon: Icon(Icons.auto_awesome),
          hintText: 'Mqtt Topic',
          labelText: 'Topic'),
      onChanged: _appSettingsBloc.topicSink.add,
      controller: _appSettingsBloc.topicTextEditingController,
    );
  }

  Widget _buildDebugOutput() {
    return Column(
      children: [
        Text("Url input:"),
        StreamBuilder<String>(
            stream: _appSettingsBloc.urlInputStream,
            builder: (context, snapshot) => Text("${snapshot.data}")
        ),
        Text("Url persisted"),
        StreamBuilder<String>(
          stream: _appSettingsBloc.settingsStream.map((settings) => settings.brokerHost),
          builder: (context, snapshot) => Text("${snapshot.data}")
        ),
        Text("Topic persisted"),
        StreamBuilder<String>(
          stream: _appSettingsBloc.settingsStream.map((settings) => settings.commandTopic),
          builder: (context, snapshot) => Text("${snapshot.data}")
        ),
      ]
    );
  }
}
