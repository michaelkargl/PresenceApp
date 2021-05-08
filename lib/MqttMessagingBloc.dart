import 'dart:async';
import 'dart:ui';
import 'package:hello_mqtt/IDisposable.dart';
import 'package:hello_mqtt/MqttMessageRequest.dart';
import 'package:hello_mqtt/MqttMessageService.dart';
import 'package:hello_mqtt/dataaccess/UnitOfWork.dart';
import 'package:hello_mqtt/mqtt/MqttClientCrossPicker.dart';
import 'package:hello_mqtt/settings/AppSettingsBloc.dart';
import 'package:hello_mqtt/settings/AppSettingsStates.dart';
import 'package:moor/moor.dart';
import 'package:rxdart/rxdart.dart';

class MqttMessagingBloc implements IDisposable {
  StreamController<String> _urlController = StreamController.broadcast();
  StreamController<String> _payloadController = StreamController.broadcast();
  StreamController<Null> _sendSubject = StreamController.broadcast();
  StreamController<Color> _colorController = StreamController.broadcast();

  late final Stream<MqttMessageRequest> mqttMessageStream$;
  late final MqttMessageService _mqttMessageService;

  Stream<String> get urlStream => _urlController.stream.asBroadcastStream();
  Stream<String> get payloadStream$ => _payloadController.stream.asBroadcastStream();
  Stream<Null> get sendStream => _sendSubject.stream;
  Stream<Color> get colorStream => _colorController.stream;

  Sink<Color> get colorSink => _colorController.sink;
  Sink<String> get urlSink => _urlController.sink;
  Sink<String> get payloadSink => _payloadController.sink;
  Sink<Null> get sendSink => _sendSubject.sink;

  MqttMessagingBloc(AppSettingsBloc appSettings, IUnitOfWork unitOfWork) {
    final mqttSettings = unitOfWork.mqttRepository;
    final appSettings$ = appSettings.stream;
    final commandTopic$ = appSettings$
    .where((event) => event is AppSettingsInitialized)
    .map((s) => s as AppSettingsInitialized)
    .map((s) => s.settings.commandTopic);

    mqttMessageStream$ = CombineLatestStream.combine2(
      payloadStream$, 
      commandTopic$.where((t) => t != null),
      (String payload, String? topic) {
      print("payloadStream: $payload");
      return new MqttMessageRequest(payload: payload, topic: topic!);
    }).asBroadcastStream();

    final mqttClient = new MqttClientCrossPicker().pick();
    _mqttMessageService = new MqttMessageService(mqttClient);

    colorStream.listen((event) {
      var request =
          new MqttMessageRequest(topic: unitOfWork.mqttRepository.topic, payload: event.toString());

      _publishMessage(request, mqttSettings.username, mqttSettings.password);
    });

    // Emits the most recently emitted message (if any) emitted by the source
    // Stream since the previous emission from the sendStream.
    mqttMessageStream$.sample(sendStream).distinct().listen((message) {
      _publishMessage(message, mqttSettings.username, mqttSettings.password);
    });

    _mqttMessageService
        .subscribe(mqttSettings.topic, MqttQos.atLeastOnce)
        .then((subscriptionUpdates) {
      subscriptionUpdates?.listen((List<MqttReceivedMessage<MqttMessage>> messages) {
        messages.forEach((message) {
          final receivedMessage = message.payload as MqttPublishMessage;
          final rawPayload = receivedMessage.payload.message!;
          final stringPayload = MqttPublishPayload.bytesToStringAsString(rawPayload);
          print(stringPayload);
        });
      });
    });
  }

  // TODO: Refactor username and password into inputs
  Future _publishMessage(MqttMessageRequest message, String username, String password) async {
    //if (_mqttMessageService.connectionState != MqttConnectionState.connected) {
    print("Connecting to mqtt broker...");
    await _mqttMessageService.connect(username, password);
    //}

    if (_mqttMessageService.connectionState == MqttConnectionState.connected) {
      print("Publishing message ${message.topic}: ${message.payload}");
      _mqttMessageService.publish(message.topic, message.payload);
    }
  }

  @override
  void dispose() {
    _mqttMessageService.dispose();
    _colorController.close();
    _payloadController.close();
    _sendSubject.close();
    _urlController.close();
  }
}
