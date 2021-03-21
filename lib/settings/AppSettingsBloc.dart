import 'dart:async';
import 'package:hello_mqtt/dataaccess/UnitOfWork.dart';
import 'package:rxdart/rxdart.dart';

class AppSettingsBloc {
  final IUnitOfWork _unitOfWork;

  AppSettingsBloc(this._unitOfWork) {
    urlInputStream.listen((url) {
      _unitOfWork.mqttRepository.update(key: 'broker', value: url);
    });
        //.doOnData((event) => print(event))
        //.where((url) => url != null)
        //.debounceTime(Duration(microseconds: 700))
  }
  StreamController<String> _topicController = StreamController.broadcast(); // ignore: close_sinks
  StreamController<String> urlController   = StreamController.broadcast(); // ignore: close_sinks

  Stream<String> get urlInputStream => urlController.stream.asBroadcastStream();
  Stream<String> get topicStream => _getSetting("topic");
  Stream<String> get urlStream => _getSetting("broker");

  Sink<String> get topicSink => _topicController.sink;
  Sink<String> get urlSink => urlController.sink;

  Stream<String> _getSetting(String key) => _unitOfWork.mqttRepository
      .getByKey(key)
      .shareReplay(maxSize: 1)
      .map((setting) => setting?.value);
}