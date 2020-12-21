import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class _MqttInputState extends State<MqttInput> {
  String url = '';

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
        )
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