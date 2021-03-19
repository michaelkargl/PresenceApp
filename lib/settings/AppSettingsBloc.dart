
import 'dart:async';

class AppSettingsBloc {
  StreamController<String> _topicController = StreamController.broadcast(); // ignore: close_sinks
  StreamController<String> _urlController   = StreamController.broadcast(); // ignore: close_sinks

  Stream<String> get topicStream => _topicController.stream.asBroadcastStream();
  Stream<String> get urlStream   => _urlController.stream.asBroadcastStream();

  Sink<String> get topicSink => _topicController.sink;
  Sink<String> get urlSink => _urlController.sink;
}