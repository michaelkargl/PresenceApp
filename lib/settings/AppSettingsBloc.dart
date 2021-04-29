import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:hello_mqtt/IDisposable.dart';
import 'package:hello_mqtt/dataaccess/ApplicationDb.dart';
import 'package:hello_mqtt/dataaccess/UnitOfWork.dart';
import 'package:moor/moor.dart';
import 'package:rxdart/rxdart.dart';

abstract class IAppSettingsBloc implements IDisposable {
  Stream<String> get urlInputStream;
  Stream<MqttSettings> get settingsStream;
  TextEditingController get topicTextEditingController;

  Sink<String> get topicSink;
  Sink<String> get urlSink;

  Future<void> fetchSettingsAsync();
}

class AppSettingsBloc extends Cubit<MqttSettings> implements IAppSettingsBloc {
  final IUnitOfWork _unitOfWork;
  final List<StreamSubscription<dynamic>> _subscriptions = [];
  final TextEditingController _topicTextEditingController =
      new TextEditingController(text: "bla");

  AppSettingsBloc(this._unitOfWork)
      : super(new MqttSettings(id: 0, brokerPort: 123)) {
    // ignore: cancel_subscriptions
    final updateSubscription = CombineLatestStream.combine2(
            urlInputStream.startWith(null).distinct(),
            _topicInputStream.startWith(null).distinct(),
            (urlInput, topicInput) => [urlInput, topicInput])
        .doOnData((event) =>
            print("AppSettingsBloc: updateSubscription triggered..."))
        .listen((tuple) {
      var url = tuple[0];
      var topic = tuple[1];
      var companion = new MqttSettingsEntityCompanion(
          commandTopic: topic != null ? Value(topic) : Value.absent(),
          brokerHost: url != null ? Value(url) : Value.absent());
      _updateSettingsAsync(super.state?.id, companion);
    });

    _subscriptions.addAll([updateSubscription]);
  }

  TextEditingController get topicTextEditingController =>
      _topicTextEditingController;

  // ignore: close_sinks
  StreamController<String> _topicController = StreamController.broadcast();
  // ignore: close_sinks
  StreamController<String> urlController = StreamController.broadcast();

  // private streams
  final _settingsRepositoryStream = PublishSubject<MqttSettings>();

  // public streams
  @override
  Stream<MqttSettings> get settingsStream =>
      _settingsRepositoryStream.doOnData((settings) {});
  Stream<String> get urlInputStream => urlController.stream
      .asBroadcastStream()
      .doOnData((input) => print("urlInputStream received: $input"));
  Stream<String> get _topicInputStream =>
      _topicController.stream.asBroadcastStream();

  Sink<String> get topicSink => _topicController.sink;
  Sink<String> get urlSink => urlController.sink;

  /// Lists all sinks to be disposed with this object instance
  List<Sink<dynamic>> get _disposableSinks => [topicSink, urlSink];

  @override
  Future<void> fetchSettingsAsync() async {
    // TODO: Does that replacement cut off listeners to the settingsStream?
    var id = 0;
    var settings = await _unitOfWork.mqttRepository.watchById(id).single;
    emit(settings);
  }

  void _updateSettingsAsync(
      int id, MqttSettingsEntityCompanion updateCompanion) async {
    print("AppSettingsBloc: Updating settings...");
    await _unitOfWork.mqttRepository.update(id, updateCompanion);
    var updatedEntity = await _unitOfWork.mqttRepository.watchById(id).first;

    emit(updatedEntity);
  }

  @override
  void dispose() {
    // TODO: Is this enough?
    _subscriptions.forEach((subscription) {
      subscription.cancel();
    });

    _disposableSinks.forEach((sink) {
      sink.close();
    });
  }
}
