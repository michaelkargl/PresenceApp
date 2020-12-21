import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class _MqttInputState extends State<MqttInput> {
  String urlState = '';
  Stream<String> get urlStream => _urlController.stream;

  // ignore: close_sinks
  StreamController<String> _urlController = StreamController.broadcast();

  _MqttInputState() {
    _urlController.onListen = () {
      // push current state to new subscribers
      _urlController.sink.add(urlState);
    };
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          decoration: InputDecoration(
              icon: Icon(Icons.web),
              hintText: 'mqtt(s)://[username[:password]@]host[:port]/topic',
              labelText: 'MQTT Url'
          ),
          onChanged: (text) {
            _urlController.sink.add(text);
            setState(() {
              urlState = text;
            });
          },
        ),
        StreamBuilder<String>(
          stream: urlStream,
          builder: (context, snapshot) => Text('Input url sink: ' + snapshot.data)
        ),
        Text('Input url state: ' + urlState)
      ],
    );
  }

}

class MqttInput extends StatefulWidget {

  @override
  State<StatefulWidget> createState() {
    return _MqttInputState();
  }

}