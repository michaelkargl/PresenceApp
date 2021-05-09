import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:hello_mqtt/IDisposable.dart';
import 'package:hello_mqtt/dataaccess/ApplicationDb.dart';
import 'package:hello_mqtt/dataaccess/UnitOfWork.dart';
import 'package:moor/moor.dart';
import 'package:hello_mqtt/settings/AppSettingsStates.dart' as states;
import 'AppSettingsEvents.dart' as events;


class AppSettingsBloc extends Bloc<events.AppSettingsEvent, states.AppSettingsState> 
                      implements IDisposable {
  final IUnitOfWork _unitOfWork;
  
  AppSettingsBloc(this._unitOfWork): super(states.AppSettingsFloating()) {
    // TODO: Is triggering a BloC chain in constructor wise?
    add(new events.AppSettingsLoading());
  }
  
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
      add(new events.AppSettingsLoading());
    }
  }

  Stream<states.AppSettingsState> _handleLoadingEvent(events.AppSettingsLoading event) async* {
    try {
      var settings = await _unitOfWork.mqttRepository.watch().first;
      add(new events.AppSettingsLoadSuccessful(settings));
    } catch(err) {
      yield new states.AppSettingsError(err.toString());
    }
  }

  Stream<states.AppSettingsState> _handleLoadSuccessful(events.AppSettingsLoadSuccessful event) async* {
    yield new states.AppSettingsInitialized(event.settings);
  }

  Stream<states.AppSettingsState> _handleUpdateEvent(
    states.AppSettingsInitialized state,
    events.AppSettingsUpdate event
  ) async* {
    Value<TValue> companionFor<TValue>(TValue? value) => value != null ? Value(value) : Value.absent();

    var companion = new MqttSettingsEntityCompanion(
      commandTopic: companionFor(event.commandTopic),
      brokerHost: companionFor(event.brokerHost),
      brokerUsername: companionFor(event.brokerUsername),
      brokerPassword: companionFor(event.brokerPassword),  
    );

    await _unitOfWork.mqttRepository.update(state.settings.id, companion);
    add(new events.AppSettingsUpdateSuccessful());
  }
  
  @override
  void dispose() {
    close();
  }
}
