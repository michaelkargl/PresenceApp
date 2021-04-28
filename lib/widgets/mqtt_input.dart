import 'dart:convert';
import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hello_mqtt/MqttMessageRequest.dart';
import 'package:hello_mqtt/MqttMessagingBloc.dart';
import 'package:hello_mqtt/dataaccess/UnitOfWork.dart';
import 'package:hello_mqtt/settings/AppSettingsBloc.dart';
import 'package:hello_mqtt/widgets/app_settings.dart';

class MqttInput extends StatefulWidget {
  final IUnitOfWork _unitOfWork;
  final AppSettingsBloc _appSettings;

  MqttInput(this._unitOfWork, this._appSettings);

  @override
  State<StatefulWidget> createState() => new _MqttInputState(_unitOfWork, this._appSettings);
}

class _MqttInputState extends State<MqttInput>  {
  final IUnitOfWork _unitOfWork;
  final AppSettingsBloc _appSettings;
  MqttMessagingBloc _messagingBloc;

  _MqttInputState(this._unitOfWork, this._appSettings) {
    _messagingBloc = new MqttMessagingBloc(_appSettings, _unitOfWork);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildContentInput(),
        _buildInputSummary(),
        _buildSendButton(),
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
