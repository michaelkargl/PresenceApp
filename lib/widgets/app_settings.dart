import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/settings/AppSettingsBloc.dart';
import 'package:hello_mqtt/settings/AppSettingsStates.dart' as blocStates;
import 'package:hello_mqtt/settings/AppSettingsEvents.dart' as blocEvents;


class AppSettings extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => AppSettingsState.fromContainer();
}


class AppSettingsState extends State<AppSettings> {
  final AppSettingsBloc _appSettingsBloc;
  final TextEditingController _urlController = new TextEditingController(text: 'default');

  AppSettingsState(this._appSettingsBloc);
  AppSettingsState.fromContainer(): this(GetIt.instance.get<AppSettingsBloc>());

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
  appBar: AppBar(),
  body: Center(
    child: Column(
      children: [
        _buildTopicInput(),
        _buildUrlInput(),

        BlocProvider.value(
          value: _appSettingsBloc,
          child: BlocConsumer<AppSettingsBloc, blocStates.AppSettingsState>(
          buildWhen: (prev, curr) => prev != curr && curr is blocStates.AppSettingsInitialized,
          builder: (context, state) {
            if(!(state is blocStates.AppSettingsInitialized)) {
              return Text("Loading...");
            }
            
            return Column(children: [
                    Text("Url persisted"),
                    Text("${state.settings.brokerHost}"),
                    Text("Topic persisted"),
                    Text("${state.settings.commandTopic}"),
                  ]
                );
            },
            listenWhen: (prev, curr) => prev != curr && curr is blocStates.AppSettingsInitialized,
            listener: (context, state) {
              if(state is blocStates.AppSettingsInitialized) {
                _urlController.text = state.settings.brokerHost ?? '';
                _urlController.selection = TextSelection.fromPosition(
                  TextPosition(offset: _urlController.text.length)
                );
              }
            })
        ),
      ]
    )
  )
  );

  Widget _buildUrlInput() {
    return TextField(
      decoration: InputDecoration(
          icon: Icon(Icons.auto_awesome), 
          hintText: 'https://', 
          labelText: 'Broker Url'),
      onChanged: (change) {
        final bloc = _appSettingsBloc; // BlocProvider.of<AppSettingsBloc>(context);
        bloc.add(new blocEvents.AppSettingsUpdate(brokerHost: change));
      },
      controller: _urlController,
    );
  }

  Widget _buildTopicInput() {
    return TextField(
        decoration: InputDecoration(
            icon: Icon(Icons.auto_awesome), hintText: 'Mqtt Topic', labelText: 'Topic'),
        onChanged:(change) {
          final bloc = _appSettingsBloc; //BlocProvider.of<AppSettingsBloc>(context);
          bloc.add(new blocEvents.AppSettingsUpdate(commandTopic: change));
        },
        controller: _appSettingsBloc.topicTextEditingController);
  }

  @override
  void dispose() {
    _appSettingsBloc.dispose();    
    super.dispose();
  }
}
