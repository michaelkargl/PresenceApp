import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hello_mqtt/options/options.dart';
import 'package:hello_mqtt/options/shared_preference_options.dart/title_options.dart';
import 'package:hello_mqtt/options/shared_preference_options.dart/version_options.dart';
import 'package:hello_mqtt/widgets/screens/home_screen.dart';

class App extends StatefulWidget {
  late final IOption<TitleOption> _titleOption;
  late final IOption<VersionOption> _versionOption;

  App(this._titleOption, this._versionOption);
    
  @override
  _AppState createState() => _AppState();
}

class _AppState extends State<App> {
  String _title = 'App';

  @override
  void initState() {
    super.initState();

    final titleOption$ = widget._titleOption.value;
    final versionOption$ = widget._versionOption.value;
    final title$ = Future.wait([titleOption$, versionOption$]).then((results) {
      final titleOption = results[0] as TitleOption;
      final versionOption = results[1] as VersionOption;
      return "${titleOption.title} ${versionOption.version}";
    });

    title$.then((t) => 
      setState(() => _title = t)
    );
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