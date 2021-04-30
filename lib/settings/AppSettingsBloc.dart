import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:hello_mqtt/IDisposable.dart';
import 'package:hello_mqtt/dataaccess/ApplicationDb.dart';
import 'package:hello_mqtt/dataaccess/UnitOfWork.dart';
import 'package:moor/moor.dart';
import 'package:rxdart/rxdart.dart';

abstract class IAppSettingsBloc implements IDisposable {
  TextEditingController get topicTextEditingController;

  Stream<String> get urlInputStream;

  Sink<String> get topicSink;
  Sink<String> get urlSink;

  Future<void> fetchSettingsAsync();
}

class AppSettingsBloc extends Cubit<MqttSettings> implements IAppSettingsBloc {
  final IUnitOfWork _unitOfWork;
  final List<StreamSubscription<dynamic>> _subscriptions = [];
  final TextEditingController _topicTextEditingController = new TextEditingController(text: "bla");

  AppSettingsBloc(this._unitOfWork) : super(null) {
    print("Instantiating new AppSettingsBloc instance");

    final mqttSettings$ = super.stream.where((s) => s != null).distinct();
    final mqttSettingsId$ = mqttSettings$
        .map((s) => s.id)
        .distinct()
        .doOnData((id) => print("Received mqttSettingsId: $id"));

    // combineLatest starts emitting once all elements have emitted at least once
    // ignore: cancel_subscriptions
    final updateSubscription = CombineLatestStream.combine3(
        urlInputStream.startWith(null).distinct(),
        _topicInputStream.startWith(null).distinct(),
        mqttSettingsId$,
        (urlInput, topicInput, entityId) => [urlInput, topicInput, entityId]).listen((tuple) {
      print('AppSettingsBloc: updateSubscription triggered...');
      _handleUpdateSettingsSubscriptionAsync(id: tuple[2], url: tuple[0], topic: tuple[1]);
    });

    _subscriptions.addAll([updateSubscription]);
  }

  // controllers
  TextEditingController get topicTextEditingController => _topicTextEditingController;
  StreamController<String> _topicController = StreamController.broadcast(); // ignore: close_sinks
  StreamController<String> urlController = StreamController.broadcast(); // ignore: close_sinks

  // public streams
  Stream<String> get urlInputStream => urlController.stream.asBroadcastStream().doOnEach(
      (notification) => print("[${notification.kind}] Url input stream: ${notification.value}"));
  Stream<String> get _topicInputStream => _topicController.stream.asBroadcastStream().doOnEach(
      (notification) => print("[${notification.kind}] Topic input stream: ${notification.value}"));

  // public sinks
  Sink<String> get topicSink => _topicController.sink;
  Sink<String> get urlSink => urlController.sink;

  /// Lists all sinks to be disposed with this object instance
  List<Sink<dynamic>> get _disposableSinks => [topicSink, urlSink];

  @override
  Future<void> fetchSettingsAsync() async {
    final settings = await _unitOfWork.mqttRepository.watch().first;

    print("Emitting settings with id ${settings.id}");
    emit(settings);
  }

  void _handleUpdateSettingsSubscriptionAsync({int id, String topic, String url}) async {
    var companion = new MqttSettingsEntityCompanion(
        commandTopic: topic != null ? Value(topic) : Value.absent(),
        brokerHost: url != null ? Value(url) : Value.absent());

    _updateSettingsByCompanionAsync(super.state?.id, companion);
  }

  void _updateSettingsByCompanionAsync(int id, MqttSettingsEntityCompanion updateCompanion) async {
    print("AppSettingsBloc: Updating settings...");
    await _unitOfWork.mqttRepository.update(id, updateCompanion);

    var updatedEntity = await _unitOfWork.mqttRepository.watch().first;
    emit(updatedEntity);
  }

  @override
  void dispose() {
    _subscriptions.forEach((subscription) {
      subscription.cancel();
    });

    _disposableSinks.forEach((sink) {
      sink.close();
    });

    super.close();
  }
}
