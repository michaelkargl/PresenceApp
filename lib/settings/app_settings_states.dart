import 'package:equatable/equatable.dart';
import 'package:hello_mqtt/dataaccess/application_db.dart';


abstract class AppSettingsState extends Equatable {
  const AppSettingsState();
}

class AppSettingsFloating extends AppSettingsState { @override List<Object> get props => []; }
class AppSettingsLoading extends AppSettingsState { @override List<Object> get props => []; }
class AppSettingsUpdating extends AppSettingsState { @override List<Object> get props => []; }
class AppSettingsLeaving extends AppSettingsState { @override List<Object> get props => []; }

// -----------------------------------------------------

class AppSettingsError extends AppSettingsState {
  final String _errorMessage;

  AppSettingsError(this._errorMessage);

  String get errorMessage => this._errorMessage;
  
  @override
  List<Object> get props => [_errorMessage];
}

// -----------------------------------------------------

class AppSettingsInitialized extends AppSettingsState {
  final MqttSettings _settings;

  AppSettingsInitialized(this._settings);

  MqttSettings get settings => this._settings;

  @override
  List<Object> get props => [
    _settings
  ];
}