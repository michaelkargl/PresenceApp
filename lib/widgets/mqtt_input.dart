import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hello_mqtt/MqttMessagingBloc.dart';


class MqttInput extends StatefulWidget {
  @override
  State<StatefulWidget> createState()  => new _MqttInputState();
}

class _MqttInputState extends State<MqttInput>{
  MqttMessagingBloc _messagingBloc = new MqttMessagingBloc();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildTopicInput(),
        _buildUrlInput(),
        _buildContentInput(),
        _buildInputSummary()
      ],
    );
  }

  Widget _buildInputSummary() {
    return Column(
      children: [
        StreamBuilder<String>(
            stream: _messagingBloc.urlStream,
            builder: (context, snapshot) =>
                Text('Url sink: ${snapshot?.data}')),
        StreamBuilder<String>(
            stream: _messagingBloc.topicStream,
            builder: (context, snapshot) =>
                Text('Topic sink2: ${snapshot?.data}')),
        StreamBuilder<String>(
            stream: _messagingBloc.payloadStream,
            builder: (context, snapshot) =>
                Text('Payload sink: ${snapshot?.data}'))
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

  Widget _buildTopicInput() {
    return TextField(
      decoration: InputDecoration(
          icon: Icon(Icons.auto_awesome),
          hintText: 'Mqtt Topic',
          labelText: 'Topic'),
      onChanged: _messagingBloc.topicSink.add,
    );
  }

  Widget _buildUrlInput() {
    return TextField(
        decoration: InputDecoration(
            icon: Icon(Icons.web),
            hintText: 'mqtt(s)://[username[:password]@]host[:port]/topic',
            labelText: 'Mqtt Url'),
        onChanged: _messagingBloc.urlSink.add);
  }
}
