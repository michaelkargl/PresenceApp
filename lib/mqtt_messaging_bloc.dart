import 'dart:async';
import 'dart:ui';
import 'package:hello_mqtt/disposable.i.dart';
import 'package:hello_mqtt/mqtt_message_request.dart';
import 'package:hello_mqtt/mqtt_message_service.dart';
import 'package:hello_mqtt/dataaccess/unit_of_work.dart';
import 'package:hello_mqtt/mqtt/mqtt_client_cross_picker.dart';
import 'package:hello_mqtt/settings/app_settings_bloc.dart';
import 'package:hello_mqtt/settings/app_settings_states.dart';
import 'package:rxdart/rxdart.dart';

class MqttMessagingBloc implements IDisposable {
  final _urlController = StreamController<String>.broadcast();
  final _payloadController = StreamController<String>.broadcast();
  final _sendSubject = StreamController<Null>.broadcast();
  final _colorController = StreamController<Color>.broadcast();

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
      return MqttMessageRequest(payload: payload, topic: topic!);
    }).asBroadcastStream();

    final mqttClient = MqttClientCrossPicker().pick();
    _mqttMessageService = MqttMessageService(mqttClient);


    // TODO: retrieve from appSettings$ or options
    final topic = '';
    final username = '';
    final password = '';

    colorStream.listen((event) {
      var request = MqttMessageRequest(topic: topic, payload: event.toString());
      _publishMessage(request, username, password);
    });

    // Emits the most recently emitted message (if any) emitted by the source
    // Stream since the previous emission from the sendStream.
    mqttMessageStream$.sample(sendStream).distinct().listen((message) {
      _publishMessage(message, username, password);
    });

    // _mqttMessageService
    //     .subscribe(topic, MqttQos.atLeastOnce)
    //     .then((subscriptionUpdates) {
    //   subscriptionUpdates?.listen((List<MqttReceivedMessage<MqttMessage>> messages) {
    //     messages.forEach((message) {
    //       final receivedMessage = message.payload as MqttPublishMessage;
    //       final rawPayload = receivedMessage.payload.message!;
    //       final stringPayload = MqttPublishPayload.bytesToStringAsString(rawPayload);
    //       print(stringPayload);
    //     });
    //   });
    // });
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
