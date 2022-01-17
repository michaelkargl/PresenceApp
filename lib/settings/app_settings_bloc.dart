import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:hello_mqtt/dataaccess/database/application_db.dart';
import 'package:hello_mqtt/disposable.i.dart';
import 'package:hello_mqtt/dataaccess/unit_of_work.dart';
import 'package:moor/moor.dart';
import 'package:hello_mqtt/settings/app_settings_states.dart' as states;
import 'app_settings_events.dart' as events;


class AppSettingsBloc extends Bloc<events.AppSettingsEvent, states.AppSettingsState> 
                      implements IDisposable {
  final IUnitOfWork _unitOfWork;
  
  AppSettingsBloc(this._unitOfWork): super(states.AppSettingsFloating());
  
  @override
  Stream<states.AppSettingsState> mapEventToState(events.AppSettingsEvent event) async* {
    print("Received event: ${event.runtimeType}");
    if(event is events.AppSettingsLoading) {
      yield* _handleLoadingEvent(event);

    } else if (event is events.AppSettingsLoadSuccessful) {
      yield* _handleLoadSuccessful(event);

    } if(state is states.AppSettingsInitialized && event is events.AppSettingsUpdate) {
      yield* _handleUpdateEvent(state as states.AppSettingsInitialized, event);

    } if(event is events.AppSettingsUpdateSuccessful) {
      add(events.AppSettingsLoading());
    }
  }

  Stream<states.AppSettingsState> _handleLoadingEvent(events.AppSettingsLoading event) async* {
    try {
      var settings = await _unitOfWork.mqttRepository.getSingle();
      add(events.AppSettingsLoadSuccessful(settings!));
    } catch(err) {
      yield states.AppSettingsError(err.toString());
    }
  }

  Stream<states.AppSettingsState> _handleLoadSuccessful(events.AppSettingsLoadSuccessful event) async* {
    yield states.AppSettingsInitialized(event.settings);
  }

  Stream<states.AppSettingsState> _handleUpdateEvent(
    states.AppSettingsInitialized state,
    events.AppSettingsUpdate event
  ) async* {
    Value<TValue> companionFor<TValue>(TValue? value) => value != null ? Value(value) : Value.absent();
    
    final settingsVm = event.appSettings;
    var companion = MqttSettingsEntityCompanion(
      commandTopic: companionFor(settingsVm.commandTopic),
      brokerHost: companionFor(settingsVm.brokerHost),
      brokerUsername: companionFor(settingsVm.brokerUsername),
      brokerPassword: companionFor(settingsVm.brokerPassword),
      cubeHttpAddress: companionFor(settingsVm.cubeHttpAddress)
    );

    await _unitOfWork.mqttRepository.update(state.settings.id, companion);
    add(events.AppSettingsUpdateSuccessful());
  }
  
  @override
  void dispose() {
    close();
  }
}
