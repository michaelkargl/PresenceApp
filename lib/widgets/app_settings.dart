import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hello_mqtt/settings/AppSettingsBloc.dart';


class AppSettings extends StatelessWidget {
  final AppSettingsBloc _appSettingsBloc;
  final TextEditingController _urlController = new TextEditingController(text: 'default');

  AppSettings(this._appSettingsBloc);

  @override
  Widget build(BuildContext context) {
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
    );
  }

  Widget _buildDebugOutput() {
    return Column(
      children: [
        StreamBuilder<String>(
            stream: _appSettingsBloc.urlInputStream,
            builder: (context, snapshot) => Text("${snapshot.data}")
        ),
        StreamBuilder<String>(
          stream: _appSettingsBloc.urlStream,
          builder: (context, snapshot) => Text("${snapshot.data}")
        )
      ]
    );
  }
}
