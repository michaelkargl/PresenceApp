import 'dart:async';
import 'dart:ui';
import 'package:hello_mqtt/IDisposable.dart';
import 'package:hello_mqtt/MqttMessageRequest.dart';
import 'package:hello_mqtt/MqttMessageService.dart';
import 'package:hello_mqtt/dataaccess/UnitOfWork.dart';
import 'package:hello_mqtt/settings/AppSettingsBloc.dart';
import 'package:mqtt_client/mqtt_browser_client.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:rxdart/rxdart.dart';

class MqttMessagingBloc implements IDisposable {
  StreamController<String> _urlController = StreamController.broadcast();
  StreamController<String> _payloadController = StreamController.broadcast();
  StreamController<Null> _sendSubject = StreamController.broadcast();
  StreamController<Color> _colorController = StreamController.broadcast();

  Stream<MqttMessageRequest> mqttMessageStream;
  MqttMessageService _mqttMessageService;

  Stream<String> get urlStream => _urlController.stream.asBroadcastStream();
  Stream<String> get payloadStream => _payloadController.stream.asBroadcastStream();
  Stream<Null> get sendStream => _sendSubject.stream;
  Stream<Color> get colorStream => _colorController.stream;

  Sink<Color> get colorSink => _colorController.sink;
  Sink<String> get urlSink => _urlController.sink;
  Sink<String> get payloadSink => _payloadController.sink;
  Sink<Null> get sendSink => _sendSubject.sink;


  MqttMessagingBloc(
      AppSettingsBloc appSettings,
      IUnitOfWork unitOfWork
  ) {
    final mqttSettings = unitOfWork.mqttRepository;

    mqttMessageStream = CombineLatestStream.combine2(
        payloadStream,
        appSettings.topicStream,
        (payload, topic) {
          print("payloadStream: $payload");
          return new MqttMessageRequest(
              payload: payload,
              topic: topic
          );
        }).asBroadcastStream();

    /**
    final mqttClient = new MqttClient.withPort(
        unitOfWork.mqttRepository.url,
        '00f1058b-f84b-4904-8256-7c0fd8ced9be',
        1883
    );
    */

    final mqttWebClient = new MqttBrowserClient.withPort(
        unitOfWork.mqttRepository.url,
        '00f1058b-f84b-4904-8256-7c0fd8ced9be',
        8080,
        maxConnectionAttempts: 1
    );

    _mqttMessageService = new MqttMessageService(
      //mqttClient
      mqttWebClient
    );

    colorStream.listen((event) {
      var request = new MqttMessageRequest(
          topic: unitOfWork.mqttRepository.topic,
          payload: event.toString()
      );

      _publishMessage(
          request,
          mqttSettings.username,
          mqttSettings.password);
    });

    // Emits the most recently emitted message (if any) emitted by the source
    // Stream since the previous emission from the sendStream.
    mqttMessageStream
        .sample(sendStream)
        .distinct()
        .listen((message) {
          _publishMessage(
              message,
              mqttSettings.username,
              mqttSettings.password);
      });

    _mqttMessageService
        .subscribe(mqttSettings.topic, MqttQos.atLeastOnce)
        .then((subscriptionUpdates) {
      subscriptionUpdates.listen((List<MqttReceivedMessage<MqttMessage>> messages) {
        final MqttPublishMessage message = messages[0].payload;
        final rawPayload = message.payload.message;
        final stringPayload = MqttPublishPayload.bytesToStringAsString(rawPayload);

        print(stringPayload);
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