import 'dart:async';
import 'package:hello_mqtt/MqttMessageRequest.dart';
import 'package:rxdart/rxdart.dart';

class MqttMessagingBloc {
  StreamController<String> _urlController = StreamController.broadcast(); // ignore: close_sinks
  StreamController<String> _topicController = StreamController.broadcast(); // ignore: close_sinks
  StreamController<String> _payloadController = StreamController.broadcast(); // ignore: close_sinks
  PublishSubject<void> _sendSubject = new PublishSubject(); // ignore: close_sinks
  Stream<MqttMessageRequest> _messageStream;

  Stream<String> get urlStream => _urlController.stream;
  Stream<String> get topicStream => _topicController.stream;
  Stream<String> get payloadStream => _payloadController.stream;
  Stream<MqttMessageRequest> get summaryStream => _messageStream;
  Stream<void> get sendStream => _sendSubject.stream;

  
  Sink<String> get urlSink => _urlController.sink;
  Sink<String> get topicSink => _topicController.sink;
  Sink<String> get payloadSink => _payloadController.sink;
  Sink<void> get sendSink => _sendSubject.sink;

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
    ) .where((request) => ![request.url, request.topic, request.payload].any(
        (e) => e == null || e.isEmpty)
    ).debounceTime(Duration(milliseconds: 500))
    .asBroadcastStream();

    _messageStream = sendStream.switchMap((_) => messageStream);
  }
}