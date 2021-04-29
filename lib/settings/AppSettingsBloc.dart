import 'dart:async';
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

  void fetchSettings();
}

class AppSettingsBloc implements IAppSettingsBloc {
  final IUnitOfWork _unitOfWork;
  final List<StreamSubscription<dynamic>> _subscriptions = [];
  final TextEditingController _topicTextEditingController =
      new TextEditingController(text: "bla");

  AppSettingsBloc(this._unitOfWork) {
    // ignore: cancel_subscriptions
    final updateSubscription = CombineLatestStream.combine3(
            urlInputStream.startWith(null).distinct(),
            _topicInputStream.startWith(null).distinct(),
            _settingsRepositoryStream.distinct(),
            (urlInput, topicInput, entity) => new MqttSettingsEntityCompanion(
                id: Value(entity.id),
                commandTopic:
                    topicInput != null ? Value(topicInput) : Value.absent(),
                brokerHost:
                    urlInput != null ? Value(urlInput) : Value.absent()))
        .doOnData((event) =>
            print("AppSettingsBloc: updateSubscription triggered..."))
        .listen((companion) {
      _updateSettingsAsync(companion);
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
      _settingsRepositoryStream.doOnData((settings) {
        
      });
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
  void fetchSettings() {
    // TODO: Does that replacement cut off listeners to the settingsStream?
    var id = 0;
    print("Fetching settings id $id");
    _unitOfWork.mqttRepository.watchById(id).doOnData((settings) {
      print("AppSettingsBloc: Watched entity ${settings.id}");
    }).listen(_settingsRepositoryStream.add);   
  }

  void _updateSettingsAsync(MqttSettingsEntityCompanion updateCompanion) async {
    print("AppSettingsBloc: Updating settings...");
    await _unitOfWork.mqttRepository.update(updateCompanion);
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
