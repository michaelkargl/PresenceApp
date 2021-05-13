import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/dataaccess/UnitOfWork.dart';
import 'package:hello_mqtt/settings/AppSettingsBloc.dart';
import 'package:hello_mqtt/widgets/screens/app_settings.dart';
import 'package:moor_db_viewer/moor_db_viewer.dart';
import 'dataaccess/ApplicationDb.dart';
import 'widgets/app.dart';
import 'widgets/mqtt_input.dart';
import 'widgets/screens/display_screen.dart';

Future<void> setupIocContainerAsync() async {
  var container = GetIt.instance;

  // Register database services
  var appDb = await openConnectionWeb('db.sqlite');
  container.registerSingleton<ApplicationDb>(appDb);
  container.registerFactory<IUnitOfWork>(() => new UnitOfWork(container.get<ApplicationDb>()));

  // Register Blocs
  container
      .registerFactory<AppSettingsBloc>(() => new AppSettingsBloc(container.get<IUnitOfWork>()));

  // Register widgets
  container.registerLazySingleton(() => App());
  container.registerFactory<MqttInput>(
      () => MqttInput(container.get<IUnitOfWork>(), container.get<AppSettingsBloc>()));

  // Register screens
  container.registerFactory<AppSettings>(() => AppSettings());
  container.registerFactory<MoorDbViewer>(() => MoorDbViewer(container.get<ApplicationDb>()));
  container.registerFactory(() => new DisplayScreen());
}

Future<App> configureApplication() async {
  await setupIocContainerAsync();

  EquatableConfig.stringify = true;

  return GetIt.instance.get<App>();
}

void main() async {
  final app = await configureApplication();
  runApp(app);
}