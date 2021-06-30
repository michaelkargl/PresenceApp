import 'package:automap/automap.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/dataaccess/database/application_db.dart';
import 'package:hello_mqtt/dataaccess/seeding/seeder.interface.dart';
import 'package:hello_mqtt/main_module.dart';
import 'package:hello_mqtt/mappers/mqtt_settings_mappers.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'widgets/app.dart';
import 'widgets/screens/display/display_canvas_bloc.dart';

Future<void> _seedAppSettingsAsync(GetIt container) async {
  final settings = await container.getAsync<SharedPreferences>();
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

Future<void> _configuresharedPreferencesAsync(GetIt container) async {
  await _seedAppSettingsAsync(container);
}

void _setupMappers(GetIt container) {
  container.get<RootMappingModule>().registerMappings(
    container.get<AutoMapper>()
  );
}

_seedDatabaseAsync(GetIt container) async { 
  final seeder = container.get<ISeeder<MqttSettingsEntityCompanion>>();
  await seeder.seedAsync();
}

Future<App> configureApplication() async {
  await MainModule().registerComponents();
  
  final container = GetIt.instance;
  await _seedDatabaseAsync(container);
  await _configuresharedPreferencesAsync(container);
  _setupMappers(container);

  EquatableConfig.stringify = true;

  return container.get<App>();
}

void main() async {
  // Fixes #236: [ERROR:flutter/lib/ui/ui_dart_state.cc(199)] Unhandled Exception: Null check operator used on a null value
  // https://github.com/mogol/flutter_secure_storage/issues/236
  // Ensure this is called at the beginning of main
  WidgetsFlutterBinding.ensureInitialized();

  final app = await configureApplication();

  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (context) => GetIt.instance.get<IDisplayCanvasBloc>())
  ], child: app));
}