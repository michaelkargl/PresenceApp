import 'dart:async';
import 'package:hello_mqtt/IDisposable.dart';
import 'package:hello_mqtt/MqttMessageRequest.dart';
import 'package:hello_mqtt/MqttMessageService.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:rxdart/rxdart.dart';

class MqttMessagingBloc implements IDisposable {
  StreamController<String> _urlController = StreamController.broadcast(); // ignore: close_sinks
  StreamController<String> _topicController = StreamController.broadcast(); // ignore: close_sinks
  StreamController<String> _payloadController = StreamController.broadcast(); // ignore: close_sinks
  PublishSubject<Null> _sendSubject = new PublishSubject<Null>(); // ignore: close_sinks
  Stream<MqttMessageRequest> _messageStream;
  MqttMessageService _mqttMessageService;

  Stream<String> get urlStream => _urlController.stream;
  Stream<String> get topicStream => _topicController.stream;
  Stream<String> get payloadStream => _payloadController.stream;
  Stream<MqttMessageRequest> get summaryStream => _messageStream;
  Stream<Null> get sendStream => _sendSubject.stream;

  Sink<String> get urlSink => _urlController.sink;
  Sink<String> get topicSink => _topicController.sink;
  Sink<String> get payloadSink => _payloadController.sink;
  Sink<Null> get sendSink => _sendSubject.sink;

  MqttMessagingBloc() {
    var messageStream = CombineLatestStream.combine3(
        urlStream,
        topicStream,
        payloadStream,
        (String url, String topic, String payload) =>
          new MqttMessageRequest(
          url: url,
          topic: topic,
          payload: payload
        )
    ).asBroadcastStream();

    var stream = CombineLatestStream.combine2(messageStream, sendStream, (message, _) => message);
    stream.listen((message) { _publishMessage(message); });

    _mqttMessageService = new MqttMessageService(
        new MqttClient.withPort(
          'broker.hivemq.com',
          '00f1058b-f84b-4904-8256-7c0fd8ced9be',
          1883
        )
    );
  }

  void _publishMessage(MqttMessageRequest message) {
    if (_mqttMessageService.connectionState != MqttConnectionState.connected) {
       print("Connecting to mqtt broker...");
       _mqttMessageService.connect();
    }

    if (_mqttMessageService.connectionState == MqttConnectionState.connected) {
      print("Publishing message ${message.topic}: ${message.payload}");
      _mqttMessageService.publish(message.topic, message.payload);
    }
  }

  @override
  void dispose() {
    _mqttMessageService.dispose();
  }
}