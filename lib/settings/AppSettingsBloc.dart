import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:hello_mqtt/IDisposable.dart';
import 'package:hello_mqtt/dataaccess/ApplicationDb.dart';
import 'package:hello_mqtt/dataaccess/UnitOfWork.dart';
import 'package:moor/moor.dart';
import 'package:hello_mqtt/settings/AppSettingsStates.dart' as states;
import 'AppSettingsEvents.dart' as events;

abstract class IAppSettingsBloc implements IDisposable {
  TextEditingController get topicTextEditingController;
}

class AppSettingsBloc extends Bloc<events.AppSettingsEvent, states.AppSettingsState> 
                      implements IAppSettingsBloc {
  final IUnitOfWork _unitOfWork;
  
  // TODO: Custom TextEditingController
  // https://github.com/flutter/flutter/issues/22171
  // https://stackoverflow.com/questions/56851701/how-to-set-cursor-position-at-the-end-of-the-value-in-flutter-in-textfield
  final TextEditingController _topicTextEditingController = new TextEditingController(text: "bla");

  AppSettingsBloc(this._unitOfWork): super(states.AppSettingsFloating()) {
    add(new events.AppSettingsLoading());
  }

  // controllers
  TextEditingController get topicTextEditingController => _topicTextEditingController;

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
      // TODO: Pass in error
      print("Error received: $err");
      yield new states.AppSettingsError(err.toString());
    }
  }

  Stream<states.AppSettingsState> _handleLoadSuccessful(events.AppSettingsLoadSuccessful event) async* {
    if (event.settings.commandTopic != null) {
      final topic = event.settings.commandTopic!;
      _topicTextEditingController.text = topic;
      _topicTextEditingController.selection = TextSelection.fromPosition(TextPosition(offset: topic.length));
    }

    yield new states.AppSettingsInitialized(event.settings);
  }

  Stream<states.AppSettingsState> _handleUpdateEvent(
    states.AppSettingsInitialized state,
    events.AppSettingsUpdate event
  ) async* {
    final topic = event.commandTopic;
    final url = event.brokerHost;

    var companion = new MqttSettingsEntityCompanion(
      commandTopic: topic != null ? Value(topic) : Value.absent(),
      brokerHost: url != null ? Value(url) : Value.absent()
    );

    await _unitOfWork.mqttRepository.update(state.settings.id, companion);
    add(new events.AppSettingsUpdateSuccessful());
  }
  
  @override
  void dispose() {
    close();
  }
}
