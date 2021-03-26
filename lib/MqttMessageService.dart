import 'dart:io';

//import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_browser_client.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'IDisposable.dart';


class IMqttMessageService extends IDisposable {
  Future<void> connect(String username, String password) {}
  void unsubscribe(String topic) {}
  void publish(String topic, String payload, {MqttQos qualityOfService = MqttQos.atLeastOnce}) {}
  Future<Stream<List<MqttReceivedMessage<MqttMessage>>>> subscribe(String topic, MqttQos qualityOfService) => null;
  MqttConnectionState get connectionState => null;
}

class MqttMessageService implements IMqttMessageService {
  MqttClient _client;

  MqttMessageService(this._client);

  @override
  MqttConnectionState get connectionState => _client.connectionStatus.state;

  @override
  Future<void> connect(String username, String password) async {
    try {
      await _client.connect(username, password);

    } on Exception catch (e) {
      print('Mqtt connection failed. $e');
      _client.disconnect();
    }
  }

  @override
  Future<Stream<List<MqttReceivedMessage<MqttMessage>>>> subscribe(
      String topic, MqttQos qualityOfService
  ) async {
    await connect(null, null);
    _client.subscribe(topic, qualityOfService);
    return _client.updates;
  }

  @override
  void unsubscribe(String topic) {
    _client.unsubscribe(topic);
  }

  @override
  void publish(String topic, String payload, {MqttQos qualityOfService = MqttQos.atLeastOnce}) {
    final payloadBuilder = MqttClientPayloadBuilder();
    payloadBuilder.addString(payload);
    _client.publishMessage(topic, MqttQos.atLeastOnce, payloadBuilder.payload);
  }

  @override
  void dispose() {
    _client.disconnect();
  }
}
