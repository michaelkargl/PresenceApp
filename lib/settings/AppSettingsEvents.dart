import 'package:equatable/equatable.dart';
import 'package:hello_mqtt/dataaccess/ApplicationDb.dart';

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


