import 'package:equatable/equatable.dart';
import 'package:hello_mqtt/dataaccess/ApplicationDb.dart';


abstract class AppSettingsState extends Equatable {
  const AppSettingsState();

  @override
  List<Object> get props => [];
}

class AppSettingsFloating extends AppSettingsState {}
class AppSettingsLoading extends AppSettingsState {}
class AppSettingsUpdating extends AppSettingsState {}
class AppSettingsError extends AppSettingsState {}
class AppSettingsLeaving extends AppSettingsState {}

class AppSettingsInitialized extends AppSettingsState {
  final MqttSettings _settings;

  AppSettingsInitialized(this._settings);

  MqttSettings get settings => this._settings;
}