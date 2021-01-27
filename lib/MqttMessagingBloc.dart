import 'dart:async';
import 'dart:ui';
import 'package:hello_mqtt/IDisposable.dart';
import 'package:hello_mqtt/MqttMessageRequest.dart';
import 'package:hello_mqtt/MqttMessageService.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:rxdart/rxdart.dart';

class MqttMessagingBloc implements IDisposable {
  StreamController<String> _urlController = StreamController.broadcast(); // ignore: close_sinks
  StreamController<String> _topicController = StreamController.broadcast(); // ignore: close_sinks
  StreamController<String> _payloadController = StreamController.broadcast(); // ignore: close_sinks
  StreamController<Null> _sendSubject = StreamController.broadcast(); // ignore: close_sinks
  StreamController<Color> _colorController = StreamController.broadcast();

  Stream<MqttMessageRequest> mqttMessageStream;
  MqttMessageService _mqttMessageService;

  Stream<String> get urlStream => _urlController.stream.asBroadcastStream();
  Stream<String> get topicStream => _topicController.stream.asBroadcastStream();
  Stream<String> get payloadStream => _payloadController.stream.asBroadcastStream();
  Stream<Null> get sendStream => _sendSubject.stream;
  Stream<Color> get colorStream => _colorController.stream;

  Sink<Color> get colorSink => _colorController.sink;
  Sink<String> get urlSink => _urlController.sink;
  Sink<String> get topicSink => _topicController.sink;
  Sink<String> get payloadSink => _payloadController.sink;
  Sink<Null> get sendSink => _sendSubject.sink;

  MqttMessagingBloc() {
    mqttMessageStream = CombineLatestStream.combine2(
        payloadStream,
        topicStream,
        (payload, topic) {
          print("payloadStream: $payload");
          return new MqttMessageRequest(
              payload: payload,
              topic: topic
          );
        }).asBroadcastStream();

    // TODO: Move into config
    // var mqtt_server='192.168.137.121';
    var mqtt_server='broker.hivemq.com';
    var subscription_topic='mqtt_mobile';
    var username='';
    var password='';


    _mqttMessageService = new MqttMessageService(
        new MqttClient.withPort(
            mqtt_server,
            '00f1058b-f84b-4904-8256-7c0fd8ced9be',
            1883
        )
    );

    colorStream.listen((event) {
      var request = new MqttMessageRequest(
          topic: subscription_topic,
          payload: event.toString()
      );
      _publishMessage(request, username, password);
    });

    // Emits the most recently emitted message (if any) emitted by the source
    // Stream since the previous emission from the sendStream.
    mqttMessageStream
        .sample(sendStream)
        .distinct()
        .listen((message) {
          _publishMessage(message, username, password);
      });

    _mqttMessageService
        .subscribe('silvios_input_topic', MqttQos.atLeastOnce)
        .then((subscriptionUpdates) {
      subscriptionUpdates.listen((List<MqttReceivedMessage<MqttMessage>> messages) {
        final MqttPublishMessage message = messages[0].payload;
        final rawPayload = message.payload.message;
        final stringPayload = MqttPublishPayload.bytesToStringAsString(rawPayload);

        print(stringPayload);
      });
    });
  }

  // TODO: Refactor username and password into inputs
  Future _publishMessage(MqttMessageRequest message, String username, String password) async {
    if (_mqttMessageService.connectionState != MqttConnectionState.connected) {
       print("Connecting to mqtt broker...");
       await _mqttMessageService.connect(username, password);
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