import 'package:equatable/equatable.dart';
import 'package:hello_mqtt/dataaccess/application_db.dart';

abstract class AppSettingsEvent extends Equatable {
  const AppSettingsEvent();
  
  @override
  List<Object> get props => [];
}

class AppSettingsLoading extends AppSettingsEvent {}
class AppSettingsLoadSuccessful extends AppSettingsEvent {
  final MqttSettings _settings;

  AppSettingsLoadSuccessful(this._settings);

  MqttSettings get settings => this._settings;
}


class AppSettingsUpdate extends AppSettingsEvent {
  final String? brokerHost;
  final int? brokerPort;
  final String? commandTopic;
  final String? brokerUsername;
  final String? brokerPassword;

  AppSettingsUpdate({
    this.brokerHost,
    this.brokerPort,
    this.commandTopic,
    this.brokerUsername,
    this.brokerPassword
  });
}


class AppSettingsUpdateSuccessful extends AppSettingsEvent {}
