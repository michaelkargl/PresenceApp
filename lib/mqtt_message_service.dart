import 'package:mqtt_client/mqtt_client.dart';
import 'disposable.i.dart';

abstract class IMqttMessageService extends IDisposable {
  MqttConnectionState? get connectionState;

  Future<void> connect(String username, String password);
  void unsubscribe(String topic);
  void publish(String topic, String payload, {MqttQos qualityOfService = MqttQos.atLeastOnce});
  Future<Stream<List<MqttReceivedMessage<MqttMessage>>>?> subscribe(
      String topic, MqttQos qualityOfService);
}

class MqttMessageService implements IMqttMessageService {
  final MqttClient _client;

  MqttMessageService(this._client);

  @override
  MqttConnectionState? get connectionState => _client.connectionStatus?.state;

  @override
  Future<void> connect(String username, String password) async {
    try {
      await _client.connect(username, password);
    } on Exception catch (e) {
      print('Mqtt connection failed. $e');
      _client.disconnect();
    }
  }

  // TODO: Does it have to be a future or would a Stream suffice?
  @override
  Future<Stream<List<MqttReceivedMessage<MqttMessage>>>?> subscribe(
      String topic, MqttQos qualityOfService) async {
    // TODO: #5 Username, password from AppSettings
    await connect('', '');

    // TODO: Dispose of the subscription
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
    _client.publishMessage(topic, MqttQos.atLeastOnce, payloadBuilder.payload!);
  }

  @override
  void dispose() {
    _client.disconnect();
  }
}
