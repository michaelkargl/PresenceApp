
import 'dart:async';
import 'package:hello_mqtt/disposable.i.dart';
import 'package:hello_mqtt/excceptions/subscription_failed_exception.dart';
import 'package:hello_mqtt/mqtt/mqtt_message_vm.dart';
import 'package:hello_mqtt/settings/app_settings_vm.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:rxdart/rxdart.dart';


class MqttLogViewerBloc implements IDisposable {
  final MqttClient _client;

  final _messageController$ = StreamController<MqttMessageVm>.broadcast();

  Stream<MqttMessageVm> get messages$ => _messageController$.stream;

  MqttLogViewerBloc(this._client);


  Future<void> subscribeAsync(MqttSettingsVm settings) async {
    if (settings.commandTopic == null) return;

    print("Connecting to mqtt broker: ${settings.brokerHost}");
    final connectionState = await _client.connect(
      settings.brokerUsername,
      settings.brokerPassword
    );

    print("Client connection: $connectionState");


    final topicSubscription = _client.subscribe(settings.commandTopic!,MqttQos.exactlyOnce);
    if (topicSubscription == null) {
      throw SubscriptionFailedException(
        "The connection to topic ${settings.commandTopic} failed for unknown reasons. " 
        "Current client status: ${_client.connectionStatus}");
    }

  if(_client.updates == null) {
    throw SubscriptionFailedException("Unable to connect to undefined MQTT update stream.");
  }
  
  _client.updates!
      .switchMap((messages) => Stream.fromIterable(messages))
      .map((message) {
        final receivedMessage = message.payload as MqttPublishMessage;
        final rawPayload = receivedMessage.payload.message!;
        final stringPayload = MqttPublishPayload.bytesToStringAsString(rawPayload);
        return MqttMessageVm(message.topic, stringPayload);
      })
      .doOnData((message) => print("Received mqtt message: ${message.topic} > ${message.payload}"))
      .pipe(_messageController$);
  }

  @override
  void dispose() {
    _client.disconnect();
  }
}