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

// TODO #17: Replaced during issue 'Reimplement existing BLoCs using Events'
late final defaultMqttSetting = MqttSettings(id: 0, brokerPort: 1883);

class AppSettingsBloc extends Cubit<MqttSettings> implements IAppSettingsBloc {
  final IUnitOfWork _unitOfWork;
  final List<StreamSubscription<dynamic>> _subscriptions = [];
  final TextEditingController _topicTextEditingController = new TextEditingController(text: "bla");

  AppSettingsBloc(this._unitOfWork) : super(defaultMqttSetting) {
    print("Instantiating new AppSettingsBloc instance");

    final mqttSettings$ = super.stream.distinct();
    final mqttSettingsId$ = mqttSettings$
        .where((s) => !s.id.isNaN)
        .map((s) => s.id)
        .distinct()
        .doOnData((id) => print("Received mqttSettingsId: $id"));

    // combineLatest starts emitting once all elements have emitted at least once
    // ignore: cancel_subscriptions
    final updateSubscription = CombineLatestStream.combine3(
      urlInputStream.startWith('').distinct(),
      _topicInputStream.startWith('').distinct(),
      mqttSettingsId$,
      (urlInput, topicInput, entityId) => [urlInput, topicInput, entityId]
    ).listen((tuple) {
      // TODO #16: Evaluate Tuples
      print('AppSettingsBloc: updateSubscription triggered...');
      _handleUpdateSettingsSubscriptionAsync(
        id: tuple[2] as int,
        url: tuple[0] as String,
        topic: tuple[1] as String);
    });

    _subscriptions.addAll([updateSubscription]);
  }

  // controllers
  TextEditingController get topicTextEditingController => _topicTextEditingController;
  StreamController<String> _topicController = StreamController.broadcast(); // ignore: close_sinks
  StreamController<String> urlController = StreamController.broadcast(); // ignore: close_sinks

  // public streams
  Stream<String> get urlInputStream => urlController.stream.asBroadcastStream().doOnData(
      (data) => print("[OnData] Url input stream: $data"));
  Stream<String> get _topicInputStream => _topicController.stream.asBroadcastStream().doOnData(
      (data) => print("[OnData] Topic input stream: $data"));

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

  void _handleUpdateSettingsSubscriptionAsync({required int id, String? topic, String? url}) async {
    var companion = new MqttSettingsEntityCompanion(
        commandTopic: topic != null ? Value(topic) : Value.absent(),
        brokerHost: url != null ? Value(url) : Value.absent());

    _updateSettingsByCompanionAsync(id, companion);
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
