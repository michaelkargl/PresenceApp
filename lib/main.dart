import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/dataaccess/application_db.dart';
import 'package:hello_mqtt/dataaccess/seeding/seeder.interface.dart';
import 'package:hello_mqtt/main_module.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'widgets/app.dart';
import 'widgets/screens/display/display_canvas_bloc.dart';

Future<void> _seedAppSettingsAsync(SharedPreferences settings) async {
  Map<String, String> stringSettings = {
    "app_title": "Zube Mobile",
  };

  Map<String, double> doubleSettings = {
    "version": 0.1
  };

  final stringSettings$ = stringSettings.entries
      .where((entry) => !settings.containsKey(entry.key))
      .map((entry) => settings.setString(entry.key, entry.value));

  final doubleSettings$ = doubleSettings.entries
      .where((entry) => !settings.containsKey(entry.key))
      .map((entry) => settings.setDouble(entry.key, entry.value));
  
  
  await Future.wait([
    ...stringSettings$,
    ...doubleSettings$
  ]);
}

_seedDatabaseAsync(ISeeder<dynamic> seeder) async { 
  await seeder.seedAsync();
}

Future<App> configureApplication() async {
  await MainModule().registerComponents();
  final container = GetIt.instance;

  await _seedAppSettingsAsync(
    await container.getAsync<SharedPreferences>()
  );

  await _seedDatabaseAsync(
    container.get<ISeeder<MqttSettingsEntityCompanion>>()
  );

  EquatableConfig.stringify = true;

  return container.get<App>();
}

void main() async {
  final app = await configureApplication();
  
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (context) => GetIt.instance.get<IDisplayCanvasBloc>())
  ], child: app));
}