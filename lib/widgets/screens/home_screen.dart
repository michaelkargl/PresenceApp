
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/widgets/screens/mqtt_log_screen/mqtt_log_screen.dart';
import 'package:moor_db_viewer/moor_db_viewer.dart';
import 'package:flutter/widgets.dart';
import '../mqtt_input.dart';
import 'app_settings.dart';
import 'display/display_screen.dart';

class HomeScreen extends StatefulWidget {
  final String title;

  HomeScreen({required this.title});

  @override
  _HomeScreenState createState() => _HomeScreenState.fromContainer();
}

class _HomeScreenState extends State<HomeScreen> {
  final AppSettings _appSettingsWidget;
  // TODO: use lazys analog to unitofwork => no need to intantiate widgets we don't really need
  final MoorDbViewer _moorDbViewerWidget;
  final MqttInput _mqttInputWidget;
  final DisplayScreen _displayScreen;
  final MqttLogScreen _mqttLogScreen;

  _HomeScreenState(
    this._moorDbViewerWidget, 
    this._mqttInputWidget,
    this._appSettingsWidget,
    this._displayScreen,
    this._mqttLogScreen
  );
  _HomeScreenState.fromContainer() : this(
    GetIt.instance.get<MoorDbViewer>(),
    GetIt.instance.get<MqttInput>(),
    GetIt.instance.get<AppSettings>(),
    GetIt.instance.get<DisplayScreen>(),
    GetIt.instance.get<MqttLogScreen>()
  );


  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(      
      title: Text(widget.title),
      actions: [
        IconButton(
            icon: Icon(Icons.multiple_stop_sharp),
            tooltip: 'Open MQTT Logview',
            onPressed: _navigateToMqttLogScreen),
        IconButton(
            icon: Icon(Icons.monitor),
            tooltip: 'Open Display',
            onPressed: _navigateToDisplayScreenAsync),
        IconButton(
            icon: Icon(Icons.code_rounded),
            tooltip: 'Open storage explorer',
            onPressed: _navigateToStorageExplorerAsync),
        IconButton(
            icon: Icon(Icons.settings),
            tooltip: 'Open settings',
            onPressed: _navigateToSettingsScreenAsync),
      ],
    ),
    body: Center(
      child: Column(           
        mainAxisAlignment: MainAxisAlignment.center,
        children: [ Container(child: _mqttInputWidget) ],
      ),
    ),
  );
  

  void _navigateToStorageExplorerAsync() async => await _navigteToPageAsync(_moorDbViewerWidget);
  void _navigateToSettingsScreenAsync() async => await _navigteToPageAsync(_appSettingsWidget);
  void _navigateToDisplayScreenAsync() async => await _navigteToPageAsync(_displayScreen);
  void _navigateToMqttLogScreen() async => await _navigteToPageAsync(_mqttLogScreen);

  Future<TWidget?> _navigteToPageAsync<TWidget extends Widget>(TWidget page) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (context) => page));
  }
}
