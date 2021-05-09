import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/dataaccess/UnitOfWork.dart';
import 'package:hello_mqtt/settings/AppSettingsBloc.dart';
import 'package:hello_mqtt/widgets/screens/app_settings.dart';
import 'package:moor_db_viewer/moor_db_viewer.dart';
import 'dataaccess/ApplicationDb.dart';
import 'widgets/mqtt_input.dart';

Future<GetIt> setupIocContainerAsync() async {
  var container = GetIt.instance;

  // Register database services
  var appDb = await openConnectionWeb('db.sqlite');
  container.registerSingleton<ApplicationDb>(appDb);
  container.registerFactory<IUnitOfWork>(() => new UnitOfWork(container.get<ApplicationDb>()));

  // Register Blocs
  container
      .registerFactory<AppSettingsBloc>(() => new AppSettingsBloc(container.get<IUnitOfWork>()));

  // Register widgets
  container.registerLazySingleton(() => MyApp());
  container.registerFactory<MoorDbViewer>(() => MoorDbViewer(container.get<ApplicationDb>()));
  container.registerFactory<AppSettings>(() => AppSettings());
  container.registerFactory<MqttInput>(
      () => MqttInput(container.get<IUnitOfWork>(), container.get<AppSettingsBloc>()));

  return container;
}

Future<void> configureApplication() async {
  await setupIocContainerAsync();

  EquatableConfig.stringify = true;
}

void main() async {
  await configureApplication();
  
  final appWidget = GetIt.instance.get<MyApp>();
  runApp(appWidget);
}

class MyApp extends StatelessWidget {
  static const _title = 'Zube Mobile';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: _title,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: MyHomePage(title: _title),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;

  MyHomePage({required this.title});

  @override
  _MyHomePageState createState() => _MyHomePageState.fromContainer();
}

class _MyHomePageState extends State<MyHomePage> {
  final AppSettings _appSettingsWidget;
  final MoorDbViewer _moorDbViewerWidget;
  final MqttInput _mqttInputWidget;

  _MyHomePageState(this._moorDbViewerWidget, this._mqttInputWidget, this._appSettingsWidget);
  _MyHomePageState.fromContainer() : this(
    GetIt.instance.get<MoorDbViewer>(),
    GetIt.instance.get<MqttInput>(),
    GetIt.instance.get<AppSettings>()
  );


  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(      
      title: Text(widget.title),
      actions: [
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

  Future<TWidget?> _navigteToPageAsync<TWidget extends Widget>(TWidget page) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (context) => page));
  }
}
