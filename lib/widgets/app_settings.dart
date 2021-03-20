import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hello_mqtt/dataaccess/ApplicationDb.dart';
import 'package:hello_mqtt/dataaccess/MqttSettingsEntity.dart';
import 'package:hello_mqtt/dataaccess/UnitOfWork.dart';
import 'package:hello_mqtt/settings/AppSettingsBloc.dart';


class AppSettings extends StatelessWidget {
  final AppSettingsBloc _appSettingsBloc;
  final IUnitOfWork _unitOfWork;

  AppSettings(this._appSettingsBloc, this._unitOfWork);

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
          stream: _appSettingsBloc.urlStream,
          builder: (context, snapshot) => Text(snapshot.data ?? '---')
        )
      ]
    );
  }
}
