import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:hello_mqtt/dataaccess/UnitOfWork.dart';
import 'package:hello_mqtt/settings/AppSettingsBloc.dart';
import 'package:hello_mqtt/widgets/app_settings.dart';
import 'package:moor_db_viewer/moor_db_viewer.dart';
import 'dataaccess/ApplicationDb.dart';
import 'widgets/mqtt_input.dart';

void main() async {
  // TODO: Move to config file
  // TODO: Research IoC Container
  final _database = await openConnectionWeb('db.sqlite');
  final _unitOfWork = new UnitOfWork(_database);
  final _appSettingsBloc = new AppSettingsBloc(_unitOfWork);
  runApp(MyApp(_database, _unitOfWork, _appSettingsBloc));
}

class MyApp extends StatelessWidget {
  final IUnitOfWork _unitOfWork;
  final ApplicationDb _database;
  final AppSettingsBloc _appSettings;

  MyApp(this._database, this._unitOfWork, this._appSettings);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // Try running your application with "flutter run". You'll see the
        // application has a blue toolbar. Then, without quitting the app, try
        // changing the primarySwatch below to Colors.green and then invoke
        // "hot reload" (press "r" in the console where you ran "flutter run",
        // or simply save your changes to "hot reload" in a Flutter IDE).
        // Notice that the counter didn't reset back to zero; the application
        // is not restarted.
        primarySwatch: Colors.blue,
        // This makes the visual density adapt to the platform that you run
        // the app on. For desktop platforms, the controls will be smaller and
        // closer together (more dense) than on mobile platforms.
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: MyHomePage(_database, _unitOfWork, _appSettings, title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final IUnitOfWork _unitOfWork;
  final ApplicationDb _database;
  final AppSettingsBloc _appSettings;
  String title;

  MyHomePage(this._database, this._unitOfWork, this._appSettings, {this.title});

  @override
  _MyHomePageState createState() => _MyHomePageState(this._database, this._unitOfWork, _appSettings);
}

class _MyHomePageState extends State<MyHomePage> {
  final IUnitOfWork _unitOfWork;
  final ApplicationDb _database;
  final AppSettingsBloc _appSettings;

  _MyHomePageState(this._database, this._unitOfWork, this._appSettings);

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
        appBar: AppBar(
          // Here we take the value from the MyHomePage object that was created by
          // the App.build method, and use it to set our appbar title.
          title: Text(widget.title),
          actions: [
            IconButton(
              icon: Icon(Icons.code_rounded),
              tooltip: 'Open storage explorer',
              onPressed: () {
                Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => MoorDbViewer(_database))
                );
              }),
            IconButton(
              icon: Icon(Icons.settings),
              tooltip: 'Open settings',
              onPressed: () => _navigateToSettingsScreen(_appSettings)
            ),
          ],
        ),
        body: Center(
          // Center is a layout widget. It takes a single child and positions it
          // in the middle of the parent.
          child: Column(
            // Column is also a layout widget. It takes a list of children and
            // arranges them vertically. By default, it sizes itself to fit its
            // children horizontally, and tries to be as tall as its parent.
            //
            // Invoke "debug painting" (press "p" in the console, choose the
            // "Toggle Debug Paint" action from the Flutter Inspector in Android
            // Studio, or the "Toggle Debug Paint" command in Visual Studio Code)
            // to see the wireframe for each widget.
            //
            // Column has various properties to control how it sizes itself and
            // how it positions its children. Here we use mainAxisAlignment to
            // center the children vertically; the main axis here is the vertical
            // axis because Columns are vertical (the cross axis would be
            // horizontal).
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(child:
                MqttInput(_unitOfWork, _appSettings)
              )
            ],
          ),
        ) // This trailing comma makes auto-formatting nicer for build methods.
        );
  }

  void _navigateToSettingsScreen(AppSettingsBloc appSettings) async {
    await Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => AppSettings(appSettings))
    );
  }
}
