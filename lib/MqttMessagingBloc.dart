import 'dart:async';
import 'package:hello_mqtt/IDisposable.dart';
import 'package:hello_mqtt/MqttMessageRequest.dart';
import 'package:hello_mqtt/MqttMessageService.dart';
import 'package:rxdart/rxdart.dart';

class MqttMessagingBloc implements IDisposable {
  StreamController<String> _urlController = StreamController.broadcast(); // ignore: close_sinks
  StreamController<String> _topicController = StreamController.broadcast(); // ignore: close_sinks
  StreamController<String> _payloadController = StreamController.broadcast(); // ignore: close_sinks
  StreamController<Null> _sendSubject = StreamController.broadcast(); // ignore: close_sinks

  Stream<MqttMessageRequest> mqttMessageStream;
  MqttMessageService _mqttMessageService;

  Stream<String> get urlStream => _urlController.stream.asBroadcastStream() ;
  Stream<String> get topicStream => _topicController.stream.asBroadcastStream();
  Stream<String> get payloadStream => _payloadController.stream.asBroadcastStream();
  Stream<Null> get sendStream => _sendSubject.stream;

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
        })
        .asBroadcastStream();

    mqttMessageStream.sample(sendStream).listen((message) {
      print('Send message: ${message.payload}');
    });
  }

  void _publishMessage(MqttMessageRequest message) {
    //if (_mqttMessageService.connectionState != MqttConnectionState.connected) {
      // print("Connecting to mqtt broker...");
       // _mqttMessageService.connect();
    //}

    // if (_mqttMessageService.connectionState == MqttConnectionState.connected) {
      print("Publishing message ${message.topic}: ${message.payload}");
      // _mqttMessageService.publish(message.topic, message.payload);
    //}
  }

  @override
  void dispose() {
    //_mqttMessageService.dispose();
  }
}