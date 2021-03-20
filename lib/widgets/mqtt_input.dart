import 'dart:convert';
import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hello_mqtt/MqttMessageRequest.dart';
import 'package:hello_mqtt/MqttMessagingBloc.dart';
import 'package:hello_mqtt/dataaccess/ApplicationDb.dart';
import 'package:hello_mqtt/repository/MqttRepository.dart';
import 'package:hello_mqtt/settings/AppSettingsBloc.dart';
import 'package:hello_mqtt/widgets/app_settings.dart';

class MqttInput extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => new _MqttInputState();
}

class _MqttInputState extends State<MqttInput> {
  AppSettingsBloc _appSettingsBloc;
  MqttMessagingBloc _messagingBloc;
  MqttRepository _mqttRepository;
  ApplicationDb _appDatabase;

  _MqttInputState() {
    // TODO: Move to config file
    // TODO: Research IoC Container
    _appDatabase = new ApplicationDb('db.sqlite');
    _appSettingsBloc = new AppSettingsBloc();
    _mqttRepository = new MqttRepository(_appDatabase);
    _messagingBloc = new MqttMessagingBloc(_appSettingsBloc, _mqttRepository);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildContentInput(),
        _buildInputSummary(),
        _buildSendButton(),
        _buildSettingsButton(),
        _buildColorPicker()
      ],
    );
  }

  Widget _buildColorPicker() {
    return ColorPicker(
        onColorChanged: _messagingBloc.colorSink.add,
        width: 40,
        height: 40,
        borderRadius: 4,
        spacing: 5,
        runSpacing: 5,
        wheelDiameter: 155,
        heading: Text(
          'Select color',
          style: Theme.of(context).textTheme.subtitle1,
        ),
        subheading: Text(
          'Select color shade',
          style: Theme.of(context).textTheme.subtitle1,
        ),
        wheelSubheading: Text(
          'Selected color and its shades',
          style: Theme.of(context).textTheme.subtitle1,
        ),
        showMaterialName: true,
        showColorName: true,
        showColorCode: true,
        materialNameTextStyle: Theme.of(context).textTheme.caption,
        colorNameTextStyle: Theme.of(context).textTheme.caption,
        colorCodeTextStyle: Theme.of(context).textTheme.caption,
        pickersEnabled: const <ColorPickerType, bool>{
          ColorPickerType.both: false,
          ColorPickerType.primary: true,
          ColorPickerType.accent: true,
          ColorPickerType.bw: false,
          ColorPickerType.custom: true,
          ColorPickerType.wheel: true,
        });
  }

  Widget _buildSettingsButton() {
    return ElevatedButton(
        onPressed: _navigateToSettingsScreen,
        child: Row(
          children: [
            Icon(Icons.wheelchair_pickup),
            Text("Settings")
          ]
        )
    );
  }

  void _navigateToSettingsScreen() async {
    await Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => AppSettings(_appSettingsBloc))
    );
  }

  Widget _buildSendButton() {
    return ElevatedButton(
        onPressed: () => _messagingBloc.sendSink.add(null),
        child: Row(children: [Icon(Icons.mail), Text("Send")]));
  }

  Widget _buildInputSummary() {
    return Column(
      children: [
        StreamBuilder<MqttMessageRequest>(
            stream: _messagingBloc.mqttMessageStream,
            builder: (context, snapshot) {
              var json = jsonEncode(snapshot?.data);
              return Text('Summary: $json');
            })
      ],
    );
  }

  Widget _buildContentInput() {
    return TextField(
      maxLines: null,
      keyboardType: TextInputType.multiline,
      decoration: InputDecoration(
          icon: Icon(Icons.auto_awesome_mosaic),
          hintText: 'Payload',
          labelText: 'Payload'),
      onChanged: _messagingBloc.payloadSink.add,
    );
  }
}
