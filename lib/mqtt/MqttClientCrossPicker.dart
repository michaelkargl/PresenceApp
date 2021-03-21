import 'package:mqtt_client/mqtt_client.dart';

import 'MqttClientPickerStub.dart'
   if(dart.library.html) 'MqttClientWebPicker.dart'
   if(dart.library.io) 'MqttClientMobilePicker.dart';

export 'package:mqtt_client/mqtt_client.dart';

abstract class MqttClientCrossPicker {

  MqttClient pick();

  factory MqttClientCrossPicker() => getMqttClient();
}