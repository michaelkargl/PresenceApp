import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_mqtt/main_module.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'widgets/app.dart';
import 'widgets/screens/display/display_canvas_bloc.dart';

Future<void> _seedAppSettingsAsync(SharedPreferences settings) async {
   if(!settings.containsKey('app_title'))
     await settings.setString('app_title', 'Zube Mobile');
}

Future<App> configureApplication() async {
  await MainModule().registerComponents();
  final container = GetIt.instance;

  await _seedAppSettingsAsync(
    await container.getAsync<SharedPreferences>()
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