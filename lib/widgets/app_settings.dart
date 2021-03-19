import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hello_mqtt/settings/AppSettingsBloc.dart';


class AppSettings extends StatelessWidget {
  AppSettingsBloc _appSettingsBloc;

  AppSettings(AppSettingsBloc appSettingsBloc) {
    _appSettingsBloc = appSettingsBloc;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            _buildTopicInput(),
            _buildUrlInput()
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
}
