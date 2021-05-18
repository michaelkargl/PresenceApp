import 'package:hello_mqtt/mqtt/mqtt_client_cross_picker.dart';
import 'package:mqtt_client/mqtt_browser_client.dart';
import 'package:mqtt_client/mqtt_client.dart';

class MqttClientWebPicker implements MqttClientCrossPicker {

  @override
  MqttClient pick() {
    return new MqttBrowserClient.withPort(
        'ws://test.mosquitto.org',
        '00f1058b-f84b-4904-8256-7c0fd8ced9be',
        8080,
        maxConnectionAttempts: 1
    );
  }
}

MqttClientCrossPicker getMqttClient() => MqttClientWebPicker();