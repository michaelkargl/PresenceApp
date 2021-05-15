
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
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
  final MoorDbViewer _moorDbViewerWidget;
  final MqttInput _mqttInputWidget;
  final DisplayScreen _displayScreen;

  _HomeScreenState(this._moorDbViewerWidget, this._mqttInputWidget, this._appSettingsWidget,  this._displayScreen);
  _HomeScreenState.fromContainer() : this(
    GetIt.instance.get<MoorDbViewer>(),
    GetIt.instance.get<MqttInput>(),
    GetIt.instance.get<AppSettings>(),
    GetIt.instance.get<DisplayScreen>()
  );


  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(      
      title: Text(widget.title),
      actions: [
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

  Future<TWidget?> _navigteToPageAsync<TWidget extends Widget>(TWidget page) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (context) => page));
  }
}
