
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/widgets/screens/color/color_screen.dart';
import 'package:hello_mqtt/widgets/screens/mqtt_log_screen/mqtt_log_screen.dart';
import 'package:moor_db_viewer/moor_db_viewer.dart';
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
  final MoorDbViewer _moorDbViewerWidget;
  final MqttInput _mqttInputWidget;
  final DisplayScreen _displayScreen;
  final MqttLogScreen _mqttLogScreen;
  final ColorScreen _colorScreen;

  _HomeScreenState(
    this._moorDbViewerWidget, 
    this._mqttInputWidget,
    this._appSettingsWidget,
    this._displayScreen,
    this._mqttLogScreen,
    this._colorScreen
  );
  _HomeScreenState.fromContainer() : this(
    GetIt.instance.get<MoorDbViewer>(),
    GetIt.instance.get<MqttInput>(),
    GetIt.instance.get<AppSettings>(),
    GetIt.instance.get<DisplayScreen>(),
    GetIt.instance.get<MqttLogScreen>(),
    GetIt.instance.get<ColorScreen>()
  );


  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(      
      title: Text(widget.title),
      actions: [
        IconButton(
          icon: Icon(Icons.color_lens_outlined),
          tooltip: 'Color screen',
          onPressed: _navigateToColorScreen),
        IconButton(
            icon: Icon(Icons.multiple_stop_sharp),
            tooltip: 'MQTT Logview',
            onPressed: _navigateToMqttLogScreen),
        IconButton(
            icon: Icon(Icons.monitor),
            tooltip: 'Display',
            onPressed: _navigateToDisplayScreenAsync),
        IconButton(
            icon: Icon(Icons.code_rounded),
            tooltip: 'Storage explorer',
            onPressed: _navigateToStorageExplorerAsync),
        IconButton(
            icon: Icon(Icons.settings),
            tooltip: 'Settings',
            onPressed: _navigateToSettingsScreenAsync)
      ],
    ),
    body: Center(
      child: Column(           
        mainAxisAlignment: MainAxisAlignment.center,
        children: [ Container(child: _mqttInputWidget) ],
      ),
    ),
  );
  

  void _navigateToStorageExplorerAsync() async => await _navigteToWidgetAsync(_moorDbViewerWidget);
  void _navigateToSettingsScreenAsync() async => await _navigteToWidgetAsync(_appSettingsWidget);
  void _navigateToDisplayScreenAsync() async => await _navigteToWidgetAsync(_displayScreen);
  void _navigateToMqttLogScreen() async => await _navigteToWidgetAsync(_mqttLogScreen);
  void _navigateToColorScreen() async => await _navigteToWidgetAsync(_colorScreen);

  Future<TWidget?> _navigteToWidgetAsync<TWidget extends Widget>(TWidget page) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (context) => page));
  }
}
