import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/widgets/screens/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class App extends StatefulWidget {
  late final Future<SharedPreferences> _settings$;

  App(this._settings$);
  App.fromContainer(GetIt container) : this(
    container.getAsync<SharedPreferences>()
  );
    
  @override
  _AppState createState() => _AppState();
}

class _AppState extends State<App> {
  String _title = 'App';

  @override
  void initState() {
    super.initState();

    widget._settings$
    .then((settings) => settings.getString('app_title'))
    .then((title) {
      if ( title != null)
        setState(() => _title = title);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: _title,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: HomeScreen(title: _title),
    );
  }
}