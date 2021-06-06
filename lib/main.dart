import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/dataaccess/unit_of_work.dart';
import 'package:hello_mqtt/settings/app_settings_bloc.dart';
import 'package:hello_mqtt/widgets/color_indicator/color_indicator_bloc.dart';
import 'package:hello_mqtt/widgets/screens/app_settings.dart';
import 'package:hello_mqtt/widgets/tool_selector/tool_selector_bloc.dart';
import 'package:moor_db_viewer/moor_db_viewer.dart';
import 'package:provider/provider.dart';
import 'dataaccess/application_db.dart';
import 'widgets/app.dart';
import 'widgets/mqtt_input.dart';
import 'widgets/screens/display/display_canvas.dart';
import 'widgets/screens/display/display_screen.dart';
import 'widgets/screens/display/display_canvas_bloc.dart';
import 'widgets/screens/display/display_screen_bloc.dart';

Future<void> setupIocContainerAsync() async {
  var container = GetIt.instance;

  // Register database services
  var appDb = await openConnectionWeb('db.sqlite');
  container.registerSingleton<ApplicationDb>(appDb);
  container.registerFactory<IUnitOfWork>(() => new UnitOfWork(container.get<ApplicationDb>()));

  // Register Blocs
  container
      .registerFactory<AppSettingsBloc>(() => new AppSettingsBloc(container.get<IUnitOfWork>()));
  container.registerFactory<IDisplayCanvasBloc>(() => DisplayCanvasBloc());

  // Register widgets
  container.registerLazySingleton(() => App());
  container.registerFactory(() => DisplayCanvas(container.get<IDisplayCanvasBloc>()));
  container.registerFactory<MqttInput>(() => MqttInput(
    container.get<IUnitOfWork>(), 
    container.get<AppSettingsBloc>()
  ));
  container.registerFactory<IToolSelectorBloc>(() => ToolSelectorBloc());

  // Register screens
  container.registerFactory<AppSettings>(() => AppSettings());
  container.registerFactory<MoorDbViewer>(() => MoorDbViewer(container.get<ApplicationDb>()));
  container.registerFactory<DisplayScreen>(() {
    final canvasBloc = GetIt.instance.get<IDisplayCanvasBloc>();
    final displayScreenBloc = DisplayScreenBloc(canvasBloc);
    return DisplayScreen(canvasBloc, displayScreenBloc);
  });
}

Future<App> configureApplication() async {
  await setupIocContainerAsync();

  EquatableConfig.stringify = true;

  return GetIt.instance.get<App>();
}

void main() async {
  final app = await configureApplication();
  
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (context) => GetIt.instance.get<IDisplayCanvasBloc>())
  ], child: app));
}