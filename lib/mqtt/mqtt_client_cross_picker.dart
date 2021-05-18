import 'package:mqtt_client/mqtt_client.dart';

import 'mqtt_client_picker_stub.dart'
   if(dart.library.html) 'mqtt_client_web_picker.dart'
   if(dart.library.io) 'mqtt_client_mobile_picker.dart';

export 'package:mqtt_client/mqtt_client.dart';

abstract class MqttClientCrossPicker {

  MqttClient pick();

  factory MqttClientCrossPicker() => getMqttClient();
}