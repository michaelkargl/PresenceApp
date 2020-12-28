
import 'dart:async';

class MqttMessagingBloc {
  StreamController<String> _urlController = StreamController.broadcast(); // ignore: close_sinks
  StreamController<String> _topicController = StreamController.broadcast(); // ignore: close_sinks
  StreamController<String> _payloadController = StreamController.broadcast(); // ignore: close_sinks

  Stream<String> get urlStream => _urlController.stream;
  Stream<String> get topicStream => _topicController.stream;
  Stream<String> get payloadStream => _payloadController.stream;

  Sink<String> get urlSink => _urlController.sink;
  Sink<String> get topicSink => _topicController.sink;
  Sink<String> get payloadSink => _payloadController.sink;

  MqttMessagingBloc() {
  }
}