import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/dataaccess/database/application_db.dart';
import 'package:hello_mqtt/disposable.i.dart';
import 'package:hello_mqtt/settings/app_settings_bloc.dart';
import 'package:hello_mqtt/settings/app_settings_states.dart' as bloc_states;
import 'package:hello_mqtt/settings/app_settings_events.dart' as bloc_events;
import 'package:hello_mqtt/settings/app_settings_vm.dart';


class AppSettings extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => AppSettingsState.fromContainer();
}


class AppSettingsState extends State<AppSettings> implements IDisposable {
  final AppSettingsBloc _appSettingsBloc;
  final TextEditingController _urlController = TextEditingController();
  final TextEditingController _topicController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _cubeHttpAddressController = TextEditingController();

  AppSettingsState(this._appSettingsBloc);
  AppSettingsState.fromContainer(): this(GetIt.instance.get<AppSettingsBloc>());

  @override
  void initState() {
    _appSettingsBloc.add(bloc_events.AppSettingsLoading());
    
    super.initState();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(),
    body: BlocProvider.value(
      value: _appSettingsBloc,
      child: Center(
        child: Column(
          children: [
            _buildUrlInput(),
            _buildTopicInput(),
            _buildUsernameInput(),
            _buildPasswordInput(),
            _buildCubeHttpAddressInput(),

            BlocConsumer<AppSettingsBloc, bloc_states.AppSettingsState>(
              buildWhen: (prev, curr) => prev != curr && curr is bloc_states.AppSettingsInitialized,
              builder: (context, state) {
                if(state is! bloc_states.AppSettingsInitialized) {
                  return Text("Loading...");
                }

                return _buildDebugOutput(state.settings);
              },
              listenWhen: (prev, curr) => prev != curr && curr is bloc_states.AppSettingsInitialized,
              listener: (context, state) {
                if(state is bloc_states.AppSettingsInitialized) {
                  _setControllerValue(_urlController, state.settings.brokerHost);
                  _setControllerValue(_topicController, state.settings.commandTopic);
                  _setControllerValue(_passwordController, state.settings.brokerPassword);
                  _setControllerValue(_usernameController, state.settings.brokerUsername);
                  _setControllerValue(_cubeHttpAddressController, state.settings.cubeHttpAddress);
                }
              }
            )
          ]
        ),
      )
    )
  );

  Widget _buildUrlInput() => _buildTextInput(Icons.auto_awesome, 'Broker', _urlController, _handleUrlInputChange);
  Widget _buildTopicInput() => _buildTextInput(Icons.person, 'Topic', _topicController, _handleTopicInputChange);
  Widget _buildUsernameInput() => _buildTextInput(Icons.person, 'Username', _usernameController, _handleUsernameInputChange);
  Widget _buildPasswordInput() => _buildTextInput(Icons.vpn_key_rounded, 'Password', _passwordController, _handlePasswordInputChange, isSecret: true);
  Widget _buildCubeHttpAddressInput() => _buildTextInput(Icons.http, 'Cube Http Address', _cubeHttpAddressController, _handleCubeHttpAddressInputChange);

  void _handleAppSettingsUpdate(MqttSettingsVm settingsVm) => _appSettingsBloc.add(bloc_events.AppSettingsUpdate(settingsVm));
  void _handleUsernameInputChange(String username) =>_handleAppSettingsUpdate(MqttSettingsVm(brokerUsername: username));
  void _handlePasswordInputChange(String password) =>_handleAppSettingsUpdate(MqttSettingsVm(brokerPassword: password));
  void _handleTopicInputChange(String topic) =>_handleAppSettingsUpdate(MqttSettingsVm(commandTopic: topic));
  void _handleUrlInputChange(String url) => _handleAppSettingsUpdate(MqttSettingsVm(brokerHost: url));
  void _handleCubeHttpAddressInputChange(String address) => _handleAppSettingsUpdate(MqttSettingsVm(cubeHttpAddress: address));

  Widget _buildTextInput(
    IconData icon, 
    String label,
    TextEditingController controller,
    void Function(String value) onChange,
    { bool isSecret = false }
  ) => TextField(
    obscureText: isSecret,
    decoration: InputDecoration(
      icon: Icon(icon),
      hintText: label,
      labelText: label
    ),
    controller: controller,
    onChanged: onChange,
  );

  Widget _buildDebugOutput(MqttSettings settings) {
    Widget _buildDebugRow (String label, String? Function(MqttSettings) valueSelector) {
      return Column(
        children: [
          Text(
            label,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(valueSelector(settings) ?? ''),
        ]);
    }

    return Column(
      children: [
        Text("Persisted Settings:", style: TextStyle(fontWeight: FontWeight.bold)),
        _buildDebugRow("Url", (s) => s.brokerHost),
        _buildDebugRow("Topic",  (s) => s.commandTopic),
        _buildDebugRow("Username", (s) => s.brokerUsername),
        _buildDebugRow("Password", (s) => s.brokerPassword),
        _buildDebugRow("cubeHttpSettings", (s) => s.cubeHttpAddress)
      ]
    );
  }
  
  // Modifying the controller, also moves the cursor the the left or right, depending on platform
  // https://github.com/flutter/flutter/issues/22171
  void _setControllerValue(TextEditingController controller, String? value) {
    if(value == null) {
      return;
    }
    
    controller.text = value;
    controller.selection = TextSelection.fromPosition(
      TextPosition(offset: controller.text.length)
    );
  }

  @override
  void dispose() {
    super.dispose();

    _appSettingsBloc.dispose();    
    _urlController.dispose();
    _topicController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _cubeHttpAddressController.dispose();
  }
}