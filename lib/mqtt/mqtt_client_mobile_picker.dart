import 'package:hello_mqtt/mqtt/mqtt_client_cross_picker.dart';
import 'package:mqtt_client/mqtt_client.dart';

class MqttClientMobilePicker implements MqttClientCrossPicker {

  @override
  MqttClient pick() {
    ///TODO: Retrieve from configuration
    final mqttClient = new MqttClient.withPort(
        'ws://test.mosquitto.org',
        '00f1058b-f84b-4904-8256-7c0fd8ced9be',
        1883
    );
    return mqttClient;
  }
}

MqttClientCrossPicker getMqttClient() => MqttClientMobilePicker();