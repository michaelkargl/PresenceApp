
import 'dart:async';

class AppSettingsBloc {
  StreamController<String> _topicController = StreamController.broadcast(); // ignore: close_sinks

  Stream<String> get topicStream => _topicController.stream.asBroadcastStream();

  Sink<String> get topicSink => _topicController.sink;
}